use std::env;
use std::ffi::{c_int, c_ulong, c_void, OsStr, OsString};
use std::fs;
use std::io::{self, ErrorKind, Read, Write};
use std::mem;
use std::net::Shutdown;
use std::os::fd::{AsRawFd, FromRawFd, OwnedFd};
use std::os::unix::ffi::OsStrExt;
use std::os::unix::fs::{FileTypeExt, MetadataExt};
use std::os::unix::net::UnixStream;
use std::path::{Path, PathBuf};
use std::process::{self, Command, ExitStatus, Stdio};
use std::sync::mpsc;
use std::thread;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

const DEFAULT_IPC_TIMEOUT: Duration = Duration::from_secs(2);
const BUSCTL_TIMEOUT: Duration = Duration::from_millis(250);

const USAGE: &str = "\
Usage: omarchy-shell [-q] <target> <method> [args...]

Forwards an IPC call to the running Omarchy shell. The shell is expected
to already be running; this command does not start it.

Options:
  -q  Quiet best-effort mode. Suppress output and return success even when
      the shell, target, method, or arguments are unavailable.

Examples:
  omarchy-shell shell ping
  omarchy-shell -q omarchy.indicators refresh
  omarchy-shell shell listPlugins
  omarchy-shell shell toggle omarchy.menu '{\"menu\":\"root\"}'
";

fn main() {
    let raw_args: Vec<OsString> = env::args_os().skip(1).collect();
    let code = run_cli(&raw_args);
    process::exit(code);
}

fn run_cli(raw_args: &[OsString]) -> i32 {
    let mut quiet = false;
    let mut args: Vec<OsString> = raw_args.to_vec();

    if args.first().map(|a| a.as_bytes() == b"-q").unwrap_or(false) {
        quiet = true;
        args.remove(0);
    }

    if args.is_empty()
        || args[0].as_bytes() == b"-h"
        || args[0].as_bytes() == b"--help"
    {
        let _ = io::stdout().write_all(USAGE.as_bytes());
        return 0;
    }

    let fail = |msg: &str| -> i32 {
        if quiet {
            0
        } else {
            eprintln!("{msg}");
            1
        }
    };

    if args.len() < 2 {
        return fail("Usage: omarchy-shell <target> <method> [args...]");
    }

    let omarchy_path = match env::var_os("OMARCHY_PATH") {
        Some(v) if !v.is_empty() => v,
        _ => return fail("OMARCHY_PATH is not set"),
    };

    let shell_qml = PathBuf::from(&omarchy_path).join("shell/shell.qml");
    if !shell_qml.is_file() {
        return fail(&format!(
            "omarchy-shell config not found: {}",
            shell_qml.display()
        ));
    }

    let runtime_dir = resolve_runtime_dir();
    let wayland_display = match recover_wayland_display(
        env::var_os("WAYLAND_DISPLAY").as_deref(),
        &runtime_dir,
    ) {
        Some(d) => d,
        None => return fail("omarchy-shell is not running"),
    };

    normalize_args(&mut args);

    let timeout = resolve_timeout(env::var("OMARCHY_SHELL_IPC_TIMEOUT").ok().as_deref());
    let conf_path = env::var_os("OMARCHY_CONF_FILE")
        .filter(|v| !v.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("/etc/omarchy.conf"));

    match dispatch(
        &omarchy_path,
        &runtime_dir,
        &wayland_display,
        &args,
        timeout,
        &conf_path,
        true,
    ) {
        Ok(Some(output)) => {
            if !quiet && !output.is_empty() {
                let mut stdout = io::stdout().lock();
                let _ = stdout.write_all(&output);
                let _ = stdout.write_all(b"\n");
            }
            0
        }
        Ok(None) => 0,
        Err(msg) => fail(&msg),
    }
}

fn resolve_runtime_dir() -> PathBuf {
    if let Some(dir) = env::var_os("XDG_RUNTIME_DIR") {
        if !dir.is_empty() {
            return PathBuf::from(dir);
        }
    }
    let uid = current_uid();
    PathBuf::from(format!("/run/user/{uid}"))
}

fn current_uid() -> u32 {
    fs::metadata("/proc/self")
        .map(|m| m.uid())
        .unwrap_or(0)
}

fn recover_wayland_display(current: Option<&OsStr>, runtime_dir: &Path) -> Option<OsString> {
    let existing = current.filter(|d| !d.is_empty());
    if let Some(disp) = existing {
        let candidate = if disp.as_bytes().starts_with(b"/") {
            PathBuf::from(disp)
        } else {
            runtime_dir.join(disp)
        };
        if candidate.exists() {
            return Some(disp.to_os_string());
        }
    }

    let mut best: Option<(SystemTime, OsString)> = None;
    if let Ok(entries) = fs::read_dir(runtime_dir) {
        for entry in entries.flatten() {
            let name = entry.file_name();
            let bytes = name.as_bytes();
            if !bytes.starts_with(b"wayland-") || bytes.len() <= b"wayland-".len() {
                continue;
            }
            if !bytes[b"wayland-".len()].is_ascii_digit() {
                continue;
            }
            if bytes.ends_with(b".lock") {
                continue;
            }

            let mtime = entry
                .metadata()
                .and_then(|m| m.modified())
                .unwrap_or(UNIX_EPOCH);

            let replace = match &best {
                None => true,
                Some((best_mtime, best_name)) => {
                    mtime > *best_mtime || (mtime == *best_mtime && name < *best_name)
                }
            };
            if replace {
                best = Some((mtime, name));
            }
        }
    }

    best.map(|(_, name)| name)
        .or_else(|| existing.map(OsStr::to_os_string))
}

fn normalize_args(args: &mut Vec<OsString>) {
    if args.len() == 3
        && args[0].as_bytes() == b"shell"
        && (args[1].as_bytes() == b"summon" || args[1].as_bytes() == b"toggle")
    {
        args.push(OsString::from("{}"));
    }
}

fn has_separator(args: &[OsString]) -> bool {
    args.iter()
        .any(|a| a.as_bytes().iter().any(|&b| b == 0x1e || b == 0x1f))
}

fn socket_path(omarchy_path: &OsStr, wayland_display: &OsStr, runtime_dir: &Path) -> PathBuf {
    let mut input = Vec::with_capacity(
        omarchy_path.as_bytes().len() + 7 + wayland_display.as_bytes().len(),
    );
    input.extend_from_slice(omarchy_path.as_bytes());
    input.extend_from_slice(b"/shell\n");
    input.extend_from_slice(wayland_display.as_bytes());
    let hash16 = md5_hex16(&input);
    runtime_dir.join(format!("omarchy-shell-{hash16}.sock"))
}

const AF_UNIX: c_int = 1;
const SOCK_STREAM: c_int = 1;
const SOCK_NONBLOCK: c_int = 0x800;
const SOCK_CLOEXEC: c_int = 0x80000;
const SOL_SOCKET: c_int = 1;
const SO_ERROR: c_int = 4;
const POLLOUT: i16 = 0x0004;
const EINTR: i32 = 4;
const EAGAIN: i32 = 11;
const EINPROGRESS: i32 = 115;

#[repr(C)]
struct SockAddrUn {
    sun_family: u16,
    sun_path: [u8; 108],
}

#[repr(C)]
struct PollFd {
    fd: c_int,
    events: i16,
    revents: i16,
}

unsafe extern "C" {
    fn socket(domain: c_int, ty: c_int, protocol: c_int) -> c_int;
    fn connect(sockfd: c_int, addr: *const SockAddrUn, addrlen: u32) -> c_int;
    fn poll(fds: *mut PollFd, nfds: c_ulong, timeout: c_int) -> c_int;
    fn getsockopt(
        sockfd: c_int,
        level: c_int,
        optname: c_int,
        optval: *mut c_void,
        optlen: *mut u32,
    ) -> c_int;
}

enum ConnectOutcome {
    Connected(UnixStream),
    Failed,
    TimedOut,
}

fn build_sockaddr_un(path: &Path) -> Option<(SockAddrUn, u32)> {
    let bytes = path.as_os_str().as_bytes();
    if bytes.is_empty() || bytes.len() >= 108 || bytes.contains(&0) {
        return None;
    }
    let mut addr = SockAddrUn {
        sun_family: AF_UNIX as u16,
        sun_path: [0u8; 108],
    };
    addr.sun_path[..bytes.len()].copy_from_slice(bytes);
    let len = (mem::offset_of!(SockAddrUn, sun_path) + bytes.len() + 1) as u32;
    Some((addr, len))
}

fn connect_unix_with_timeout(path: &Path, deadline: Instant) -> ConnectOutcome {
    let Some((addr, addrlen)) = build_sockaddr_un(path) else {
        return ConnectOutcome::Failed;
    };

    let raw_fd = unsafe { socket(AF_UNIX, SOCK_STREAM | SOCK_NONBLOCK | SOCK_CLOEXEC, 0) };
    if raw_fd < 0 {
        return ConnectOutcome::Failed;
    }
    let owned_fd = unsafe { OwnedFd::from_raw_fd(raw_fd) };

    loop {
        let Some(remaining) = deadline.checked_duration_since(Instant::now()) else {
            return ConnectOutcome::TimedOut;
        };
        if remaining.is_zero() {
            return ConnectOutcome::TimedOut;
        }

        let rc = unsafe { connect(owned_fd.as_raw_fd(), &addr, addrlen) };
        if rc == 0 {
            let stream = UnixStream::from(owned_fd);
            if stream.set_nonblocking(false).is_err() {
                return ConnectOutcome::Failed;
            }
            return ConnectOutcome::Connected(stream);
        }

        match io::Error::last_os_error().raw_os_error() {
            Some(EINTR) => continue,
            // On Linux AF_UNIX, a non-blocking connect() to a listener whose accept
            // backlog is full returns EAGAIN rather than EINPROGRESS. Retry until
            // the deadline expires so a wedged shell never hangs connect().
            Some(EAGAIN) => {
                thread::sleep(remaining.min(Duration::from_millis(5)));
            }
            Some(EINPROGRESS) => loop {
                let Some(rem) = deadline.checked_duration_since(Instant::now()) else {
                    return ConnectOutcome::TimedOut;
                };
                if rem.is_zero() {
                    return ConnectOutcome::TimedOut;
                }
                let timeout_ms = rem.as_millis().clamp(1, c_int::MAX as u128) as c_int;
                let mut pfd = PollFd {
                    fd: owned_fd.as_raw_fd(),
                    events: POLLOUT,
                    revents: 0,
                };
                let prc = unsafe { poll(&mut pfd, 1, timeout_ms) };
                if prc == 0 {
                    return ConnectOutcome::TimedOut;
                }
                if prc < 0 {
                    if io::Error::last_os_error().raw_os_error() == Some(EINTR) {
                        continue;
                    }
                    return ConnectOutcome::Failed;
                }
                let mut so_err: c_int = 0;
                let mut optlen = mem::size_of::<c_int>() as u32;
                let grc = unsafe {
                    getsockopt(
                        owned_fd.as_raw_fd(),
                        SOL_SOCKET,
                        SO_ERROR,
                        (&mut so_err as *mut c_int).cast(),
                        &mut optlen,
                    )
                };
                if grc != 0 || so_err != 0 {
                    return ConnectOutcome::Failed;
                }
                let stream = UnixStream::from(owned_fd);
                if stream.set_nonblocking(false).is_err() {
                    return ConnectOutcome::Failed;
                }
                return ConnectOutcome::Connected(stream);
            },
            _ => return ConnectOutcome::Failed,
        }
    }
}

#[derive(Debug, PartialEq, Eq)]
enum SocketOutcome {
    Ok(Vec<u8>),
    Skip,
    ConnectFailed,
    Unresponsive,
}

fn socket_ipc_call(socket: &Path, args: &[OsString], timeout: Duration) -> SocketOutcome {
    let deadline = Instant::now() + timeout;
    let mut stream = match connect_unix_with_timeout(socket, deadline) {
        ConnectOutcome::Connected(s) => s,
        ConnectOutcome::Failed => return SocketOutcome::ConnectFailed,
        ConnectOutcome::TimedOut => return SocketOutcome::Unresponsive,
    };

    let mut request = Vec::new();
    for (i, arg) in args.iter().enumerate() {
        if i > 0 {
            request.push(0x1f);
        }
        request.extend_from_slice(arg.as_bytes());
    }
    request.push(0x1e);

    let remaining = match deadline.checked_duration_since(Instant::now()) {
        Some(d) if !d.is_zero() => d,
        _ => return SocketOutcome::Unresponsive,
    };
    let _ = stream.set_write_timeout(Some(remaining));
    if stream.write_all(&request).is_err() {
        return SocketOutcome::Unresponsive;
    }
    let _ = stream.shutdown(Shutdown::Write);

    let mut reply = Vec::new();
    let mut buf = [0u8; 4096];
    let mut found_end = false;

    loop {
        let remaining = match deadline.checked_duration_since(Instant::now()) {
            Some(d) if !d.is_zero() => d,
            _ => return SocketOutcome::Unresponsive,
        };
        let _ = stream.set_read_timeout(Some(remaining));

        match stream.read(&mut buf) {
            Ok(0) => break,
            Ok(n) => {
                let start = reply.len();
                reply.extend_from_slice(&buf[..n]);
                if reply[start..].contains(&0x1e) {
                    found_end = true;
                    break;
                }
            }
            Err(e) if e.kind() == ErrorKind::Interrupted => continue,
            Err(_) => return SocketOutcome::Unresponsive,
        }
    }

    if !found_end {
        return SocketOutcome::Unresponsive;
    }

    let end = match reply.iter().position(|&b| b == 0x1e) {
        Some(pos) => pos,
        None => return SocketOutcome::Unresponsive,
    };
    let frame = &reply[..end];

    if frame == b"SKIP" {
        SocketOutcome::Skip
    } else if let Some(rest) = frame.strip_prefix(b"OK\x1f") {
        let mut out = rest;
        while let Some(trimmed) = out.strip_suffix(b"\n") {
            out = trimmed;
        }
        SocketOutcome::Ok(out.to_vec())
    } else {
        SocketOutcome::Unresponsive
    }
}

enum CmdOutcome {
    Completed { status: ExitStatus, stdout: Vec<u8> },
    TimedOut,
    SpawnFailed,
}

fn run_command_with_timeout(cmd: &mut Command, timeout: Duration) -> CmdOutcome {
    cmd.stdout(Stdio::piped()).stderr(Stdio::null());
    let mut child = match cmd.spawn() {
        Ok(c) => c,
        Err(_) => return CmdOutcome::SpawnFailed,
    };

    let mut stdout_pipe = match child.stdout.take() {
        Some(p) => p,
        None => {
            let _ = child.kill();
            let _ = child.wait();
            return CmdOutcome::SpawnFailed;
        }
    };

    let (tx, rx) = mpsc::channel();
    thread::spawn(move || {
        let mut out = Vec::new();
        let _ = stdout_pipe.read_to_end(&mut out);
        let _ = tx.send(out);
    });

    let deadline = Instant::now() + timeout;
    let stdout = match rx.recv_timeout(timeout) {
        Ok(out) => out,
        Err(_) => {
            let _ = child.kill();
            let _ = child.wait();
            return CmdOutcome::TimedOut;
        }
    };

    loop {
        match child.try_wait() {
            Ok(Some(status)) => return CmdOutcome::Completed { status, stdout },
            Ok(None) => {
                if Instant::now() >= deadline {
                    let _ = child.kill();
                    let _ = child.wait();
                    return CmdOutcome::TimedOut;
                }
                thread::sleep(Duration::from_millis(2));
            }
            Err(_) => {
                let _ = child.kill();
                let _ = child.wait();
                return CmdOutcome::SpawnFailed;
            }
        }
    }
}

fn dispatch(
    omarchy_path: &OsStr,
    runtime_dir: &Path,
    wayland_display: &OsStr,
    args: &[OsString],
    timeout: Duration,
    conf_path: &Path,
    allow_redirect: bool,
) -> Result<Option<Vec<u8>>, String> {
    let sock = socket_path(omarchy_path, wayland_display, runtime_dir);
    let is_socket = fs::metadata(&sock)
        .map(|m| m.file_type().is_socket())
        .unwrap_or(false);

    if is_socket && !has_separator(args) {
        match socket_ipc_call(&sock, args, timeout) {
            SocketOutcome::Ok(out) => {
                return Ok(if out.is_empty() { None } else { Some(out) });
            }
            SocketOutcome::Skip | SocketOutcome::ConnectFailed => {}
            SocketOutcome::Unresponsive => {
                return Err("omarchy-shell is not responding".to_string());
            }
        }
    }

    let mut shell_dir = OsString::from(omarchy_path);
    shell_dir.push("/shell");

    let mut cmd = Command::new("qs");
    cmd.arg("ipc")
        .arg("-n")
        .arg("-p")
        .arg(&shell_dir)
        .arg("call")
        .arg("--")
        .args(args)
        .env("QT_QPA_PLATFORMTHEME", "")
        .env("QT_NO_XDG_DESKTOP_PORTAL", "1")
        .env("WAYLAND_DISPLAY", wayland_display);

    let (status, mut stdout) = match run_command_with_timeout(&mut cmd, timeout) {
        CmdOutcome::Completed { status, stdout } => (status, stdout),
        CmdOutcome::TimedOut => return Err("omarchy-shell is not responding".to_string()),
        CmdOutcome::SpawnFailed => return Err("omarchy-shell is not running".to_string()),
    };

    while stdout.last() == Some(&b'\n') {
        stdout.pop();
    }

    if !status.success() {
        if allow_redirect
            && status.code() == Some(255)
            && stdout.starts_with(b"No running instances for")
            && is_redirect_allowlisted(args[0].as_bytes(), args[1].as_bytes())
        {
            let configured = read_configured_omarchy_path(conf_path);
            if same_file(Path::new(omarchy_path), Path::new(&configured)) {
                if let Some(session) = query_session_omarchy_path() {
                    let session_path = Path::new(&session);
                    if !same_file(session_path, Path::new(omarchy_path))
                        && session_path.join("shell/shell.qml").is_file()
                    {
                        return dispatch(
                            OsStr::new(&session),
                            runtime_dir,
                            wayland_display,
                            args,
                            timeout,
                            conf_path,
                            false,
                        );
                    }
                }
            }
        }
        return Err("omarchy-shell is not running".to_string());
    }

    if stdout == b"Target not found."
        || stdout == b"Function not found."
        || stdout.starts_with(b"Too few arguments provided")
        || stdout.starts_with(b"Too many arguments provided")
    {
        return Err(String::from_utf8_lossy(&stdout).into_owned());
    }
    if stdout.starts_with(b"Not ready to accept queries yet") {
        return Err("omarchy-shell is not ready".to_string());
    }

    Ok(if stdout.is_empty() { None } else { Some(stdout) })
}

fn is_redirect_allowlisted(target: &[u8], method: &[u8]) -> bool {
    matches!(
        (target, method),
        (b"notifications", b"ping")
            | (b"notifications", b"dismiss")
            | (b"notifications", b"dismissId")
            | (b"lock", b"lock")
            | (b"lock", b"status")
            | (b"lock", b"wake")
            | (b"omarchy.system-update", b"clear")
            | (b"background", b"set")
            | (b"shell", b"ping")
    )
}

fn same_file(a: &Path, b: &Path) -> bool {
    match (fs::metadata(a), fs::metadata(b)) {
        (Ok(ma), Ok(mb)) => ma.dev() == mb.dev() && ma.ino() == mb.ino(),
        _ => false,
    }
}

fn read_configured_omarchy_path(conf_path: &Path) -> String {
    fs::read_to_string(conf_path)
        .ok()
        .and_then(|content| parse_omarchy_conf(&content))
        .filter(|s| !s.is_empty())
        .unwrap_or_else(|| "/usr/share/omarchy".to_string())
}

fn parse_omarchy_conf(content: &str) -> Option<String> {
    let mut value: Option<String> = None;
    for raw_line in content.lines() {
        let line = raw_line.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        let rest = line.strip_prefix("export").map(|s| s.trim_start()).unwrap_or(line);
        let rhs = match rest.strip_prefix("OMARCHY_PATH=") {
            Some(r) => r,
            None => continue,
        };
        value = Some(unquote_shell_value(rhs));
    }
    value
}

fn unquote_shell_value(raw: &str) -> String {
    let s = raw.trim();
    if let Some(inner) = s.strip_prefix('"').and_then(|x| x.strip_suffix('"')) {
        let mut out = String::with_capacity(inner.len());
        let mut chars = inner.chars();
        while let Some(c) = chars.next() {
            if c == '\\' {
                match chars.next() {
                    Some(next @ ('\\' | '"' | '$' | '`')) => out.push(next),
                    Some(next) => {
                        out.push('\\');
                        out.push(next);
                    }
                    None => out.push('\\'),
                }
            } else {
                out.push(c);
            }
        }
        out
    } else if let Some(inner) = s.strip_prefix('\'').and_then(|x| x.strip_suffix('\'')) {
        inner.to_string()
    } else {
        s.split_whitespace().next().unwrap_or("").to_string()
    }
}

fn query_session_omarchy_path() -> Option<String> {
    let mut cmd = Command::new("busctl");
    cmd.args([
        "--user",
        "--timeout=250ms",
        "-j",
        "get-property",
        "org.freedesktop.systemd1",
        "/org/freedesktop/systemd1",
        "org.freedesktop.systemd1.Manager",
        "Environment",
    ]);

    match run_command_with_timeout(&mut cmd, BUSCTL_TIMEOUT) {
        CmdOutcome::Completed { status, stdout } if status.success() => {
            let text = String::from_utf8_lossy(&stdout);
            parse_busctl_env_omarchy_path(&text)
        }
        _ => None,
    }
}

fn parse_busctl_env_omarchy_path(json: &str) -> Option<String> {
    let bytes = json.as_bytes();
    let mut i = 0;

    fn skip_ws(bytes: &[u8], i: &mut usize) {
        while *i < bytes.len() && bytes[*i].is_ascii_whitespace() {
            *i += 1;
        }
    }

    fn parse_string(bytes: &[u8], i: &mut usize) -> Option<String> {
        skip_ws(bytes, i);
        if *i >= bytes.len() || bytes[*i] != b'"' {
            return None;
        }
        *i += 1;
        let mut out = String::new();
        while *i < bytes.len() {
            let b = bytes[*i];
            if b == b'"' {
                *i += 1;
                return Some(out);
            }
            if b == b'\\' {
                *i += 1;
                if *i >= bytes.len() {
                    return None;
                }
                match bytes[*i] {
                    b'"' => {
                        out.push('"');
                        *i += 1;
                    }
                    b'\\' => {
                        out.push('\\');
                        *i += 1;
                    }
                    b'/' => {
                        out.push('/');
                        *i += 1;
                    }
                    b'b' => {
                        out.push('\u{0008}');
                        *i += 1;
                    }
                    b'f' => {
                        out.push('\u{000c}');
                        *i += 1;
                    }
                    b'n' => {
                        out.push('\n');
                        *i += 1;
                    }
                    b'r' => {
                        out.push('\r');
                        *i += 1;
                    }
                    b't' => {
                        out.push('\t');
                        *i += 1;
                    }
                    b'u' => {
                        *i += 1;
                        if *i + 4 > bytes.len() {
                            return None;
                        }
                        let hex = std::str::from_utf8(&bytes[*i..*i + 4]).ok()?;
                        let code = u32::from_str_radix(hex, 16).ok()?;
                        *i += 4;
                        if let Some(ch) = char::from_u32(code) {
                            out.push(ch);
                        }
                    }
                    _ => return None,
                }
            } else {
                let rest = std::str::from_utf8(&bytes[*i..]).ok()?;
                let ch = rest.chars().next()?;
                out.push(ch);
                *i += ch.len_utf8();
            }
        }
        None
    }

    fn skip_value(bytes: &[u8], i: &mut usize) -> Option<()> {
        skip_ws(bytes, i);
        if *i >= bytes.len() {
            return None;
        }
        match bytes[*i] {
            b'"' => {
                parse_string(bytes, i)?;
                Some(())
            }
            b'{' => {
                *i += 1;
                loop {
                    skip_ws(bytes, i);
                    if *i >= bytes.len() {
                        return None;
                    }
                    if bytes[*i] == b'}' {
                        *i += 1;
                        return Some(());
                    }
                    parse_string(bytes, i)?;
                    skip_ws(bytes, i);
                    if *i >= bytes.len() || bytes[*i] != b':' {
                        return None;
                    }
                    *i += 1;
                    skip_value(bytes, i)?;
                    skip_ws(bytes, i);
                    if *i < bytes.len() && bytes[*i] == b',' {
                        *i += 1;
                    }
                }
            }
            b'[' => {
                *i += 1;
                loop {
                    skip_ws(bytes, i);
                    if *i >= bytes.len() {
                        return None;
                    }
                    if bytes[*i] == b']' {
                        *i += 1;
                        return Some(());
                    }
                    skip_value(bytes, i)?;
                    skip_ws(bytes, i);
                    if *i < bytes.len() && bytes[*i] == b',' {
                        *i += 1;
                    }
                }
            }
            _ => {
                while *i < bytes.len()
                    && !matches!(bytes[*i], b',' | b']' | b'}')
                    && !bytes[*i].is_ascii_whitespace()
                {
                    *i += 1;
                }
                Some(())
            }
        }
    }

    skip_ws(bytes, &mut i);
    if i >= bytes.len() || bytes[i] != b'{' {
        return None;
    }
    i += 1;

    let mut found: Option<String> = None;

    loop {
        skip_ws(bytes, &mut i);
        if i >= bytes.len() || bytes[i] == b'}' {
            break;
        }
        let key = parse_string(bytes, &mut i)?;
        skip_ws(bytes, &mut i);
        if i >= bytes.len() || bytes[i] != b':' {
            return None;
        }
        i += 1;
        skip_ws(bytes, &mut i);

        if key == "data" && i < bytes.len() && bytes[i] == b'[' {
            i += 1;
            loop {
                skip_ws(bytes, &mut i);
                if i >= bytes.len() {
                    return None;
                }
                if bytes[i] == b']' {
                    i += 1;
                    break;
                }
                let entry = parse_string(bytes, &mut i)?;
                if let Some(val) = entry.strip_prefix("OMARCHY_PATH=") {
                    if !val.is_empty() {
                        found = Some(val.to_string());
                    }
                }
                skip_ws(bytes, &mut i);
                if i < bytes.len() && bytes[i] == b',' {
                    i += 1;
                }
            }
        } else {
            skip_value(bytes, &mut i)?;
        }

        skip_ws(bytes, &mut i);
        if i < bytes.len() && bytes[i] == b',' {
            i += 1;
        }
    }

    found
}

fn resolve_timeout(raw: Option<&str>) -> Duration {
    raw.and_then(parse_timeout).unwrap_or(DEFAULT_IPC_TIMEOUT)
}

fn parse_timeout(raw: &str) -> Option<Duration> {
    let s = raw.trim();
    if s.is_empty() {
        return None;
    }

    let (num_str, multiplier) = if let Some(n) = s.strip_suffix("ms") {
        (n, 0.001_f64)
    } else if let Some(n) = s.strip_suffix('s') {
        (n, 1.0_f64)
    } else if let Some(n) = s.strip_suffix('m') {
        (n, 60.0_f64)
    } else if let Some(n) = s.strip_suffix('h') {
        (n, 3600.0_f64)
    } else if let Some(n) = s.strip_suffix('d') {
        (n, 86400.0_f64)
    } else {
        (s, 1.0_f64)
    };

    let num: f64 = num_str.trim().parse().ok()?;
    if !num.is_finite() || num <= 0.0 {
        return None;
    }
    let secs = num * multiplier;
    if !secs.is_finite() || secs <= 0.0 {
        return None;
    }
    Duration::try_from_secs_f64(secs).ok()
}

// Pure-Rust RFC 1321 MD5 implementation.
fn md5(data: &[u8]) -> [u8; 16] {
    const S: [u32; 64] = [
        7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22,
        5,  9, 14, 20, 5,  9, 14, 20, 5,  9, 14, 20, 5,  9, 14, 20,
        4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23,
        6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21,
    ];
    const K: [u32; 64] = [
        0xd76aa478, 0xe8c7b756, 0x242070db, 0xc1bdceee,
        0xf57c0faf, 0x4787c62a, 0xa8304613, 0xfd469501,
        0x698098d8, 0x8b44f7af, 0xffff5bb1, 0x895cd7be,
        0x6b901122, 0xfd987193, 0xa679438e, 0x49b40821,
        0xf61e2562, 0xc040b340, 0x265e5a51, 0xe9b6c7aa,
        0xd62f105d, 0x02441453, 0xd8a1e681, 0xe7d3fbc8,
        0x21e1cde6, 0xc33707d6, 0xf4d50d87, 0x455a14ed,
        0xa9e3e905, 0xfcefa3f8, 0x676f02d9, 0x8d2a4c8a,
        0xfffa3942, 0x8771f681, 0x6d9d6122, 0xfde5380c,
        0xa4beea44, 0x4bdecfa9, 0xf6bb4b60, 0xbebfbc70,
        0x289b7ec6, 0xeaa127fa, 0xd4ef3085, 0x04881d05,
        0xd9d4d039, 0xe6db99e5, 0x1fa27cf8, 0xc4ac5665,
        0xf4292244, 0x432aff97, 0xab9423a7, 0xfc93a039,
        0x655b59c3, 0x8f0ccc92, 0xffeff47d, 0x85845dd1,
        0x6fa87e4f, 0xfe2ce6e0, 0xa3014314, 0x4e0811a1,
        0xf7537e82, 0xbd3af235, 0x2ad7d2bb, 0xeb86d391,
    ];

    let mut msg = Vec::with_capacity(data.len() + 72);
    msg.extend_from_slice(data);
    msg.push(0x80);
    while msg.len() % 64 != 56 {
        msg.push(0);
    }
    let bit_len = (data.len() as u64).wrapping_mul(8);
    msg.extend_from_slice(&bit_len.to_le_bytes());

    let mut a0: u32 = 0x67452301;
    let mut b0: u32 = 0xefcdab89;
    let mut c0: u32 = 0x98badcfe;
    let mut d0: u32 = 0x10325476;

    for chunk in msg.chunks_exact(64) {
        let mut m = [0u32; 16];
        for (i, word) in m.iter_mut().enumerate() {
            let off = i * 4;
            *word = u32::from_le_bytes([
                chunk[off],
                chunk[off + 1],
                chunk[off + 2],
                chunk[off + 3],
            ]);
        }

        let (mut a, mut b, mut c, mut d) = (a0, b0, c0, d0);
        for i in 0..64 {
            let (f, g) = match i {
                0..=15 => ((b & c) | (!b & d), i),
                16..=31 => ((d & b) | (!d & c), (5 * i + 1) % 16),
                32..=47 => (b ^ c ^ d, (3 * i + 5) % 16),
                _ => (c ^ (b | !d), (7 * i) % 16),
            };
            let temp = d;
            d = c;
            c = b;
            let sum = a.wrapping_add(f).wrapping_add(K[i]).wrapping_add(m[g]);
            b = b.wrapping_add(sum.rotate_left(S[i]));
            a = temp;
        }

        a0 = a0.wrapping_add(a);
        b0 = b0.wrapping_add(b);
        c0 = c0.wrapping_add(c);
        d0 = d0.wrapping_add(d);
    }

    let mut digest = [0u8; 16];
    digest[0..4].copy_from_slice(&a0.to_le_bytes());
    digest[4..8].copy_from_slice(&b0.to_le_bytes());
    digest[8..12].copy_from_slice(&c0.to_le_bytes());
    digest[12..16].copy_from_slice(&d0.to_le_bytes());
    digest
}

fn md5_hex(data: &[u8]) -> String {
    const HEX: &[u8; 16] = b"0123456789abcdef";
    let digest = md5(data);
    let mut out = String::with_capacity(32);
    for byte in digest {
        out.push(HEX[(byte >> 4) as usize] as char);
        out.push(HEX[(byte & 0x0f) as usize] as char);
    }
    out
}

fn md5_hex16(data: &[u8]) -> String {
    let mut s = md5_hex(data);
    s.truncate(16);
    s
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::net::UnixListener;
    use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
    use std::sync::Arc;

    static COUNTER: AtomicUsize = AtomicUsize::new(0);

    fn temp_dir(label: &str) -> PathBuf {
        let id = COUNTER.fetch_add(1, Ordering::Relaxed);
        let dir = env::temp_dir().join(format!(
            "omarchy-shell-core-test-{}-{}-{}",
            process::id(),
            label,
            id
        ));
        let _ = fs::remove_dir_all(&dir);
        fs::create_dir_all(&dir).unwrap();
        dir
    }

    #[test]
    fn md5_rfc1321_vectors() {
        let cases = [
            ("", "d41d8cd98f00b204e9800998ecf8427e"),
            ("a", "0cc175b9c0f1b6a831c399e269772661"),
            ("abc", "900150983cd24fb0d6963f7d28e17f72"),
            ("message digest", "f96b697d7cb7938d525a2f31aaf161d0"),
            (
                "abcdefghijklmnopqrstuvwxyz",
                "c3fcd3d76192e4007dfb496cca67e13b",
            ),
            (
                "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789",
                "d174ab98d277d9f5a5611c2c9f419d9f",
            ),
            (
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890",
                "57edf4a22be3c955ac49da2e2107b67a",
            ),
        ];
        for (input, expected) in cases {
            assert_eq!(md5_hex(input.as_bytes()), expected, "input={input:?}");
            assert_eq!(md5_hex16(input.as_bytes()), &expected[..16]);
        }
    }

    #[test]
    fn timeout_parsing() {
        assert_eq!(parse_timeout("2s"), Some(Duration::from_secs(2)));
        assert_eq!(parse_timeout("500ms"), Some(Duration::from_millis(500)));
        assert_eq!(parse_timeout("1.5s"), Some(Duration::from_millis(1500)));
        assert_eq!(parse_timeout("2"), Some(Duration::from_secs(2)));
        assert_eq!(parse_timeout("0.1s"), Some(Duration::from_millis(100)));
        assert_eq!(parse_timeout("1m"), Some(Duration::from_secs(60)));
        assert_eq!(parse_timeout("1h"), Some(Duration::from_secs(3600)));
        assert_eq!(parse_timeout("1d"), Some(Duration::from_secs(86400)));
        assert_eq!(parse_timeout(""), None);
        assert_eq!(parse_timeout("0s"), None);
        assert_eq!(parse_timeout("-1s"), None);
        assert_eq!(parse_timeout("bogus"), None);
        assert_eq!(resolve_timeout(None), DEFAULT_IPC_TIMEOUT);
        assert_eq!(resolve_timeout(Some("")), DEFAULT_IPC_TIMEOUT);
        assert_eq!(resolve_timeout(Some("bad")), DEFAULT_IPC_TIMEOUT);
        assert_eq!(resolve_timeout(Some("250ms")), Duration::from_millis(250));
    }

    #[test]
    fn normalize_summon_and_toggle() {
        let mut a = vec![
            OsString::from("shell"),
            OsString::from("summon"),
            OsString::from("omarchy.menu"),
        ];
        normalize_args(&mut a);
        assert_eq!(a.len(), 4);
        assert_eq!(a[3], "{}");

        let mut b = vec![
            OsString::from("shell"),
            OsString::from("toggle"),
            OsString::from("omarchy.menu"),
        ];
        normalize_args(&mut b);
        assert_eq!(b.len(), 4);
        assert_eq!(b[3], "{}");

        let mut c = vec![
            OsString::from("shell"),
            OsString::from("toggle"),
            OsString::from("omarchy.menu"),
            OsString::from("{\"x\":1}"),
        ];
        normalize_args(&mut c);
        assert_eq!(c.len(), 4);
        assert_eq!(c[3], "{\"x\":1}");

        let mut d = vec![
            OsString::from("shell"),
            OsString::from("ping"),
            OsString::from("extra"),
        ];
        normalize_args(&mut d);
        assert_eq!(d.len(), 3);
    }

    #[test]
    fn separator_detection() {
        assert!(!has_separator(&[
            OsString::from("shell"),
            OsString::from("ping"),
        ]));
        assert!(has_separator(&[
            OsString::from("shell"),
            OsString::from("a\x1fb"),
        ]));
        assert!(has_separator(&[
            OsString::from("shell"),
            OsString::from("a\x1eb"),
        ]));
    }

    #[test]
    fn socket_framing_ok_skip_partial_timeout_stale() {
        let dir = temp_dir("sock");

        // 1. OK reply with trailing newlines trimmed
        let ok_sock = dir.join("ok.sock");
        let listener = UnixListener::bind(&ok_sock).unwrap();
        let server = thread::spawn(move || {
            let (mut conn, _) = listener.accept().unwrap();
            let mut req = Vec::new();
            conn.read_to_end(&mut req).unwrap();
            assert_eq!(req, b"media\x1fnext\x1fextra\x1e");
            conn.write_all(b"OK\x1fhello world\n\n\x1e").unwrap();
        });
        let res = socket_ipc_call(
            &ok_sock,
            &[
                OsString::from("media"),
                OsString::from("next"),
                OsString::from("extra"),
            ],
            Duration::from_secs(2),
        );
        server.join().unwrap();
        assert_eq!(res, SocketOutcome::Ok(b"hello world".to_vec()));

        // 2. SKIP reply
        let skip_sock = dir.join("skip.sock");
        let listener = UnixListener::bind(&skip_sock).unwrap();
        let server = thread::spawn(move || {
            let (mut conn, _) = listener.accept().unwrap();
            let mut req = Vec::new();
            conn.read_to_end(&mut req).unwrap();
            conn.write_all(b"SKIP\x1e").unwrap();
        });
        let res = socket_ipc_call(
            &skip_sock,
            &[OsString::from("nosuch"), OsString::from("ping")],
            Duration::from_secs(2),
        );
        server.join().unwrap();
        assert_eq!(res, SocketOutcome::Skip);

        // 3. Partial / cut-off reply (no \x1e)
        let partial_sock = dir.join("partial.sock");
        let listener = UnixListener::bind(&partial_sock).unwrap();
        let server = thread::spawn(move || {
            let (mut conn, _) = listener.accept().unwrap();
            let mut req = Vec::new();
            conn.read_to_end(&mut req).unwrap();
            conn.write_all(b"OK\x1fpartial").unwrap();
        });
        let res = socket_ipc_call(
            &partial_sock,
            &[OsString::from("shell"), OsString::from("ping")],
            Duration::from_secs(2),
        );
        server.join().unwrap();
        assert_eq!(res, SocketOutcome::Unresponsive);

        // 4. Timeout
        let hang_sock = dir.join("hang.sock");
        let listener = UnixListener::bind(&hang_sock).unwrap();
        let server = thread::spawn(move || {
            let (_conn, _) = listener.accept().unwrap();
            thread::sleep(Duration::from_millis(400));
        });
        let start = Instant::now();
        let res = socket_ipc_call(
            &hang_sock,
            &[OsString::from("shell"), OsString::from("ping")],
            Duration::from_millis(80),
        );
        assert_eq!(res, SocketOutcome::Unresponsive);
        assert!(start.elapsed() < Duration::from_millis(350));
        server.join().unwrap();

        // 5. Stale socket (bound then dropped without removing file)
        let stale_sock = dir.join("stale.sock");
        {
            let _listener = UnixListener::bind(&stale_sock).unwrap();
        }
        assert!(fs::metadata(&stale_sock).unwrap().file_type().is_socket());
        let res = socket_ipc_call(
            &stale_sock,
            &[OsString::from("shell"), OsString::from("ping")],
            Duration::from_secs(2),
        );
        assert_eq!(res, SocketOutcome::ConnectFailed);

        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn quiet_mode_and_cli_validation() {
        // Missing args without -q fails with exit 1; with -q exits 0.
        assert_eq!(run_cli(&[OsString::from("onlyone")]), 1);
        assert_eq!(
            run_cli(&[OsString::from("-q"), OsString::from("onlyone")]),
            0
        );
        // Help exits 0.
        assert_eq!(run_cli(&[OsString::from("--help")]), 0);
        assert_eq!(run_cli(&[OsString::from("-h")]), 0);
        assert_eq!(run_cli(&[]), 0);
        assert_eq!(run_cli(&[OsString::from("-q")]), 0);
    }

    #[test]
    fn parse_conf_and_busctl_json() {
        let conf = "# comment\nexport OMARCHY_PATH=\"/tmp/Omarchy Dev\"\n";
        assert_eq!(
            parse_omarchy_conf(conf),
            Some("/tmp/Omarchy Dev".to_string())
        );

        let json = r#"{"type":"as","data":["HOME=/tmp","OMARCHY_PATH=/first","OMARCHY_PATH=/tmp/Omarchy Dev"]}"#;
        assert_eq!(
            parse_busctl_env_omarchy_path(json),
            Some("/tmp/Omarchy Dev".to_string())
        );
    }

    #[test]
    fn wayland_display_recovery() {
        let dir = temp_dir("wayland");
        assert_eq!(recover_wayland_display(None, &dir), None);
        // Non-empty display is preserved when no replacement wayland-[0-9]* socket exists.
        assert_eq!(
            recover_wayland_display(Some(OsStr::new("test-display")), &dir),
            Some(OsString::from("test-display"))
        );

        fs::write(dir.join("wayland-1"), b"").unwrap();
        fs::write(dir.join("wayland-1.lock"), b"").unwrap();
        assert_eq!(
            recover_wayland_display(None, &dir),
            Some(OsString::from("wayland-1"))
        );

        // Missing configured display falls back to live socket.
        assert_eq!(
            recover_wayland_display(Some(OsStr::new("wayland-2")), &dir),
            Some(OsString::from("wayland-1"))
        );

        // Existing absolute display is preserved.
        let abs = dir.join("custom-wayland");
        fs::write(&abs, b"").unwrap();
        assert_eq!(
            recover_wayland_display(Some(abs.as_os_str()), &dir),
            Some(abs.into_os_string())
        );

        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn allowlist_exact_nine_pairs() {
        let allowed = [
            ("notifications", "ping"),
            ("notifications", "dismiss"),
            ("notifications", "dismissId"),
            ("lock", "lock"),
            ("lock", "status"),
            ("lock", "wake"),
            ("omarchy.system-update", "clear"),
            ("background", "set"),
            ("shell", "ping"),
        ];
        for (target, method) in allowed {
            assert!(
                is_redirect_allowlisted(target.as_bytes(), method.as_bytes()),
                "{target} {method} should be allowlisted"
            );
        }

        let denied = [
            ("shell", "summon"),
            ("shell", "toggle"),
            ("notifications", "dismissAll"),
            ("lock", "unlock"),
            ("omarchy.system-update", "check"),
            ("notifications ping", "extra"),
        ];
        for (target, method) in denied {
            assert!(
                !is_redirect_allowlisted(target.as_bytes(), method.as_bytes()),
                "{target} {method} should NOT be allowlisted"
            );
        }
    }

    #[test]
    fn separator_arg_skips_socket_and_falls_back() {
        let dir = temp_dir("sep-fallback");
        let omarchy = dir.join("omarchy");
        let run = dir.join("run");
        fs::create_dir_all(omarchy.join("shell")).unwrap();
        fs::create_dir_all(&run).unwrap();
        fs::write(omarchy.join("shell/shell.qml"), b"").unwrap();

        let sock = socket_path(omarchy.as_os_str(), OsStr::new("wayland-test"), &run);
        let listener = UnixListener::bind(&sock).unwrap();
        listener.set_nonblocking(true).unwrap();

        // Since the arg contains \x1f, dispatch must not connect to the socket;
        // it falls through to qs (which isn't running for this fake path).
        let args = vec![
            OsString::from("shell"),
            OsString::from("summon"),
            OsString::from("a\x1fb"),
        ];
        let _ = dispatch(
            omarchy.as_os_str(),
            &run,
            OsStr::new("wayland-test"),
            &args,
            Duration::from_millis(100),
            &dir.join("no.conf"),
            false,
        );
        assert!(
            matches!(listener.accept(), Err(ref e) if e.kind() == ErrorKind::WouldBlock),
            "socket must never be touched when an argument contains 0x1e/0x1f"
        );

        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn nonblocking_connect_full_backlog_times_out_and_recovers() {
        unsafe extern "C" {
            fn bind(sockfd: c_int, addr: *const SockAddrUn, addrlen: u32) -> c_int;
            fn listen(sockfd: c_int, backlog: c_int) -> c_int;
        }

        let dir = temp_dir("backlog");
        let sock = dir.join("wedged.sock");
        let (addr, addrlen) = build_sockaddr_un(&sock).unwrap();

        let raw_listener = unsafe { socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0) };
        assert!(raw_listener >= 0, "create listening socket");
        let listener_fd = unsafe { OwnedFd::from_raw_fd(raw_listener) };
        assert_eq!(unsafe { bind(listener_fd.as_raw_fd(), &addr, addrlen) }, 0, "bind");
        assert_eq!(unsafe { listen(listener_fd.as_raw_fd(), 1) }, 0, "listen(1)");
        let listener = UnixListener::from(listener_fd);

        // Fill the listener's accept queue without calling accept().
        let mut fillers = Vec::new();
        for _ in 0..32 {
            match connect_unix_with_timeout(&sock, Instant::now() + Duration::from_millis(20)) {
                ConnectOutcome::Connected(s) => fillers.push(s),
                ConnectOutcome::TimedOut => break,
                ConnectOutcome::Failed => panic!("unexpected connect failure while filling backlog"),
            }
        }
        assert!(
            !fillers.is_empty(),
            "at least one connection should queue before backlog fills"
        );

        // With the backlog saturated and nobody accepting, socket_ipc_call must
        // bound connect() by the timeout and report Unresponsive rather than hanging.
        let start = Instant::now();
        let res = socket_ipc_call(
            &sock,
            &[OsString::from("lock"), OsString::from("status")],
            Duration::from_millis(80),
        );
        let elapsed = start.elapsed();
        assert_eq!(res, SocketOutcome::Unresponsive);
        assert!(
            elapsed < Duration::from_millis(350),
            "full-backlog connect hung for {elapsed:?}"
        );

        // Once the listener drains the backlog before the deadline, a waiting
        // non-blocking connect succeeds and completes the IPC exchange.
        let drain_count = fillers.len();
        let stop = Arc::new(AtomicBool::new(false));
        let stop_server = Arc::clone(&stop);
        let server = thread::spawn(move || {
            thread::sleep(Duration::from_millis(30));
            for _ in 0..drain_count {
                let _ = listener.accept().unwrap();
            }
            listener.set_nonblocking(true).unwrap();
            let accept_deadline = Instant::now() + Duration::from_secs(2);
            let mut conn = loop {
                match listener.accept() {
                    Ok((conn, _)) => break conn,
                    Err(e) if e.kind() == ErrorKind::WouldBlock => {
                        if stop_server.load(Ordering::Acquire) || Instant::now() >= accept_deadline
                        {
                            return;
                        }
                        thread::sleep(Duration::from_millis(5));
                    }
                    Err(e) => panic!("accept failed: {e}"),
                }
            };
            conn.set_nonblocking(false).unwrap();
            conn.set_read_timeout(Some(Duration::from_secs(1))).unwrap();
            conn.set_write_timeout(Some(Duration::from_secs(1))).unwrap();
            let mut req = Vec::new();
            conn.read_to_end(&mut req).unwrap();
            assert_eq!(req, b"lock\x1fstatus\x1e");
            conn.write_all(b"OK\x1funlocked\x1e").unwrap();
        });

        let recovered = socket_ipc_call(
            &sock,
            &[OsString::from("lock"), OsString::from("status")],
            Duration::from_millis(500),
        );
        stop.store(true, Ordering::Release);
        server.join().unwrap();
        drop(fillers);
        assert_eq!(recovered, SocketOutcome::Ok(b"unlocked".to_vec()));

        let _ = fs::remove_dir_all(&dir);
    }
}
