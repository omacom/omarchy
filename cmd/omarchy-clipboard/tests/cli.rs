use std::fs;
use std::io::Write;
use std::os::unix::fs::PermissionsExt;
use std::path::{Path, PathBuf};
use std::process::{self, Command, Stdio};
use std::sync::atomic::{AtomicU64, Ordering};

const BIN: &str = env!("CARGO_BIN_EXE_omarchy-clipboard-core");
static COUNTER: AtomicU64 = AtomicU64::new(0);

fn make_temp_dir(tag: &str) -> PathBuf {
    let dir = std::env::temp_dir().join(format!(
        "omarchy-clipboard-cli-{}-{}-{}",
        tag,
        process::id(),
        COUNTER.fetch_add(1, Ordering::Relaxed)
    ));
    fs::create_dir_all(&dir).unwrap();
    dir
}

fn write_exec(path: &Path, body: &str) {
    fs::write(path, body).unwrap();
    fs::set_permissions(path, fs::Permissions::from_mode(0o755)).unwrap();
}

#[test]
fn persist_exit_2_when_non_empty_and_restores_nul_when_empty() {
    let base = make_temp_dir("persist");
    let stub_bin = base.join("bin");
    fs::create_dir_all(&stub_bin).unwrap();

    write_exec(
        &stub_bin.join("wl-paste"),
        "#!/bin/bash\n[[ ${WL_PASTE_EMPTY:-} == 1 ]] && exit 1\nprintf 'text/plain\\n'\n",
    );
    write_exec(
        &stub_bin.join("wl-copy"),
        "#!/bin/bash\nprintf '%s\\n' \"$*\" >\"$WL_COPY_ARGS\"\ncat >\"$WL_COPY_OUT\"\n",
    );

    let path_env = format!(
        "{}:{}",
        stub_bin.display(),
        std::env::var("PATH").unwrap_or_default()
    );

    // Non-empty clipboard -> exit 2, wl-copy not invoked
    let out_file = base.join("copied");
    let mut child = Command::new(BIN)
        .args(["persist", "text"])
        .env("PATH", &path_env)
        .env("WL_COPY_OUT", &out_file)
        .env("WL_COPY_ARGS", base.join("args"))
        .stdin(Stdio::piped())
        .spawn()
        .unwrap();
    child.stdin.take().unwrap().write_all(b"\"skip\"").unwrap();
    let status = child.wait().unwrap();
    assert_eq!(status.code(), Some(2));
    assert!(!out_file.exists());

    // Empty clipboard -> exit 0, NUL byte preserved, explicit --type text/plain
    let args_file = base.join("args");
    let mut child = Command::new(BIN)
        .args(["persist", "text"])
        .env("PATH", &path_env)
        .env("WL_PASTE_EMPTY", "1")
        .env("WL_COPY_OUT", &out_file)
        .env("WL_COPY_ARGS", &args_file)
        .stdin(Stdio::piped())
        .spawn()
        .unwrap();
    child
        .stdin
        .take()
        .unwrap()
        .write_all(br#""hi\u0000there""#)
        .unwrap();
    let status = child.wait().unwrap();
    assert_eq!(status.code(), Some(0));
    assert_eq!(fs::read_to_string(&args_file).unwrap().trim(), "--type text/plain");
    assert_eq!(fs::read(&out_file).unwrap(), b"hi\0there");

    let _ = fs::remove_dir_all(&base);
}

#[test]
fn capture_sensitive_mime_and_image_deduplication() {
    let base = make_temp_dir("capture");
    let stub_bin = base.join("bin");
    let state_dir = base.join("state");
    fs::create_dir_all(&stub_bin).unwrap();

    write_exec(
        &stub_bin.join("wl-paste"),
        "#!/bin/bash\nif [[ $1 == --list-types ]]; then printf '%b' \"${WL_PASTE_TYPES:-text/plain\\n}\"; fi\n",
    );

    let path_env = format!(
        "{}:{}",
        stub_bin.display(),
        std::env::var("PATH").unwrap_or_default()
    );

    // Sensitive MIME in watched mode emits {"type":"sensitive"}
    let out = Command::new(BIN)
        .args(["capture", "text"])
        .env("PATH", &path_env)
        .env("XDG_STATE_HOME", &state_dir)
        .env("WL_PASTE_TYPES", "text/plain\nx-kde-passwordManagerHint\n")
        .stdin(Stdio::null())
        .output()
        .unwrap();
    assert!(out.status.success());
    assert_eq!(String::from_utf8_lossy(&out.stdout).trim(), r#"{"type":"sensitive"}"#);

    // Sensitive MIME in snapshot mode emits nothing
    let out = Command::new(BIN)
        .args(["capture"])
        .env("PATH", &path_env)
        .env("XDG_STATE_HOME", &state_dir)
        .env("WL_PASTE_TYPES", "text/plain\nx-kde-passwordManagerHint\n")
        .stdin(Stdio::null())
        .output()
        .unwrap();
    assert!(out.status.success());
    assert!(out.stdout.is_empty());

    // Watched image capture deduplicates identical payloads by SHA-256 and increments gen
    let mut c1 = Command::new(BIN)
        .args(["capture", "image/png"])
        .env("PATH", &path_env)
        .env("XDG_STATE_HOME", &state_dir)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .spawn()
        .unwrap();
    c1.stdin.take().unwrap().write_all(b"png-bytes-1").unwrap();
    let o1 = c1.wait_with_output().unwrap();
    assert!(o1.status.success());
    let s1 = String::from_utf8_lossy(&o1.stdout);
    assert!(s1.contains(r#""type":"image""#));
    assert!(s1.contains(r#""gen":1"#));

    let mut c2 = Command::new(BIN)
        .args(["capture", "image/png"])
        .env("PATH", &path_env)
        .env("XDG_STATE_HOME", &state_dir)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .spawn()
        .unwrap();
    c2.stdin.take().unwrap().write_all(b"png-bytes-1").unwrap();
    let o2 = c2.wait_with_output().unwrap();
    assert!(o2.status.success());
    let s2 = String::from_utf8_lossy(&o2.stdout);
    assert!(s2.contains(r#""gen":2"#));

    // Only one .png file should exist in clipboard-images/
    let img_dir = state_dir.join("omarchy/clipboard-images");
    let pngs: Vec<_> = fs::read_dir(&img_dir)
        .unwrap()
        .flatten()
        .filter(|e| e.file_name().to_string_lossy().ends_with(".png"))
        .collect();
    assert_eq!(pngs.len(), 1);
    assert_eq!(
        fs::metadata(pngs[0].path()).unwrap().permissions().mode() & 0o777,
        0o600
    );

    let _ = fs::remove_dir_all(&base);
}
