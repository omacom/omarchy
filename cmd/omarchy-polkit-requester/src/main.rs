use std::env;
use std::fs::{self, File, OpenOptions};
use std::io::{self, Read, Write};
use std::path::{Path, PathBuf};

#[cfg(unix)]
use std::os::unix::fs::OpenOptionsExt;

type Agent = (&'static str, &'static str);

// Hard upper bound on reading a single /proc virtual file to avoid unbounded
// allocations on pathological inputs.
const MAX_PROC_READ: u64 = 4 * 1024 * 1024;

#[cfg(all(target_os = "linux", target_arch = "x86_64"))]
const O_NOFOLLOW: i32 = 0o400000;

#[cfg(all(target_os = "linux", target_arch = "aarch64"))]
const O_NOFOLLOW: i32 = 0o100000;

#[cfg(all(
    unix,
    not(all(
        target_os = "linux",
        any(target_arch = "x86_64", target_arch = "aarch64")
    ))
))]
const O_NOFOLLOW: i32 = 0;

const ENV_AGENTS: &[(&str, bool, Agent)] = &[
    ("CLAUDECODE=1", true, ("claude", "Claude")),
    ("AI_AGENT=claude-code", false, ("claude", "Claude")),
    ("ANTIGRAVITY_AGENT=1", true, ("agy", "Antigravity")),
    ("OPENCODE=1", true, ("opencode", "OpenCode")),
    ("CURSOR_AGENT=1", true, ("cursor", "Cursor")),
];

fn lookup_agent(name: &str) -> Option<Agent> {
    match name {
        "claude" => Some(("claude", "Claude")),
        "codex" => Some(("codex", "Codex")),
        "agy" => Some(("agy", "Antigravity")),
        "grok" => Some(("grok", "Grok")),
        "opencode" => Some(("opencode", "OpenCode")),
        "cursor-agent" => Some(("cursor", "Cursor")),
        "copilot" => Some(("copilot", "Copilot")),
        "hermes" => Some(("hermes", "Hermes")),
        "kimi" => Some(("kimi", "Kimi")),
        "qwen" => Some(("qwen", "Qwen")),
        "devin" => Some(("devin", "Devin")),
        "muse" => Some(("muse", "Muse")),
        "dsh" => Some(("deepseek", "DeepSeek")),
        "mcode" => Some(("minimax", "MiniMax")),
        _ => None,
    }
}

fn is_interpreter(comm: &str) -> bool {
    matches!(comm, "node" | "bun" | "deno" | "python" | "python3")
}

fn open_nofollow(path: &Path) -> io::Result<File> {
    let mut opts = OpenOptions::new();
    opts.read(true);
    #[cfg(unix)]
    {
        if O_NOFOLLOW != 0 {
            opts.custom_flags(O_NOFOLLOW);
        } else if fs::symlink_metadata(path)?.file_type().is_symlink() {
            return Err(io::Error::new(
                io::ErrorKind::InvalidInput,
                "refusing to follow symlink",
            ));
        }
    }
    opts.open(path)
}

fn read_bytes(path: &Path) -> Option<Vec<u8>> {
    let file = open_nofollow(path).ok()?;
    let mut buf = Vec::new();
    file.take(MAX_PROC_READ).read_to_end(&mut buf).ok()?;
    Some(buf)
}

fn read_text(path: &Path) -> String {
    match read_bytes(path) {
        Some(bytes) => String::from_utf8_lossy(&bytes).into_owned(),
        None => String::new(),
    }
}

fn nul_fields(path: &Path) -> Vec<String> {
    let data = match read_bytes(path) {
        Some(d) if !d.is_empty() => d,
        _ => return Vec::new(),
    };
    let trimmed = data.strip_suffix(&[0]).unwrap_or(&data);
    trimmed
        .split(|&b| b == 0)
        .map(|part| String::from_utf8_lossy(part).into_owned())
        .collect()
}

fn posix_basename(path: &str) -> &str {
    path.rsplit('/').next().unwrap_or(path)
}

fn runs_shown(pdir: &Path, shown: &str) -> bool {
    let argv = nul_fields(&pdir.join("cmdline"));
    let mut i = 1usize;
    while i < argv.len() {
        if argv[i] == "--" {
            i += 1;
            break;
        }
        if argv[i] == "--user" || argv[i] == "-u" {
            i += 2;
        } else if argv[i].starts_with("--") {
            i += 1;
        } else {
            break;
        }
    }
    if i >= argv.len() {
        return false;
    }

    let program = &argv[i];
    let mut rest = String::new();
    for arg in &argv[i + 1..] {
        rest.push(' ');
        rest.push_str(arg);
    }

    if program.starts_with('/') {
        let mut full = String::with_capacity(program.len() + rest.len());
        full.push_str(program);
        full.push_str(&rest);
        let raw = full.as_bytes();
        if raw.len() > 80 {
            let mut truncated = Vec::with_capacity(80);
            truncated.extend_from_slice(&raw[..38]);
            truncated.extend_from_slice(b" ... ");
            truncated.extend_from_slice(&raw[raw.len() - 37..]);
            return String::from_utf8_lossy(&truncated) == shown;
        }
        return full == shown;
    }

    let clean = program.strip_prefix("./").unwrap_or(program);
    let mut bare = String::with_capacity(1 + clean.len() + rest.len());
    bare.push('/');
    bare.push_str(clean);
    bare.push_str(&rest);

    if let Some(prefix) = shown.strip_suffix(&bare) {
        if !prefix.contains(' ') {
            return true;
        }
    }

    let raw_shown = shown.as_bytes();
    if raw_shown.len() != 80 || &raw_shown[38..43] != b" ... " {
        return false;
    }

    let shown_exe = shown.split_once(' ').map_or(shown, |(head, _)| head);
    let mut slash_clean = String::with_capacity(1 + clean.len());
    slash_clean.push('/');
    slash_clean.push_str(clean);
    if !shown_exe.ends_with(&slash_clean) {
        return false;
    }

    let bare_bytes = bare.as_bytes();
    let bare_tail = if bare_bytes.len() > 37 {
        &bare_bytes[bare_bytes.len() - 37..]
    } else {
        bare_bytes
    };
    raw_shown.ends_with(bare_tail)
}

fn real_uid(pdir: &Path) -> Option<u32> {
    let text = read_text(&pdir.join("status"));
    for line in text.lines() {
        if line.starts_with("Uid:") {
            let mut parts = line.split_whitespace();
            let _label = parts.next();
            return parts
                .next()
                .filter(|s| !s.is_empty() && s.bytes().all(|b| b.is_ascii_digit()))
                .and_then(|s| s.parse::<u32>().ok());
        }
    }
    None
}

fn current_uid() -> Option<u32> {
    real_uid(Path::new("/proc/self"))
}

fn parent_pid(pdir: &Path) -> Option<u32> {
    let stat = read_text(&pdir.join("stat"));
    let end = stat.rfind(") ")?;
    let mut fields = stat[end + 2..].split_whitespace();
    let _state = fields.next()?;
    let ppid = fields.next()?;
    if !ppid.is_empty() && ppid.bytes().all(|b| b.is_ascii_digit()) {
        ppid.parse::<u32>().ok()
    } else {
        None
    }
}

fn agent_of(proc_root: &Path, pid: u32) -> Option<Agent> {
    let first = parent_pid(&proc_root.join(pid.to_string())).filter(|&p| p != 0)?;
    let mut cur = first;
    for _ in 0..64 {
        if cur <= 1 {
            break;
        }
        let pdir = proc_root.join(cur.to_string());
        let comm_raw = read_text(&pdir.join("comm"));
        let comm = comm_raw.trim();
        if comm.is_empty() {
            break;
        }
        if let Some(agent) = lookup_agent(comm) {
            return Some(agent);
        }
        if is_interpreter(comm) {
            let argv = nul_fields(&pdir.join("cmdline"));
            if argv.len() >= 2 {
                if let Some(agent) = lookup_agent(posix_basename(&argv[1])) {
                    return Some(agent);
                }
            }
        }
        let nxt = match parent_pid(&pdir) {
            Some(n) if n != 0 && n != cur => n,
            _ => break,
        };
        cur = nxt;
    }

    for entry in nul_fields(&proc_root.join(first.to_string()).join("environ")) {
        for &(needle, exact, agent) in ENV_AGENTS {
            let matched = if exact {
                entry == needle
            } else {
                entry.starts_with(needle)
            };
            if matched {
                return Some(agent);
            }
        }
    }
    None
}

fn resolve_assets_dir() -> PathBuf {
    if let Some(omarchy_path) = env::var_os("OMARCHY_PATH").filter(|v| !v.is_empty()) {
        return PathBuf::from(omarchy_path).join("shell/plugins/agents/assets");
    }
    if let Ok(exe) = env::current_exe() {
        let resolved = fs::canonicalize(&exe).unwrap_or(exe);
        for ancestor in resolved.ancestors().skip(1).take(6) {
            let candidate = ancestor.join("shell/plugins/agents/assets");
            if candidate.is_dir() {
                return candidate;
            }
        }
    }
    PathBuf::from("/usr/share/omarchy/shell/plugins/agents/assets")
}

#[derive(PartialEq, Eq)]
enum MatchState {
    Empty,
    One(Option<Agent>),
    Multiple,
}

impl MatchState {
    fn insert(&mut self, value: Option<Agent>) {
        match *self {
            MatchState::Empty => *self = MatchState::One(value),
            MatchState::One(prev) if prev == value => {}
            MatchState::One(_) | MatchState::Multiple => *self = MatchState::Multiple,
        }
    }
}

fn find_requester(proc_root: &Path, uid: u32, shown: &str, assets_dir: &Path) -> Option<String> {
    if shown.is_empty() {
        return None;
    }

    let entries = fs::read_dir(proc_root).ok()?;
    let mut found = MatchState::Empty;

    for entry in entries.flatten() {
        let name_os = entry.file_name();
        let Some(name) = name_os.to_str() else {
            continue;
        };
        if name.is_empty() || !name.bytes().all(|b| b.is_ascii_digit()) {
            continue;
        }
        let Ok(pid) = name.parse::<u32>() else {
            continue;
        };
        let Ok(ft) = entry.file_type() else {
            continue;
        };
        if !ft.is_dir() {
            continue;
        }

        let pdir = entry.path();
        if read_text(&pdir.join("comm")).trim() == "pkexec"
            && real_uid(&pdir) == Some(uid)
            && runs_shown(&pdir, shown)
        {
            found.insert(agent_of(proc_root, pid));
            if found == MatchState::Multiple {
                return None;
            }
        }
    }

    if let MatchState::One(Some((mark, name))) = found {
        let has_light = u8::from(assets_dir.join(format!("{mark}-light.svg")).is_file());
        return Some(format!("{mark}\t{name}\t{has_light}\n"));
    }

    None
}

fn main() {
    let shown = match env::args_os().nth(1) {
        Some(arg) if !arg.is_empty() => arg.to_string_lossy().into_owned(),
        _ => return,
    };

    let proc_root = env::var_os("OMARCHY_PROC_ROOT")
        .filter(|v| !v.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("/proc"));

    let Some(uid) = current_uid() else {
        return;
    };

    let assets_dir = resolve_assets_dir();
    if let Some(line) = find_requester(&proc_root, uid, &shown, &assets_dir) {
        let _ = io::stdout().write_all(line.as_bytes());
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::process::Command;
    use std::sync::atomic::{AtomicU64, Ordering};

    static TMP_COUNTER: AtomicU64 = AtomicU64::new(0);

    struct TempDir(PathBuf);

    impl TempDir {
        fn new(label: &str) -> Self {
            let id = TMP_COUNTER.fetch_add(1, Ordering::Relaxed);
            let dir = env::temp_dir().join(format!(
                "omarchy-polkit-requester-test-{}-{}-{}",
                std::process::id(),
                label,
                id
            ));
            let _ = fs::remove_dir_all(&dir);
            fs::create_dir_all(&dir).expect("create temp dir");
            TempDir(dir)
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

    fn write_proc(
        root: &Path,
        pid: u32,
        ppid: u32,
        comm: &str,
        uid: u32,
        args: &[&str],
        environ: &[&str],
    ) {
        let pdir = root.join(pid.to_string());
        fs::create_dir_all(&pdir).expect("mkdir proc pid");
        fs::write(pdir.join("comm"), format!("{comm}\n")).expect("write comm");
        fs::write(pdir.join("stat"), format!("{pid} ({comm}) S {ppid} 0 0\n")).expect("write stat");
        fs::write(
            pdir.join("status"),
            format!("Name:\t{comm}\nUid:\t{uid}\t0\t0\t0\n"),
        )
        .expect("write status");
        let mut cmdline = Vec::new();
        cmdline.extend_from_slice(comm.as_bytes());
        cmdline.push(0);
        for arg in args {
            cmdline.extend_from_slice(arg.as_bytes());
            cmdline.push(0);
        }
        fs::write(pdir.join("cmdline"), cmdline).expect("write cmdline");
        let mut env_bytes = Vec::new();
        for entry in environ {
            env_bytes.extend_from_slice(entry.as_bytes());
            env_bytes.push(0);
        }
        fs::write(pdir.join("environ"), env_bytes).expect("write environ");
    }

    fn repo_root() -> PathBuf {
        PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .parent()
            .and_then(Path::parent)
            .expect("repo root")
            .to_path_buf()
    }

    fn assets_dir() -> PathBuf {
        repo_root().join("shell/plugins/agents/assets")
    }

    fn run_python_requester(proc_root: &Path, shown: &str) -> Option<String> {
        let script = repo_root().join("shell/plugins/polkit/requester.py");
        let output = Command::new("python3")
            .arg(&script)
            .arg(shown)
            .env("OMARCHY_PROC_ROOT", proc_root)
            .output()
            .ok()?;
        assert!(
            output.status.success(),
            "requester.py failed: {}",
            String::from_utf8_lossy(&output.stderr)
        );
        Some(String::from_utf8_lossy(&output.stdout).into_owned())
    }

    fn assert_matches_python(proc_root: &Path, uid: u32, shown: &str, expected: Option<&str>) {
        let rust_out = find_requester(proc_root, uid, shown, &assets_dir());
        assert_eq!(
            rust_out.as_deref(),
            expected,
            "Rust output mismatch for {shown:?}"
        );
        if let Some(py_out) = run_python_requester(proc_root, shown) {
            let rust_str = rust_out.as_deref().unwrap_or("");
            assert_eq!(
                rust_str, py_out,
                "Rust vs Python byte-for-byte mismatch for {shown:?}"
            );
        }
    }

    #[test]
    fn truncated_long_command_under_claude() {
        let tmp = TempDir::new("long");
        let uid = current_uid().expect("current uid");
        let args = [
            "--disable-internal-agent",
            "/usr/bin/pacman",
            "-S",
            "--noconfirm",
            "valkey",
            "redis-cli",
            "sidekiq-dashboard",
            "postgresql-libs",
        ];
        write_proc(tmp.path(), 100, 1, "claude", uid, &[], &[]);
        write_proc(tmp.path(), 101, 100, "bash", uid, &[], &[]);
        write_proc(tmp.path(), 102, 101, "pkexec", uid, &args, &[]);

        let full =
            "/usr/bin/pacman -S --noconfirm valkey redis-cli sidekiq-dashboard postgresql-libs";
        let shown = format!("{} ... {}", &full[..38], &full[full.len() - 37..]);
        assert_matches_python(tmp.path(), uid, &shown, Some("claude\tClaude\t0\n"));
    }

    #[test]
    fn terminal_pkexec_returns_none() {
        let tmp = TempDir::new("terminal");
        let uid = current_uid().expect("current uid");
        write_proc(tmp.path(), 100, 1, "foot", uid, &[], &[]);
        write_proc(tmp.path(), 101, 100, "bash", uid, &[], &[]);
        write_proc(tmp.path(), 102, 101, "pkexec", uid, &["/usr/bin/true"], &[]);
        assert_matches_python(tmp.path(), uid, "/usr/bin/true", None);
    }

    #[test]
    fn env_agent_and_bare_program_matching() {
        let tmp = TempDir::new("env");
        let uid = current_uid().expect("current uid");
        write_proc(tmp.path(), 100, 1, "node", uid, &[], &[]);
        write_proc(
            tmp.path(),
            101,
            100,
            "bash",
            uid,
            &[],
            &["PATH=/usr/bin", "CLAUDECODE=1"],
        );
        write_proc(tmp.path(), 102, 101, "pkexec", uid, &["true"], &[]);

        assert_matches_python(
            tmp.path(),
            uid,
            "/usr/local/bin/true",
            Some("claude\tClaude\t0\n"),
        );
        assert_matches_python(tmp.path(), uid, "/usr/bin/echo /usr/local/bin/true", None);
    }

    #[test]
    fn interpreter_wrapped_agent_and_double_dash() {
        let tmp = TempDir::new("interp");
        let uid = current_uid().expect("current uid");
        write_proc(
            tmp.path(),
            100,
            1,
            "node",
            uid,
            &["/usr/bin/copilot", "--stdio"],
            &[],
        );
        write_proc(
            tmp.path(),
            101,
            100,
            "pkexec",
            uid,
            &["--", "/usr/bin/true"],
            &[],
        );
        assert_matches_python(
            tmp.path(),
            uid,
            "/usr/bin/true",
            Some("copilot\tCopilot\t1\n"),
        );
    }

    #[test]
    fn user_flag_and_uid_filtering_and_disagreement() {
        let tmp = TempDir::new("uid");
        let uid = current_uid().expect("current uid");
        let other_uid = uid.saturating_add(1);
        write_proc(tmp.path(), 100, 1, "claude", uid, &[], &[]);
        write_proc(
            tmp.path(),
            101,
            100,
            "pkexec",
            uid,
            &["-u", "root", "/usr/bin/true"],
            &[],
        );
        write_proc(tmp.path(), 200, 1, "codex", uid, &[], &[]);
        write_proc(
            tmp.path(),
            201,
            200,
            "pkexec",
            uid,
            &["--user", "root", "/usr/bin/pacman", "-Syu"],
            &[],
        );
        write_proc(tmp.path(), 300, 1, "grok", other_uid, &[], &[]);
        write_proc(
            tmp.path(),
            301,
            300,
            "pkexec",
            other_uid,
            &["/usr/bin/pacman", "-Syu"],
            &[],
        );

        assert_matches_python(
            tmp.path(),
            uid,
            "/usr/bin/pacman -Syu",
            Some("codex\tCodex\t1\n"),
        );
        assert_matches_python(
            tmp.path(),
            uid,
            "/usr/bin/true",
            Some("claude\tClaude\t0\n"),
        );

        // Add disagreeing pkexec for /usr/bin/true
        write_proc(tmp.path(), 400, 1, "foot", uid, &[], &[]);
        write_proc(tmp.path(), 401, 400, "pkexec", uid, &["/usr/bin/true"], &[]);
        assert_matches_python(tmp.path(), uid, "/usr/bin/true", None);
    }

    #[test]
    fn multiline_and_parentheses_in_stat_comm() {
        let tmp = TempDir::new("multiline");
        let uid = current_uid().expect("current uid");
        let script = "for f in /sys/devices/system/cpu/cpu*/cpufreq/boost; do\n  [ -w \"$f\" ] && echo 1 > \"$f\"\ndone";
        write_proc(tmp.path(), 100, 1, "agy", uid, &[], &[]);
        // Parent with spaces and ')' in comm inside stat
        let p101 = tmp.path().join("101");
        fs::create_dir_all(&p101).unwrap();
        fs::write(p101.join("comm"), "sh (wrapper)\n").unwrap();
        fs::write(p101.join("stat"), "101 (sh (wrapper)) S 100 0 0\n").unwrap();
        fs::write(p101.join("status"), format!("Uid:\t{uid}\t0\t0\t0\n")).unwrap();
        fs::write(p101.join("cmdline"), b"sh\0").unwrap();
        fs::write(p101.join("environ"), b"").unwrap();
        write_proc(
            tmp.path(),
            102,
            101,
            "pkexec",
            uid,
            &["/usr/bin/sh", "-c", script],
            &[],
        );

        let full = format!("/usr/bin/sh -c {script}");
        let raw = full.as_bytes();
        let shown = format!(
            "{} ... {}",
            String::from_utf8_lossy(&raw[..38]),
            String::from_utf8_lossy(&raw[raw.len() - 37..])
        );
        assert_matches_python(tmp.path(), uid, &shown, Some("agy\tAntigravity\t1\n"));
    }

    #[test]
    fn non_utf8_and_vanished_entries_never_panic() {
        let tmp = TempDir::new("nonutf8");
        let uid = current_uid().expect("current uid");
        let pdir = tmp.path().join("999");
        fs::create_dir_all(&pdir).unwrap();
        fs::write(pdir.join("comm"), b"pkexec\n").unwrap();
        fs::write(pdir.join("status"), format!("Uid:\t{uid}\t0\t0\t0\n")).unwrap();
        fs::write(pdir.join("stat"), b"999 (pkexec) S 998 0 0\n").unwrap();
        // Invalid UTF-8 bytes in cmdline and environ
        fs::write(
            pdir.join("cmdline"),
            b"pkexec\0/usr/bin/tool\0\xff\xfe\xfd\0",
        )
        .unwrap();
        // Parent 998 is missing (vanished)
        assert_eq!(
            find_requester(tmp.path(), uid, "/usr/bin/tool", &assets_dir()),
            None
        );

        // Non-UTF-8 in parent environ with valid prefix
        let p998 = tmp.path().join("998");
        fs::create_dir_all(&p998).unwrap();
        fs::write(p998.join("comm"), b"bash\n").unwrap();
        fs::write(p998.join("stat"), b"998 (bash) S 1 0 0\n").unwrap();
        fs::write(
            p998.join("environ"),
            b"BAD=\xff\xfe\0AI_AGENT=claude-code-v2\0",
        )
        .unwrap();
        assert_eq!(
            find_requester(
                tmp.path(),
                uid,
                "/usr/bin/tool \u{FFFD}\u{FFFD}\u{FFFD}",
                &assets_dir()
            ),
            Some("claude\tClaude\t0\n".to_string())
        );
    }

    #[cfg(unix)]
    #[test]
    fn symlink_proc_files_are_not_followed() {
        use std::os::unix::fs::symlink;

        let tmp = TempDir::new("symlink");
        let uid = current_uid().expect("current uid");
        let decoy = tmp.path().join("decoy-comm");
        fs::write(&decoy, "pkexec\n").unwrap();

        let pdir = tmp.path().join("500");
        fs::create_dir_all(&pdir).unwrap();
        symlink(&decoy, pdir.join("comm")).unwrap();
        fs::write(pdir.join("status"), format!("Uid:\t{uid}\t0\t0\t0\n")).unwrap();
        fs::write(pdir.join("stat"), "500 (pkexec) S 1 0 0\n").unwrap();
        fs::write(pdir.join("cmdline"), b"pkexec\0/usr/bin/true\0").unwrap();

        assert_eq!(read_text(&pdir.join("comm")), "");
        assert_eq!(
            find_requester(tmp.path(), uid, "/usr/bin/true", &assets_dir()),
            None
        );
    }

    #[test]
    fn live_proc_current_pid_parity_with_python() {
        let uid = current_uid().expect("current uid");
        assert_matches_python(
            Path::new("/proc"),
            uid,
            "/usr/bin/__omarchy_nonexistent_test__",
            None,
        );
    }
}
