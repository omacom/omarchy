use std::collections::HashMap;
use std::env;
use std::ffi::{CString, OsStr};
use std::fs;
use std::io::{self, BufWriter, Write};
use std::mem;
#[cfg(target_os = "linux")]
use std::os::unix::fs::MetadataExt;
use std::os::unix::ffi::OsStrExt;
use std::process;

#[cfg(target_os = "linux")]
mod sys {
    use std::io;

    pub const PR_SET_PDEATHSIG: i32 = 1;
    pub const SIGKILL: usize = 9;

    pub const IN_CLOEXEC: i32 = 0o2000000;
    pub const IN_CLOSE_WRITE: u32 = 0x0000_0008;
    pub const IN_MOVED_FROM: u32 = 0x0000_0040;
    pub const IN_MOVED_TO: u32 = 0x0000_0080;
    pub const IN_CREATE: u32 = 0x0000_0100;
    pub const IN_DELETE: u32 = 0x0000_0200;
    pub const IN_DELETE_SELF: u32 = 0x0000_0400;
    pub const IN_MOVE_SELF: u32 = 0x0000_0800;
    pub const IN_Q_OVERFLOW: u32 = 0x0000_4000;
    pub const IN_IGNORED: u32 = 0x0000_8000;
    pub const IN_ISDIR: u32 = 0x4000_0000;

    pub const WATCH_MASK: u32 = IN_CLOSE_WRITE
        | IN_MOVED_TO
        | IN_MOVED_FROM
        | IN_CREATE
        | IN_DELETE
        | IN_DELETE_SELF
        | IN_MOVE_SELF;

    #[repr(C)]
    #[derive(Clone, Copy)]
    pub struct InotifyEvent {
        pub wd: i32,
        pub mask: u32,
        pub cookie: u32,
        pub len: u32,
    }

    extern "C" {
        pub fn prctl(option: i32, arg2: usize, arg3: usize, arg4: usize, arg5: usize) -> i32;
        pub fn inotify_init1(flags: i32) -> i32;
        pub fn inotify_add_watch(fd: i32, pathname: *const std::ffi::c_char, mask: u32) -> i32;
        pub fn inotify_rm_watch(fd: i32, wd: i32) -> i32;
        pub fn read(fd: i32, buf: *mut std::ffi::c_void, count: usize) -> isize;
        pub fn close(fd: i32) -> i32;
    }

    pub struct InotifyFd(i32);

    impl InotifyFd {
        pub fn new() -> io::Result<Self> {
            let fd = unsafe { inotify_init1(IN_CLOEXEC) };
            if fd < 0 {
                return Err(io::Error::last_os_error());
            }
            Ok(Self(fd))
        }

        pub fn raw(&self) -> i32 {
            self.0
        }
    }

    impl Drop for InotifyFd {
        fn drop(&mut self) {
            unsafe {
                close(self.0);
            }
        }
    }
}

fn strip_trailing_slashes(mut bytes: &[u8]) -> &[u8] {
    while let Some(rest) = bytes.strip_suffix(b"/") {
        bytes = rest;
    }
    bytes
}

fn join_path(dir: &[u8], name: &[u8]) -> Vec<u8> {
    let mut out = Vec::with_capacity(dir.len() + 1 + name.len());
    out.extend_from_slice(dir);
    out.push(b'/');
    out.extend_from_slice(name);
    out
}

fn join_watch_path(dir: &[u8], name: &[u8]) -> Vec<u8> {
    if dir == b"/" {
        let mut out = Vec::with_capacity(1 + name.len());
        out.push(b'/');
        out.extend_from_slice(name);
        out
    } else {
        join_path(dir, name)
    }
}

fn is_manifest_name(name: &[u8]) -> bool {
    name == b"manifest.json" || name.ends_with(b".manifest.json")
}

fn emit_manifest(kind: &[u8], manifest: &[u8], out: &mut impl Write) -> io::Result<()> {
    let meta = match fs::metadata(OsStr::from_bytes(manifest)) {
        Ok(m) => m,
        Err(_) => return Ok(()),
    };
    if !meta.is_file() {
        return Ok(());
    }

    let sub = match manifest.iter().rposition(|&b| b == b'/') {
        Some(pos) => strip_trailing_slashes(&manifest[..pos]),
        None => strip_trailing_slashes(manifest),
    };
    if sub.contains(&b'\n') {
        return Ok(());
    }

    let raw = match fs::read(OsStr::from_bytes(manifest)) {
        Ok(bytes) => bytes,
        Err(_) => return Ok(()),
    };

    let trimmed = raw.strip_suffix(b"\n").unwrap_or(&raw);
    if trimmed.is_empty() {
        out.write_all(b"===")?;
        out.write_all(kind)?;
        out.write_all(b"::0::")?;
        out.write_all(sub)?;
        out.write_all(b"===\n=== EOM ===\n")?;
    } else {
        let line_count = trimmed.iter().filter(|&&b| b == b'\n').count() + 1;
        out.write_all(b"===")?;
        out.write_all(kind)?;
        write!(out, "::{}::", line_count)?;
        out.write_all(sub)?;
        out.write_all(b"===\n")?;
        out.write_all(trimmed)?;
        out.write_all(b"\n=== EOM ===\n")?;
    }

    Ok(())
}

fn collect_firstparty(root: &OsStr) -> Vec<Vec<u8>> {
    if root.is_empty() {
        return Vec::new();
    }
    if !fs::metadata(root).map(|m| m.is_dir()).unwrap_or(false) {
        return Vec::new();
    }

    let root_bytes = strip_trailing_slashes(root.as_bytes());
    let mut found = Vec::new();

    let d1 = match fs::read_dir(root) {
        Ok(rd) => rd,
        Err(_) => return Vec::new(),
    };

    for e1 in d1.flatten() {
        let p1 = join_path(root_bytes, e1.file_name().as_bytes());
        let meta1 = match fs::symlink_metadata(OsStr::from_bytes(&p1)) {
            Ok(m) => m,
            Err(_) => continue,
        };
        if meta1.file_type().is_symlink() || !meta1.file_type().is_dir() {
            continue;
        }

        let d2 = match fs::read_dir(OsStr::from_bytes(&p1)) {
            Ok(rd) => rd,
            Err(_) => continue,
        };

        for e2 in d2.flatten() {
            let name2 = e2.file_name();
            let p2 = join_path(&p1, name2.as_bytes());
            let meta2 = match fs::symlink_metadata(OsStr::from_bytes(&p2)) {
                Ok(m) => m,
                Err(_) => continue,
            };
            if meta2.file_type().is_symlink() {
                continue;
            }
            if meta2.file_type().is_file() && is_manifest_name(name2.as_bytes()) {
                found.push(p2);
            } else if meta2.file_type().is_dir() {
                let d3 = match fs::read_dir(OsStr::from_bytes(&p2)) {
                    Ok(rd) => rd,
                    Err(_) => continue,
                };
                for e3 in d3.flatten() {
                    let name3 = e3.file_name();
                    let p3 = join_path(&p2, name3.as_bytes());
                    let meta3 = match fs::symlink_metadata(OsStr::from_bytes(&p3)) {
                        Ok(m) => m,
                        Err(_) => continue,
                    };
                    if !meta3.file_type().is_symlink()
                        && meta3.file_type().is_file()
                        && is_manifest_name(name3.as_bytes())
                    {
                        found.push(p3);
                    }
                }
            }
        }
    }

    found.sort();
    found
}

fn scan_to_writer(
    first_party_dir: Option<&OsStr>,
    third_party_dir: Option<&OsStr>,
    out: &mut impl Write,
) -> io::Result<()> {
    if let Some(root) = first_party_dir {
        for manifest in collect_firstparty(root) {
            emit_manifest(b"firstparty", &manifest, out)?;
        }
    }

    if let Some(root) = third_party_dir {
        if !root.is_empty() && fs::metadata(root).map(|m| m.is_dir()).unwrap_or(false) {
            let dir_bytes = strip_trailing_slashes(root.as_bytes());
            if let Ok(rd) = fs::read_dir(root) {
                let mut entries: Vec<Vec<u8>> = rd
                    .flatten()
                    .map(|e| e.file_name().as_bytes().to_vec())
                    .collect();
                entries.sort();

                for entry in entries {
                    if entry.starts_with(b".") {
                        continue;
                    }
                    let sub = join_path(dir_bytes, &entry);
                    if !fs::metadata(OsStr::from_bytes(&sub))
                        .map(|m| m.is_dir())
                        .unwrap_or(false)
                    {
                        continue;
                    }
                    let manifest = join_path(&sub, b"manifest.json");
                    if fs::metadata(OsStr::from_bytes(&manifest))
                        .map(|m| m.is_file())
                        .unwrap_or(false)
                    {
                        emit_manifest(b"thirdparty", &manifest, out)?;
                    }
                }
            }
        }
    }

    Ok(())
}

#[cfg(target_os = "linux")]
#[derive(Clone)]
struct WatchEntry {
    path: Vec<u8>,
    dev: u64,
    ino: u64,
}

#[cfg(target_os = "linux")]
fn watch_entry_matches_path(entry: &WatchEntry) -> bool {
    match fs::symlink_metadata(OsStr::from_bytes(&entry.path)) {
        Ok(meta) => {
            !meta.file_type().is_symlink()
                && meta.file_type().is_dir()
                && meta.dev() == entry.dev
                && meta.ino() == entry.ino
        }
        Err(_) => false,
    }
}

#[cfg(target_os = "linux")]
fn remove_watch_subtree(fd: i32, wd: i32, prefix: &[u8], watches: &mut HashMap<i32, WatchEntry>) {
    let mut to_remove = vec![wd];
    let mut slash_prefix = Vec::with_capacity(prefix.len() + 1);
    slash_prefix.extend_from_slice(prefix);
    if !slash_prefix.ends_with(b"/") {
        slash_prefix.push(b'/');
    }
    for (&other_wd, entry) in watches.iter() {
        if other_wd != wd && entry.path.starts_with(&slash_prefix) {
            to_remove.push(other_wd);
        }
    }
    for rem_wd in to_remove {
        watches.remove(&rem_wd);
        unsafe {
            sys::inotify_rm_watch(fd, rem_wd);
        }
    }
}

#[cfg(target_os = "linux")]
fn add_watch_recursive(
    fd: i32,
    dir: &[u8],
    watches: &mut HashMap<i32, WatchEntry>,
    is_root: bool,
) -> io::Result<Option<i32>> {
    let meta = if is_root {
        fs::metadata(OsStr::from_bytes(dir))
    } else {
        fs::symlink_metadata(OsStr::from_bytes(dir))
    };
    let meta = match meta {
        Ok(m) => {
            if (!is_root && m.file_type().is_symlink()) || !m.file_type().is_dir() {
                return if is_root {
                    Err(io::Error::new(
                        io::ErrorKind::NotFound,
                        "watch root is not a directory",
                    ))
                } else {
                    Ok(None)
                };
            }
            m
        }
        Err(err) => return if is_root { Err(err) } else { Ok(None) },
    };

    let cpath = match CString::new(dir) {
        Ok(c) => c,
        Err(_) => {
            return if is_root {
                Err(io::Error::new(
                    io::ErrorKind::InvalidInput,
                    "watch path contains NUL byte",
                ))
            } else {
                Ok(None)
            };
        }
    };

    let wd = unsafe { sys::inotify_add_watch(fd, cpath.as_ptr(), sys::WATCH_MASK) };
    if wd < 0 {
        let err = io::Error::last_os_error();
        return if is_root { Err(err) } else { Ok(None) };
    }

    watches.insert(
        wd,
        WatchEntry {
            path: dir.to_vec(),
            dev: meta.dev(),
            ino: meta.ino(),
        },
    );

    if let Ok(rd) = fs::read_dir(OsStr::from_bytes(dir)) {
        for entry in rd.flatten() {
            let name = entry.file_name();
            if name.as_bytes().starts_with(b".") {
                continue;
            }
            let child = join_watch_path(dir, name.as_bytes());
            if let Ok(child_meta) = fs::symlink_metadata(OsStr::from_bytes(&child)) {
                if !child_meta.file_type().is_symlink() && child_meta.file_type().is_dir() {
                    let _ = add_watch_recursive(fd, &child, watches, false);
                }
            }
        }
    }

    Ok(Some(wd))
}

#[cfg(target_os = "linux")]
fn run_watch(root: &OsStr) -> io::Result<()> {
    // Die immediately if the parent process (Quickshell) exits or crashes.
    unsafe {
        sys::prctl(sys::PR_SET_PDEATHSIG, sys::SIGKILL, 0, 0, 0);
    }

    let raw_bytes = root.as_bytes();
    let trimmed = strip_trailing_slashes(raw_bytes);
    let root_bytes = if trimmed.is_empty() && raw_bytes.starts_with(b"/") {
        b"/"
    } else {
        trimmed
    };

    let inotify = sys::InotifyFd::new()?;
    let mut watches: HashMap<i32, WatchEntry> = HashMap::new();
    let root_wd = add_watch_recursive(inotify.raw(), root_bytes, &mut watches, true)?
        .ok_or_else(|| io::Error::other("failed to watch root directory"))?;

    if env::var_os("OMARCHY_PLUGIN_WATCH_READY_LINE").as_deref() == Some(OsStr::new("1")) {
        let mut stderr = io::stderr().lock();
        if let Err(err) = writeln!(stderr, "READY").and_then(|()| stderr.flush()) {
            if err.kind() == io::ErrorKind::BrokenPipe {
                return Ok(());
            }
            return Err(err);
        }
    }

    #[repr(C, align(4))]
    struct EventBuf([u8; 16384]);
    let mut buf = EventBuf([0u8; 16384]);

    let stdout = io::stdout();
    let mut out = stdout.lock();
    let header_size = mem::size_of::<sys::InotifyEvent>();

    loop {
        let n = unsafe { sys::read(inotify.raw(), buf.0.as_mut_ptr().cast(), buf.0.len()) };
        if n < 0 {
            let err = io::Error::last_os_error();
            if err.kind() == io::ErrorKind::Interrupted {
                continue;
            }
            return Err(err);
        }
        if n == 0 {
            break;
        }

        let n = n as usize;
        let mut offset = 0usize;
        let mut wrote_any = false;
        let mut root_gone = false;

        while offset + header_size <= n {
            let ev = unsafe {
                buf.0
                    .as_ptr()
                    .add(offset)
                    .cast::<sys::InotifyEvent>()
                    .read_unaligned()
            };
            offset += header_size;

            let name_len = ev.len as usize;
            if offset + name_len > n {
                break;
            }
            let name_field = &buf.0[offset..offset + name_len];
            offset += name_len;

            if (ev.mask & sys::IN_Q_OVERFLOW) != 0 {
                continue;
            }
            if (ev.mask & sys::IN_IGNORED) != 0 {
                watches.remove(&ev.wd);
                continue;
            }

            let name = match name_field.iter().position(|&b| b == 0) {
                Some(end) => &name_field[..end],
                None => name_field,
            };

            let entry = match watches.get(&ev.wd) {
                Some(e) => e.clone(),
                None => continue,
            };
            let dir = entry.path;

            if (ev.mask & sys::IN_ISDIR) != 0
                && (ev.mask & (sys::IN_CREATE | sys::IN_MOVED_TO)) != 0
                && !name.is_empty()
                && !name.starts_with(b".")
            {
                let subdir = join_watch_path(&dir, name);
                let _ = add_watch_recursive(inotify.raw(), &subdir, &mut watches, false);
            }

            let line = if name.is_empty() {
                dir.clone()
            } else {
                join_watch_path(&dir, name)
            };

            if let Err(err) = out.write_all(&line).and_then(|()| out.write_all(b"\n")) {
                if err.kind() == io::ErrorKind::BrokenPipe {
                    return Ok(());
                }
                return Err(err);
            }
            wrote_any = true;

            if (ev.mask & sys::IN_DELETE_SELF) != 0 {
                watches.remove(&ev.wd);
                if ev.wd == root_wd {
                    root_gone = true;
                }
            } else if (ev.mask & sys::IN_MOVE_SELF) != 0 {
                if ev.wd == root_wd {
                    watches.remove(&ev.wd);
                    root_gone = true;
                } else {
                    // When a directory is renamed within the watched tree, the
                    // parent's IN_MOVED_TO event already updated this watch
                    // descriptor to its new path. Only drop the watch if its
                    // recorded path no longer refers to the same directory
                    // (e.g. moved out of tree or renamed to a hidden dir).
                    let still_in_tree = watches
                        .get(&ev.wd)
                        .map(watch_entry_matches_path)
                        .unwrap_or(false);
                    if !still_in_tree {
                        remove_watch_subtree(inotify.raw(), ev.wd, &dir, &mut watches);
                    }
                }
            }
        }

        if wrote_any {
            if let Err(err) = out.flush() {
                if err.kind() == io::ErrorKind::BrokenPipe {
                    return Ok(());
                }
                return Err(err);
            }
        }

        if root_gone {
            break;
        }
    }

    Ok(())
}

fn usage() -> ! {
    let _ = writeln!(
        io::stderr(),
        "usage: omarchy-plugin-watch <scan <first_party_dir> [third_party_dir] | watch <third_party_dir>>"
    );
    process::exit(2);
}

fn main() {
    let mut args = env::args_os();
    let _prog = args.next();
    let Some(cmd) = args.next() else {
        usage();
    };

    match cmd.as_bytes() {
        b"scan" => {
            let first = args.next();
            let third = args.next();
            let stdout = io::stdout();
            let mut out = BufWriter::new(stdout.lock());
            if let Err(err) = scan_to_writer(first.as_deref(), third.as_deref(), &mut out) {
                if err.kind() != io::ErrorKind::BrokenPipe {
                    let _ = writeln!(io::stderr(), "omarchy-plugin-watch: scan failed: {err}");
                    process::exit(1);
                }
            }
            let _ = out.flush();
        }
        b"watch" => {
            let Some(dir) = args.next() else {
                usage();
            };
            #[cfg(target_os = "linux")]
            {
                if let Err(err) = run_watch(&dir) {
                    let _ = writeln!(io::stderr(), "omarchy-plugin-watch: watch failed: {err}");
                    process::exit(1);
                }
            }
            #[cfg(not(target_os = "linux"))]
            {
                let _ = writeln!(
                    io::stderr(),
                    "omarchy-plugin-watch: watch is only supported on Linux"
                );
                process::exit(1);
            }
        }
        _ => usage(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::fs::symlink;
    use std::path::{Path, PathBuf};
    use std::process::Command;
    use std::time::{SystemTime, UNIX_EPOCH};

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

    fn repo_root() -> PathBuf {
        PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .parent()
            .unwrap()
            .parent()
            .unwrap()
            .to_path_buf()
    }

    fn run_perl_scan(first: &Path, third: &Path) -> Vec<u8> {
        let script = repo_root().join("shell/services/scan-plugins");
        let output = Command::new(&script)
            .env("OMARCHY_SCAN_PLUGINS_PERL", "1")
            .arg(first)
            .arg(third)
            .output()
            .expect("perl scan-plugins runs");
        assert!(
            output.status.success(),
            "perl scan-plugins failed: {}",
            String::from_utf8_lossy(&output.stderr)
        );
        output.stdout
    }

    fn run_rust_scan(first: &Path, third: &Path) -> Vec<u8> {
        let mut buf = Vec::new();
        scan_to_writer(Some(first.as_os_str()), Some(third.as_os_str()), &mut buf).unwrap();
        buf
    }

    #[test]
    fn scan_matches_perl_byte_for_byte_on_real_and_synthetic_fixtures() {
        let scratch = TempDir::new("omarchy-plugin-watch-parity");
        let first_real = repo_root().join("shell/plugins");
        let third = scratch.path().join("third party");

        // Synthetic third-party fixtures covering edge cases.
        let write_file = |rel: &str, data: &[u8]| {
            let p = third.join(rel);
            fs::create_dir_all(p.parent().unwrap()).unwrap();
            fs::write(&p, data).unwrap();
        };

        write_file("empty/manifest.json", b"");
        write_file("only-newline/manifest.json", b"\n");
        write_file("two-newlines/manifest.json", b"\n\n");
        write_file("no-trailing-nl/manifest.json", br#"{"id":"no-nl"}"#);
        write_file(
            "multi-trailing-nl/manifest.json",
            b"{\"id\":\"multi\"}\n\n",
        );
        write_file("unicode plugin/manifest.json", "{\"id\":\"u\",\"name\":\"日本語\"}\n".as_bytes());
        write_file(
            "spoof/manifest.json",
            b"===firstparty::1::/first/spoof===\n{\"id\":\"omarchy.spoof\"}\n=== EOM ===\n",
        );
        // Dot-prefixed third-party directory must be skipped.
        write_file(".hidden/manifest.json", b"{\"id\":\"hidden\"}\n");
        // Directory with newline in name must be skipped.
        write_file("bad\nname/manifest.json", b"{\"id\":\"bad\"}\n");

        // Compare against Perl on real shell/plugins/ + synthetic third-party fixtures.
        let perl_out = run_perl_scan(&first_real, &third);
        let rust_out = run_rust_scan(&first_real, &third);
        assert_eq!(
            rust_out,
            perl_out,
            "rust scan output differed from perl scan-plugins on real shell/plugins + synthetic third-party"
        );
        assert!(!rust_out.is_empty(), "expected non-empty scan output");

        // Now test synthetic first-party edge cases: symlinks skipped, .manifest.json naming,
        // depth 2, depth 3, depth 4 (ignored), newline-in-path skipped.
        let first_syn = scratch.path().join("first party");
        let write_first = |rel: &str, data: &[u8]| {
            let p = first_syn.join(rel);
            fs::create_dir_all(p.parent().unwrap()).unwrap();
            fs::write(&p, data).unwrap();
        };

        write_first("alpha/manifest.json", b"{\"id\":\"alpha\"}\n");
        write_first("beta/Clock.manifest.json", b"{\"id\":\"clock\"}");
        write_first("gamma/sub/manifest.json", b"{\"id\":\"gamma\"}\n");
        write_first("gamma/sub/Extra.manifest.json", b"");
        // Depth 4 must not be scanned.
        write_first("delta/a/b/manifest.json", b"{\"id\":\"too-deep\"}\n");
        // Newline in path must be skipped.
        write_first("nl\ndir/manifest.json", b"{\"id\":\"nl\"}\n");
        // Symlinked dir and symlinked manifest must be skipped in first-party.
        let target_dir = scratch.path().join("sym-target");
        fs::create_dir_all(&target_dir).unwrap();
        fs::write(target_dir.join("manifest.json"), b"{\"id\":\"sym\"}\n").unwrap();
        symlink(&target_dir, first_syn.join("sym-dir")).unwrap();
        fs::create_dir_all(first_syn.join("sym-file-holder")).unwrap();
        symlink(
            target_dir.join("manifest.json"),
            first_syn.join("sym-file-holder/manifest.json"),
        )
        .unwrap();

        let perl_syn = run_perl_scan(&first_syn, &third);
        let rust_syn = run_rust_scan(&first_syn, &third);
        assert_eq!(
            rust_syn,
            perl_syn,
            "rust scan output differed from perl scan-plugins on synthetic first-party fixtures"
        );

        let text = String::from_utf8(rust_syn).unwrap();
        assert!(text.contains("Clock.manifest.json") == false, "source dir should strip filename");
        assert!(text.contains("::1::") && text.contains("beta===\n{\"id\":\"clock\"}\n=== EOM ==="));
        assert!(!text.contains("too-deep"), "depth 4 manifest must be ignored");
        assert!(!text.contains("\"sym\""), "symlinked first-party manifests must be skipped");
        assert!(!text.contains("\"hidden\""), "dot-prefixed third-party dirs must be skipped");
        assert!(!text.contains("\"nl\""), "newline-in-path manifests must be skipped");
    }
}
