use std::collections::HashSet;
use std::env;
use std::ffi::{OsStr, OsString};
use std::fs::{self, DirEntry};
use std::io::{self, BufWriter, Write};
use std::os::unix::ffi::OsStrExt;
use std::path::{Path, PathBuf};
use std::process::ExitCode;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Mode {
    Pending,
    Plan,
}

fn is_migration_filename(name: &OsStr) -> bool {
    let bytes = name.as_bytes();
    bytes.len() > 3 && bytes[0] != b'.' && bytes.ends_with(b".sh")
}

/// Matches Bash `[[ -f $path ]]` (true for regular files and symlinks pointing
/// to regular files; false for directories, broken symlinks, FIFOs, etc.),
/// avoiding extra `stat(2)` calls when `d_type` already tells us the answer.
fn entry_is_regular_file(entry: &DirEntry) -> bool {
    match entry.file_type() {
        Ok(ft) if ft.is_file() => true,
        Ok(ft) if ft.is_dir() => false,
        _ => fs::metadata(entry.path())
            .map(|m| m.is_file())
            .unwrap_or(false),
    }
}

fn path_is_regular_file(path: &Path) -> bool {
    fs::metadata(path).map(|m| m.is_file()).unwrap_or(false)
}

enum StateIndex {
    Set(HashSet<OsString>),
    DirectStat,
}

fn load_state_index(state_dir: &Path) -> StateIndex {
    match fs::read_dir(state_dir) {
        Ok(entries) => {
            let mut applied = HashSet::new();
            for entry in entries.flatten() {
                let name = entry.file_name();
                if is_migration_filename(&name) && entry_is_regular_file(&entry) {
                    applied.insert(name);
                }
            }
            StateIndex::Set(applied)
        }
        Err(err)
            if matches!(
                err.kind(),
                io::ErrorKind::NotFound | io::ErrorKind::NotADirectory
            ) =>
        {
            StateIndex::Set(HashSet::new())
        }
        Err(_) => StateIndex::DirectStat,
    }
}

fn collect_pending(migrations_dir: &Path, state_dir: &Path) -> Vec<OsString> {
    let entries = match fs::read_dir(migrations_dir) {
        Ok(entries) => entries,
        Err(_) => return Vec::new(),
    };

    let state = load_state_index(state_dir);
    let mut pending = Vec::new();

    for entry in entries.flatten() {
        let name = entry.file_name();
        if !is_migration_filename(&name) {
            continue;
        }
        let already_applied = match &state {
            StateIndex::Set(set) => set.contains(&name),
            StateIndex::DirectStat => path_is_regular_file(&state_dir.join(&name)),
        };
        if already_applied {
            continue;
        }
        if entry_is_regular_file(&entry) {
            pending.push(name);
        }
    }

    pending.sort_unstable_by(|a, b| a.as_bytes().cmp(b.as_bytes()));
    pending
}

fn write_output(
    mode: Mode,
    migrations_dir: &Path,
    state_dir: &Path,
    pending: &[OsString],
    out: &mut impl Write,
) -> io::Result<()> {
    match mode {
        Mode::Pending => {
            for name in pending {
                out.write_all(name.as_bytes())?;
                out.write_all(b"\n")?;
            }
        }
        Mode::Plan => {
            for name in pending {
                let file_path = migrations_dir.join(name);
                let marker_path = state_dir.join(name);
                out.write_all(name.as_bytes())?;
                out.write_all(b"\t")?;
                out.write_all(file_path.as_os_str().as_bytes())?;
                out.write_all(b"\t")?;
                out.write_all(marker_path.as_os_str().as_bytes())?;
                out.write_all(b"\n")?;
            }
        }
    }
    out.flush()
}

fn parse_args<I>(mut args: I) -> Result<(Mode, PathBuf, PathBuf), &'static str>
where
    I: Iterator<Item = OsString>,
{
    let _prog = args.next();
    let mode_arg = args.next().ok_or("missing subcommand")?;
    let mode = match mode_arg.as_bytes() {
        b"pending" => Mode::Pending,
        b"plan" => Mode::Plan,
        _ => return Err("unknown subcommand"),
    };
    let migrations_dir = PathBuf::from(args.next().ok_or("missing migrations_dir")?);
    let state_dir = PathBuf::from(args.next().ok_or("missing state_dir")?);
    if args.next().is_some() {
        return Err("unexpected extra argument");
    }
    Ok((mode, migrations_dir, state_dir))
}

fn run(args: impl Iterator<Item = OsString>, out: &mut impl Write) -> Result<ExitCode, &'static str> {
    let (mode, migrations_dir, state_dir) = parse_args(args)?;
    let pending = collect_pending(&migrations_dir, &state_dir);
    if pending.is_empty() {
        return Ok(ExitCode::from(1));
    }
    if write_output(mode, &migrations_dir, &state_dir, &pending, out).is_err() {
        return Ok(ExitCode::from(1));
    }
    Ok(ExitCode::SUCCESS)
}

fn main() -> ExitCode {
    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());
    match run(env::args_os(), &mut out) {
        Ok(code) => code,
        Err(msg) => {
            let _ = writeln!(
                io::stderr(),
                "omarchy-migrate-core: {msg}\nUsage: omarchy-migrate-core <pending|plan> <migrations-dir> <state-dir>"
            );
            ExitCode::from(2)
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::ffi::OsStringExt;
    use std::os::unix::fs::symlink;
    use std::sync::atomic::{AtomicU64, Ordering};

    static COUNTER: AtomicU64 = AtomicU64::new(0);

    struct TempDir(PathBuf);

    impl TempDir {
        fn new(label: &str) -> Self {
            let n = COUNTER.fetch_add(1, Ordering::Relaxed);
            let dir = env::temp_dir().join(format!(
                "omarchy-migrate-core-test-{}-{}-{}",
                std::process::id(),
                label,
                n
            ));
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

    fn touch(path: &Path) {
        if let Some(parent) = path.parent() {
            fs::create_dir_all(parent).unwrap();
        }
        fs::write(path, b"#!/bin/bash\n").unwrap();
    }

    #[test]
    fn empty_and_missing_dirs_return_exit_1() {
        let tmp = TempDir::new("missing");
        let mig = tmp.path().join("no-migrations");
        let state = tmp.path().join("no-state");

        let mut buf = Vec::new();
        let code = run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("pending"),
                mig.as_os_str().to_os_string(),
                state.as_os_str().to_os_string(),
            ]
            .into_iter(),
            &mut buf,
        )
        .unwrap();
        assert_eq!(code, ExitCode::from(1));
        assert!(buf.is_empty());

        fs::create_dir_all(&mig).unwrap();
        let code = run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("plan"),
                mig.as_os_str().to_os_string(),
                state.as_os_str().to_os_string(),
            ]
            .into_iter(),
            &mut buf,
        )
        .unwrap();
        assert_eq!(code, ExitCode::from(1));
        assert!(buf.is_empty());
    }

    #[test]
    fn pending_filters_applied_dotfiles_non_sh_and_dirs() {
        let tmp = TempDir::new("filters");
        let mig = tmp.path().join("migrations");
        let state = tmp.path().join("state");
        fs::create_dir_all(&mig).unwrap();
        fs::create_dir_all(&state).unwrap();

        touch(&mig.join("200-second.sh"));
        touch(&mig.join("100-first.sh"));
        touch(&mig.join("150-applied.sh"));
        touch(&mig.join(".hidden.sh"));
        touch(&mig.join("readme.txt"));
        touch(&mig.join(".sh"));
        fs::create_dir_all(mig.join("300-dir.sh")).unwrap();

        touch(&state.join("150-applied.sh"));
        // Directory marker is not a regular file (`[[ ! -f $marker ]]` is true -> pending).
        fs::create_dir_all(state.join("200-second.sh")).unwrap();

        let mut buf = Vec::new();
        let code = run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("pending"),
                mig.as_os_str().to_os_string(),
                state.as_os_str().to_os_string(),
            ]
            .into_iter(),
            &mut buf,
        )
        .unwrap();

        assert_eq!(code, ExitCode::SUCCESS);
        assert_eq!(String::from_utf8(buf).unwrap(), "100-first.sh\n200-second.sh\n");
    }

    #[test]
    fn symlinks_match_bash_dash_f_semantics() {
        let tmp = TempDir::new("symlinks");
        let mig = tmp.path().join("migrations");
        let state = tmp.path().join("state");
        let target_file = tmp.path().join("real.sh");
        let target_dir = tmp.path().join("real-dir");
        fs::create_dir_all(&mig).unwrap();
        fs::create_dir_all(&state).unwrap();
        fs::create_dir_all(&target_dir).unwrap();
        touch(&target_file);

        // Migration symlinks: to file (valid), to dir (skip), broken (skip).
        symlink(&target_file, mig.join("100-link-file.sh")).unwrap();
        symlink(&target_dir, mig.join("200-link-dir.sh")).unwrap();
        symlink(tmp.path().join("missing.sh"), mig.join("300-broken.sh")).unwrap();

        // Applied via symlink to regular file vs broken symlink marker (still pending).
        touch(&mig.join("400-applied-link.sh"));
        symlink(&target_file, state.join("400-applied-link.sh")).unwrap();

        touch(&mig.join("500-broken-marker.sh"));
        symlink(
            tmp.path().join("no-such-marker"),
            state.join("500-broken-marker.sh"),
        )
        .unwrap();

        let pending = collect_pending(&mig, &state);
        assert_eq!(
            pending,
            vec![
                OsString::from("100-link-file.sh"),
                OsString::from("500-broken-marker.sh"),
            ]
        );
    }

    #[test]
    fn plan_emits_tab_separated_name_file_marker() {
        let tmp = TempDir::new("plan");
        let mig = tmp.path().join("migrations");
        let state = tmp.path().join("state");
        touch(&mig.join("1780000002.sh"));
        touch(&mig.join("1780000001.sh"));
        touch(&state.join("1780000001.sh"));

        let mut buf = Vec::new();
        let code = run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("plan"),
                mig.as_os_str().to_os_string(),
                state.as_os_str().to_os_string(),
            ]
            .into_iter(),
            &mut buf,
        )
        .unwrap();

        assert_eq!(code, ExitCode::SUCCESS);
        let expected = format!(
            "1780000002.sh\t{}\t{}\n",
            mig.join("1780000002.sh").display(),
            state.join("1780000002.sh").display()
        );
        assert_eq!(String::from_utf8(buf).unwrap(), expected);
    }

    #[test]
    fn zero_pending_fast_path_when_all_applied() {
        let tmp = TempDir::new("all-applied");
        let mig = tmp.path().join("migrations");
        let state = tmp.path().join("state");
        for i in 0..200 {
            let name = format!("{:010}.sh", 1780000000 + i);
            touch(&mig.join(&name));
            touch(&state.join(&name));
        }

        let mut buf = Vec::new();
        let code = run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("pending"),
                mig.as_os_str().to_os_string(),
                state.as_os_str().to_os_string(),
            ]
            .into_iter(),
            &mut buf,
        )
        .unwrap();
        assert_eq!(code, ExitCode::from(1));
        assert!(buf.is_empty());
    }

    #[test]
    fn non_utf8_filenames_preserved_losslessly() {
        let tmp = TempDir::new("non-utf8");
        let mig = tmp.path().join("migrations");
        let state = tmp.path().join("state");
        fs::create_dir_all(&mig).unwrap();

        let bad_name = OsString::from_vec(b"100-\xff-mig.sh".to_vec());
        touch(&mig.join(&bad_name));

        let mut buf = Vec::new();
        let code = run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("pending"),
                mig.as_os_str().to_os_string(),
                state.as_os_str().to_os_string(),
            ]
            .into_iter(),
            &mut buf,
        )
        .unwrap();

        assert_eq!(code, ExitCode::SUCCESS);
        assert_eq!(buf, b"100-\xff-mig.sh\n");
    }

    #[test]
    fn rejects_invalid_arguments() {
        let mut buf = Vec::new();
        assert!(run([OsString::from("omarchy-migrate-core")].into_iter(), &mut buf).is_err());
        assert!(run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("bogus"),
                OsString::from("/a"),
                OsString::from("/b"),
            ]
            .into_iter(),
            &mut buf,
        )
        .is_err());
        assert!(run(
            [
                OsString::from("omarchy-migrate-core"),
                OsString::from("pending"),
                OsString::from("/a"),
            ]
            .into_iter(),
            &mut buf,
        )
        .is_err());
    }
}
