use std::cmp::Ordering;
#[cfg(target_os = "linux")]
use std::ffi::{c_char, c_int, CStr};

#[cfg(target_os = "linux")]
const LC_COLLATE: c_int = 3;

#[cfg(target_os = "linux")]
extern "C" {
    fn setlocale(category: c_int, locale: *const c_char) -> *const c_char;
    fn strcoll(s1: *const c_char, s2: *const c_char) -> c_int;
}

/// Sort items by their byte-path key using the active `LC_COLLATE` locale,
/// falling back to raw byte ordering on ties (matching GNU `sort -z`).
pub fn sort_by_path<T, F>(items: &mut [T], key: F)
where
    F: Fn(&T) -> &[u8],
{
    #[cfg(target_os = "linux")]
    {
        if use_byte_order_locale() {
            items.sort_by(|a, b| key(a).cmp(key(b)));
            return;
        }

        // Pre-build NUL-terminated byte buffers so strcoll never allocates during sort.
        let mut indexed: Vec<(usize, Vec<u8>)> = items
            .iter()
            .enumerate()
            .map(|(idx, item)| {
                let bytes = key(item);
                let mut nul = Vec::with_capacity(bytes.len() + 1);
                nul.extend_from_slice(bytes);
                nul.push(0);
                (idx, nul)
            })
            .collect();

        indexed.sort_by(|(_, a), (_, b)| {
            // SAFETY: Both buffers are NUL-terminated and live for the duration of the call.
            let c = unsafe { strcoll(a.as_ptr() as *const c_char, b.as_ptr() as *const c_char) };
            match c.cmp(&0) {
                Ordering::Equal => a.cmp(b),
                ord => ord,
            }
        });

        // Apply the computed permutation in place.
        let mut perm: Vec<usize> = indexed.into_iter().map(|(idx, _)| idx).collect();
        for i in 0..perm.len() {
            let mut current = i;
            while perm[current] != i {
                let next = perm[current];
                items.swap(current, next);
                perm[current] = current;
                current = next;
            }
            perm[current] = current;
        }
    }

    #[cfg(not(target_os = "linux"))]
    {
        items.sort_by(|a, b| key(a).cmp(key(b)));
    }
}

#[cfg(target_os = "linux")]
fn use_byte_order_locale() -> bool {
    static EMPTY: &[u8] = b"\0";
    // SAFETY: Passing a static NUL-terminated string selects the environment locale.
    let ptr = unsafe { setlocale(LC_COLLATE, EMPTY.as_ptr() as *const c_char) };
    if ptr.is_null() {
        return true;
    }
    // SAFETY: setlocale returns a valid NUL-terminated C string when non-null.
    let name = unsafe { CStr::from_ptr(ptr) }.to_bytes();
    name == b"C" || name == b"POSIX"
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sorts_paths_deterministically() {
        let mut items = vec![
            b"/dir/c.png".to_vec(),
            b"/dir/a.png".to_vec(),
            b"/dir/b.png".to_vec(),
        ];
        sort_by_path(&mut items, |x| x.as_slice());
        assert_eq!(
            items,
            vec![
                b"/dir/a.png".to_vec(),
                b"/dir/b.png".to_vec(),
                b"/dir/c.png".to_vec(),
            ]
        );
    }

    #[test]
    fn preserves_duplicate_paths() {
        let mut items = vec![
            (b"/dir/b.png".to_vec(), 1),
            (b"/dir/a.png".to_vec(), 2),
            (b"/dir/a.png".to_vec(), 3),
        ];
        sort_by_path(&mut items, |(p, _)| p.as_slice());
        assert_eq!(items[0].0, b"/dir/a.png");
        assert_eq!(items[1].0, b"/dir/a.png");
        assert_eq!(items[2].0, b"/dir/b.png");
    }
}
