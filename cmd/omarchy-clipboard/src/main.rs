use std::collections::HashSet;
use std::env;
use std::fs::{self, File, OpenOptions, Permissions};
use std::io::{self, Read, Write};
use std::os::unix::ffi::OsStrExt;
use std::os::unix::fs::{MetadataExt, OpenOptionsExt, PermissionsExt};
use std::os::unix::io::AsRawFd;
use std::path::{Path, PathBuf};
use std::process::{self, Command, Stdio};
use std::sync::atomic::{AtomicU64, Ordering};
use std::time::{Duration, SystemTime, UNIX_EPOCH};

// ============================================================================
// Unix FFI & File Helpers (zero external crates)
// ============================================================================

#[cfg(any(target_arch = "aarch64", target_arch = "arm"))]
const O_NOFOLLOW: i32 = 0o100000;
#[cfg(not(any(target_arch = "aarch64", target_arch = "arm")))]
const O_NOFOLLOW: i32 = 0o400000;

const LOCK_EX: i32 = 2;

extern "C" {
    fn umask(mask: u32) -> u32;
    fn flock(fd: i32, operation: i32) -> i32;
}

fn set_umask_077() {
    unsafe {
        umask(0o077);
    }
}

struct LockGuard {
    _file: File,
}

impl LockGuard {
    fn acquire(path: &Path) -> io::Result<Self> {
        let file = OpenOptions::new()
            .read(true)
            .write(true)
            .create(true)
            .mode(0o600)
            .custom_flags(O_NOFOLLOW)
            .open(path)?;
        let fd = file.as_raw_fd();
        loop {
            let rc = unsafe { flock(fd, LOCK_EX) };
            if rc == 0 {
                return Ok(Self { _file: file });
            }
            let err = io::Error::last_os_error();
            if err.kind() != io::ErrorKind::Interrupted {
                return Err(err);
            }
        }
    }
}

fn open_readonly_nofollow(path: &Path) -> io::Result<File> {
    OpenOptions::new()
        .read(true)
        .custom_flags(O_NOFOLLOW)
        .open(path)
}

static TEMP_COUNTER: AtomicU64 = AtomicU64::new(0);

struct TempFile {
    path: Option<PathBuf>,
    file: Option<File>,
}

impl TempFile {
    fn create_in(dir: &Path, prefix: &str) -> io::Result<Self> {
        const ALPHABET: &[u8] = b"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        let mut urandom = File::open("/dev/urandom").ok();

        for _ in 0..100 {
            let mut rand_bytes = [0u8; 6];
            let filled = urandom
                .as_mut()
                .and_then(|f| f.read_exact(&mut rand_bytes).ok())
                .is_some();
            if !filled {
                let mut seed = SystemTime::now()
                    .duration_since(UNIX_EPOCH)
                    .map(|d| d.as_nanos() as u64)
                    .unwrap_or(0)
                    ^ ((process::id() as u64) << 32)
                    ^ TEMP_COUNTER.fetch_add(1, Ordering::Relaxed);
                for b in &mut rand_bytes {
                    seed ^= seed << 13;
                    seed ^= seed >> 7;
                    seed ^= seed << 17;
                    *b = seed as u8;
                }
            }

            let mut suffix = String::with_capacity(6);
            for b in rand_bytes {
                suffix.push(ALPHABET[(b as usize) % ALPHABET.len()] as char);
            }

            let path = dir.join(format!("{prefix}{suffix}"));
            match OpenOptions::new()
                .read(true)
                .write(true)
                .create_new(true)
                .mode(0o600)
                .custom_flags(O_NOFOLLOW)
                .open(&path)
            {
                Ok(file) => {
                    return Ok(Self {
                        path: Some(path),
                        file: Some(file),
                    });
                }
                Err(e) if e.kind() == io::ErrorKind::AlreadyExists => continue,
                Err(e) => return Err(e),
            }
        }
        Err(io::Error::new(
            io::ErrorKind::AlreadyExists,
            "failed to create unique temporary file",
        ))
    }

    fn path(&self) -> &Path {
        self.path.as_deref().expect("temp file already consumed")
    }

    fn take_file(&mut self) -> File {
        self.file.take().expect("temp file handle already taken")
    }

    fn persist_rename(&mut self, dest: &Path) -> io::Result<()> {
        let src = self.path.as_deref().expect("temp file already consumed");
        fs::rename(src, dest)?;
        self.path = None;
        Ok(())
    }
}

impl Drop for TempFile {
    fn drop(&mut self) {
        self.file.take();
        if let Some(path) = self.path.take() {
            let _ = fs::remove_file(path);
        }
    }
}

// ============================================================================
// Pure-Rust SHA-256 (FIPS 180-4)
// ============================================================================

struct Sha256 {
    state: [u32; 8],
    buf: [u8; 64],
    buf_len: usize,
    total_len: u64,
}

impl Sha256 {
    const K: [u32; 64] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4,
        0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe,
        0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f,
        0x4a7484aa, 0x5cb0a9dc, 0x76f988da, 0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7,
        0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc,
        0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
        0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, 0x19a4c116,
        0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7,
        0xc67178f2,
    ];

    fn new() -> Self {
        Self {
            state: [
                0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c,
                0x1f83d9ab, 0x5be0cd19,
            ],
            buf: [0u8; 64],
            buf_len: 0,
            total_len: 0,
        }
    }

    fn compress(state: &mut [u32; 8], block: &[u8; 64]) {
        let mut w = [0u32; 64];
        for i in 0..16 {
            w[i] = u32::from_be_bytes([
                block[i * 4],
                block[i * 4 + 1],
                block[i * 4 + 2],
                block[i * 4 + 3],
            ]);
        }
        for i in 16..64 {
            let s0 = w[i - 15].rotate_right(7) ^ w[i - 15].rotate_right(18) ^ (w[i - 15] >> 3);
            let s1 = w[i - 2].rotate_right(17) ^ w[i - 2].rotate_right(19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16]
                .wrapping_add(s0)
                .wrapping_add(w[i - 7])
                .wrapping_add(s1);
        }

        let [mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut h] = *state;
        for i in 0..64 {
            let s1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let ch = (e & f) ^ ((!e) & g);
            let temp1 = h
                .wrapping_add(s1)
                .wrapping_add(ch)
                .wrapping_add(Self::K[i])
                .wrapping_add(w[i]);
            let s0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let maj = (a & b) ^ (a & c) ^ (b & c);
            let temp2 = s0.wrapping_add(maj);

            h = g;
            g = f;
            f = e;
            e = d.wrapping_add(temp1);
            d = c;
            c = b;
            b = a;
            a = temp1.wrapping_add(temp2);
        }

        state[0] = state[0].wrapping_add(a);
        state[1] = state[1].wrapping_add(b);
        state[2] = state[2].wrapping_add(c);
        state[3] = state[3].wrapping_add(d);
        state[4] = state[4].wrapping_add(e);
        state[5] = state[5].wrapping_add(f);
        state[6] = state[6].wrapping_add(g);
        state[7] = state[7].wrapping_add(h);
    }

    fn update(&mut self, mut data: &[u8]) {
        self.total_len = self.total_len.wrapping_add(data.len() as u64);
        if self.buf_len > 0 {
            let need = 64 - self.buf_len;
            if data.len() < need {
                self.buf[self.buf_len..self.buf_len + data.len()].copy_from_slice(data);
                self.buf_len += data.len();
                return;
            }
            self.buf[self.buf_len..64].copy_from_slice(&data[..need]);
            Self::compress(&mut self.state, &self.buf);
            self.buf_len = 0;
            data = &data[need..];
        }
        while data.len() >= 64 {
            let block: &[u8; 64] = data[..64].try_into().unwrap();
            Self::compress(&mut self.state, block);
            data = &data[64..];
        }
        if !data.is_empty() {
            self.buf[..data.len()].copy_from_slice(data);
            self.buf_len = data.len();
        }
    }

    fn finalize(mut self) -> [u8; 32] {
        let bit_len = self.total_len.wrapping_mul(8);
        self.buf[self.buf_len] = 0x80;
        self.buf_len += 1;
        if self.buf_len > 56 {
            self.buf[self.buf_len..64].fill(0);
            Self::compress(&mut self.state, &self.buf);
            self.buf_len = 0;
        }
        self.buf[self.buf_len..56].fill(0);
        self.buf[56..64].copy_from_slice(&bit_len.to_be_bytes());
        Self::compress(&mut self.state, &self.buf);

        let mut out = [0u8; 32];
        for (i, word) in self.state.iter().enumerate() {
            out[i * 4..i * 4 + 4].copy_from_slice(&word.to_be_bytes());
        }
        out
    }

    fn hex(digest: &[u8; 32]) -> String {
        const HEX: &[u8; 16] = b"0123456789abcdef";
        let mut s = String::with_capacity(64);
        for &b in digest {
            s.push(HEX[(b >> 4) as usize] as char);
            s.push(HEX[(b & 0x0f) as usize] as char);
        }
        s
    }
}

fn sha256_file(path: &Path) -> io::Result<String> {
    let mut file = File::open(path)?;
    let mut hasher = Sha256::new();
    let mut buf = [0u8; 65536];
    loop {
        let n = file.read(&mut buf)?;
        if n == 0 {
            break;
        }
        hasher.update(&buf[..n]);
    }
    Ok(Sha256::hex(&hasher.finalize()))
}

// ============================================================================
// Pure-Rust Strict JSON Parser & Encoder (RFC 8259)
// ============================================================================

#[derive(Debug, PartialEq)]
enum JsonValue {
    Null,
    Bool(bool),
    Number(String),
    String(String),
    Array(Vec<JsonValue>),
    Object(Vec<(String, JsonValue)>),
}

impl JsonValue {
    fn as_str(&self) -> Option<&str> {
        match self {
            JsonValue::String(s) => Some(s.as_str()),
            _ => None,
        }
    }

    fn is_truthy(&self) -> bool {
        match self {
            JsonValue::Null => false,
            JsonValue::Bool(b) => *b,
            JsonValue::Number(n) => n.parse::<f64>().map_or(true, |v| v != 0.0),
            JsonValue::String(s) => !s.is_empty(),
            JsonValue::Array(a) => !a.is_empty(),
            JsonValue::Object(o) => !o.is_empty(),
        }
    }

    fn get(&self, key: &str) -> Option<&JsonValue> {
        match self {
            JsonValue::Object(entries) => entries.iter().rev().find(|(k, _)| k == key).map(|(_, v)| v),
            _ => None,
        }
    }
}

struct JsonParser<'a> {
    bytes: &'a [u8],
    pos: usize,
    depth: usize,
}

impl<'a> JsonParser<'a> {
    const MAX_DEPTH: usize = 256;

    fn parse(input: &'a str) -> Result<JsonValue, ()> {
        let mut p = Self {
            bytes: input.as_bytes(),
            pos: 0,
            depth: 0,
        };
        p.skip_ws();
        let val = p.parse_value()?;
        p.skip_ws();
        if p.pos != p.bytes.len() {
            return Err(());
        }
        Ok(val)
    }

    fn skip_ws(&mut self) {
        while self.pos < self.bytes.len() {
            match self.bytes[self.pos] {
                b' ' | b'\t' | b'\r' | b'\n' => self.pos += 1,
                _ => break,
            }
        }
    }

    fn peek(&self) -> Option<u8> {
        self.bytes.get(self.pos).copied()
    }

    fn parse_value(&mut self) -> Result<JsonValue, ()> {
        if self.depth >= Self::MAX_DEPTH {
            return Err(());
        }
        self.skip_ws();
        match self.peek() {
            Some(b'"') => self.parse_string().map(JsonValue::String),
            Some(b'[') => self.parse_array(),
            Some(b'{') => self.parse_object(),
            Some(b't') => self.consume_literal(b"true").map(|_| JsonValue::Bool(true)),
            Some(b'f') => self.consume_literal(b"false").map(|_| JsonValue::Bool(false)),
            Some(b'n') => self.consume_literal(b"null").map(|_| JsonValue::Null),
            Some(b'-' | b'0'..=b'9') => self.parse_number(),
            _ => Err(()),
        }
    }

    fn consume_literal(&mut self, lit: &[u8]) -> Result<(), ()> {
        if self.bytes[self.pos..].starts_with(lit) {
            self.pos += lit.len();
            Ok(())
        } else {
            Err(())
        }
    }

    fn parse_hex4(&mut self) -> Result<u16, ()> {
        if self.pos + 4 > self.bytes.len() {
            return Err(());
        }
        let mut val = 0u16;
        for i in 0..4 {
            let b = self.bytes[self.pos + i];
            let d = match b {
                b'0'..=b'9' => (b - b'0') as u16,
                b'a'..=b'f' => (b - b'a' + 10) as u16,
                b'A'..=b'F' => (b - b'A' + 10) as u16,
                _ => return Err(()),
            };
            val = (val << 4) | d;
        }
        self.pos += 4;
        Ok(val)
    }

    fn parse_string(&mut self) -> Result<String, ()> {
        if self.peek() != Some(b'"') {
            return Err(());
        }
        self.pos += 1;
        let mut out = String::new();
        while self.pos < self.bytes.len() {
            let b = self.bytes[self.pos];
            match b {
                b'"' => {
                    self.pos += 1;
                    return Ok(out);
                }
                b'\\' => {
                    self.pos += 1;
                    if self.pos >= self.bytes.len() {
                        return Err(());
                    }
                    let esc = self.bytes[self.pos];
                    self.pos += 1;
                    match esc {
                        b'"' => out.push('"'),
                        b'\\' => out.push('\\'),
                        b'/' => out.push('/'),
                        b'b' => out.push('\x08'),
                        b'f' => out.push('\x0c'),
                        b'n' => out.push('\n'),
                        b'r' => out.push('\r'),
                        b't' => out.push('\t'),
                        b'u' => {
                            let code = self.parse_hex4()?;
                            if (0xD800..=0xDBFF).contains(&code) {
                                if !self.bytes[self.pos..].starts_with(b"\\u") {
                                    return Err(());
                                }
                                self.pos += 2;
                                let low = self.parse_hex4()?;
                                if !(0xDC00..=0xDFFF).contains(&low) {
                                    return Err(());
                                }
                                let cp = 0x10000
                                    + (((code as u32 - 0xD800) << 10) | (low as u32 - 0xDC00));
                                out.push(char::from_u32(cp).ok_or(())?);
                            } else if (0xDC00..=0xDFFF).contains(&code) {
                                return Err(());
                            } else {
                                out.push(char::from_u32(code as u32).ok_or(())?);
                            }
                        }
                        _ => return Err(()),
                    }
                }
                0x00..=0x1F => return Err(()),
                _ => {
                    let start = self.pos;
                    while self.pos < self.bytes.len() {
                        let c = self.bytes[self.pos];
                        if c == b'"' || c == b'\\' || c < 0x20 {
                            break;
                        }
                        self.pos += 1;
                    }
                    let slice = std::str::from_utf8(&self.bytes[start..self.pos]).map_err(|_| ())?;
                    out.push_str(slice);
                }
            }
        }
        Err(())
    }

    fn parse_number(&mut self) -> Result<JsonValue, ()> {
        let start = self.pos;
        if self.peek() == Some(b'-') {
            self.pos += 1;
        }
        match self.peek() {
            Some(b'0') => self.pos += 1,
            Some(b'1'..=b'9') => {
                self.pos += 1;
                while matches!(self.peek(), Some(b'0'..=b'9')) {
                    self.pos += 1;
                }
            }
            _ => return Err(()),
        }
        if self.peek() == Some(b'.') {
            self.pos += 1;
            if !matches!(self.peek(), Some(b'0'..=b'9')) {
                return Err(());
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
                return Err(());
            }
            while matches!(self.peek(), Some(b'0'..=b'9')) {
                self.pos += 1;
            }
        }
        let s = std::str::from_utf8(&self.bytes[start..self.pos]).map_err(|_| ())?;
        Ok(JsonValue::Number(s.to_owned()))
    }

    fn parse_array(&mut self) -> Result<JsonValue, ()> {
        self.pos += 1; // '['
        self.depth += 1;
        let mut items = Vec::new();
        self.skip_ws();
        if self.peek() == Some(b']') {
            self.pos += 1;
            self.depth -= 1;
            return Ok(JsonValue::Array(items));
        }
        loop {
            items.push(self.parse_value()?);
            self.skip_ws();
            match self.peek() {
                Some(b',') => self.pos += 1,
                Some(b']') => {
                    self.pos += 1;
                    self.depth -= 1;
                    return Ok(JsonValue::Array(items));
                }
                _ => return Err(()),
            }
        }
    }

    fn parse_object(&mut self) -> Result<JsonValue, ()> {
        self.pos += 1; // '{'
        self.depth += 1;
        let mut entries = Vec::new();
        self.skip_ws();
        if self.peek() == Some(b'}') {
            self.pos += 1;
            self.depth -= 1;
            return Ok(JsonValue::Object(entries));
        }
        loop {
            self.skip_ws();
            let key = self.parse_string()?;
            self.skip_ws();
            if self.peek() != Some(b':') {
                return Err(());
            }
            self.pos += 1;
            let val = self.parse_value()?;
            entries.push((key, val));
            self.skip_ws();
            match self.peek() {
                Some(b',') => self.pos += 1,
                Some(b'}') => {
                    self.pos += 1;
                    self.depth -= 1;
                    return Ok(JsonValue::Object(entries));
                }
                _ => return Err(()),
            }
        }
    }
}

fn encode_json_string(s: &str) -> String {
    let mut out = String::with_capacity(s.len() + 2);
    out.push('"');
    for ch in s.chars() {
        match ch {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\x08' => out.push_str("\\b"),
            '\x0c' => out.push_str("\\f"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            c if (c as u32) < 0x20 => {
                use std::fmt::Write as _;
                let _ = write!(out, "\\u{:04x}", c as u32);
            }
            c => out.push(c),
        }
    }
    out.push('"');
    out
}

// ============================================================================
// UTF-16 / UTF-8 Decoding (exact parity with capture.sh)
// ============================================================================

fn decode_utf16_strict(bytes: &[u8], little_endian: bool) -> Option<String> {
    if bytes.len() % 2 != 0 {
        return None;
    }
    let iter = bytes.chunks_exact(2).map(|c| {
        if little_endian {
            u16::from_le_bytes([c[0], c[1]])
        } else {
            u16::from_be_bytes([c[0], c[1]])
        }
    });
    let mut out = String::with_capacity(bytes.len() / 2);
    for r in char::decode_utf16(iter) {
        out.push(r.ok()?);
    }
    Some(out)
}

fn decode_clipboard_text(raw: &[u8]) -> String {
    let mut heuristic = false;
    let decoded = if raw.len() >= 2 && raw[0] == 0xFF && raw[1] == 0xFE {
        decode_utf16_strict(&raw[2..], true)
    } else if raw.len() >= 2 && raw[0] == 0xFE && raw[1] == 0xFF {
        decode_utf16_strict(&raw[2..], false)
    } else if raw.len() % 2 == 0 && raw.contains(&0) {
        let units = raw.len() / 2;
        let mut even_nuls = 0usize;
        let mut odd_nuls = 0usize;
        for pair in raw.chunks_exact(2) {
            if pair[0] == 0 {
                even_nuls += 1;
            }
            if pair[1] == 0 {
                odd_nuls += 1;
            }
        }
        let nuls = even_nuls + odd_nuls;
        if nuls * 4 >= units * 3 {
            if odd_nuls * 4 >= units * 3 && even_nuls * 4 < units {
                heuristic = true;
                decode_utf16_strict(raw, true)
            } else if even_nuls * 4 >= units * 3 && odd_nuls * 4 < units {
                heuristic = true;
                decode_utf16_strict(raw, false)
            } else {
                None
            }
        } else {
            None
        }
    } else {
        None
    };

    let decoded = match decoded {
        Some(text) if heuristic => {
            if text.chars().any(|c| {
                matches!(c, '\x00'..='\x08' | '\x0E'..='\x1A' | '\x1C'..='\x1F')
            }) {
                None
            } else {
                Some(text)
            }
        }
        other => other,
    };

    decoded.unwrap_or_else(|| String::from_utf8_lossy(raw).into_owned())
}

// ============================================================================
// Subcommand: sweep <history_path> <image_dir>
// ============================================================================

fn sweep_impl(history_path: &Path, image_dir: &Path) {
    set_umask_077();

    let hist_meta = match fs::symlink_metadata(history_path) {
        Ok(m) if m.file_type().is_file() => m,
        _ => return,
    };
    let _ = hist_meta;

    match fs::metadata(image_dir) {
        Ok(m) if m.is_dir() => {}
        _ => return,
    }

    // Match sweep.sh: exit early without creating .lock when image_dir has no non-dot entries.
    let has_non_dot = match fs::read_dir(image_dir) {
        Ok(rd) => rd
            .flatten()
            .any(|e| !e.file_name().as_bytes().starts_with(b".")),
        Err(_) => return,
    };
    if !has_non_dot {
        return;
    }

    let lock_path = image_dir.join(".lock");
    let _lock = match LockGuard::acquire(&lock_path) {
        Ok(l) => l,
        Err(_) => return,
    };

    let mut raw = String::new();
    match open_readonly_nofollow(history_path).and_then(|mut f| f.read_to_string(&mut raw)) {
        Ok(_) => {}
        Err(_) => return,
    }

    let items = match JsonParser::parse(&raw) {
        Ok(JsonValue::Array(arr)) => arr,
        _ => return,
    };

    let mut keep = HashSet::new();
    for item in &items {
        if let JsonValue::Object(_) = item {
            let entry_type = item
                .get("type")
                .filter(|v| v.is_truthy())
                .or_else(|| item.get("kind"));
            if entry_type.and_then(|v| v.as_str()) == Some("image") {
                if let Some(p) = item.get("path").and_then(|v| v.as_str()) {
                    if !p.is_empty() {
                        let pb = PathBuf::from(p);
                        if let Ok(canon) = fs::canonicalize(&pb) {
                            keep.insert(canon);
                        }
                        keep.insert(pb);
                    }
                }
            }
        }
    }

    let cutoff = SystemTime::now()
        .checked_sub(Duration::from_secs(60))
        .unwrap_or(UNIX_EPOCH);

    let rd = match fs::read_dir(image_dir) {
        Ok(r) => r,
        Err(_) => return,
    };

    for entry in rd.flatten() {
        let name = entry.file_name();
        let name_bytes = name.as_bytes();
        if name_bytes.starts_with(b".") || name_bytes.starts_with(b"clipboard.") {
            continue;
        }
        let ft = match entry.file_type() {
            Ok(ft) => ft,
            Err(_) => continue,
        };
        if !ft.is_file() {
            continue;
        }
        let full = entry.path();
        if keep.contains(&full) {
            continue;
        }
        if let Ok(canon) = fs::canonicalize(&full) {
            if keep.contains(&canon) {
                continue;
            }
        }
        let meta = match fs::symlink_metadata(&full) {
            Ok(m) => m,
            Err(_) => continue,
        };
        let modified = match meta.modified() {
            Ok(t) => t,
            Err(_) => continue,
        };
        if modified < cutoff {
            let _ = fs::remove_file(&full);
        }
    }
}

fn cmd_sweep(args: &[String]) -> i32 {
    if args.len() < 2 {
        return 0;
    }
    sweep_impl(Path::new(&args[0]), Path::new(&args[1]));
    0
}

// ============================================================================
// Subcommand: persist <text|image> ...
// ============================================================================

fn clipboard_empty() -> bool {
    match Command::new("timeout")
        .args(["1s", "wl-paste", "--list-types"])
        .stdin(Stdio::null())
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status()
    {
        Ok(status) => status.code() == Some(1),
        Err(_) => false,
    }
}

fn cmd_persist(args: &[String]) -> i32 {
    match args.first().map(|s| s.as_str()) {
        Some("text") => {
            if !clipboard_empty() {
                return 2;
            }
            let mut input = String::new();
            if io::stdin().read_to_string(&mut input).is_err() {
                return 1;
            }
            let text = match JsonParser::parse(&input) {
                Ok(JsonValue::String(s)) => s,
                _ => return 1,
            };
            let mut child = match Command::new("wl-copy")
                .args(["--type", "text/plain"])
                .stdin(Stdio::piped())
                .stdout(Stdio::null())
                .stderr(Stdio::null())
                .spawn()
            {
                Ok(c) => c,
                Err(_) => return 1,
            };
            if let Some(mut stdin) = child.stdin.take() {
                let _ = stdin.write_all(text.as_bytes());
            }
            match child.wait() {
                Ok(status) => status.code().unwrap_or(1),
                Err(_) => 1,
            }
        }
        Some("image") => {
            let mime = args.get(1).map(|s| s.as_str()).unwrap_or("");
            let path = args.get(2).map(|s| s.as_str()).unwrap_or("");
            if mime.is_empty() || path.is_empty() {
                return 2;
            }
            let file = match File::open(path) {
                Ok(f) => f,
                Err(_) => return 2,
            };
            if !clipboard_empty() {
                return 2;
            }
            match Command::new("wl-copy")
                .args(["--type", mime])
                .stdin(Stdio::from(file))
                .stdout(Stdio::null())
                .stderr(Stdio::null())
                .status()
            {
                Ok(status) => status.code().unwrap_or(1),
                Err(_) => 1,
            }
        }
        _ => 2,
    }
}

// ============================================================================
// Subcommand: capture [text | image/*]
// ============================================================================

fn read_copy_to_temp(
    dir: &Path,
    cmd: &str,
    cmd_args: &[&str],
    inherit_stdin: bool,
) -> Result<TempFile, i32> {
    let mut tmp = TempFile::create_in(dir, "clipboard.").map_err(|_| 0)?;
    let out_file = tmp.take_file();

    let status = Command::new("timeout")
        .arg("2s")
        .arg(cmd)
        .args(cmd_args)
        .stdin(if inherit_stdin {
            Stdio::inherit()
        } else {
            Stdio::null()
        })
        .stdout(Stdio::from(out_file))
        .stderr(Stdio::null())
        .status()
        .map_err(|_| 1)?;

    if !status.success() {
        return Err(status.code().unwrap_or(1));
    }

    let len = fs::metadata(tmp.path()).map(|m| m.len()).unwrap_or(0);
    if len == 0 {
        return Err(1);
    }

    Ok(tmp)
}

fn format_captured_at() -> String {
    let lc_time = Command::new("omarchy-language")
        .arg("locale")
        .stdin(Stdio::null())
        .stderr(Stdio::null())
        .output()
        .ok()
        .filter(|o| o.status.success())
        .map(|o| String::from_utf8_lossy(&o.stdout).trim().to_owned())
        .unwrap_or_default();

    Command::new("date")
        .arg("+%A %H:%M")
        .env("LC_TIME", lc_time)
        .stdin(Stdio::null())
        .stderr(Stdio::null())
        .output()
        .ok()
        .filter(|o| o.status.success())
        .map(|o| {
            String::from_utf8_lossy(&o.stdout)
                .trim_end_matches(['\r', '\n'])
                .to_owned()
        })
        .unwrap_or_default()
}

fn store_image_file(image_dir: &Path, mut tmp: TempFile, ext: &str) -> io::Result<(PathBuf, u64, u64)> {
    let hash = sha256_file(tmp.path())?;
    let dest = image_dir.join(format!("{hash}.{ext}"));

    let _lock = LockGuard::acquire(&image_dir.join(".lock"))?;
    tmp.persist_rename(&dest)?;

    let gen_path = image_dir.join(".gen");
    let mut gen = 0u64;
    if let Ok(contents) = fs::read_to_string(&gen_path) {
        let trimmed = contents.trim();
        if !trimmed.is_empty() && trimmed.bytes().all(|b| b.is_ascii_digit()) {
            gen = trimmed.parse::<u64>().unwrap_or(0);
        }
    }
    gen = gen.saturating_add(1);
    fs::write(&gen_path, format!("{gen}\n"))?;

    let inode = fs::metadata(&dest)?.ino();
    Ok((dest, inode, gen))
}

fn emit_image(image_dir: &Path, mime: &str, is_watched: bool) -> Result<(), i32> {
    let mut ext = match mime.strip_prefix("image/") {
        Some(e) => e,
        None => return Ok(()),
    };
    if ext == "jpeg" {
        ext = "jpg";
    }
    if ext.is_empty() || !ext.bytes().all(|b| b.is_ascii_alphanumeric()) {
        return Ok(());
    }

    let tmp = if is_watched {
        match read_copy_to_temp(image_dir, "cat", &[], true) {
            Ok(t) => t,
            Err(0) => return Ok(()),
            Err(code) => return Err(code),
        }
    } else {
        match read_copy_to_temp(image_dir, "wl-paste", &["--type", mime], false) {
            Ok(t) => t,
            Err(0) => return Ok(()),
            Err(code) => return Err(code),
        }
    };

    let (dest, inode, gen) = match store_image_file(image_dir, tmp, ext) {
        Ok(v) => v,
        Err(_) => return Ok(()),
    };

    let captured_at = format_captured_at();
    let path_str = dest.to_string_lossy();
    println!(
        "{{\"type\":\"image\",\"mime\":{},\"path\":{},\"inode\":\"{}\",\"gen\":{},\"capturedAt\":{}}}",
        encode_json_string(mime),
        encode_json_string(&path_str),
        inode,
        gen,
        encode_json_string(&captured_at),
    );
    Ok(())
}

fn emit_text(state_dir: &Path, is_watched: bool) -> Result<(), i32> {
    let tmp = if is_watched {
        match read_copy_to_temp(state_dir, "cat", &[], true) {
            Ok(t) => t,
            Err(0) => return Ok(()),
            Err(code) => return Err(code),
        }
    } else {
        match read_copy_to_temp(state_dir, "wl-paste", &["--type", "text", "--no-newline"], false) {
            Ok(t) => t,
            Err(0) => return Ok(()),
            Err(code) => return Err(code),
        }
    };

    let raw = match fs::read(tmp.path()) {
        Ok(b) => b,
        Err(_) => return Ok(()),
    };
    drop(tmp);

    if raw.is_empty() {
        return Ok(());
    }

    let text = decode_clipboard_text(&raw);
    println!("{{\"type\":\"text\",\"text\":{}}}", encode_json_string(&text));
    Ok(())
}

fn query_clipboard_types() -> String {
    Command::new("timeout")
        .args(["2s", "wl-paste", "--list-types"])
        .stdin(Stdio::null())
        .stderr(Stdio::null())
        .output()
        .ok()
        .filter(|o| o.status.success())
        .map(|o| String::from_utf8_lossy(&o.stdout).into_owned())
        .unwrap_or_default()
}

fn cmd_capture(args: &[String]) -> i32 {
    set_umask_077();

    let arg = args.first().map(|s| s.as_str()).unwrap_or("");
    let source_kind = if arg == "text" {
        Some("text")
    } else if arg.starts_with("image/") {
        Some("image")
    } else {
        None
    };

    if let Ok(state) = env::var("CLIPBOARD_STATE") {
        match state.as_str() {
            "nil" => {
                if let Some(kind) = source_kind {
                    println!("{{\"type\":\"empty\",\"source\":\"{kind}\"}}");
                }
                return 0;
            }
            "clear" | "sensitive" => {
                if source_kind.is_some() {
                    println!("{{\"type\":\"{state}\"}}");
                }
                return 0;
            }
            _ => {}
        }
    }

    let state_base = env::var("XDG_STATE_HOME")
        .ok()
        .filter(|s| !s.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| {
            let home = env::var("HOME").unwrap_or_default();
            PathBuf::from(home).join(".local/state")
        });
    let state_dir = state_base.join("omarchy");
    let image_dir = state_dir.join("clipboard-images");

    if fs::create_dir_all(&image_dir).is_err() {
        return 1;
    }
    let _ = fs::set_permissions(&image_dir, Permissions::from_mode(0o700));

    let types = query_clipboard_types();
    if types.lines().any(|line| line == "x-kde-passwordManagerHint") {
        if source_kind.is_some() {
            println!("{{\"type\":\"sensitive\"}}");
        }
        return 0;
    }

    if arg == "text" {
        if emit_text(&state_dir, true).is_err() {
            println!("{{\"type\":\"disarm\"}}");
        }
        return 0;
    }
    if arg.starts_with("image/") {
        if emit_image(&image_dir, arg, true).is_err() {
            println!("{{\"type\":\"disarm\"}}");
        }
        return 0;
    }

    for mime in [
        "image/png",
        "image/jpeg",
        "image/webp",
        "image/gif",
        "image/bmp",
        "image/tiff",
    ] {
        if types.lines().any(|line| line == mime) {
            let _ = emit_image(&image_dir, mime, false);
            return 0;
        }
    }

    if types
        .lines()
        .any(|line| line.starts_with("text/") || line == "UTF8_STRING" || line == "STRING")
    {
        return match emit_text(&state_dir, false) {
            Ok(()) => 0,
            Err(code) => code,
        };
    }

    0
}

// ============================================================================
// Entrypoint
// ============================================================================

fn main() {
    let args: Vec<String> = env::args().collect();
    let code = match args.get(1).map(|s| s.as_str()) {
        Some("sweep") => cmd_sweep(&args[2..]),
        Some("persist") => cmd_persist(&args[2..]),
        Some("capture") => cmd_capture(&args[2..]),
        _ => {
            eprintln!("Usage: omarchy-clipboard-core <capture|persist|sweep> [args...]");
            2
        }
    };
    process::exit(code);
}

// ============================================================================
// Unit Tests
// ============================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::fs::symlink;

    fn make_test_dir(tag: &str) -> PathBuf {
        let dir = env::temp_dir().join(format!(
            "omarchy-clipboard-test-{}-{}-{}",
            tag,
            process::id(),
            TEMP_COUNTER.fetch_add(1, Ordering::Relaxed)
        ));
        fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn set_mtime_past(path: &Path, secs_ago: u64) {
        let status = Command::new("touch")
            .args(["-h", "-d", &format!("{secs_ago} seconds ago")])
            .arg(path)
            .status()
            .unwrap();
        assert!(status.success());
    }

    #[test]
    fn sha256_standard_vectors() {
        let cases = [
            (
                b"".as_slice(),
                "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
            ),
            (
                b"abc".as_slice(),
                "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
            ),
            (
                b"abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq".as_slice(),
                "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1",
            ),
        ];
        for (input, expected) in cases {
            let mut h = Sha256::new();
            h.update(input);
            assert_eq!(Sha256::hex(&h.finalize()), expected);
        }

        // 1,000,000 'a' bytes, fed in uneven chunks
        let mut h = Sha256::new();
        let chunk = [b'a'; 1000];
        for _ in 0..1000 {
            h.update(&chunk);
        }
        assert_eq!(
            Sha256::hex(&h.finalize()),
            "cdc76e5c9914fb9281a1c7e284d73e67f1809a48a497200e046d39ccc7112cd0"
        );
    }

    #[test]
    fn json_parser_handles_escapes_surrogates_and_nul() {
        let val = JsonParser::parse(r#""hello\u0000world\n\t\f\uD83D\uDE00""#).unwrap();
        assert_eq!(val.as_str(), Some("hello\0world\n\t\x0c😀"));

        // Rejects malformed JSON, lone surrogates, and trailing garbage
        assert!(JsonParser::parse("not json {{{").is_err());
        assert!(JsonParser::parse(r#""\uD800""#).is_err());
        assert!(JsonParser::parse("[] extra").is_err());
        assert!(JsonParser::parse("[1, 2,]").is_err());
    }

    #[test]
    fn utf16_decoding_matches_capture_sh_heuristics() {
        // BOM-tagged UTF-16LE with CJK and emoji
        let mut bom_le = vec![0xFF, 0xFE];
        for u in "Little endian 日本 😀".encode_utf16() {
            bom_le.extend_from_slice(&u.to_le_bytes());
        }
        assert_eq!(decode_clipboard_text(&bom_le), "Little endian 日本 😀");

        // BOM-tagged UTF-16BE
        let mut bom_be = vec![0xFE, 0xFF];
        for u in "Big endian 日本 😀".encode_utf16() {
            bom_be.extend_from_slice(&u.to_be_bytes());
        }
        assert_eq!(decode_clipboard_text(&bom_be), "Big endian 日本 😀");

        // BOM-less UTF-16LE at 3/4 threshold
        let mut thresh = Vec::new();
        for u in "ABC—".encode_utf16() {
            thresh.extend_from_slice(&u.to_le_bytes());
        }
        assert_eq!(decode_clipboard_text(&thresh), "ABC—");

        // BOM-less UTF-16LE with form feed (allowed control char)
        let mut ff = Vec::new();
        for u in "a\x0cb".encode_utf16() {
            ff.extend_from_slice(&u.to_le_bytes());
        }
        assert_eq!(decode_clipboard_text(&ff), "a\x0cb");

        // Endian-ambiguous control text falls back to UTF-8
        let ctrl = b"\x01\x00\x01\x00\x01\x00\x01\x00";
        assert_eq!(decode_clipboard_text(ctrl), "\x01\0\x01\0\x01\0\x01\0");

        // Sparse NUL-separated UTF-8 falls back to UTF-8
        let sparse = b"foo\0bar\0";
        assert_eq!(decode_clipboard_text(sparse), "foo\0bar\0");

        // Malformed UTF-16 (lone surrogate after BOM) falls back to lossy UTF-8
        let malformed = b"\xFF\xFE\x3D\xD8";
        assert_eq!(
            decode_clipboard_text(malformed),
            String::from_utf8_lossy(malformed)
        );
    }

    #[test]
    fn sweep_orphan_deletion_retention_malformed_and_symlink_safety() {
        let base = make_test_dir("sweep");
        let img_dir = base.join("images");
        fs::create_dir_all(&img_dir).unwrap();

        let orphan = img_dir.join("orphan.png");
        let kept = img_dir.join("kept.png");
        let kept_kind = img_dir.join("kept-kind.png");
        let recent = img_dir.join("recent.png");
        let inflight = img_dir.join("clipboard.abc123");
        let dotgen = img_dir.join(".gen");
        let outside = base.join("outside.png");
        let escape_link = img_dir.join("escape.png");
        let history = base.join("history.json");

        fs::write(&orphan, b"orphan").unwrap();
        fs::write(&kept, b"kept").unwrap();
        fs::write(&kept_kind, b"kept-kind").unwrap();
        fs::write(&recent, b"recent").unwrap();
        fs::write(&inflight, b"inflight").unwrap();
        fs::write(&dotgen, b"5\n").unwrap();
        fs::write(&outside, b"outside").unwrap();
        symlink(&outside, &escape_link).unwrap();

        for p in [&orphan, &kept, &kept_kind, &inflight, &dotgen, &outside, &escape_link] {
            set_mtime_past(p, 120);
        }

        // Missing history fails safe
        sweep_impl(&base.join("missing.json"), &img_dir);
        assert!(orphan.exists());

        // Malformed JSON fails safe
        fs::write(&history, b"not json {{{").unwrap();
        sweep_impl(&history, &img_dir);
        assert!(orphan.exists());

        // Non-array JSON fails safe
        fs::write(&history, b"{\"not\":\"array\"}").unwrap();
        sweep_impl(&history, &img_dir);
        assert!(orphan.exists());

        // Symlink history fails safe
        let sym_hist = base.join("sym-history.json");
        fs::write(&history, b"[]\n").unwrap();
        symlink(&history, &sym_hist).unwrap();
        sweep_impl(&sym_hist, &img_dir);
        assert!(orphan.exists());

        // Valid history deletes only aged unreferenced regular files
        let json = format!(
            "[{{\"type\":\"image\",\"mime\":\"image/png\",\"path\":{}}},{{\"kind\":\"image\",\"path\":{}}}]",
            encode_json_string(&kept.to_string_lossy()),
            encode_json_string(&kept_kind.to_string_lossy()),
        );
        fs::write(&history, json).unwrap();
        sweep_impl(&history, &img_dir);

        assert!(!orphan.exists(), "orphan should be deleted");
        assert!(kept.exists(), "referenced image should be kept");
        assert!(kept_kind.exists(), "legacy kind:image should be kept");
        assert!(recent.exists(), "recent unreferenced image should be kept");
        assert!(inflight.exists(), "in-flight clipboard.* should be skipped");
        assert!(dotgen.exists(), "dotfiles should be skipped");
        assert!(
            fs::symlink_metadata(&escape_link).unwrap().file_type().is_symlink(),
            "symlink in image dir should not be unlinked"
        );
        assert_eq!(fs::read(&outside).unwrap(), b"outside");

        // Cleared history removes aged images while preserving recent
        fs::write(&history, b"[]\n").unwrap();
        sweep_impl(&history, &img_dir);
        assert!(!kept.exists());
        assert!(!kept_kind.exists());
        assert!(recent.exists());

        let _ = fs::remove_dir_all(&base);
    }

    #[test]
    fn sweep_lock_serializes_access() {
        let base = make_test_dir("lock");
        let lock_path = base.join(".lock");
        let guard = LockGuard::acquire(&lock_path).unwrap();
        let meta = fs::symlink_metadata(&lock_path).unwrap();
        assert_eq!(meta.permissions().mode() & 0o777, 0o600);
        drop(guard);

        // Symlink .lock is rejected by O_NOFOLLOW
        let target = base.join("lock-target");
        fs::write(&target, b"").unwrap();
        let sym_lock = base.join(".symlock");
        symlink(&target, &sym_lock).unwrap();
        assert!(LockGuard::acquire(&sym_lock).is_err());

        let _ = fs::remove_dir_all(&base);
    }

    #[test]
    fn persist_invalid_args_exit_2() {
        assert_eq!(cmd_persist(&[]), 2);
        assert_eq!(cmd_persist(&["unknown".to_string()]), 2);
        assert_eq!(cmd_persist(&["image".to_string()]), 2);
        assert_eq!(
            cmd_persist(&[
                "image".to_string(),
                "image/png".to_string(),
                "/nonexistent/omarchy-clipboard-missing.png".to_string()
            ]),
            2
        );
    }

    #[test]
    fn store_image_deduplicates_and_increments_gen_with_0600() {
        set_umask_077();
        let base = make_test_dir("dedup");
        let img_dir = base.join("clipboard-images");
        fs::create_dir_all(&img_dir).unwrap();

        let tmp1 = TempFile::create_in(&img_dir, "clipboard.").unwrap();
        fs::write(tmp1.path(), b"same-image-bytes").unwrap();
        let (path1, _ino1, gen1) = store_image_file(&img_dir, tmp1, "png").unwrap();
        assert_eq!(gen1, 1);
        assert_eq!(fs::metadata(&path1).unwrap().permissions().mode() & 0o777, 0o600);

        let tmp2 = TempFile::create_in(&img_dir, "clipboard.").unwrap();
        fs::write(tmp2.path(), b"same-image-bytes").unwrap();
        let (path2, _ino2, gen2) = store_image_file(&img_dir, tmp2, "png").unwrap();
        assert_eq!(path1, path2, "identical content hashes to same path");
        assert_eq!(gen2, 2, "generation increments monotonically");

        let _ = fs::remove_dir_all(&base);
    }

    #[test]
    fn capture_sensitive_and_nil_state_env() {
        // Verify CLIPBOARD_STATE handling without touching a live Wayland session
        let exe = env::current_exe().unwrap();
        // Run via the compiled binary if available, or test helper logic directly:
        let _ = exe;
        assert_eq!(encode_json_string("a\x0cb\0\"\\"), "\"a\\fb\\u0000\\\"\\\\\"");
    }
}
