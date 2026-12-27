use std::env;
use std::fs;
use std::io::{BufRead, BufReader};
use std::path::{Path, PathBuf};
use std::process::{self, Command, Stdio};
use std::sync::mpsc;
use std::thread;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

struct TempDir(PathBuf);

impl TempDir {
    fn new(prefix: &str) -> Self {
        let nanos = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_nanos();
        let dir = env::temp_dir().join(format!("{prefix}-{}-{nanos}", process::id()));
        fs::create_dir_all(&dir).unwrap();
        Self(dir)
    }

    fn path(&self) -> &Path {
        &self.0
    }
}

impl Drop for TempDir {
    fn drop(&mut self) {
        let _ = fs::remove_dir_all(&self.0);
    }
}

#[test]
fn watch_detects_create_modify_and_subdir_events() {
    let scratch = TempDir::new("omarchy-plugin-watch-events");
    let watch_root = scratch.path().join("plugins");
    fs::create_dir_all(&watch_root).unwrap();

    let bin = env!("CARGO_BIN_EXE_omarchy-plugin-watch");
    let mut child = Command::new(bin)
        .arg("watch")
        .arg(&watch_root)
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .expect("spawn watcher");

    let stdout = child.stdout.take().unwrap();
    let (tx, rx) = mpsc::channel::<String>();
    let reader_thread = thread::spawn(move || {
        let reader = BufReader::new(stdout);
        for line in reader.lines().map_while(Result::ok) {
            if tx.send(line).is_err() {
                break;
            }
        }
    });

    // Give the watcher a brief moment to register its initial inotify watch.
    thread::sleep(Duration::from_millis(80));

    // 1. Create a file in the root.
    let root_file = watch_root.join("trigger.txt");
    fs::write(&root_file, b"v1").unwrap();

    // 2. Create a new subdirectory, wait briefly for auto-watch, then create & modify a file inside it.
    let sub_dir = watch_root.join("my-plugin");
    fs::create_dir(&sub_dir).unwrap();
    thread::sleep(Duration::from_millis(80));

    let manifest = sub_dir.join("manifest.json");
    fs::write(&manifest, b"{\"id\":\"my-plugin\"}\n").unwrap();
    fs::write(&manifest, b"{\"id\":\"my-plugin\",\"v\":2}\n").unwrap();

    let mut seen = Vec::new();
    let deadline = Instant::now() + Duration::from_secs(3);
    while Instant::now() < deadline {
        let remaining = deadline.saturating_duration_since(Instant::now());
        match rx.recv_timeout(remaining.min(Duration::from_millis(200))) {
            Ok(line) => {
                seen.push(line);
                if seen.iter().any(|l| l == &root_file.to_string_lossy())
                    && seen.iter().any(|l| l == &sub_dir.to_string_lossy())
                    && seen.iter().any(|l| l == &manifest.to_string_lossy())
                {
                    break;
                }
            }
            Err(mpsc::RecvTimeoutError::Timeout) => continue,
            Err(mpsc::RecvTimeoutError::Disconnected) => break,
        }
    }

    let _ = child.kill();
    let _ = child.wait();
    let _ = reader_thread.join();

    assert!(
        seen.iter().any(|l| l == &root_file.to_string_lossy()),
        "expected root file event in {seen:?}"
    );
    assert!(
        seen.iter().any(|l| l == &sub_dir.to_string_lossy()),
        "expected subdir create event in {seen:?}"
    );
    assert!(
        seen.iter().any(|l| l == &manifest.to_string_lossy()),
        "expected nested manifest event in {seen:?}"
    );
}

#[test]
fn watch_dies_when_parent_exits() {
    let scratch = TempDir::new("omarchy-plugin-watch-pdeathsig");
    let watch_root = scratch.path().join("plugins");
    fs::create_dir_all(&watch_root).unwrap();

    let bin = env!("CARGO_BIN_EXE_omarchy-plugin-watch");
    // Spawn a short-lived bash parent that launches omarchy-plugin-watch in the background,
    // prints the watcher PID, waits briefly so prctl(PR_SET_PDEATHSIG) runs, then exits.
    let output = Command::new("bash")
        .arg("-c")
        .arg(r#""$1" watch "$2" >/dev/null 2>&1 & pid=$!; sleep 0.1; printf '%s\n' "$pid""#)
        .arg("pdeathsig-test")
        .arg(bin)
        .arg(&watch_root)
        .output()
        .expect("spawn parent shell");

    assert!(output.status.success());
    let pid_str = String::from_utf8(output.stdout).unwrap();
    let watcher_pid: u32 = pid_str.trim().parse().expect("valid watcher pid");

    // Poll /proc/<pid> for up to 2 seconds; PR_SET_PDEATHSIG(SIGKILL) should kill it immediately.
    let proc_path = PathBuf::from(format!("/proc/{watcher_pid}"));
    let deadline = Instant::now() + Duration::from_secs(2);
    while proc_path.exists() && Instant::now() < deadline {
        thread::sleep(Duration::from_millis(20));
    }

    assert!(
        !proc_path.exists(),
        "watcher pid {watcher_pid} survived parent exit!"
    );
}

#[test]
fn watch_emits_events_after_directory_rename() {
    let scratch = TempDir::new("omarchy-plugin-watch-rename");
    let watch_root = scratch.path().join("plugins");
    let components = watch_root.join("foo/components");
    let nested = components.join("sub");
    fs::create_dir_all(&nested).unwrap();
    fs::write(components.join("Panel.qml"), b"v1").unwrap();
    fs::write(nested.join("Helper.qml"), b"v1").unwrap();

    let bin = env!("CARGO_BIN_EXE_omarchy-plugin-watch");
    let mut child = Command::new(bin)
        .arg("watch")
        .arg(&watch_root)
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .expect("spawn watcher");

    let stdout = child.stdout.take().unwrap();
    let (tx, rx) = mpsc::channel::<String>();
    let reader_thread = thread::spawn(move || {
        let reader = BufReader::new(stdout);
        for line in reader.lines().map_while(Result::ok) {
            if tx.send(line).is_err() {
                break;
            }
        }
    });

    // Give the watcher a brief moment to register initial watches.
    thread::sleep(Duration::from_millis(80));

    // Rename plugins/foo/components -> plugins/foo/views, then edit files inside both
    // the renamed directory and its nested subdirectory.
    let views = watch_root.join("foo/views");
    fs::rename(&components, &views).unwrap();
    thread::sleep(Duration::from_millis(80));

    let panel = views.join("Panel.qml");
    let helper = views.join("sub/Helper.qml");
    fs::write(&panel, b"v2").unwrap();
    fs::write(&helper, b"v2").unwrap();

    let mut seen = Vec::new();
    let deadline = Instant::now() + Duration::from_secs(3);
    while Instant::now() < deadline {
        let remaining = deadline.saturating_duration_since(Instant::now());
        match rx.recv_timeout(remaining.min(Duration::from_millis(200))) {
            Ok(line) => {
                seen.push(line);
                if seen.iter().any(|l| l == &panel.to_string_lossy())
                    && seen.iter().any(|l| l == &helper.to_string_lossy())
                {
                    break;
                }
            }
            Err(mpsc::RecvTimeoutError::Timeout) => continue,
            Err(mpsc::RecvTimeoutError::Disconnected) => break,
        }
    }

    let _ = child.kill();
    let _ = child.wait();
    let _ = reader_thread.join();

    assert!(
        seen.iter().any(|l| l == &panel.to_string_lossy()),
        "expected edit event for renamed dir file {} in {seen:?}",
        panel.display()
    );
    assert!(
        seen.iter().any(|l| l == &helper.to_string_lossy()),
        "expected edit event for nested renamed dir file {} in {seen:?}",
        helper.display()
    );
}
