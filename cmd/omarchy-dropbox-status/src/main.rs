use std::cmp::Reverse;
use std::collections::{BinaryHeap, HashMap};
use std::env;
use std::ffi::{OsStr, OsString};
use std::fmt::Write as _;
use std::fs;
use std::io::{self, Read, Write};
use std::os::unix::ffi::OsStrExt;
use std::os::unix::fs::{MetadataExt, PermissionsExt};
use std::os::unix::io::{FromRawFd, RawFd};
use std::os::unix::net::UnixStream;
use std::path::{Path, PathBuf};
use std::time::{Duration, Instant};

const SOCKET_TIMEOUT: Duration = Duration::from_secs(4);
const MAX_SOCKET_RESPONSE_BYTES: usize = 64 * 1024;

// Minimal Linux libc FFI (linked by std) for non-blocking AF_UNIX connect + poll.
#[cfg(target_os = "linux")]
mod sys {
    use std::ffi::{c_int, c_short, c_ulong, c_void};

    pub const AF_UNIX: c_int = 1;
    pub const SOCK_STREAM: c_int = 1;
    pub const SOCK_NONBLOCK: c_int = 0o4000;
    pub const SOCK_CLOEXEC: c_int = 0o2000000;
    pub const SOL_SOCKET: c_int = 1;
    pub const SO_ERROR: c_int = 4;
    pub const POLLIN: c_short = 0x0001;
    pub const POLLOUT: c_short = 0x0004;
    pub const EINTR: c_int = 4;
    pub const EAGAIN: c_int = 11;
    pub const EINPROGRESS: c_int = 115;
    pub const ENOENT: c_int = 2;
    pub const ECONNREFUSED: c_int = 111;

    #[repr(C)]
    pub struct SockAddrUn {
        pub sun_family: u16,
        pub sun_path: [u8; 108],
    }

    #[repr(C)]
    pub struct PollFd {
        pub fd: c_int,
        pub events: c_short,
        pub revents: c_short,
    }

    extern "C" {
        pub fn socket(domain: c_int, ty: c_int, protocol: c_int) -> c_int;
        pub fn connect(fd: c_int, addr: *const c_void, len: u32) -> c_int;
        pub fn poll(fds: *mut PollFd, nfds: c_ulong, timeout: c_int) -> c_int;
        pub fn getsockopt(
            fd: c_int,
            level: c_int,
            optname: c_int,
            optval: *mut c_void,
            optlen: *mut u32,
        ) -> c_int;
        pub fn close(fd: c_int) -> c_int;
    }
}

struct FdGuard(RawFd);

impl FdGuard {
    fn into_unix_stream(self) -> UnixStream {
        let fd = self.0;
        std::mem::forget(self);
        // SAFETY: fd is a valid open connected AF_UNIX SOCK_STREAM descriptor.
        unsafe { UnixStream::from_raw_fd(fd) }
    }
}

impl Drop for FdGuard {
    fn drop(&mut self) {
        #[cfg(target_os = "linux")]
        // SAFETY: self.0 is an owned open fd.
        unsafe {
            sys::close(self.0);
        }
    }
}

#[derive(Debug, PartialEq, Eq)]
enum SocketOutcome {
    Ok(String),
    NotRunning,
    Failed,
}

#[cfg(target_os = "linux")]
fn poll_fd(fd: RawFd, events: i16, deadline: Instant) -> io::Result<bool> {
    loop {
        let now = Instant::now();
        if now >= deadline {
            return Ok(false);
        }
        let rem_ms = deadline
            .saturating_duration_since(now)
            .as_millis()
            .min(i32::MAX as u128) as i32;
        let timeout_ms = rem_ms.max(1);
        let mut pfd = sys::PollFd {
            fd,
            events,
            revents: 0,
        };
        // SAFETY: pfd points to a valid PollFd struct for 1 fd.
        let rc = unsafe { sys::poll(&mut pfd, 1, timeout_ms) };
        if rc > 0 {
            return Ok(true);
        }
        if rc == 0 {
            return Ok(false);
        }
        let err = io::Error::last_os_error();
        if err.raw_os_error() == Some(sys::EINTR) {
            continue;
        }
        return Err(err);
    }
}

#[cfg(target_os = "linux")]
fn connect_unix_with_timeout(path: &Path, deadline: Instant) -> Result<UnixStream, SocketOutcome> {
    let bytes = path.as_os_str().as_bytes();
    if bytes.is_empty() || bytes.len() >= 108 || bytes.contains(&0) {
        return Err(SocketOutcome::NotRunning);
    }

    // SAFETY: standard socket syscall with valid constants.
    let fd = unsafe {
        sys::socket(
            sys::AF_UNIX,
            sys::SOCK_STREAM | sys::SOCK_NONBLOCK | sys::SOCK_CLOEXEC,
            0,
        )
    };
    if fd < 0 {
        return Err(SocketOutcome::Failed);
    }
    let guard = FdGuard(fd);

    let mut addr = sys::SockAddrUn {
        sun_family: sys::AF_UNIX as u16,
        sun_path: [0u8; 108],
    };
    addr.sun_path[..bytes.len()].copy_from_slice(bytes);
    let addr_len = (std::mem::size_of::<u16>() + bytes.len() + 1) as u32;

    // SAFETY: addr is initialized and addr_len matches sun_family + path + NUL.
    let rc = unsafe { sys::connect(guard.0, &addr as *const sys::SockAddrUn as *const _, addr_len) };
    if rc == 0 {
        return Ok(guard.into_unix_stream());
    }

    let err = io::Error::last_os_error();
    match err.raw_os_error() {
        Some(sys::EINPROGRESS) | Some(sys::EAGAIN) => {
            match poll_fd(guard.0, sys::POLLOUT, deadline) {
                Ok(true) => {
                    let mut so_err: i32 = 0;
                    let mut len: u32 = std::mem::size_of::<i32>() as u32;
                    // SAFETY: so_err and len are valid pointers for SO_ERROR.
                    let gsrc = unsafe {
                        sys::getsockopt(
                            guard.0,
                            sys::SOL_SOCKET,
                            sys::SO_ERROR,
                            &mut so_err as *mut i32 as *mut _,
                            &mut len,
                        )
                    };
                    if gsrc != 0 {
                        return Err(SocketOutcome::Failed);
                    }
                    if so_err == 0 {
                        Ok(guard.into_unix_stream())
                    } else if so_err == sys::ENOENT || so_err == sys::ECONNREFUSED {
                        Err(SocketOutcome::NotRunning)
                    } else {
                        Err(SocketOutcome::Failed)
                    }
                }
                _ => Err(SocketOutcome::Failed),
            }
        }
        Some(sys::ENOENT) | Some(sys::ECONNREFUSED) => Err(SocketOutcome::NotRunning),
        _ => Err(SocketOutcome::Failed),
    }
}

#[cfg(target_os = "linux")]
fn query_command_socket(socket_path: &Path, timeout: Duration) -> SocketOutcome {
    use std::os::unix::io::AsRawFd;

    let deadline = Instant::now() + timeout;
    let mut stream = match connect_unix_with_timeout(socket_path, deadline) {
        Ok(s) => s,
        Err(outcome) => return outcome,
    };
    let fd = stream.as_raw_fd();

    let request = b"get_dropbox_status\ndone\n";
    let mut written = 0;
    while written < request.len() {
        match stream.write(&request[written..]) {
            Ok(0) => return SocketOutcome::Failed,
            Ok(n) => written += n,
            Err(e) if e.kind() == io::ErrorKind::WouldBlock => {
                match poll_fd(fd, sys::POLLOUT, deadline) {
                    Ok(true) => continue,
                    _ => return SocketOutcome::Failed,
                }
            }
            Err(e) if e.kind() == io::ErrorKind::Interrupted => continue,
            Err(_) => return SocketOutcome::Failed,
        }
    }

    let mut response = Vec::with_capacity(512);
    let mut chunk = [0u8; 4096];
    let mut saw_done = false;
    loop {
        if response.len() >= MAX_SOCKET_RESPONSE_BYTES {
            return SocketOutcome::Failed;
        }
        match stream.read(&mut chunk) {
            Ok(0) => break,
            Ok(n) => {
                let take = n.min(MAX_SOCKET_RESPONSE_BYTES - response.len());
                response.extend_from_slice(&chunk[..take]);
                if has_done_terminator(&response) {
                    saw_done = true;
                    break;
                }
            }
            Err(e) if e.kind() == io::ErrorKind::WouldBlock => {
                match poll_fd(fd, sys::POLLIN, deadline) {
                    Ok(true) => continue,
                    _ => return SocketOutcome::Failed,
                }
            }
            Err(e) if e.kind() == io::ErrorKind::Interrupted => continue,
            Err(_) => return SocketOutcome::Failed,
        }
    }

    if !saw_done && !has_done_terminator(&response) {
        return SocketOutcome::Failed;
    }

    parse_socket_status(&response)
}

fn has_done_terminator(buf: &[u8]) -> bool {
    let mut start = 0;
    for (i, &b) in buf.iter().enumerate() {
        if b == b'\n' {
            let line = buf[start..i].strip_suffix(b"\r").unwrap_or(&buf[start..i]);
            if line == b"done" {
                return true;
            }
            start = i + 1;
        }
    }
    false
}

fn parse_socket_status(raw: &[u8]) -> SocketOutcome {
    let text = match std::str::from_utf8(raw) {
        Ok(s) => s,
        Err(_) => return SocketOutcome::Failed,
    };

    let mut lines = text.split('\n').map(|l| l.strip_suffix('\r').unwrap_or(l));
    match lines.next() {
        Some("ok") => {}
        _ => return SocketOutcome::Failed,
    }

    let mut saw_status_key = false;
    let mut status_lines: Vec<&str> = Vec::new();
    let mut saw_done = false;
    for line in lines {
        if line == "done" {
            saw_done = true;
            break;
        }
        if line.is_empty() {
            continue;
        }
        let mut parts = line.split('\t');
        if let Some(key) = parts.next() {
            if key == "status" {
                saw_status_key = true;
                for val in parts {
                    status_lines.push(val);
                }
            }
        }
    }

    if !saw_done {
        return SocketOutcome::Failed;
    }

    if !saw_status_key {
        SocketOutcome::Ok("Couldn't get status: daemon isn't responding".to_string())
    } else if status_lines.is_empty() {
        SocketOutcome::Ok("Idle".to_string())
    } else {
        SocketOutcome::Ok(status_lines.join("\n").trim().to_string())
    }
}

// Minimal RFC 8259 JSON parser (zero external crates).
#[derive(Debug, Clone, PartialEq)]
enum JsonValue {
    Null,
    Bool(bool),
    Number,
    Str(String),
    Array(Vec<JsonValue>),
    Object(HashMap<String, JsonValue>),
}

struct JsonParser<'a> {
    bytes: &'a [u8],
    pos: usize,
}

impl<'a> JsonParser<'a> {
    fn new(input: &'a str) -> Self {
        Self {
            bytes: input.as_bytes(),
            pos: 0,
        }
    }

    fn skip_ws(&mut self) {
        while self.pos < self.bytes.len() {
            match self.bytes[self.pos] {
                b' ' | b'\t' | b'\n' | b'\r' => self.pos += 1,
                _ => break,
            }
        }
    }

    fn peek(&self) -> Option<u8> {
        self.bytes.get(self.pos).copied()
    }

    fn parse(mut self) -> Option<JsonValue> {
        let val = self.parse_value(0)?;
        self.skip_ws();
        if self.pos == self.bytes.len() {
            Some(val)
        } else {
            None
        }
    }

    fn parse_value(&mut self, depth: usize) -> Option<JsonValue> {
        if depth > 64 {
            return None;
        }
        self.skip_ws();
        match self.peek()? {
            b'{' => self.parse_object(depth + 1),
            b'[' => self.parse_array(depth + 1),
            b'"' => self.parse_string().map(JsonValue::Str),
            b't' => self.consume_lit(b"true").map(|()| JsonValue::Bool(true)),
            b'f' => self.consume_lit(b"false").map(|()| JsonValue::Bool(false)),
            b'n' => self.consume_lit(b"null").map(|()| JsonValue::Null),
            b'-' | b'0'..=b'9' => self.parse_number().map(|()| JsonValue::Number),
            _ => None,
        }
    }

    fn consume_lit(&mut self, lit: &[u8]) -> Option<()> {
        if self.bytes.get(self.pos..self.pos + lit.len()) == Some(lit) {
            self.pos += lit.len();
            Some(())
        } else {
            None
        }
    }

    fn parse_object(&mut self, depth: usize) -> Option<JsonValue> {
        self.pos += 1; // '{'
        let mut map = HashMap::new();
        self.skip_ws();
        if self.peek() == Some(b'}') {
            self.pos += 1;
            return Some(JsonValue::Object(map));
        }
        loop {
            self.skip_ws();
            if self.peek() != Some(b'"') {
                return None;
            }
            let key = self.parse_string()?;
            self.skip_ws();
            if self.peek() != Some(b':') {
                return None;
            }
            self.pos += 1;
            let val = self.parse_value(depth)?;
            map.insert(key, val);
            self.skip_ws();
            match self.peek()? {
                b',' => self.pos += 1,
                b'}' => {
                    self.pos += 1;
                    return Some(JsonValue::Object(map));
                }
                _ => return None,
            }
        }
    }

    fn parse_array(&mut self, depth: usize) -> Option<JsonValue> {
        self.pos += 1; // '['
        let mut items = Vec::new();
        self.skip_ws();
        if self.peek() == Some(b']') {
            self.pos += 1;
            return Some(JsonValue::Array(items));
        }
        loop {
            let val = self.parse_value(depth)?;
            items.push(val);
            self.skip_ws();
            match self.peek()? {
                b',' => self.pos += 1,
                b']' => {
                    self.pos += 1;
                    return Some(JsonValue::Array(items));
                }
                _ => return None,
            }
        }
    }

    fn parse_hex4(&mut self) -> Option<u16> {
        let slice = self.bytes.get(self.pos..self.pos + 4)?;
        let s = std::str::from_utf8(slice).ok()?;
        let val = u16::from_str_radix(s, 16).ok()?;
        self.pos += 4;
        Some(val)
    }

    fn parse_string(&mut self) -> Option<String> {
        if self.peek() != Some(b'"') {
            return None;
        }
        self.pos += 1;
        let mut out = String::new();
        while self.pos < self.bytes.len() {
            let b = self.bytes[self.pos];
            if b == b'"' {
                self.pos += 1;
                return Some(out);
            }
            if b < 0x20 {
                return None;
            }
            if b == b'\\' {
                self.pos += 1;
                let esc = *self.bytes.get(self.pos)?;
                self.pos += 1;
                match esc {
                    b'"' => out.push('"'),
                    b'\\' => out.push('\\'),
                    b'/' => out.push('/'),
                    b'b' => out.push('\u{0008}'),
                    b'f' => out.push('\u{000C}'),
                    b'n' => out.push('\n'),
                    b'r' => out.push('\r'),
                    b't' => out.push('\t'),
                    b'u' => {
                        let code = self.parse_hex4()?;
                        if (0xD800..=0xDBFF).contains(&code) {
                            if self.bytes.get(self.pos..self.pos + 2) != Some(b"\\u") {
                                return None;
                            }
                            self.pos += 2;
                            let low = self.parse_hex4()?;
                            if !(0xDC00..=0xDFFF).contains(&low) {
                                return None;
                            }
                            let cp = 0x10000
                                + (((code as u32 - 0xD800) << 10) | (low as u32 - 0xDC00));
                            out.push(char::from_u32(cp)?);
                        } else if (0xDC00..=0xDFFF).contains(&code) {
                            return None;
                        } else {
                            out.push(char::from_u32(code as u32)?);
                        }
                    }
                    _ => return None,
                }
            } else {
                // Quotes, backslashes, and control bytes are ASCII, so none can split a
                // UTF-8 sequence. Validate each unescaped run once instead of re-checking
                // the entire remainder of the input on every multi-byte character.
                let start = self.pos;
                while self.pos < self.bytes.len()
                    && !matches!(self.bytes[self.pos], b'"' | b'\\' | 0x00..=0x1f)
                {
                    self.pos += 1;
                }
                out.push_str(std::str::from_utf8(&self.bytes[start..self.pos]).ok()?);
            }
        }
        None
    }

    fn parse_number(&mut self) -> Option<()> {
        if self.peek() == Some(b'-') {
            self.pos += 1;
        }
        match self.peek()? {
            b'0' => self.pos += 1,
            b'1'..=b'9' => {
                self.pos += 1;
                while matches!(self.peek(), Some(b'0'..=b'9')) {
                    self.pos += 1;
                }
            }
            _ => return None,
        }
        if self.peek() == Some(b'.') {
            self.pos += 1;
            if !matches!(self.peek(), Some(b'0'..=b'9')) {
                return None;
            }
            while matches!(self.peek(), Some(b'0'..=b'9')) {
                self.pos += 1;
            }
        }
        if matches!(self.peek(), Some(b'e' | b'E')) {
            self.pos += 1;
            if matches!(self.peek(), Some(b'+' | b'-')) {
                self.pos += 1;
            }
            if !matches!(self.peek(), Some(b'0'..=b'9')) {
                return None;
            }
            while matches!(self.peek(), Some(b'0'..=b'9')) {
                self.pos += 1;
            }
        }
        Some(())
    }
}

fn plan_quota(plan: &str) -> u64 {
    match plan.to_ascii_lowercase().as_str() {
        "basic" => 2_000_000_000,
        "plus" => 2_000_000_000_000,
        "pro" | "professional" | "essentials" => 3_000_000_000_000,
        _ => 0,
    }
}

fn read_account_info(home: &Path) -> (String, String) {
    let info_path = home.join(".dropbox").join("info.json");
    let content = match fs::read_to_string(&info_path) {
        Ok(s) => s,
        Err(_) => return (String::new(), String::new()),
    };
    let root = match JsonParser::new(&content).parse() {
        Some(JsonValue::Object(map)) => map,
        _ => return (String::new(), String::new()),
    };

    for key in ["personal", "business"] {
        if let Some(JsonValue::Object(account)) = root.get(key) {
            let path = match account.get("path") {
                Some(JsonValue::Str(s)) => s.clone(),
                _ => String::new(),
            };
            let plan = match account.get("subscription_type") {
                Some(JsonValue::Str(s)) => s.clone(),
                _ => String::new(),
            };
            return (path, plan);
        }
    }

    (String::new(), String::new())
}

fn which_executable(name: &str, path_env: Option<&OsStr>) -> Option<PathBuf> {
    let path_var = path_env?;
    for dir in env::split_paths(path_var) {
        let candidate = dir.join(name);
        if let Ok(meta) = fs::metadata(&candidate) {
            if meta.is_file() && (meta.permissions().mode() & 0o111) != 0 {
                return Some(candidate);
            }
        }
    }
    None
}

fn daemon_running(home: &Path, proc_root: &Path) -> bool {
    let pid_path = home.join(".dropbox").join("dropbox.pid");
    let text = match fs::read_to_string(&pid_path) {
        Ok(s) => s,
        Err(_) => return false,
    };
    let pid: i64 = match text.trim().parse() {
        Ok(p) if p > 0 => p,
        _ => return false,
    };
    let cmdline_path = proc_root.join(pid.to_string()).join("cmdline");
    let bytes = match fs::read(&cmdline_path) {
        Ok(b) => b,
        Err(_) => return false,
    };
    let cmdline = match String::from_utf8(bytes) {
        Ok(s) => s,
        Err(_) => return false,
    };
    cmdline.to_lowercase().contains("dropbox")
}

#[derive(Debug, Clone, PartialEq, Eq)]
struct FileRow {
    name: String,
    path: String,
    folder: String,
    modified_ts: i64,
    size_bytes: u64,
}

#[derive(Debug, Clone, PartialEq, Eq)]
struct HeapEntry {
    modified_ts: i64,
    counter: u64,
    row: FileRow,
}

impl Ord for HeapEntry {
    fn cmp(&self, other: &Self) -> std::cmp::Ordering {
        (self.modified_ts, self.counter).cmp(&(other.modified_ts, other.counter))
    }
}

impl PartialOrd for HeapEntry {
    fn partial_cmp(&self, other: &Self) -> Option<std::cmp::Ordering> {
        Some(self.cmp(other))
    }
}

fn is_internal_name(name: &OsStr) -> bool {
    name == OsStr::new(".dropbox") || name == OsStr::new(".dropbox.cache")
}

fn scan_dropbox(base_path: &Path, limit: usize) -> (u64, Vec<FileRow>) {
    let mut total: u64 = 0;
    let mut counter: u64 = 0;
    let mut recent: BinaryHeap<Reverse<HeapEntry>> = BinaryHeap::with_capacity(limit + 1);

    let mut stack: Vec<(PathBuf, bool)> = vec![(base_path.to_path_buf(), true)];

    while let Some((dir, is_root)) = stack.pop() {
        let entries = match fs::read_dir(&dir) {
            Ok(rd) => rd,
            Err(_) => continue,
        };

        let mut subdirs: Vec<PathBuf> = Vec::new();
        let mut files: Vec<(OsString, PathBuf)> = Vec::new();

        for entry in entries.flatten() {
            let name = entry.file_name();
            if is_root && is_internal_name(&name) {
                continue;
            }
            let path = entry.path();
            let ft = match entry.file_type() {
                Ok(ft) => ft,
                Err(_) => continue,
            };
            if ft.is_symlink() {
                continue;
            }
            if ft.is_dir() {
                subdirs.push(path);
            } else {
                files.push((name, path));
            }
        }

        for (name_os, file_path) in files {
            let meta = match fs::metadata(&file_path) {
                Ok(m) => m,
                Err(_) => continue,
            };
            let size = meta.len();
            total = total.saturating_add(size);

            let rel = file_path.strip_prefix(base_path).unwrap_or(&file_path);
            let folder_os = rel.parent().unwrap_or_else(|| Path::new(""));
            let folder = if folder_os.as_os_str().is_empty() || folder_os == Path::new(".") {
                "/".to_string()
            } else {
                folder_os.to_string_lossy().into_owned()
            };

            let row = FileRow {
                name: name_os.to_string_lossy().into_owned(),
                path: file_path.to_string_lossy().into_owned(),
                folder,
                modified_ts: meta.mtime(),
                size_bytes: size,
            };

            counter += 1;
            let entry = HeapEntry {
                modified_ts: row.modified_ts,
                counter,
                row,
            };
            if recent.len() < limit {
                recent.push(Reverse(entry));
            } else if let Some(mut min) = recent.peek_mut() {
                if entry > min.0 {
                    min.0 = entry;
                }
            }
        }

        // Push in reverse so LIFO stack visits subdirs in original read_dir order (matching os.walk).
        for sub in subdirs.into_iter().rev() {
            stack.push((sub, false));
        }
    }

    let mut entries: Vec<HeapEntry> = recent.into_iter().map(|r| r.0).collect();
    entries.sort_by(|a, b| (b.modified_ts, b.counter).cmp(&(a.modified_ts, a.counter)));
    let rows = entries.into_iter().map(|e| e.row).collect();
    (total, rows)
}

fn push_json_string(out: &mut String, s: &str) {
    out.push('"');
    for ch in s.chars() {
        match ch {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\u{0008}' => out.push_str("\\b"),
            '\u{000C}' => out.push_str("\\f"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            c if (c as u32) < 0x20 => {
                let _ = write!(out, "\\u{:04x}", c as u32);
            }
            c if c.is_ascii() => out.push(c),
            c => {
                let cp = c as u32;
                if cp <= 0xFFFF {
                    let _ = write!(out, "\\u{:04x}", cp);
                } else {
                    let mut buf = [0u16; 2];
                    for unit in c.encode_utf16(&mut buf) {
                        let _ = write!(out, "\\u{:04x}", unit);
                    }
                }
            }
        }
    }
    out.push('"');
}

fn format_python_float(v: f64) -> String {
    if v == 0.0 {
        return "0.0".to_string();
    }
    let abs = v.abs();
    if abs < 1e-4 || abs >= 1e16 {
        let s = format!("{:e}", v);
        if let Some((mantissa, exp_str)) = s.split_once('e') {
            if let Ok(exp) = exp_str.parse::<i32>() {
                let sign = if exp < 0 { '-' } else { '+' };
                return format!("{}e{}{:02}", mantissa, sign, exp.abs());
            }
        }
        s
    } else {
        let s = format!("{}", v);
        if !s.contains('.') && !s.contains('e') && !s.contains('E') {
            format!("{}.0", s)
        } else {
            s
        }
    }
}

struct StatusReport {
    status_only: bool,
    installed: bool,
    running: bool,
    authenticated: bool,
    status_text: String,
    account_path: String,
    plan: String,
    used_bytes: u64,
    quota_bytes: u64,
    files: Vec<FileRow>,
}

fn format_report_json(r: &StatusReport) -> String {
    let mut out = String::with_capacity(512 + r.files.len() * 128);
    out.push_str("{\"ok\": true, \"statusOnly\": ");
    out.push_str(if r.status_only { "true" } else { "false" });
    out.push_str(", \"installed\": ");
    out.push_str(if r.installed { "true" } else { "false" });
    out.push_str(", \"running\": ");
    out.push_str(if r.running { "true" } else { "false" });
    out.push_str(", \"authenticated\": ");
    out.push_str(if r.authenticated { "true" } else { "false" });
    out.push_str(", \"statusText\": ");
    push_json_string(&mut out, &r.status_text);
    out.push_str(", \"accountPath\": ");
    push_json_string(&mut out, &r.account_path);
    out.push_str(", \"plan\": ");
    push_json_string(&mut out, &r.plan);
    let _ = write!(
        out,
        ", \"usedBytes\": {}, \"quotaBytes\": {}, \"usagePercent\": ",
        r.used_bytes, r.quota_bytes
    );
    if r.quota_bytes > 0 {
        let pct = (r.used_bytes as f64) / (r.quota_bytes as f64) * 100.0;
        out.push_str(&format_python_float(pct));
    } else {
        out.push('0');
    }
    out.push_str(", \"quotaKnown\": ");
    out.push_str(if r.quota_bytes > 0 { "true" } else { "false" });
    out.push_str(", \"files\": [");
    for (i, f) in r.files.iter().enumerate() {
        if i > 0 {
            out.push_str(", ");
        }
        out.push_str("{\"name\": ");
        push_json_string(&mut out, &f.name);
        out.push_str(", \"path\": ");
        push_json_string(&mut out, &f.path);
        out.push_str(", \"folder\": ");
        push_json_string(&mut out, &f.folder);
        let _ = write!(
            out,
            ", \"modifiedTs\": {}, \"sizeBytes\": {}}}",
            f.modified_ts, f.size_bytes
        );
    }
    out.push_str("]}");
    out
}

fn collect_status(
    args: &[OsString],
    home: &Path,
    path_env: Option<&OsStr>,
    proc_root: &Path,
    socket_timeout: Duration,
) -> StatusReport {
    let mut limit: usize = 25;
    if let Some(arg1) = args.get(1).and_then(|a| a.to_str()) {
        if let Ok(n) = arg1.trim().parse::<i64>() {
            limit = n.clamp(1, 100) as usize;
        }
    }
    let status_only = args.iter().any(|a| a == "--status-only");

    let dropbox_cli = which_executable("dropbox-cli", path_env);
    let (account_path, plan) = read_account_info(home);
    let quota_bytes = plan_quota(&plan);
    let authenticated = !account_path.is_empty() && Path::new(&account_path).exists();

    let mut running = false;
    let mut status_text = "Not installed".to_string();

    if dropbox_cli.is_some() && !authenticated {
        running = daemon_running(home, proc_root);
        status_text = if running {
            "Waiting to be linked to a Dropbox account".to_string()
        } else {
            "Stopped".to_string()
        };
    } else if dropbox_cli.is_some() {
        let socket_path = home.join(".dropbox").join("command_socket");
        let (ok, output) = match query_command_socket(&socket_path, socket_timeout) {
            SocketOutcome::Ok(text) => (true, text),
            SocketOutcome::NotRunning => (true, "Dropbox isn't running!".to_string()),
            SocketOutcome::Failed => (false, String::new()),
        };
        status_text = if ok && !output.is_empty() {
            output
        } else {
            "Stopped".to_string()
        };
        let lowered = status_text.to_lowercase();
        let stopped = lowered.contains("not running")
            || lowered.contains("isn't running")
            || lowered == "stopped";
        running = ok && !status_text.is_empty() && !stopped;
    }

    let (used_bytes, files) = if authenticated && !status_only {
        scan_dropbox(Path::new(&account_path), limit)
    } else {
        (0, Vec::new())
    };

    StatusReport {
        status_only,
        installed: dropbox_cli.is_some(),
        running,
        authenticated,
        status_text,
        account_path,
        plan,
        used_bytes,
        quota_bytes,
        files,
    }
}

fn main() {
    let args: Vec<OsString> = env::args_os().collect();
    let home = env::var_os("HOME").map(PathBuf::from).unwrap_or_default();
    let path_env = env::var_os("PATH");
    let report = collect_status(
        &args,
        &home,
        path_env.as_deref(),
        Path::new("/proc"),
        SOCKET_TIMEOUT,
    );
    println!("{}", format_report_json(&report));
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::net::UnixListener;
    use std::sync::atomic::{AtomicBool, Ordering};
    use std::sync::Arc;
    use std::thread;

    struct TempDir(PathBuf);

    impl TempDir {
        fn new(tag: &str) -> Self {
            static SEQ: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
            let n = SEQ.fetch_add(1, Ordering::Relaxed);
            let dir = env::temp_dir().join(format!(
                "omarchy-dropbox-test-{}-{}-{}",
                std::process::id(),
                tag,
                n
            ));
            let _ = fs::remove_dir_all(&dir);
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

    fn make_fake_dropbox_cli(bin_dir: &Path) {
        fs::create_dir_all(bin_dir).unwrap();
        let cli = bin_dir.join("dropbox-cli");
        fs::write(&cli, "#!/bin/sh\nexit 0\n").unwrap();
        let mut perms = fs::metadata(&cli).unwrap().permissions();
        perms.set_mode(0o755);
        fs::set_permissions(&cli, perms).unwrap();
    }

    fn write_info_json(home: &Path, dropbox_dir: &Path, plan: &str) {
        let dot = home.join(".dropbox");
        fs::create_dir_all(&dot).unwrap();
        let mut path_json = String::new();
        push_json_string(&mut path_json, &dropbox_dir.to_string_lossy());
        let mut plan_json = String::new();
        push_json_string(&mut plan_json, plan);
        let body = format!(
            "{{\"personal\": {{\"path\": {}, \"subscription_type\": {}}}}}",
            path_json, plan_json
        );
        fs::write(dot.join("info.json"), body).unwrap();
    }

    fn spawn_mock_socket(
        socket_path: PathBuf,
        reply: Vec<u8>,
        delay: Duration,
    ) -> (Arc<AtomicBool>, thread::JoinHandle<()>) {
        let _ = fs::remove_file(&socket_path);
        let listener = UnixListener::bind(&socket_path).unwrap();
        listener.set_nonblocking(true).unwrap();
        let stop = Arc::new(AtomicBool::new(false));
        let stop_clone = Arc::clone(&stop);
        let handle = thread::spawn(move || {
            let deadline = Instant::now() + Duration::from_secs(5);
            while !stop_clone.load(Ordering::Relaxed) && Instant::now() < deadline {
                match listener.accept() {
                    Ok((mut stream, _)) => {
                        let _ = stream.set_read_timeout(Some(Duration::from_secs(2)));
                        let mut buf = [0u8; 256];
                        let _ = stream.read(&mut buf);
                        if !delay.is_zero() {
                            thread::sleep(delay);
                        }
                        if !reply.is_empty() {
                            let _ = stream.write_all(&reply);
                        }
                        break;
                    }
                    Err(e) if e.kind() == io::ErrorKind::WouldBlock => {
                        thread::sleep(Duration::from_millis(5));
                    }
                    Err(_) => break,
                }
            }
        });
        (stop, handle)
    }

    #[test]
    fn socket_up_to_date_and_empty_status() {
        let tmp = TempDir::new("idle");
        let home = tmp.path().join("home");
        let bin = tmp.path().join("bin");
        let dropbox_dir = home.join("Dropbox");
        fs::create_dir_all(&dropbox_dir).unwrap();
        make_fake_dropbox_cli(&bin);
        write_info_json(&home, &dropbox_dir, "Plus");

        let sock = home.join(".dropbox").join("command_socket");
        let (stop, handle) =
            spawn_mock_socket(sock.clone(), b"ok\nstatus\tUp to date\ndone\n".to_vec(), Duration::ZERO);

        let args = vec![
            OsString::from("omarchy-dropbox-status-core"),
            OsString::from("25"),
            OsString::from("--status-only"),
        ];
        let report = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        stop.store(true, Ordering::Relaxed);
        let _ = handle.join();

        assert!(report.installed);
        assert!(report.authenticated);
        assert!(report.running);
        assert!(report.status_only);
        assert_eq!(report.status_text, "Up to date");
        assert_eq!(report.quota_bytes, 2_000_000_000_000);

        // Also test empty status list -> "Idle" (matching upstream dropbox.in)
        let (stop2, handle2) =
            spawn_mock_socket(sock.clone(), b"ok\nstatus\ndone\n".to_vec(), Duration::ZERO);
        let report2 = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        stop2.store(true, Ordering::Relaxed);
        let _ = handle2.join();
        assert!(report2.running);
        assert_eq!(report2.status_text, "Idle");

        // Missing status field -> daemon-not-responding diagnostic (must NOT report "Up to date")
        let (stop3, handle3) =
            spawn_mock_socket(sock, b"ok\ndone\n".to_vec(), Duration::ZERO);
        let report3 = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        stop3.store(true, Ordering::Relaxed);
        let _ = handle3.join();
        assert!(report3.running);
        assert_eq!(
            report3.status_text,
            "Couldn't get status: daemon isn't responding"
        );
    }

    #[test]
    fn socket_syncing_multiline_with_unicode_and_json_escape() {
        let tmp = TempDir::new("syncing");
        let home = tmp.path().join("home");
        let bin = tmp.path().join("bin");
        let dropbox_dir = home.join("Dropbox");
        fs::create_dir_all(&dropbox_dir).unwrap();
        make_fake_dropbox_cli(&bin);
        write_info_json(&home, &dropbox_dir, "Basic");

        let sock = home.join(".dropbox").join("command_socket");
        let payload = "ok\nstatus\tSyncing 3 files \u{2022} 2 mins\tDownloading 3 files (1.2 MB/sec)\ndone\n";
        let (stop, handle) = spawn_mock_socket(sock, payload.as_bytes().to_vec(), Duration::ZERO);

        let args = vec![
            OsString::from("omarchy-dropbox-status-core"),
            OsString::from("25"),
            OsString::from("--status-only"),
        ];
        let report = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        stop.store(true, Ordering::Relaxed);
        let _ = handle.join();

        assert!(report.running);
        assert_eq!(
            report.status_text,
            "Syncing 3 files \u{2022} 2 mins\nDownloading 3 files (1.2 MB/sec)"
        );
        let json = format_report_json(&report);
        assert!(json.contains("\\u2022"));
        assert!(json.contains("\"usagePercent\": 0.0"));
    }

    #[test]
    fn socket_paused_and_missing_and_malformed_and_timeout() {
        let tmp = TempDir::new("states");
        let home = tmp.path().join("home");
        let bin = tmp.path().join("bin");
        let dropbox_dir = home.join("Dropbox");
        fs::create_dir_all(&dropbox_dir).unwrap();
        make_fake_dropbox_cli(&bin);
        write_info_json(&home, &dropbox_dir, "Pro");
        let args = vec![
            OsString::from("omarchy-dropbox-status-core"),
            OsString::from("25"),
            OsString::from("--status-only"),
        ];

        // 1. Missing socket -> "Dropbox isn't running!", running = false
        let missing = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        assert!(!missing.running);
        assert_eq!(missing.status_text, "Dropbox isn't running!");

        // 2. Paused
        let sock = home.join(".dropbox").join("command_socket");
        let (stop, handle) =
            spawn_mock_socket(sock.clone(), b"ok\nstatus\tSyncing paused\ndone\n".to_vec(), Duration::ZERO);
        let paused = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        stop.store(true, Ordering::Relaxed);
        let _ = handle.join();
        assert!(paused.running);
        assert_eq!(paused.status_text, "Syncing paused");

        // 3. Malformed response -> "Stopped", running = false
        let (stop, handle) =
            spawn_mock_socket(sock.clone(), b"notok\nbad\ndone\n".to_vec(), Duration::ZERO);
        let malformed = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_secs(2),
        );
        stop.store(true, Ordering::Relaxed);
        let _ = handle.join();
        assert!(!malformed.running);
        assert_eq!(malformed.status_text, "Stopped");

        // 4. Timeout -> "Stopped", running = false
        let (stop, handle) =
            spawn_mock_socket(sock, b"ok\nstatus\tUp to date\ndone\n".to_vec(), Duration::from_millis(300));
        let timed_out = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            Path::new("/proc"),
            Duration::from_millis(60),
        );
        stop.store(true, Ordering::Relaxed);
        let _ = handle.join();
        assert!(!timed_out.running);
        assert_eq!(timed_out.status_text, "Stopped");
    }

    #[test]
    fn scan_skips_internal_and_symlinks_and_respects_limit() {
        let tmp = TempDir::new("scan");
        let dropbox = tmp.path().join("Dropbox");
        fs::create_dir_all(dropbox.join(".dropbox.cache")).unwrap();
        fs::create_dir_all(dropbox.join("docs")).unwrap();
        fs::write(dropbox.join(".dropbox"), "internal").unwrap();
        fs::write(dropbox.join(".dropbox.cache/staged.bin"), "1234567890").unwrap();
        fs::write(dropbox.join("root.txt"), "hello").unwrap();
        fs::write(dropbox.join("docs/note.md"), "world!").unwrap();
        let outside = tmp.path().join("outside.txt");
        fs::write(&outside, "ignored").unwrap();
        std::os::unix::fs::symlink(&outside, dropbox.join("link.txt")).unwrap();

        let (used, files) = scan_dropbox(&dropbox, 10);
        assert_eq!(used, 11);
        assert_eq!(files.len(), 2);
        assert!(files.iter().any(|f| f.name == "root.txt" && f.folder == "/"));
        assert!(files.iter().any(|f| f.name == "note.md" && f.folder == "docs"));

        let (used_lim, files_lim) = scan_dropbox(&dropbox, 1);
        assert_eq!(used_lim, 11);
        assert_eq!(files_lim.len(), 1);
    }

    #[test]
    fn not_installed_and_unauthenticated_states() {
        let tmp = TempDir::new("unauth");
        let home = tmp.path().join("home");
        fs::create_dir_all(&home).unwrap();
        let args = vec![OsString::from("omarchy-dropbox-status-core")];

        let not_inst = collect_status(
            &args,
            &home,
            Some(OsStr::new("")),
            Path::new("/proc"),
            Duration::from_secs(1),
        );
        assert!(!not_inst.installed);
        assert!(!not_inst.running);
        assert_eq!(not_inst.status_text, "Not installed");

        // Unauthenticated with running daemon via fake /proc
        let bin = tmp.path().join("bin");
        make_fake_dropbox_cli(&bin);
        fs::create_dir_all(home.join(".dropbox")).unwrap();
        fs::write(home.join(".dropbox/dropbox.pid"), "4242\n").unwrap();
        let fake_proc = tmp.path().join("proc");
        fs::create_dir_all(fake_proc.join("4242")).unwrap();
        fs::write(fake_proc.join("4242/cmdline"), b"/opt/dropbox/dropbox\0").unwrap();

        let unauth_running = collect_status(
            &args,
            &home,
            Some(bin.as_os_str()),
            &fake_proc,
            Duration::from_secs(1),
        );
        assert!(unauth_running.installed);
        assert!(!unauth_running.authenticated);
        assert!(unauth_running.running);
        assert_eq!(
            unauth_running.status_text,
            "Waiting to be linked to a Dropbox account"
        );
    }

    #[test]
    fn json_parser_handles_multibyte_utf8_and_rejects_control_chars() {
        let mut ok_parser = JsonParser::new(r#"{"path":"/日本語/フォルダ \"テスト\" ⚡"}"#);
        let parsed = ok_parser.parse_value(0);
        assert_eq!(
            parsed,
            Some(JsonValue::Object(HashMap::from([(
                "path".to_string(),
                JsonValue::Str("/日本語/フォルダ \"テスト\" ⚡".to_string()),
            )])))
        );

        let mut bad_parser = JsonParser::new("{\"path\":\"ok\x01bad\"}");
        assert_eq!(bad_parser.parse_value(0), None);
    }
}
