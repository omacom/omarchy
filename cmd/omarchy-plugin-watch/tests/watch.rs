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

fn wait_for_ready(stderr: process::ChildStderr) {
    let (tx, rx) = mpsc::channel::<String>();
    thread::spawn(move || {
        let mut reader = BufReader::new(stderr);
        let mut line = String::new();
        if reader.read_line(&mut line).is_ok() {
            let _ = tx.send(line);
        }
    });

    let line = rx
        .recv_timeout(Duration::from_secs(5))
        .expect("watcher did not emit READY line in time");
    assert_eq!(line.trim(), "READY", "unexpected readiness line: {line:?}");
}

fn recv_until(
    rx: &mpsc::Receiver<String>,
    seen: &mut Vec<String>,
    timeout: Duration,
    mut predicate: impl FnMut(&[String]) -> bool,
) -> bool {
    let deadline = Instant::now() + timeout;
    while Instant::now() < deadline {
        if predicate(seen) {
            return true;
        }
        let remaining = deadline.saturating_duration_since(Instant::now());
        match rx.recv_timeout(remaining.min(Duration::from_millis(200))) {
            Ok(line) => seen.push(line),
            Err(mpsc::RecvTimeoutError::Timeout) => continue,
            Err(mpsc::RecvTimeoutError::Disconnected) => break,
        }
    }
    predicate(seen)
}

#[test]
fn watch_detects_create_modify_and_subdir_events() {
    let scratch = TempDir::new("omarchy-plugin-watch-events");
    let watch_root = scratch.path().join("plugins");
    fs::create_dir_all(&watch_root).unwrap();

    let bin = env!("CARGO_BIN_EXE_omarchy-plugin-watch-core");
    let mut child = Command::new(bin)
        .env("OMARCHY_PLUGIN_WATCH_READY_LINE", "1")
        .arg("watch")
        .arg(&watch_root)
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .expect("spawn watcher");

    let stdout = child.stdout.take().unwrap();
    let stderr = child.stderr.take().unwrap();
    let (tx, rx) = mpsc::channel::<String>();
    let reader_thread = thread::spawn(move || {
        let reader = BufReader::new(stdout);
        for line in reader.lines().map_while(Result::ok) {
            if tx.send(line).is_err() {
                break;
            }
        }
    });

    wait_for_ready(stderr);

    // 1. Create a file in the root.
    let root_file = watch_root.join("trigger.txt");
    fs::write(&root_file, b"v1").unwrap();

    // 2. Create a new subdirectory and wait for the watcher to report it (which
    // happens only after add_watch_recursive has registered the new subdir watch).
    let sub_dir = watch_root.join("my-plugin");
    fs::create_dir(&sub_dir).unwrap();

    let mut seen = Vec::new();
    let sub_dir_str = sub_dir.to_string_lossy().into_owned();
    assert!(
        recv_until(&rx, &mut seen, Duration::from_secs(3), |lines| {
            lines.iter().any(|l| l == &sub_dir_str)
        }),
        "expected subdir create event in {seen:?}"
    );

    let manifest = sub_dir.join("manifest.json");
    fs::write(&manifest, b"{\"id\":\"my-plugin\"}\n").unwrap();
    fs::write(&manifest, b"{\"id\":\"my-plugin\",\"v\":2}\n").unwrap();

    let root_file_str = root_file.to_string_lossy().into_owned();
    let manifest_str = manifest.to_string_lossy().into_owned();
    recv_until(&rx, &mut seen, Duration::from_secs(3), |lines| {
        lines.iter().any(|l| l == &root_file_str) && lines.iter().any(|l| l == &manifest_str)
    });

    let _ = child.kill();
    let _ = child.wait();
    let _ = reader_thread.join();

    assert!(
        seen.iter().any(|l| l == &root_file_str),
        "expected root file event in {seen:?}"
    );
    assert!(
        seen.iter().any(|l| l == &sub_dir_str),
        "expected subdir create event in {seen:?}"
    );
    assert!(
        seen.iter().any(|l| l == &manifest_str),
        "expected nested manifest event in {seen:?}"
    );
}

#[test]
fn watch_dies_when_parent_exits() {
    let scratch = TempDir::new("omarchy-plugin-watch-pdeathsig");
    let watch_root = scratch.path().join("plugins");
    fs::create_dir_all(&watch_root).unwrap();
    let ready_fifo = scratch.path().join("ready.fifo");

    let bin = env!("CARGO_BIN_EXE_omarchy-plugin-watch-core");
    // Spawn a short-lived bash parent that launches omarchy-plugin-watch in the background,
    // waits for its READY line (emitted after prctl(PR_SET_PDEATHSIG) and watch setup),
    // prints the watcher PID, then exits.
    let output = Command::new("bash")
        .arg("-c")
        .arg(
            r#"set -euo pipefail
mkfifo "$3"
OMARCHY_PLUGIN_WATCH_READY_LINE=1 "$1" watch "$2" >/dev/null 2>"$3" &
pid=$!
IFS= read -r ready <"$3"
[[ $ready == "READY" ]]
printf '%s\n' "$pid""#,
        )
        .arg("pdeathsig-test")
        .arg(bin)
        .arg(&watch_root)
        .arg(&ready_fifo)
        .output()
        .expect("spawn parent shell");

    assert!(
        output.status.success(),
        "parent shell failed: {}",
        String::from_utf8_lossy(&output.stderr)
    );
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

    let bin = env!("CARGO_BIN_EXE_omarchy-plugin-watch-core");
    let mut child = Command::new(bin)
        .env("OMARCHY_PLUGIN_WATCH_READY_LINE", "1")
        .arg("watch")
        .arg(&watch_root)
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .expect("spawn watcher");

    let stdout = child.stdout.take().unwrap();
    let stderr = child.stderr.take().unwrap();
    let (tx, rx) = mpsc::channel::<String>();
    let reader_thread = thread::spawn(move || {
        let reader = BufReader::new(stdout);
        for line in reader.lines().map_while(Result::ok) {
            if tx.send(line).is_err() {
                break;
            }
        }
    });

    wait_for_ready(stderr);

    // Rename plugins/foo/components -> plugins/foo/views and wait until the watcher
    // reports the moved destination (which happens only after its recursive watches
    // have been updated to the new path), then edit files inside both directories.
    let views = watch_root.join("foo/views");
    fs::rename(&components, &views).unwrap();

    let mut seen = Vec::new();
    let views_str = views.to_string_lossy().into_owned();
    assert!(
        recv_until(&rx, &mut seen, Duration::from_secs(3), |lines| {
            lines.iter().any(|l| l == &views_str)
        }),
        "expected rename destination event {views_str} in {seen:?}"
    );

    let panel = views.join("Panel.qml");
    let helper = views.join("sub/Helper.qml");
    fs::write(&panel, b"v2").unwrap();
    fs::write(&helper, b"v2").unwrap();

    let panel_str = panel.to_string_lossy().into_owned();
    let helper_str = helper.to_string_lossy().into_owned();
    recv_until(&rx, &mut seen, Duration::from_secs(3), |lines| {
        lines.iter().any(|l| l == &panel_str) && lines.iter().any(|l| l == &helper_str)
    });

    let _ = child.kill();
    let _ = child.wait();
    let _ = reader_thread.join();

    assert!(
        seen.iter().any(|l| l == &panel_str),
        "expected edit event for renamed dir file {} in {seen:?}",
        panel.display()
    );
    assert!(
        seen.iter().any(|l| l == &helper_str),
        "expected edit event for nested renamed dir file {} in {seen:?}",
        helper.display()
    );
}
