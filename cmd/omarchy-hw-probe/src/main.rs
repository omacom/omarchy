use std::env;
use std::ffi::{OsStr, OsString};
use std::fs;
use std::os::unix::ffi::OsStrExt;
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode, Stdio};

fn main() -> ExitCode {
    let mut args = env::args_os();
    let _prog = args.next();
    let Some(subcmd) = args.next() else {
        eprintln!("Usage: omarchy-hw-probe-core <subcommand> [args...]");
        return ExitCode::from(2);
    };
    let rest: Vec<OsString> = args.collect();

    let code = match subcmd.as_bytes() {
        b"match" => cmd_match(&rest),
        b"match-device-tree" => cmd_match_device_tree(&rest),
        b"pci" => cmd_pci(&rest),
        b"laptop" => cmd_laptop(),
        b"intel" => cmd_intel(),
        b"nvidia" => cmd_nvidia(),
        b"nvidia-gsp" => cmd_nvidia_gsp(),
        b"nvidia-without-gsp" => cmd_nvidia_without_gsp(),
        b"amd-gfx6-8" => cmd_amd_gfx6_8(),
        b"intel-vaapi-driver" => cmd_intel_vaapi_driver(),
        b"tpm2" => cmd_tpm2(),
        b"asus-rog" => cmd_asus_rog(),
        _ => {
            eprintln!(
                "Error: unknown subcommand: {}",
                subcmd.to_string_lossy()
            );
            2
        }
    };

    ExitCode::from(code)
}

/// Read effective UID from `/proc/self/status` without libc or unsafe code.
/// Fails closed (returns 0 / root) if unreadable so fixture overrides are never
/// trusted when privilege status is uncertain.
fn effective_uid() -> u32 {
    let Ok(status) = fs::read_to_string("/proc/self/status") else {
        return 0;
    };
    for line in status.lines() {
        if let Some(rest) = line.strip_prefix("Uid:") {
            let mut fields = rest.split_ascii_whitespace();
            let _real = fields.next();
            if let Some(eff) = fields.next() {
                if let Ok(uid) = eff.parse::<u32>() {
                    return uid;
                }
            }
        }
    }
    0
}

fn env_non_empty(name: &str) -> Option<OsString> {
    env::var_os(name).filter(|v| !v.is_empty())
}

fn env_path_or(name: &str, default: &str) -> PathBuf {
    env_non_empty(name)
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from(default))
}

fn unprivileged_env_path_or(name: &str, default: &str) -> PathBuf {
    if effective_uid() != 0 {
        if let Some(v) = env_non_empty(name) {
            return PathBuf::from(v);
        }
    }
    PathBuf::from(default)
}

fn trim_trailing_newlines(mut b: &[u8]) -> &[u8] {
    while let Some(&last) = b.last() {
        if last == b'\n' || last == b'\r' {
            b = &b[..b.len() - 1];
        } else {
            break;
        }
    }
    b
}

fn read_trimmed_bytes(path: &Path) -> Option<Vec<u8>> {
    let data = fs::read(path).ok()?;
    let trimmed = trim_trailing_newlines(&data);
    Some(trimmed.to_vec())
}

fn strip_0x_prefix(b: &[u8]) -> &[u8] {
    if b.len() >= 2 && b[0] == b'0' && (b[1] == b'x' || b[1] == b'X') {
        &b[2..]
    } else {
        b
    }
}

fn parse_hex_0x(b: &[u8]) -> Option<u32> {
    if b.len() < 3 || b[0] != b'0' || (b[1] != b'x' && b[1] != b'X') {
        return None;
    }
    let digits = &b[2..];
    if !digits.iter().all(|c| c.is_ascii_hexdigit()) {
        return None;
    }
    let s = std::str::from_utf8(digits).ok()?;
    u32::from_str_radix(s, 16).ok()
}

// ---------------------------------------------------------------------------
// 1. match (omarchy-hw-match)
// ---------------------------------------------------------------------------

#[derive(Debug, Clone)]
enum Atom {
    Any,
    Literal(u8),
    Class { negated: bool, bitmap: [bool; 256] },
}

impl Atom {
    fn matches(&self, byte: u8) -> bool {
        let lower = byte.to_ascii_lowercase();
        match self {
            Atom::Any => true,
            Atom::Literal(b) => lower == *b,
            Atom::Class { negated, bitmap } => bitmap[lower as usize] != *negated,
        }
    }
}

#[derive(Debug, Clone)]
struct BrePiece {
    atom: Atom,
    star: bool,
}

#[derive(Debug, Clone)]
struct SimpleBre {
    anchor_start: bool,
    anchor_end: bool,
    pieces: Vec<BrePiece>,
}

/// Compile a POSIX BRE pattern into a linear-time NFA representation.
/// Returns `None` for exotic GNU BRE constructs (`\(`, `\{`, `\|`, `\+`, `\?`,
/// backreferences, POSIX character classes `[[:...:]]`, or malformed brackets),
/// signaling the caller to delegate to `LC_ALL=C grep -qi`.
fn compile_simple_bre(pattern: &[u8]) -> Option<SimpleBre> {
    let mut i = 0;
    let len = pattern.len();
    let mut anchor_start = false;
    let mut anchor_end = false;

    if i < len && pattern[i] == b'^' {
        anchor_start = true;
        i += 1;
    }

    let mut pieces: Vec<BrePiece> = Vec::new();
    while i < len {
        let b = pattern[i];
        if b == b'$' && i + 1 == len {
            anchor_end = true;
            break;
        }

        let atom = match b {
            b'.' => {
                i += 1;
                Atom::Any
            }
            b'\\' => {
                if i + 1 >= len {
                    // Trailing lone backslash is invalid in BRE; let grep decide.
                    return None;
                }
                let next = pattern[i + 1];
                match next {
                    b'(' | b')' | b'{' | b'}' | b'|' | b'+' | b'?' | b'<' | b'>' | b'b' | b'B'
                    | b'w' | b'W' | b's' | b'S' | b'`' | b'\'' | b'1'..=b'9' => {
                        return None;
                    }
                    _ => {
                        i += 2;
                        Atom::Literal(next.to_ascii_lowercase())
                    }
                }
            }
            b'[' => {
                let (atom, next_i) = parse_bracket_expr(pattern, i)?;
                i = next_i;
                atom
            }
            _ => {
                i += 1;
                Atom::Literal(b.to_ascii_lowercase())
            }
        };

        let mut star = false;
        while i < len && pattern[i] == b'*' {
            star = true;
            i += 1;
        }
        pieces.push(BrePiece { atom, star });
    }

    Some(SimpleBre {
        anchor_start,
        anchor_end,
        pieces,
    })
}

fn parse_bracket_expr(pattern: &[u8], start: usize) -> Option<(Atom, usize)> {
    let len = pattern.len();
    let mut i = start + 1;
    if i >= len {
        return None;
    }
    let mut negated = false;
    if pattern[i] == b'^' {
        negated = true;
        i += 1;
    }
    let mut bitmap = [false; 256];
    let mut first = true;
    while i < len {
        let b = pattern[i];
        if b == b']' && !first {
            return Some((Atom::Class { negated, bitmap }, i + 1));
        }
        first = false;
        // Bail on POSIX character classes/collating symbols like [[:alpha:]]
        if b == b'[' && i + 1 < len && matches!(pattern[i + 1], b':' | b'.' | b'=') {
            return None;
        }
        if i + 2 < len && pattern[i + 1] == b'-' && pattern[i + 2] != b']' {
            let lo = b;
            let hi = pattern[i + 2];
            if lo > hi {
                return None;
            }
            for c in lo..=hi {
                bitmap[c.to_ascii_lowercase() as usize] = true;
            }
            i += 3;
        } else {
            bitmap[b.to_ascii_lowercase() as usize] = true;
            i += 1;
        }
    }
    None
}

impl SimpleBre {
    fn is_match_line(&self, line: &[u8]) -> bool {
        let start_positions: std::ops::RangeInclusive<usize> = if self.anchor_start {
            0..=0
        } else {
            0..=line.len()
        };

        for start in start_positions {
            if self.matches_from(line, start) {
                return true;
            }
        }
        false
    }

    fn matches_from(&self, line: &[u8], start: usize) -> bool {
        let m = self.pieces.len();
        let mut states = vec![false; m + 1];
        states[0] = true;
        self.expand_epsilons(&mut states);

        if !self.anchor_end && states[m] {
            return true;
        }

        let mut next = vec![false; m + 1];
        for &ch in &line[start..] {
            next.fill(false);
            let mut any_active = false;
            for (idx, piece) in self.pieces.iter().enumerate() {
                if !states[idx] {
                    continue;
                }
                if piece.atom.matches(ch) {
                    if piece.star {
                        next[idx] = true;
                    } else {
                        next[idx + 1] = true;
                    }
                    any_active = true;
                }
            }
            if !any_active {
                return false;
            }
            self.expand_epsilons(&mut next);
            if !self.anchor_end && next[m] {
                return true;
            }
            std::mem::swap(&mut states, &mut next);
        }

        states[m]
    }

    fn expand_epsilons(&self, states: &mut [bool]) {
        for (idx, piece) in self.pieces.iter().enumerate() {
            if states[idx] && piece.star {
                states[idx + 1] = true;
            }
        }
    }
}

fn match_dmi_dir(pattern: &OsStr, dmi_dir: &Path) -> u8 {
    let files = [dmi_dir.join("product_name"), dmi_dir.join("product_family")];

    if let Some(re) = compile_simple_bre(pattern.as_bytes()) {
        let mut any_read_err = false;
        for file in &files {
            match fs::read(file) {
                Ok(data) => {
                    if data.is_empty() {
                        continue;
                    }
                    let mut slice = data.as_slice();
                    if slice.last() == Some(&b'\n') {
                        slice = &slice[..slice.len() - 1];
                    }
                    for line in slice.split(|&b| b == b'\n') {
                        if re.is_match_line(line) {
                            return 0;
                        }
                    }
                }
                Err(_) => {
                    any_read_err = true;
                }
            }
        }
        return if any_read_err { 2 } else { 1 };
    }

    // Fallback for exotic GNU BRE constructs so parity with `LC_ALL=C grep -qi` is 100%.
    match Command::new("grep")
        .env("LC_ALL", "C")
        .arg("-qi")
        .arg("--")
        .arg(pattern)
        .arg(&files[0])
        .arg(&files[1])
        .stdin(Stdio::null())
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status()
    {
        Ok(status) => status.code().unwrap_or(2) as u8,
        Err(_) => 2,
    }
}

fn cmd_match(args: &[OsString]) -> u8 {
    let pattern = args.first().map(|s| s.as_os_str()).unwrap_or(OsStr::new(""));
    let dmi_dir = unprivileged_env_path_or("OMARCHY_DMI_ID_PATH", "/sys/class/dmi/id");
    match_dmi_dir(pattern, &dmi_dir)
}

// ---------------------------------------------------------------------------
// 2. match-device-tree (omarchy-hw-match-device-tree)
// ---------------------------------------------------------------------------

fn match_device_tree_sources(sources: &[PathBuf], wanted: &[OsString]) -> u8 {
    if wanted.is_empty() {
        return 1;
    }

    let mut data: Option<Vec<u8>> = None;
    for source in sources {
        if let Ok(bytes) = fs::read(source) {
            data = Some(bytes);
            break;
        }
    }
    let Some(bytes) = data else {
        return 1;
    };
    if bytes.is_empty() {
        return 1;
    }

    let slice = if bytes.last() == Some(&0) {
        &bytes[..bytes.len() - 1]
    } else {
        bytes.as_slice()
    };

    for entry in slice.split(|&b| b == 0) {
        for w in wanted {
            if entry.eq_ignore_ascii_case(w.as_bytes()) {
                return 0;
            }
        }
    }
    1
}

fn cmd_match_device_tree(args: &[OsString]) -> u8 {
    let mut sources: Vec<PathBuf> = Vec::new();
    let euid = effective_uid();
    let proc_root = env_non_empty("OMARCHY_PROC_ROOT");
    let sys_root = env_non_empty("OMARCHY_SYS_ROOT");
    let image_root = env_non_empty("OMARCHY_IMAGE_ROOT");

    if euid != 0 && (proc_root.is_some() || sys_root.is_some() || image_root.is_some()) {
        if let Some(p) = proc_root {
            sources.push(PathBuf::from(p).join("device-tree/compatible"));
        }
        if let Some(s) = sys_root {
            sources.push(PathBuf::from(s).join("firmware/devicetree/base/compatible"));
        }
    } else {
        sources.push(PathBuf::from("/proc/device-tree/compatible"));
        sources.push(PathBuf::from("/sys/firmware/devicetree/base/compatible"));
    }

    match_device_tree_sources(&sources, args)
}

// ---------------------------------------------------------------------------
// 3. pci (omarchy-hw-pci)
// ---------------------------------------------------------------------------

fn pci_match_in(pci_dir: &Path, args: &[OsString]) -> u8 {
    let mut idx = 0;
    let mut classes: Vec<Vec<u8>> = Vec::new();

    if args.first().map(|a| a.as_bytes()) == Some(b"--class") {
        if args.len() < 2 {
            return 2;
        }
        for part in args[1].as_bytes().split(|&b| b == b',') {
            let mut lower: Vec<u8> = part.iter().map(|b| b.to_ascii_lowercase()).collect();
            if lower.starts_with(b"0x") {
                lower.drain(0..2);
            }
            classes.push(lower);
        }
        idx = 2;
    }

    if idx >= args.len() {
        return 2;
    }

    let targets: Vec<Vec<u8>> = args[idx..]
        .iter()
        .map(|s| s.as_bytes().iter().map(|b| b.to_ascii_lowercase()).collect())
        .collect();

    let Ok(entries) = fs::read_dir(pci_dir) else {
        return 1;
    };

    for entry in entries.flatten() {
        let dev_path = entry.path();
        let (Some(raw_vendor), Some(raw_device)) = (
            read_trimmed_bytes(&dev_path.join("vendor")),
            read_trimmed_bytes(&dev_path.join("device")),
        ) else {
            continue;
        };

        if !classes.is_empty() {
            let Some(raw_class) = read_trimmed_bytes(&dev_path.join("class")) else {
                continue;
            };
            let class_hex: Vec<u8> = strip_0x_prefix(&raw_class)
                .iter()
                .map(|b| b.to_ascii_lowercase())
                .collect();
            if !classes.iter().any(|prefix| class_hex.starts_with(prefix)) {
                continue;
            }
        }

        let vendor: Vec<u8> = strip_0x_prefix(&raw_vendor)
            .iter()
            .map(|b| b.to_ascii_lowercase())
            .collect();
        let dev_id: Vec<u8> = strip_0x_prefix(&raw_device)
            .iter()
            .map(|b| b.to_ascii_lowercase())
            .collect();

        for spec in &targets {
            if let Some(colon) = spec.iter().position(|&b| b == b':') {
                let (spec_v, spec_d) = (&spec[..colon], &spec[colon + 1..]);
                if spec_v == vendor.as_slice() && (spec_d == b"*" || spec_d == dev_id.as_slice()) {
                    return 0;
                }
            }
        }
    }

    1
}

fn cmd_pci(args: &[OsString]) -> u8 {
    let pci_dir = env_path_or("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices");
    pci_match_in(&pci_dir, args)
}

// ---------------------------------------------------------------------------
// 4. laptop (omarchy-hw-laptop)
// ---------------------------------------------------------------------------

fn laptop_check(acpi_lid: &Path, input_class: &Path, dmi_chassis: &Path) -> u8 {
    // 1. ACPI lid switch
    if let Ok(entries) = fs::read_dir(acpi_lid) {
        for entry in entries.flatten() {
            if entry.path().join("state").exists() {
                return 0;
            }
        }
    }

    // 2. Input device SW_LID (bit 0 of the last hex word in capabilities/sw)
    if let Ok(entries) = fs::read_dir(input_class) {
        for entry in entries.flatten() {
            let sw_path = entry.path().join("capabilities/sw");
            let Ok(content) = fs::read_to_string(&sw_path) else {
                continue;
            };
            let Some(first_line) = content.lines().next() else {
                continue;
            };
            let Some(word) = first_line.split_ascii_whitespace().last() else {
                continue;
            };
            if !word.is_empty() && word.bytes().all(|b| b.is_ascii_hexdigit()) {
                let last_nibble = word.as_bytes()[word.len() - 1];
                let val = match last_nibble {
                    b'0'..=b'9' => last_nibble - b'0',
                    b'a'..=b'f' => last_nibble - b'a' + 10,
                    b'A'..=b'F' => last_nibble - b'A' + 10,
                    _ => 0,
                };
                if (val & 1) != 0 {
                    return 0;
                }
            }
        }
    }

    // 3. DMI chassis type
    if let Ok(content) = fs::read_to_string(dmi_chassis) {
        if let Some(first_line) = content.lines().next() {
            match first_line.trim_matches(|c| c == ' ' || c == '\t' || c == '\r') {
                "8" | "9" | "10" | "14" | "30" | "31" | "32" => return 0,
                _ => {}
            }
        }
    }

    1
}

fn cmd_laptop() -> u8 {
    let acpi_lid = env_path_or("OMARCHY_ACPI_LID_PATH", "/proc/acpi/button/lid");
    let input_class = env_path_or("OMARCHY_INPUT_CLASS_PATH", "/sys/class/input");
    let dmi_chassis = env_path_or("OMARCHY_DMI_CHASSIS_TYPE_PATH", "/sys/class/dmi/id/chassis_type");
    laptop_check(&acpi_lid, &input_class, &dmi_chassis)
}

// ---------------------------------------------------------------------------
// 5. intel (omarchy-hw-intel)
// ---------------------------------------------------------------------------

fn intel_cpu_check(cpuinfo_path: &Path) -> u8 {
    let Ok(bytes) = fs::read(cpuinfo_path) else {
        return 1;
    };
    for line in bytes.split(|&b| b == b'\n') {
        if line.windows(9).any(|w| w == b"vendor_id") {
            if let Some(colon) = line.iter().position(|&b| b == b':') {
                let value: Vec<u8> = line[colon + 1..]
                    .iter()
                    .copied()
                    .filter(|&b| b != b' ' && b != b'\r')
                    .collect();
                return if value == b"GenuineIntel" { 0 } else { 1 };
            }
            return 1;
        }
    }
    1
}

fn cmd_intel() -> u8 {
    let cpuinfo = unprivileged_env_path_or("OMARCHY_CPUINFO_PATH", "/proc/cpuinfo");
    intel_cpu_check(&cpuinfo)
}

// ---------------------------------------------------------------------------
// 6-8. nvidia / nvidia-gsp / nvidia-without-gsp
// ---------------------------------------------------------------------------

fn nvidia_check(pci_dir: &Path, filter: impl Fn(u32) -> bool, need_device_id: bool) -> u8 {
    let Ok(entries) = fs::read_dir(pci_dir) else {
        return 1;
    };
    for entry in entries.flatten() {
        let dev = entry.path();
        let Some(vendor) = read_trimmed_bytes(&dev.join("vendor")) else {
            continue;
        };
        if vendor != b"0x10de" {
            continue;
        }
        let Some(class) = read_trimmed_bytes(&dev.join("class")) else {
            continue;
        };
        if !class.starts_with(b"0x03") {
            continue;
        }
        if !need_device_id {
            return 0;
        }
        let Some(raw_dev) = read_trimmed_bytes(&dev.join("device")) else {
            continue;
        };
        if let Some(id) = parse_hex_0x(&raw_dev) {
            if filter(id) {
                return 0;
            }
        }
    }
    1
}

fn cmd_nvidia() -> u8 {
    let pci_dir = env_path_or("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices");
    nvidia_check(&pci_dir, |_| true, false)
}

fn cmd_nvidia_gsp() -> u8 {
    let pci_dir = env_path_or("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices");
    nvidia_check(&pci_dir, |id| id >= 0x1e00, true)
}

fn cmd_nvidia_without_gsp() -> u8 {
    let pci_dir = env_path_or("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices");
    nvidia_check(&pci_dir, |id| (0x1340..0x1e00).contains(&id), true)
}

// ---------------------------------------------------------------------------
// 9. amd-gfx6-8 (omarchy-hw-amd-gfx6-8)
// ---------------------------------------------------------------------------

fn amd_gfx6_8_check(pci_dir: &Path) -> u8 {
    const RANGES: &[(u32, u32)] = &[
        (0x1304, 0x131d),
        (0x6600, 0x666f),
        (0x6780, 0x683f),
        (0x6900, 0x699f),
        (0x6fdf, 0x6fdf),
        (0x7300, 0x730f),
        (0x9830, 0x98e4),
    ];

    let Ok(entries) = fs::read_dir(pci_dir) else {
        return 1;
    };
    for entry in entries.flatten() {
        let dev = entry.path();
        let (Some(vendor), Some(class), Some(raw_dev)) = (
            read_trimmed_bytes(&dev.join("vendor")),
            read_trimmed_bytes(&dev.join("class")),
            read_trimmed_bytes(&dev.join("device")),
        ) else {
            continue;
        };
        if vendor != b"0x1002" || !class.starts_with(b"0x03") {
            continue;
        }
        let Ok(driver_target) = fs::read_link(dev.join("driver")) else {
            continue;
        };
        if !driver_target.as_os_str().as_bytes().ends_with(b"/amdgpu") {
            continue;
        }
        let Some(id) = parse_hex_0x(&raw_dev) else {
            continue;
        };
        if RANGES.iter().any(|&(lo, hi)| id >= lo && id <= hi) {
            return 0;
        }
    }
    1
}

fn cmd_amd_gfx6_8() -> u8 {
    let pci_dir = env_path_or("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices");
    amd_gfx6_8_check(&pci_dir)
}

// ---------------------------------------------------------------------------
// 10. intel-vaapi-driver (omarchy-hw-intel-vaapi-driver)
// ---------------------------------------------------------------------------

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum IntelVaapiPkg {
    Ihd,
    I965,
}

fn classify_intel_vaapi(raw_dev: &[u8]) -> Option<IntelVaapiPkg> {
    let n = parse_hex_0x(raw_dev)?;

    // CherryView / Braswell (Gen 8 Atom): i965 only, not iHD.
    if (0x22b0..=0x22b3).contains(&n) {
        return Some(IntelVaapiPkg::I965);
    }
    // GM45 and 4 Series (G45/G43/G41/Q45/B43)
    if (0x2a40..=0x2a4f).contains(&n) || (0x2e00..=0x2e9f).contains(&n) {
        return Some(IntelVaapiPkg::I965);
    }
    // Ironlake, Sandy Bridge, Ivy Bridge, Bay Trail (0x0f31-0x0f33 only)
    if (0x0040..=0x004f).contains(&n)
        || (0x0100..=0x016f).contains(&n)
        || (0x0f31..=0x0f33).contains(&n)
    {
        return Some(IntelVaapiPkg::I965);
    }
    // Haswell (0x04xx / 0x0axx / 0x0cxx / 0x0dxx up to 0x0d2f)
    if (0x0400..=0x042f).contains(&n)
        || (0x0a00..=0x0a2f).contains(&n)
        || (0x0c00..=0x0c2f).contains(&n)
        || (0x0d00..=0x0d2f).contains(&n)
    {
        return Some(IntelVaapiPkg::I965);
    }
    // Broadwell
    if (0x1600..=0x16ff).contains(&n) {
        return Some(IntelVaapiPkg::Ihd);
    }
    // Broxton 0x0a84
    if n == 0x0a84 {
        return Some(IntelVaapiPkg::Ihd);
    }
    // Pre-Broadwell leftovers above 0x1600: neither package
    if (0x2500..=0x29ff).contains(&n)
        || (0x2a00..=0x2a1f).contains(&n)
        || (0x3500..=0x35ff).contains(&n)
        || (0x4100..=0x41ff).contains(&n)
        || (0x8100..=0x81ff).contains(&n)
        || (0xa000..=0xa0ff).contains(&n)
    {
        return None;
    }
    // Skylake and later
    if n >= 0x1900 {
        return Some(IntelVaapiPkg::Ihd);
    }
    None
}

fn intel_vaapi_packages(pci_dir: &Path) -> (bool, bool) {
    let mut need_ihd = false;
    let mut need_i965 = false;

    let Ok(entries) = fs::read_dir(pci_dir) else {
        return (false, false);
    };

    for entry in entries.flatten() {
        let dev = entry.path();
        let (Some(vendor), Some(class), Some(raw_dev)) = (
            read_trimmed_bytes(&dev.join("vendor")),
            read_trimmed_bytes(&dev.join("class")),
            read_trimmed_bytes(&dev.join("device")),
        ) else {
            continue;
        };
        if vendor != b"0x8086" || !class.starts_with(b"0x03") {
            continue;
        }
        match classify_intel_vaapi(&raw_dev) {
            Some(IntelVaapiPkg::Ihd) => need_ihd = true,
            Some(IntelVaapiPkg::I965) => need_i965 = true,
            None => {}
        }
    }
    (need_ihd, need_i965)
}

fn cmd_intel_vaapi_driver() -> u8 {
    let pci_dir = env_path_or("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices");
    let (need_ihd, need_i965) = intel_vaapi_packages(&pci_dir);
    if need_ihd {
        println!("intel-media-driver");
    }
    if need_i965 {
        println!("libva-intel-driver");
    }
    if !need_ihd && !need_i965 {
        1
    } else {
        0
    }
}

// ---------------------------------------------------------------------------
// 11. tpm2 (omarchy-hw-tpm2)
// ---------------------------------------------------------------------------

fn dir_has_tpmrm(dir: &Path) -> bool {
    let Ok(entries) = fs::read_dir(dir) else {
        return false;
    };
    entries
        .flatten()
        .any(|e| e.file_name().as_bytes().starts_with(b"tpmrm"))
}

fn tpm2_check(tpmrm_class: &Path, dev_path: &Path) -> u8 {
    if dir_has_tpmrm(tpmrm_class) || dir_has_tpmrm(dev_path) {
        0
    } else {
        1
    }
}

fn cmd_tpm2() -> u8 {
    let tpmrm_class = env_path_or("OMARCHY_TPMRM_CLASS_PATH", "/sys/class/tpmrm");
    let dev_path = env_path_or("OMARCHY_DEV_PATH", "/dev");
    tpm2_check(&tpmrm_class, &dev_path)
}

// ---------------------------------------------------------------------------
// 12. asus-rog (omarchy-hw-asus-rog)
// ---------------------------------------------------------------------------

fn asus_rog_check(dmi_dir: &Path) -> u8 {
    let Ok(vendor_bytes) = fs::read(dmi_dir.join("sys_vendor")) else {
        return 1;
    };
    let mut trimmed = vendor_bytes.as_slice();
    while trimmed.last() == Some(&b'\n') {
        trimmed = &trimmed[..trimmed.len() - 1];
    }
    if trimmed != b"ASUSTeK COMPUTER INC." {
        return 1;
    }
    let Ok(family_bytes) = fs::read(dmi_dir.join("product_family")) else {
        return 1;
    };
    if family_bytes.windows(3).any(|w| w == b"ROG") {
        0
    } else {
        1
    }
}

fn cmd_asus_rog() -> u8 {
    let dmi_dir = unprivileged_env_path_or("OMARCHY_DMI_ID_PATH", "/sys/class/dmi/id");
    asus_rog_check(&dmi_dir)
}

// ---------------------------------------------------------------------------
// Pure-Rust unit tests (run in `cargo test --locked` with zero external crates)
// ---------------------------------------------------------------------------

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::fs::symlink;
    use std::sync::atomic::{AtomicU64, Ordering};

    static COUNTER: AtomicU64 = AtomicU64::new(0);

    struct TempDir(PathBuf);

    impl TempDir {
        fn new(tag: &str) -> Self {
            let n = COUNTER.fetch_add(1, Ordering::Relaxed);
            let dir = env::temp_dir().join(format!(
                "omarchy-hw-probe-test-{}-{}-{}",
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

    fn write_file(path: &Path, content: &[u8]) {
        if let Some(parent) = path.parent() {
            fs::create_dir_all(parent).unwrap();
        }
        fs::write(path, content).unwrap();
    }

    #[test]
    fn test_dmi_match_literals_and_bre() {
        let tmp = TempDir::new("dmi");
        write_file(&tmp.path().join("product_name"), b"MacBookPro12,1\n");
        write_file(&tmp.path().join("product_family"), b"21N2 ThinkPad\n");

        assert_eq!(match_dmi_dir(OsStr::new("macbookpro"), tmp.path()), 0);
        assert_eq!(match_dmi_dir(OsStr::new("^MacBookPro12,1$"), tmp.path()), 0);
        assert_eq!(match_dmi_dir(OsStr::new("^MacBookPro12,2$"), tmp.path()), 1);
        assert_eq!(match_dmi_dir(OsStr::new("^21N[12]"), tmp.path()), 0);
        assert_eq!(match_dmi_dir(OsStr::new("^21N[34]"), tmp.path()), 1);
        assert_eq!(match_dmi_dir(OsStr::new("think.*pad"), tmp.path()), 0);
        assert_eq!(match_dmi_dir(OsStr::new("XPS"), tmp.path()), 1);
    }

    #[test]
    fn test_dmi_match_missing_files() {
        let tmp = TempDir::new("dmi-missing");
        assert_eq!(match_dmi_dir(OsStr::new("anything"), tmp.path()), 2);

        write_file(&tmp.path().join("product_name"), b"Surface\n");
        // Matches product_name even when product_family is absent
        assert_eq!(match_dmi_dir(OsStr::new("surface"), tmp.path()), 0);
        // No match + missing product_family -> exit 2 (parity with grep)
        assert_eq!(match_dmi_dir(OsStr::new("other"), tmp.path()), 2);
    }

    #[test]
    fn test_device_tree_match() {
        let tmp = TempDir::new("dt");
        let dt = tmp.path().join("compatible");
        write_file(&dt, b"microsoft,denali-oled\0microsoft,denali\0qcom,x1e80100\0");

        let sources = vec![dt];
        assert_eq!(
            match_device_tree_sources(&sources, &[OsString::from("MICROSOFT,Denali-OLED")]),
            0
        );
        assert_eq!(
            match_device_tree_sources(&sources, &[OsString::from("qcom,x1e80100")]),
            0
        );
        assert_eq!(
            match_device_tree_sources(&sources, &[OsString::from("denali-oled")]),
            1
        );
        assert_eq!(
            match_device_tree_sources(&sources, &[OsString::from("")]),
            1
        );
        assert_eq!(match_device_tree_sources(&sources, &[]), 1);
    }

    #[test]
    fn test_pci_match() {
        let tmp = TempDir::new("pci");
        let dev = tmp.path().join("0000:00:1f.3");
        write_file(&dev.join("vendor"), b"0x8086\n");
        write_file(&dev.join("device"), b"0x51c8\n");
        write_file(&dev.join("class"), b"0x040380\n");

        assert_eq!(
            pci_match_in(
                tmp.path(),
                &[
                    OsString::from("--class"),
                    OsString::from("040100,040380"),
                    OsString::from("8086:*"),
                ]
            ),
            0
        );
        assert_eq!(
            pci_match_in(tmp.path(), &[OsString::from("8086:51C8")]),
            0
        );
        assert_eq!(
            pci_match_in(
                tmp.path(),
                &[
                    OsString::from("--class"),
                    OsString::from("0300"),
                    OsString::from("8086:*"),
                ]
            ),
            1
        );
        assert_eq!(pci_match_in(tmp.path(), &[]), 2);
        assert_eq!(pci_match_in(tmp.path(), &[OsString::from("--class")]), 2);
    }

    #[test]
    fn test_laptop_detection() {
        let tmp = TempDir::new("laptop");
        let lid = tmp.path().join("lid");
        let input = tmp.path().join("input");
        let chassis = tmp.path().join("chassis_type");
        fs::create_dir_all(&lid).unwrap();
        fs::create_dir_all(&input).unwrap();

        // Desktop chassis
        write_file(&chassis, b"3\n");
        assert_eq!(laptop_check(&lid, &input, &chassis), 1);

        // Laptop chassis fallback
        write_file(&chassis, b"10\n");
        assert_eq!(laptop_check(&lid, &input, &chassis), 0);

        // Input SW_LID bit 0
        write_file(&chassis, b"3\n");
        write_file(&input.join("input0/capabilities/sw"), b"0 1\n");
        assert_eq!(laptop_check(&lid, &input, &chassis), 0);

        // Input SW_LID bit 0 unset
        write_file(&input.join("input0/capabilities/sw"), b"0 2\n");
        assert_eq!(laptop_check(&lid, &input, &chassis), 1);

        // ACPI lid state exists
        write_file(&lid.join("LID0/state"), b"state:      open\n");
        assert_eq!(laptop_check(&lid, &input, &chassis), 0);
    }

    #[test]
    fn test_intel_cpu() {
        let tmp = TempDir::new("cpuinfo");
        let p = tmp.path().join("cpuinfo");
        write_file(&p, b"processor\t: 0\nvendor_id\t: GenuineIntel\n");
        assert_eq!(intel_cpu_check(&p), 0);

        write_file(&p, b"processor\t: 0\nvendor_id\t: AuthenticAMD\n");
        assert_eq!(intel_cpu_check(&p), 1);
    }

    #[test]
    fn test_nvidia_and_amd_and_vaapi() {
        let tmp = TempDir::new("gpus");
        let nv = tmp.path().join("0000:01:00.0");
        write_file(&nv.join("vendor"), b"0x10de\n");
        write_file(&nv.join("class"), b"0x030000\n");
        write_file(&nv.join("device"), b"0x2684\n");

        assert_eq!(nvidia_check(tmp.path(), |_| true, false), 0);
        assert_eq!(nvidia_check(tmp.path(), |id| id >= 0x1e00, true), 0);
        assert_eq!(
            nvidia_check(tmp.path(), |id| (0x1340..0x1e00).contains(&id), true),
            1
        );

        // Maxwell without GSP
        write_file(&nv.join("device"), b"0x13d8\n");
        assert_eq!(nvidia_check(tmp.path(), |id| id >= 0x1e00, true), 1);
        assert_eq!(
            nvidia_check(tmp.path(), |id| (0x1340..0x1e00).contains(&id), true),
            0
        );

        // AMD GFX6-8 on amdgpu
        let amd = tmp.path().join("0000:03:00.0");
        write_file(&amd.join("vendor"), b"0x1002\n");
        write_file(&amd.join("class"), b"0x030000\n");
        write_file(&amd.join("device"), b"0x67df\n");
        let drv = tmp.path().join("drivers/amdgpu");
        fs::create_dir_all(&drv).unwrap();
        symlink(&drv, amd.join("driver")).unwrap();
        assert_eq!(amd_gfx6_8_check(tmp.path()), 0);

        // Intel Haswell + Arc => both iHD and i965
        let igpu = tmp.path().join("0000:00:02.0");
        write_file(&igpu.join("vendor"), b"0x8086\n");
        write_file(&igpu.join("class"), b"0x030000\n");
        write_file(&igpu.join("device"), b"0x0416\n");
        let arc = tmp.path().join("0000:04:00.0");
        write_file(&arc.join("vendor"), b"0x8086\n");
        write_file(&arc.join("class"), b"0x030000\n");
        write_file(&arc.join("device"), b"0x56a5\n");
        assert_eq!(intel_vaapi_packages(tmp.path()), (true, true));
    }

    #[test]
    fn test_tpm2_and_asus_rog() {
        let tmp = TempDir::new("tpm-rog");
        let tpmrm = tmp.path().join("sys-tpmrm");
        let dev = tmp.path().join("dev");
        fs::create_dir_all(&tpmrm).unwrap();
        fs::create_dir_all(&dev).unwrap();
        assert_eq!(tpm2_check(&tpmrm, &dev), 1);
        write_file(&dev.join("tpmrm0"), b"");
        assert_eq!(tpm2_check(&tpmrm, &dev), 0);

        let dmi = tmp.path().join("dmi");
        write_file(&dmi.join("sys_vendor"), b"ASUSTeK COMPUTER INC.\n");
        write_file(&dmi.join("product_family"), b"ROG Flow Z13\n");
        assert_eq!(asus_rog_check(&dmi), 0);
        write_file(&dmi.join("product_family"), b"Zenbook\n");
        assert_eq!(asus_rog_check(&dmi), 1);
    }
}
