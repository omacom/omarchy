mod locale_sort;
mod md5;

use std::collections::{HashMap, HashSet};
use std::env;
use std::ffi::{OsStr, OsString};
use std::fs::{self, OpenOptions};
use std::io::{self, BufWriter, Write};
use std::os::unix::ffi::OsStrExt;
use std::os::unix::fs::MetadataExt;
use std::os::unix::io::AsRawFd;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::sync::atomic::{AtomicUsize, Ordering};
use std::thread;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

const IMAGE_EXTS: &[&[u8]] = &[b".jpg", b".jpeg", b".png", b".gif", b".bmp", b".webp"];
const VIDEO_EXTS: &[&[u8]] = &[b".mp4", b".m4v", b".mov", b".webm", b".mkv", b".avi"];

#[cfg(target_os = "linux")]
const LOCK_EX: std::ffi::c_int = 2;
#[cfg(target_os = "linux")]
const LOCK_NB: std::ffi::c_int = 4;

#[cfg(target_os = "linux")]
extern "C" {
    fn flock(fd: std::ffi::c_int, operation: std::ffi::c_int) -> std::ffi::c_int;
}

struct MediaEntry {
    path: Vec<u8>,
    size: u64,
    mtime: i64,
    is_video: bool,
}

struct ResolvedEntry {
    image: Vec<u8>,
    is_video: bool,
    thumbnail: Vec<u8>,
}

fn ends_with_ignore_ascii_case(haystack: &[u8], needle: &[u8]) -> bool {
    haystack.len() >= needle.len()
        && haystack[haystack.len() - needle.len()..].eq_ignore_ascii_case(needle)
}

fn classify_media(name: &[u8]) -> Option<bool> {
    if IMAGE_EXTS
        .iter()
        .any(|ext| ends_with_ignore_ascii_case(name, ext))
    {
        return Some(false);
    }
    if VIDEO_EXTS
        .iter()
        .any(|ext| ends_with_ignore_ascii_case(name, ext))
    {
        return Some(true);
    }
    None
}

fn join_dir_entry(dir: &[u8], name: &[u8]) -> Vec<u8> {
    let needs_sep = !dir.is_empty() && !dir.ends_with(b"/");
    let mut out = Vec::with_capacity(dir.len() + usize::from(needs_sep) + name.len());
    out.extend_from_slice(dir);
    if needs_sep {
        out.push(b'/');
    }
    out.extend_from_slice(name);
    out
}

fn resolve_cache_dir() -> PathBuf {
    let base = match env::var_os("XDG_CACHE_HOME") {
        Some(v) if !v.is_empty() => PathBuf::from(v),
        _ => match env::var_os("HOME") {
            Some(home) => PathBuf::from(home).join(".cache"),
            None => PathBuf::from(".cache"),
        },
    };
    base.join("omarchy").join("image-selector")
}

fn load_index(index_path: &Path) -> HashMap<(Vec<u8>, Vec<u8>), Vec<u8>> {
    let mut indexed = HashMap::new();
    let Ok(bytes) = fs::read(index_path) else {
        return indexed;
    };
    for raw_line in bytes.split(|&b| b == b'\n') {
        let line = raw_line.strip_suffix(b"\r").unwrap_or(raw_line);
        let mut parts = line.split(|&b| b == b'\t');
        let (Some(p0), Some(p1), Some(p2)) = (parts.next(), parts.next(), parts.next()) else {
            continue;
        };
        if !p2.is_empty() {
            indexed
                .entry((p0.to_vec(), p1.to_vec()))
                .or_insert_with(|| p2.to_vec());
        }
    }
    indexed
}

fn scan_cache_dir(cache_dir: &Path) -> (HashSet<Vec<u8>>, HashSet<Vec<u8>>) {
    let mut cached_jpgs = HashSet::new();
    let mut failed_markers = HashSet::new();
    let Ok(read_dir) = fs::read_dir(cache_dir) else {
        return (cached_jpgs, failed_markers);
    };
    for entry in read_dir.flatten() {
        let is_file = match entry.file_type() {
            Ok(ft) if ft.is_file() => true,
            Ok(ft) if ft.is_symlink() => fs::metadata(entry.path())
                .map(|m| m.is_file())
                .unwrap_or(false),
            _ => false,
        };
        if !is_file {
            continue;
        }
        let name = entry.file_name();
        let bytes = name.as_bytes();
        if bytes.ends_with(b".jpg") {
            cached_jpgs.insert(bytes.to_vec());
        } else if bytes.ends_with(b".jpg.failed") {
            failed_markers.insert(bytes.to_vec());
        }
    }
    (cached_jpgs, failed_markers)
}

fn collect_media_entries(image_dirs: &[u8]) -> Vec<MediaEntry> {
    let mut entries = Vec::new();
    for dir_bytes in image_dirs.split(|&b| b == b'\n') {
        if dir_bytes.is_empty() {
            continue;
        }
        let dir_path = Path::new(OsStr::from_bytes(dir_bytes));
        if !fs::metadata(dir_path).map(|m| m.is_dir()).unwrap_or(false) {
            continue;
        }
        let Ok(read_dir) = fs::read_dir(dir_path) else {
            continue;
        };
        for entry in read_dir.flatten() {
            let file_name = entry.file_name();
            let name_bytes = file_name.as_bytes();
            let Some(is_video) = classify_media(name_bytes) else {
                continue;
            };
            let full_bytes = join_dir_entry(dir_bytes, name_bytes);
            let full_path = Path::new(OsStr::from_bytes(&full_bytes));
            let Ok(meta) = fs::metadata(full_path) else {
                continue;
            };
            if !meta.is_file() {
                continue;
            }
            entries.push(MediaEntry {
                path: full_bytes,
                size: meta.size(),
                mtime: meta.mtime(),
                is_video,
            });
        }
    }
    locale_sort::sort_by_path(&mut entries, |e| e.path.as_slice());
    entries
}

fn acquire_flock_with_timeout(file: &fs::File, timeout: Duration) -> bool {
    #[cfg(target_os = "linux")]
    {
        let fd = file.as_raw_fd();
        let deadline = Instant::now() + timeout;
        loop {
            // SAFETY: `fd` is a valid open file descriptor owned by `file`.
            let rc = unsafe { flock(fd, LOCK_EX | LOCK_NB) };
            if rc == 0 {
                return true;
            }
            let err = io::Error::last_os_error();
            if err.kind() == io::ErrorKind::Interrupted {
                continue;
            }
            if err.kind() == io::ErrorKind::WouldBlock {
                if Instant::now() >= deadline {
                    return false;
                }
                thread::sleep(Duration::from_millis(25));
                continue;
            }
            return false;
        }
    }

    #[cfg(not(target_os = "linux"))]
    {
        let _ = (file, timeout);
        true
    }
}

fn cleanup_stale_tmp_thumbs(thumbnail: &Path) {
    let Some(parent) = thumbnail.parent() else {
        return;
    };
    let Some(thumb_name) = thumbnail.file_name() else {
        return;
    };
    let mut prefix = thumb_name.as_bytes().to_vec();
    prefix.push(b'.');
    let Ok(read_dir) = fs::read_dir(parent) else {
        return;
    };
    for entry in read_dir.flatten() {
        let name = entry.file_name();
        let bytes = name.as_bytes();
        if bytes.starts_with(&prefix) && bytes.ends_with(b".jpg") {
            let _ = fs::remove_file(entry.path());
        }
    }
}

fn generate_video_thumbnail(image: &[u8], thumbnail: &[u8], worker_id: usize) {
    let thumb_path = Path::new(OsStr::from_bytes(thumbnail));
    let mut lock_bytes = thumbnail.to_vec();
    lock_bytes.extend_from_slice(b".lock");
    let lock_path = Path::new(OsStr::from_bytes(&lock_bytes));

    if let Ok(meta) = fs::metadata(lock_path) {
        if meta.is_dir() {
            let now = SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .map(|d| d.as_secs() as i64)
                .unwrap_or(0);
            if now - meta.mtime() > 120 {
                let _ = fs::remove_dir(lock_path);
            }
        }
    }

    let Ok(lock_file) = OpenOptions::new()
        .create(true)
        .write(true)
        .truncate(true)
        .open(lock_path)
    else {
        return;
    };

    if !acquire_flock_with_timeout(&lock_file, Duration::from_secs(30)) {
        return;
    }

    cleanup_stale_tmp_thumbs(thumb_path);

    if fs::metadata(thumb_path)
        .map(|m| m.is_file())
        .unwrap_or(false)
    {
        return;
    }

    let mut tmp_bytes = thumbnail.to_vec();
    tmp_bytes.extend_from_slice(format!(".{}-{}.jpg", std::process::id(), worker_id).as_bytes());
    let tmp_path = Path::new(OsStr::from_bytes(&tmp_bytes));

    let status = Command::new("timeout")
        .args(["-k", "5", "10", "ffmpegthumbnailer", "-i"])
        .arg(OsStr::from_bytes(image))
        .arg("-o")
        .arg(tmp_path)
        .args(["-s", "1536", "-q", "8"])
        .stdin(Stdio::null())
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status();

    match status {
        Ok(st) if st.success() => {
            let _ = fs::rename(tmp_path, thumb_path);
        }
        Ok(st) => {
            let _ = fs::remove_file(tmp_path);
            let _ = fs::remove_file(thumb_path);
            let code = st.code().unwrap_or(1);
            if code != 124 && code != 137 {
                let mut failed_bytes = thumbnail.to_vec();
                failed_bytes.extend_from_slice(b".failed");
                let _ = OpenOptions::new()
                    .create(true)
                    .write(true)
                    .truncate(true)
                    .open(OsStr::from_bytes(&failed_bytes));
            }
        }
        Err(_) => {
            let _ = fs::remove_file(tmp_path);
            let _ = fs::remove_file(thumb_path);
            let mut failed_bytes = thumbnail.to_vec();
            failed_bytes.extend_from_slice(b".failed");
            let _ = OpenOptions::new()
                .create(true)
                .write(true)
                .truncate(true)
                .open(OsStr::from_bytes(&failed_bytes));
        }
    }
}

fn drain_pending_video_thumbnails(pending: &[(Vec<u8>, Vec<u8>)]) {
    if pending.is_empty() {
        return;
    }
    let jobs = thread::available_parallelism()
        .map(|n| n.get() / 4)
        .unwrap_or(1)
        .max(1)
        .min(pending.len());
    let next_idx = AtomicUsize::new(0);
    thread::scope(|scope| {
        for worker_id in 0..jobs {
            let next_idx = &next_idx;
            scope.spawn(move || loop {
                let idx = next_idx.fetch_add(1, Ordering::Relaxed);
                if idx >= pending.len() {
                    break;
                }
                let (ref image, ref thumbnail) = pending[idx];
                generate_video_thumbnail(image, thumbnail, worker_id);
            });
        }
    });
}

fn run(image_dirs: &[u8], cache_dir: &Path, out: &mut dyn Write) -> io::Result<()> {
    let _ = fs::create_dir_all(cache_dir);
    let cache_dir_bytes = cache_dir.as_os_str().as_bytes();
    let index_file = cache_dir.join("index.tsv");

    let indexed = load_index(&index_file);
    let (cached_jpgs, failed_markers) = scan_cache_dir(cache_dir);
    let entries = collect_media_entries(image_dirs);

    let mut matched_jpgs: HashSet<Vec<u8>> = HashSet::new();
    let mut prepared: Vec<(Vec<u8>, bool, Vec<u8>, Vec<u8>)> = Vec::with_capacity(entries.len());

    for entry in entries {
        let sig = format!("{}:{}", entry.size, entry.mtime).into_bytes();
        let hash_bytes = match indexed.get(&(entry.path.clone(), sig.clone())) {
            Some(h) => h.clone(),
            None => {
                let mut hasher = md5::Md5::new();
                hasher.update(&entry.path);
                hasher.update(b"\t");
                hasher.update(&sig);
                hasher.finalize_hex().to_vec()
            }
        };
        let mut jpg_name = Vec::with_capacity(hash_bytes.len() + 4);
        jpg_name.extend_from_slice(&hash_bytes);
        jpg_name.extend_from_slice(b".jpg");

        if cached_jpgs.contains(&jpg_name) {
            matched_jpgs.insert(jpg_name.clone());
        }
        let thumbnail = join_dir_entry(cache_dir_bytes, &jpg_name);
        prepared.push((entry.path, entry.is_video, thumbnail, jpg_name));
    }

    let has_legacy_candidates = cached_jpgs.len() > matched_jpgs.len();
    let mut pending: Vec<(Vec<u8>, Vec<u8>)> = Vec::new();
    let mut resolved: Vec<ResolvedEntry> = Vec::with_capacity(prepared.len());

    for (image, is_video, thumbnail, jpg_name) in prepared {
        if is_video {
            if cached_jpgs.contains(&jpg_name) {
                resolved.push(ResolvedEntry {
                    image,
                    is_video: true,
                    thumbnail,
                });
            } else {
                let mut failed_name = Vec::with_capacity(jpg_name.len() + 7);
                failed_name.extend_from_slice(&jpg_name);
                failed_name.extend_from_slice(b".failed");
                if !failed_markers.contains(&failed_name) {
                    pending.push((image.clone(), thumbnail.clone()));
                    resolved.push(ResolvedEntry {
                        image,
                        is_video: true,
                        thumbnail,
                    });
                }
            }
        } else if cached_jpgs.contains(&jpg_name) {
            resolved.push(ResolvedEntry {
                image,
                is_video: false,
                thumbnail,
            });
        } else {
            let mut chosen = image.clone();
            if has_legacy_candidates {
                if let Ok(legacy_hex) = md5::hash_file_hex(Path::new(OsStr::from_bytes(&image))) {
                    let mut legacy_name = Vec::with_capacity(36);
                    legacy_name.extend_from_slice(&legacy_hex);
                    legacy_name.extend_from_slice(b".jpg");
                    if cached_jpgs.contains(&legacy_name) {
                        chosen = join_dir_entry(cache_dir_bytes, &legacy_name);
                    }
                }
            }
            resolved.push(ResolvedEntry {
                image,
                is_video: false,
                thumbnail: chosen,
            });
        }
    }

    if !pending.is_empty() {
        drain_pending_video_thumbnails(&pending);
        for item in resolved {
            if !item.is_video
                || fs::metadata(Path::new(OsStr::from_bytes(&item.thumbnail)))
                    .map(|m| m.is_file())
                    .unwrap_or(false)
            {
                out.write_all(&item.image)?;
                out.write_all(b"\t")?;
                out.write_all(&item.thumbnail)?;
                out.write_all(b"\n")?;
            }
        }
    } else {
        for item in resolved {
            out.write_all(&item.image)?;
            out.write_all(b"\t")?;
            out.write_all(&item.thumbnail)?;
            out.write_all(b"\n")?;
        }
    }

    Ok(())
}

fn main() {
    let image_dirs: OsString = env::args_os().nth(1).unwrap_or_default();
    let cache_dir = resolve_cache_dir();
    let stdout = io::stdout();
    let mut writer = BufWriter::new(stdout.lock());
    if let Err(err) = run(image_dirs.as_bytes(), &cache_dir, &mut writer) {
        if err.kind() != io::ErrorKind::BrokenPipe {
            eprintln!("omarchy-image-picker-core: {err}");
            std::process::exit(1);
        }
    }
    let _ = writer.flush();
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::os::unix::fs::symlink;

    fn temp_dir(label: &str) -> PathBuf {
        let dir = env::temp_dir().join(format!(
            "omarchy-image-picker-test-{}-{}-{}",
            label,
            std::process::id(),
            SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .unwrap()
                .as_nanos()
        ));
        fs::create_dir_all(&dir).unwrap();
        dir
    }

    #[test]
    fn filters_extensions_symlinks_and_subdirs() {
        let root = temp_dir("filter");
        let media = root.join("media");
        let sub = media.join("subdir");
        let cache = root.join("cache");
        fs::create_dir_all(&sub).unwrap();

        fs::write(media.join("photo.JPG"), b"jpg").unwrap();
        fs::write(media.join("with space.png"), b"png").unwrap();
        fs::write(media.join("ignore.txt"), b"txt").unwrap();
        fs::write(sub.join("nested.png"), b"nested").unwrap();
        fs::write(root.join("target.webp"), b"webp").unwrap();
        symlink(root.join("target.webp"), media.join("linked.webp")).unwrap();
        symlink(root.join("missing.png"), media.join("broken.png")).unwrap();
        symlink(&sub, media.join("dir-link.png")).unwrap();

        let mut out = Vec::new();
        run(media.as_os_str().as_bytes(), &cache, &mut out).unwrap();
        let text = String::from_utf8(out).unwrap();
        let lines: Vec<&str> = text.lines().collect();

        assert_eq!(lines.len(), 3, "unexpected lines: {lines:?}");
        assert!(lines
            .iter()
            .any(|l| *l == format!("{0}\t{0}", media.join("photo.JPG").display())));
        assert!(lines
            .iter()
            .any(|l| *l == format!("{0}\t{0}", media.join("with space.png").display())));
        assert!(lines
            .iter()
            .any(|l| *l == format!("{0}\t{0}", media.join("linked.webp").display())));

        let _ = fs::remove_dir_all(&root);
    }

    #[test]
    fn resolves_indexed_and_legacy_thumbnails() {
        let root = temp_dir("cache");
        let media = root.join("media");
        let cache = root.join("cache");
        fs::create_dir_all(&media).unwrap();
        fs::create_dir_all(&cache).unwrap();

        let plain = media.join("plain.png");
        let bs = media.join(r"back\slash.png");
        fs::write(&plain, b"plain image bytes\n").unwrap();
        fs::write(&bs, b"backslash\\image\n").unwrap();

        let legacy_hex = String::from_utf8(md5::hash_file_hex(&plain).unwrap().to_vec()).unwrap();
        let legacy_thumb = cache.join(format!("{legacy_hex}.jpg"));
        fs::write(&legacy_thumb, b"legacy").unwrap();

        let bs_meta = fs::metadata(&bs).unwrap();
        let bs_sig = format!("{}:{}", bs_meta.size(), bs_meta.mtime());
        fs::write(
            cache.join("index.tsv"),
            format!("{}\t{}\tbsindexed\n", bs.display(), bs_sig),
        )
        .unwrap();
        let bs_thumb = cache.join("bsindexed.jpg");
        fs::write(&bs_thumb, b"indexed").unwrap();

        let mut out = Vec::new();
        run(media.as_os_str().as_bytes(), &cache, &mut out).unwrap();
        let text = String::from_utf8(out).unwrap();

        assert!(
            text.contains(&format!("{}\t{}\n", plain.display(), legacy_thumb.display())),
            "missing legacy thumb in:\n{text}"
        );
        assert!(
            text.contains(&format!("{}\t{}\n", bs.display(), bs_thumb.display())),
            "missing indexed thumb in:\n{text}"
        );

        let _ = fs::remove_dir_all(&root);
    }

    #[test]
    fn skips_failed_videos_and_uses_cached_videos() {
        let root = temp_dir("video");
        let media = root.join("media");
        let cache = root.join("cache");
        fs::create_dir_all(&media).unwrap();
        fs::create_dir_all(&cache).unwrap();

        let good_vid = media.join("good.mp4");
        let bad_vid = media.join("bad.mp4");
        fs::write(&good_vid, b"good").unwrap();
        fs::write(&bad_vid, b"bad").unwrap();

        let sig_hash = |p: &Path| {
            let meta = fs::metadata(p).unwrap();
            let mut h = md5::Md5::new();
            h.update(p.as_os_str().as_bytes());
            h.update(b"\t");
            h.update(format!("{}:{}", meta.size(), meta.mtime()).as_bytes());
            String::from_utf8(h.finalize_hex().to_vec()).unwrap()
        };

        let good_thumb = cache.join(format!("{}.jpg", sig_hash(&good_vid)));
        fs::write(&good_thumb, b"thumb").unwrap();
        fs::write(cache.join(format!("{}.jpg.failed", sig_hash(&bad_vid))), b"").unwrap();

        let mut out = Vec::new();
        run(media.as_os_str().as_bytes(), &cache, &mut out).unwrap();
        let text = String::from_utf8(out).unwrap();

        assert_eq!(
            text,
            format!("{}\t{}\n", good_vid.display(), good_thumb.display())
        );

        let _ = fs::remove_dir_all(&root);
    }

    #[test]
    fn join_dir_entry_matches_find_trailing_slash_behavior() {
        assert_eq!(join_dir_entry(b"/home/u/bg", b"a.jpg"), b"/home/u/bg/a.jpg");
        assert_eq!(join_dir_entry(b"/home/u/bg/", b"a.jpg"), b"/home/u/bg/a.jpg");
        assert_eq!(
            join_dir_entry(b"/home/u/bg//", b"a.jpg"),
            b"/home/u/bg//a.jpg"
        );
        assert_eq!(
            join_dir_entry(b"/home/u/bg///", b"a.jpg"),
            b"/home/u/bg///a.jpg"
        );
        assert_eq!(join_dir_entry(b"/", b"a.jpg"), b"/a.jpg");
        assert_eq!(join_dir_entry(b"//", b"a.jpg"), b"//a.jpg");
        assert_eq!(join_dir_entry(b"", b"a.jpg"), b"a.jpg");
    }

    #[test]
    fn handles_empty_and_multiple_dirs_with_trailing_slashes() {
        let root = temp_dir("multi");
        let d1 = root.join("d1");
        let d2 = root.join("d2");
        let d3 = root.join("d3");
        let cache = root.join("cache");
        fs::create_dir_all(&d1).unwrap();
        fs::create_dir_all(&d2).unwrap();
        fs::create_dir_all(&d3).unwrap();
        fs::write(d1.join("b.jpg"), b"1").unwrap();
        fs::write(d2.join("a.jpg"), b"2").unwrap();
        fs::write(d3.join("c.jpg"), b"3").unwrap();

        let input = format!(
            "{}/\n\n{}/missing\n{}//\n{}///\n",
            d1.display(),
            root.display(),
            d2.display(),
            d3.display()
        );
        let mut out = Vec::new();
        run(input.as_bytes(), &cache, &mut out).unwrap();
        let text = String::from_utf8(out).unwrap();
        let lines: Vec<&str> = text.lines().collect();
        assert_eq!(lines.len(), 3, "unexpected lines: {lines:?}");
        assert_eq!(
            lines[0],
            format!("{0}/b.jpg\t{0}/b.jpg", d1.display())
        );
        assert_eq!(
            lines[1],
            format!("{0}//a.jpg\t{0}//a.jpg", d2.display())
        );
        assert_eq!(
            lines[2],
            format!("{0}///c.jpg\t{0}///c.jpg", d3.display())
        );

        let _ = fs::remove_dir_all(&root);
    }
}
