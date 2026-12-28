use std::collections::HashSet;
use std::env;
use std::ffi::{OsStr, OsString};
use std::fs;
use std::io::{self, BufWriter, Write};
use std::os::unix::ffi::{OsStrExt, OsStringExt};
use std::path::{Path, PathBuf};
use std::process;

const DEFAULT_XDG_DATA_DIRS: &[u8] = b"/usr/local/share:/usr/share";
const DESKTOP_SUFFIX: &[u8] = b".desktop";

fn desktop_matches(list: &[u8], desktops: &[&[u8]]) -> bool {
    list.split(|&b| b == b';')
        .any(|entry| !entry.is_empty() && desktops.contains(&entry))
}

fn parse_desktop_entry<'a>(content: &'a [u8], desktops: &[&[u8]]) -> (bool, Option<&'a [u8]>) {
    let mut in_desktop_entry = false;
    let mut hidden = false;
    let mut only_show_in: &[u8] = b"";
    let mut not_show_in: &[u8] = b"";
    let mut dock_click: &[u8] = b"";

    for raw_line in content.split(|&b| b == b'\n') {
        let line = raw_line.strip_suffix(b"\r").unwrap_or(raw_line);
        if line.len() >= 2 && line[0] == b'[' && line[line.len() - 1] == b']' {
            in_desktop_entry = line == b"[Desktop Entry]";
            continue;
        }
        if !in_desktop_entry {
            continue;
        }
        let Some(eq) = line.iter().position(|&b| b == b'=') else {
            continue;
        };
        let key = &line[..eq];
        let value = &line[eq + 1..];

        match key {
            b"Hidden" | b"NoDisplay" => {
                if value == b"true" {
                    hidden = true;
                }
            }
            b"OnlyShowIn" => only_show_in = value,
            b"NotShowIn" => not_show_in = value,
            b"X-Omarchy-Dock-Click" => dock_click = value,
            _ => {}
        }
    }

    if !only_show_in.is_empty() && !desktop_matches(only_show_in, desktops) {
        hidden = true;
    }
    if !not_show_in.is_empty() && desktop_matches(not_show_in, desktops) {
        hidden = true;
    }

    let dock_click_opt = if dock_click.is_empty() {
        None
    } else {
        Some(dock_click)
    };
    (hidden, dock_click_opt)
}

fn derive_desktop_id(rel_path: &[u8]) -> Option<Vec<u8>> {
    let stem = rel_path.strip_suffix(DESKTOP_SUFFIX)?;
    let mut id = Vec::with_capacity(stem.len());
    for &b in stem {
        id.push(if b == b'/' { b'-' } else { b });
    }
    Some(id)
}

fn collect_desktop_files(dir: &Path) -> Vec<Vec<u8>> {
    let Ok(meta) = fs::symlink_metadata(dir) else {
        return Vec::new();
    };
    if !meta.is_dir() {
        return Vec::new();
    }

    let mut rel_paths = Vec::new();
    let mut stack: Vec<(PathBuf, Vec<u8>)> = vec![(dir.to_path_buf(), Vec::new())];

    while let Some((cur_dir, rel_prefix)) = stack.pop() {
        let Ok(entries) = fs::read_dir(&cur_dir) else {
            continue;
        };
        for entry in entries.flatten() {
            let Ok(ft) = entry.file_type() else {
                continue;
            };
            let name = entry.file_name();
            let name_bytes = name.as_bytes();

            let mut rel = Vec::with_capacity(rel_prefix.len() + 1 + name_bytes.len());
            if !rel_prefix.is_empty() {
                rel.extend_from_slice(&rel_prefix);
                rel.push(b'/');
            }
            rel.extend_from_slice(name_bytes);

            if ft.is_dir() {
                stack.push((entry.path(), rel));
            } else if ft.is_file() && name_bytes.ends_with(DESKTOP_SUFFIX) {
                rel_paths.push(rel);
            }
        }
    }

    rel_paths.sort_unstable();
    rel_paths
}

fn join_bytes(prefix: &[u8], suffix: &[u8]) -> PathBuf {
    let mut buf = Vec::with_capacity(prefix.len() + suffix.len());
    buf.extend_from_slice(prefix);
    buf.extend_from_slice(suffix);
    PathBuf::from(OsString::from_vec(buf))
}

fn collect_search_dirs(home: &[u8], xdg_data_dirs: Option<&[u8]>) -> Vec<PathBuf> {
    let mut dirs = Vec::new();
    dirs.push(join_bytes(home, b"/.local/share/applications"));

    let raw_data_dirs = match xdg_data_dirs {
        Some(v) if !v.is_empty() => v,
        _ => DEFAULT_XDG_DATA_DIRS,
    };
    for data_dir in raw_data_dirs.split(|&b| b == b':') {
        if !data_dir.is_empty() {
            dirs.push(join_bytes(data_dir, b"/applications"));
        }
    }

    dirs.push(join_bytes(home, b"/.nix-profile/share/applications"));
    dirs
}

fn scan_to_writer<W: Write>(dirs: &[PathBuf], desktop_names: &[u8], out: &mut W) -> io::Result<()> {
    let desktops: Vec<&[u8]> = desktop_names
        .split(|&b| b == b':')
        .filter(|s| !s.is_empty())
        .collect();

    let mut seen_ids: HashSet<Vec<u8>> = HashSet::new();

    for dir in dirs {
        let rel_paths = collect_desktop_files(dir);
        for rel in rel_paths {
            let Some(id) = derive_desktop_id(&rel) else {
                continue;
            };
            if !seen_ids.insert(id.clone()) {
                continue;
            }
            if id.is_empty() {
                continue;
            }
            let full_path = dir.join(OsStr::from_bytes(&rel));
            let Ok(content) = fs::read(&full_path) else {
                continue;
            };
            let (hidden, dock_click) = parse_desktop_entry(&content, &desktops);
            if hidden {
                out.write_all(b"hidden\t")?;
                out.write_all(&id)?;
                out.write_all(b"\n")?;
            }
            if let Some(mode) = dock_click {
                out.write_all(b"dock-click\t")?;
                out.write_all(mode)?;
                out.write_all(b"\t")?;
                out.write_all(&id)?;
                out.write_all(b"\n")?;
            }
        }
    }

    Ok(())
}

fn main() {
    let desktop_names = env::args_os().nth(1).unwrap_or_default();
    let home = env::var_os("HOME").unwrap_or_default();
    let xdg_data_dirs = env::var_os("XDG_DATA_DIRS");

    let dirs = collect_search_dirs(home.as_bytes(), xdg_data_dirs.as_deref().map(OsStr::as_bytes));

    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());
    if let Err(err) = scan_to_writer(&dirs, desktop_names.as_bytes(), &mut out) {
        if err.kind() == io::ErrorKind::BrokenPipe {
            process::exit(0);
        }
        eprintln!("omarchy-desktop-entries-core: {err}");
        process::exit(1);
    }
    if let Err(err) = out.flush() {
        if err.kind() == io::ErrorKind::BrokenPipe {
            process::exit(0);
        }
        eprintln!("omarchy-desktop-entries-core: {err}");
        process::exit(1);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::fs::symlink;
    use std::process::Command;
    use std::time::{SystemTime, UNIX_EPOCH};

    struct TempDir(PathBuf);

    impl TempDir {
        fn new(label: &str) -> Self {
            let nanos = SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .unwrap_or_default()
                .as_nanos();
            let path = env::temp_dir().join(format!(
                "omarchy-desktop-entries-test-{}-{}-{}",
                label,
                process::id(),
                nanos
            ));
            fs::create_dir_all(&path).expect("create temp dir");
            Self(path)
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

    fn write_entry(path: &Path, body: &[u8]) {
        if let Some(parent) = path.parent() {
            fs::create_dir_all(parent).expect("create parent dirs");
        }
        fs::write(path, body).expect("write desktop entry");
    }

    fn has_gnu_awk() -> bool {
        Command::new("awk")
            .arg("--version")
            .output()
            .map(|o| o.status.success() && String::from_utf8_lossy(&o.stdout).contains("GNU Awk"))
            .unwrap_or(false)
    }

    #[test]
    fn parse_sections_and_keys() {
        let desktops: Vec<&[u8]> = vec![b"Hyprland", b"Omarchy"];

        assert_eq!(
            parse_desktop_entry(b"[Desktop Entry]\nHidden=true\n", &desktops),
            (true, None)
        );
        assert_eq!(
            parse_desktop_entry(b"[Desktop Entry]\r\nNoDisplay=true\r\n", &desktops),
            (true, None)
        );
        assert_eq!(
            parse_desktop_entry(
                b"[Desktop Entry]\nName=Visible\n[Desktop Action Hidden]\nHidden=true\n",
                &desktops
            ),
            (false, None)
        );
        assert_eq!(
            parse_desktop_entry(
                b"[Desktop Entry]\nOnlyShowIn=GNOME;\n",
                &desktops
            ),
            (true, None)
        );
        assert_eq!(
            parse_desktop_entry(
                b"[Desktop Entry]\nOnlyShowIn=Hyprland;GNOME;\n",
                &desktops
            ),
            (false, None)
        );
        assert_eq!(
            parse_desktop_entry(
                b"[Desktop Entry]\nNotShowIn=Hyprland;\n",
                &desktops
            ),
            (true, None)
        );
        assert_eq!(
            parse_desktop_entry(
                b"[Desktop Entry]\nNoDisplay=true\nX-Omarchy-Dock-Click=workspace\n",
                &desktops
            ),
            (true, Some(&b"workspace"[..]))
        );
        // Re-entering [Desktop Entry] and sticky Hidden=true match awk behavior.
        assert_eq!(
            parse_desktop_entry(
                b"[Desktop Entry]\nHidden=true\nHidden=false\n[Other]\nX-Omarchy-Dock-Click=ignored\n[Desktop Entry]\nX-Omarchy-Dock-Click=new\n",
                &desktops
            ),
            (true, Some(&b"new"[..]))
        );
        // Empty desktop list hides OnlyShowIn entries and does not hide NotShowIn.
        assert_eq!(
            parse_desktop_entry(b"[Desktop Entry]\nOnlyShowIn=Hyprland;\n", &[]),
            (true, None)
        );
        assert_eq!(
            parse_desktop_entry(b"[Desktop Entry]\nNotShowIn=Hyprland;\n", &[]),
            (false, None)
        );
    }

    #[test]
    fn non_utf8_and_malformed_entries_never_panic() {
        let tmp = TempDir::new("non-utf8");
        let apps = tmp.path().join("home/.local/share/applications");
        fs::create_dir_all(&apps).unwrap();

        let bad_name = OsString::from_vec(b"bad-\xff\xfe-name.desktop".to_vec());
        let bad_path = apps.join(&bad_name);
        fs::write(
            &bad_path,
            b"\x00\xff[Desktop Entry]\nName=\xff\xfe\nNoDisplay=true\nX-Omarchy-Dock-Click=new\n",
        )
        .unwrap();

        // File literally named ".desktop" yields empty ID and is skipped without panicking.
        fs::write(apps.join(".desktop"), b"[Desktop Entry]\nHidden=true\n").unwrap();

        let dirs = collect_search_dirs(
            tmp.path().join("home").as_os_str().as_bytes(),
            Some(b"/nonexistent"),
        );
        let mut out = Vec::new();
        scan_to_writer(&dirs, b"Hyprland", &mut out).unwrap();
        assert!(out.is_empty());

        // Notice the first line had leading NUL/0xFF so it did not match ^\[Desktop Entry\]$.
        // Verify another file with valid [Desktop Entry] and non-UTF-8 filename emits raw bytes.
        let bad_name2 = OsString::from_vec(b"good-\xff.desktop".to_vec());
        fs::write(
            apps.join(&bad_name2),
            b"[Desktop Entry]\nName=\xff\xfe\nHidden=true\nX-Omarchy-Dock-Click=new\n",
        )
        .unwrap();

        out.clear();
        scan_to_writer(&dirs, b"Hyprland", &mut out).unwrap();
        assert_eq!(
            out,
            b"hidden\tgood-\xff\ndock-click\tnew\tgood-\xff\n"
        );
    }

    #[test]
    fn symlinks_ignored_like_find_type_f() {
        let tmp = TempDir::new("symlinks");
        let home = tmp.path().join("home");
        let apps = home.join(".local/share/applications");
        let external = tmp.path().join("external");
        fs::create_dir_all(&apps).unwrap();
        fs::create_dir_all(&external).unwrap();

        write_entry(&external.join("linked.desktop"), b"[Desktop Entry]\nHidden=true\n");
        symlink(external.join("linked.desktop"), apps.join("linked.desktop")).unwrap();
        symlink(&external, apps.join("linked-dir")).unwrap();
        write_entry(&apps.join("real.desktop"), b"[Desktop Entry]\nHidden=true\n");

        let dirs = collect_search_dirs(home.as_os_str().as_bytes(), Some(b"/nonexistent"));
        let mut out = Vec::new();
        scan_to_writer(&dirs, b"Hyprland", &mut out).unwrap();
        assert_eq!(out, b"hidden\treal\n");
    }

    #[test]
    fn parity_with_bash_on_synthetic_fixtures() {
        if !has_gnu_awk() {
            return;
        }
        let repo_root = Path::new(env!("CARGO_MANIFEST_DIR"))
            .parent()
            .unwrap()
            .parent()
            .unwrap();
        let script = repo_root.join("shell/services/desktop-entries.sh");

        let tmp = TempDir::new("parity-synth");
        let home = tmp.path().join("home");
        let sys = tmp.path().join("system");
        let vendor = tmp.path().join("ven[dor]*");

        write_entry(
            &home.join(".local/share/applications/override.desktop"),
            b"[Desktop Entry]\nName=Visible override\n",
        );
        write_entry(
            &home.join(".local/share/applications/kde-foo.desktop"),
            b"[Desktop Entry]\nName=Visible nested override\n",
        );
        write_entry(
            &sys.join("applications/kde/foo.desktop"),
            b"[Desktop Entry]\nHidden=true\n",
        );
        write_entry(
            &sys.join("applications/override.desktop"),
            b"[Desktop Entry]\nHidden=true\n",
        );
        write_entry(
            &home.join(".local/share/applications/user-hidden.desktop"),
            b"[Desktop Entry]\nHidden=true\n",
        );
        write_entry(
            &sys.join("applications/user-hidden.desktop"),
            b"[Desktop Entry]\nName=Visible system entry\n",
        );
        write_entry(
            &sys.join("applications/nested/space name.desktop"),
            b"[Desktop Entry]\r\nNoDisplay=true\r\n",
        );
        write_entry(
            &sys.join("applications/nested/deeper/app.desktop"),
            b"[Desktop Entry]\nOnlyShowIn=GNOME;\n",
        );
        write_entry(
            &sys.join("applications/visible.desktop"),
            b"[Desktop Entry]\nOnlyShowIn=Hyprland;GNOME;\n",
        );
        write_entry(
            &sys.join("applications/not-hyprland.desktop"),
            b"[Desktop Entry]\nNotShowIn=Hyprland;\n",
        );
        write_entry(
            &sys.join("applications/other-section.desktop"),
            b"[Desktop Entry]\nName=Visible\n[Desktop Action Hidden]\nHidden=true\n",
        );
        write_entry(
            &sys.join("applications/quote\" app.desktop"),
            b"[Desktop Entry]\nNoDisplay=true\n",
        );
        write_entry(
            &vendor.join("applications/vendor.desktop"),
            b"[Desktop Entry]\nHidden=true\n",
        );
        write_entry(
            &home.join(".nix-profile/share/applications/nix.desktop"),
            b"[Desktop Entry]\nNoDisplay=true\n",
        );
        write_entry(
            &home.join(".local/share/applications/agent.desktop"),
            b"[Desktop Entry]\nX-Omarchy-Dock-Click=new\n",
        );
        write_entry(
            &sys.join("applications/agent.desktop"),
            b"[Desktop Entry]\nX-Omarchy-Dock-Click=workspace\n",
        );
        write_entry(
            &sys.join("applications/files.desktop"),
            b"[Desktop Entry]\nNoDisplay=true\nX-Omarchy-Dock-Click=workspace\n",
        );

        let mut xdg_dirs = sys.as_os_str().as_bytes().to_vec();
        xdg_dirs.push(b':');
        xdg_dirs.extend_from_slice(vendor.as_os_str().as_bytes());
        let xdg_os = OsString::from_vec(xdg_dirs.clone());

        let bash_out = Command::new("bash")
            .arg(&script)
            .arg("Hyprland:Omarchy")
            .env("HOME", &home)
            .env("XDG_DATA_DIRS", &xdg_os)
            .env("LC_ALL", "C")
            .env("OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST", "1")
            .output()
            .expect("run desktop-entries.sh");
        assert!(
            bash_out.status.success(),
            "bash script failed: {}",
            String::from_utf8_lossy(&bash_out.stderr)
        );

        let dirs = collect_search_dirs(home.as_os_str().as_bytes(), Some(&xdg_dirs));
        let mut rust_out = Vec::new();
        scan_to_writer(&dirs, b"Hyprland:Omarchy", &mut rust_out).unwrap();

        assert_eq!(
            rust_out,
            bash_out.stdout,
            "rust:\n{}\nbash:\n{}",
            String::from_utf8_lossy(&rust_out),
            String::from_utf8_lossy(&bash_out.stdout)
        );
    }

    #[test]
    fn parity_with_bash_on_live_system() {
        if !has_gnu_awk() {
            return;
        }
        let repo_root = Path::new(env!("CARGO_MANIFEST_DIR"))
            .parent()
            .unwrap()
            .parent()
            .unwrap();
        let script = repo_root.join("shell/services/desktop-entries.sh");

        let bash_out = Command::new("bash")
            .arg(&script)
            .arg("Hyprland:Omarchy")
            .env("LC_ALL", "C")
            .env("OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST", "1")
            .output()
            .expect("run live desktop-entries.sh");
        assert!(
            bash_out.status.success(),
            "live bash script failed: {}",
            String::from_utf8_lossy(&bash_out.stderr)
        );

        let home = env::var_os("HOME").unwrap_or_default();
        let xdg_data_dirs = env::var_os("XDG_DATA_DIRS");
        let dirs =
            collect_search_dirs(home.as_bytes(), xdg_data_dirs.as_deref().map(OsStr::as_bytes));
        let mut rust_out = Vec::new();
        scan_to_writer(&dirs, b"Hyprland:Omarchy", &mut rust_out).unwrap();

        assert_eq!(
            rust_out,
            bash_out.stdout,
            "live parity mismatch:\nrust:\n{}\nbash:\n{}",
            String::from_utf8_lossy(&rust_out),
            String::from_utf8_lossy(&bash_out.stdout)
        );
    }
}
