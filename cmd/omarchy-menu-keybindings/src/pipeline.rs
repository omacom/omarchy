//! Pure-Rust keybindings parsing, formatting, prioritization, and translation pipeline.

use std::collections::{HashMap, HashSet};

pub const CHORD_COLUMN_WIDTH: usize = 35;

#[derive(Default)]
pub struct LuaBindCache {
    pub key_map: HashMap<(String, String), String>,
    pub dispatcher_map: HashMap<(String, String, String), String>,
    pub arg_map: HashMap<(String, String, String), String>,
}

impl LuaBindCache {
    pub fn parse(output: &str) -> Self {
        let mut cache = Self::default();
        for line in output.lines() {
            let mut parts = line.splitn(5, '\t');
            let modmask = parts.next().unwrap_or("");
            let description = parts.next().unwrap_or("");
            let key = parts.next().unwrap_or("");
            let dispatcher = parts.next().unwrap_or("");
            let arg = parts.next().unwrap_or("");

            if modmask.is_empty() || description.is_empty() || key.is_empty() {
                continue;
            }

            cache
                .key_map
                .insert((modmask.to_string(), description.to_string()), key.to_string());
            let k = (
                modmask.to_string(),
                description.to_string(),
                key.to_string(),
            );
            cache.dispatcher_map.insert(k.clone(), dispatcher.to_string());
            cache.arg_map.insert(k, arg.to_string());
        }
        cache
    }
}

pub fn modmask_to_text(modmask: &str) -> &str {
    match modmask {
        "0" => "",
        "1" => "SHIFT",
        "4" => "CTRL",
        "5" => "SHIFT CTRL",
        "8" => "ALT",
        "9" => "SHIFT ALT",
        "12" => "CTRL ALT",
        "13" => "SHIFT CTRL ALT",
        "64" => "SUPER",
        "65" => "SUPER SHIFT",
        "68" => "SUPER CTRL",
        "69" => "SUPER SHIFT CTRL",
        "72" => "SUPER ALT",
        "73" => "SUPER SHIFT ALT",
        "76" => "SUPER CTRL ALT",
        "77" => "SUPER SHIFT CTRL ALT",
        other => other,
    }
}

/// Parses plain `hyprctl binds` output into unit-separated (`\x1f`) records matching
/// `dynamic_bindings()` in `bin/omarchy-menu-keybindings`.
pub fn parse_dynamic_bindings(raw_binds: &str, lua_cache: &LuaBindCache) -> Vec<String> {
    let mut records = Vec::new();
    let mut seen = false;
    let mut fields: HashMap<&str, &str> = HashMap::new();

    let flush = |seen: &mut bool,
                 fields: &mut HashMap<&str, &str>,
                 out: &mut Vec<String>| {
        if !*seen {
            return;
        }
        *seen = false;

        let modmask = fields.get("modmask").copied().unwrap_or("");
        let raw_key = fields.get("key").copied().unwrap_or("");
        let keycode = fields.get("keycode").copied().unwrap_or("");
        let description = fields.get("description").copied().unwrap_or("");
        let raw_dispatcher = fields.get("dispatcher").copied().unwrap_or("");
        let raw_arg = fields.get("arg").copied().unwrap_or("");

        // Lua binds report their full display key ("SUPER + code:20"); the
        // modifiers are already carried separately in modmask.
        let mut key = raw_key.rsplit(" + ").next().unwrap_or(raw_key).to_string();

        if key.is_empty() && keycode != "0" {
            key = format!("code:{keycode}");
        }

        if key.is_empty() && !description.is_empty() {
            if let Some(cached_key) = lua_cache
                .key_map
                .get(&(modmask.to_string(), description.to_string()))
            {
                key = cached_key.clone();
            }
        }

        let lua_bind = raw_dispatcher == "__lua"
            || (raw_dispatcher.starts_with("HL.Dispatcher(") && raw_dispatcher.ends_with(')'))
            || raw_dispatcher.starts_with("function: 0x");

        let (dispatcher, arg) = if lua_bind {
            let ck = (modmask.to_string(), description.to_string(), key.clone());
            (
                lua_cache
                    .dispatcher_map
                    .get(&ck)
                    .map(String::as_str)
                    .unwrap_or("")
                    .to_string(),
                lua_cache
                    .arg_map
                    .get(&ck)
                    .map(String::as_str)
                    .unwrap_or("")
                    .to_string(),
            )
        } else {
            (raw_dispatcher.to_string(), raw_arg.to_string())
        };

        if description.is_empty() && lua_bind {
            fields.clear();
            return;
        }

        // The Copilot key just duplicates an existing binding, so keep it hidden.
        if key == "code:201" {
            fields.clear();
            return;
        }

        let normalized_key = match key.as_str() {
            "comma" => "COMMA",
            "grave" => "~",
            "period" => "PERIOD",
            "minus" => "MINUS",
            "equal" => "EQUAL",
            "slash" => "SLASH",
            other => other,
        };

        let modifiers = modmask_to_text(modmask);
        let clean_arg = arg.replace("~/.local/share/omarchy/bin/", "");

        out.push(format!(
            "{modifiers}\x1f{normalized_key}\x1f{description}\x1f{dispatcher}\x1f{clean_arg}"
        ));
        fields.clear();
    };

    for line in raw_binds.lines() {
        if line.starts_with("bind") {
            flush(&mut seen, &mut fields, &mut records);
            seen = true;
            fields.clear();
            continue;
        }
        if seen && line.starts_with('\t') {
            if let Some((name, val)) = parse_bind_field_line(line) {
                fields.insert(name, val);
            }
        }
    }
    flush(&mut seen, &mut fields, &mut records);
    records
}

fn parse_bind_field_line(line: &str) -> Option<(&str, &str)> {
    let rest = line.strip_prefix('\t')?;
    let bytes = rest.as_bytes();
    let mut i = 0;
    while i < bytes.len() && bytes[i].is_ascii_lowercase() {
        i += 1;
    }
    if i == 0 {
        return None;
    }
    if rest[i..].starts_with(": ") {
        Some((&rest[..i], &rest[i + 2..]))
    } else {
        None
    }
}

pub fn static_bindings() -> [String; 2] {
    [
        "SHIFT ALT\x1fL\x1fCopy URL from Web App\x1fsendshortcut\x1fSHIFT ALT,L,".to_string(),
        "SHIFT ALT\x1fD\x1fDownload Video from Web App\x1fsendshortcut\x1fSHIFT ALT,D,"
            .to_string(),
    ]
}

pub fn dedupe_records(records: Vec<String>) -> Vec<String> {
    let mut seen = HashSet::with_capacity(records.len());
    let mut out = Vec::with_capacity(records.len());
    for r in records {
        if seen.insert(r.clone()) {
            out.push(r);
        }
    }
    out
}

/// Extracts a valid XKB layout or variant name from `hyprctl -j getoption` output.
pub fn parse_hyprctl_str_option(raw: &str) -> String {
    let bytes = raw.as_bytes();
    let needle = b"\"str\"";
    let mut pos = 0;
    while let Some(rel) = find_bytes(&bytes[pos..], needle) {
        let mut i = pos + rel + needle.len();
        while i < bytes.len() && bytes[i].is_ascii_whitespace() {
            i += 1;
        }
        if i < bytes.len() && bytes[i] == b':' {
            i += 1;
            while i < bytes.len() && bytes[i].is_ascii_whitespace() {
                i += 1;
            }
            if i < bytes.len() && bytes[i] == b'"' {
                i += 1;
                let start = i;
                while i < bytes.len() && bytes[i] != b'"' {
                    i += 1;
                }
                if i < bytes.len() {
                    if let Ok(val) = std::str::from_utf8(&bytes[start..i]) {
                        let first = val.split(',').next().unwrap_or("");
                        if first
                            .bytes()
                            .all(|b| b.is_ascii_alphanumeric() || b == b'_' || b == b'-')
                        {
                            return first.to_string();
                        }
                    }
                    return String::new();
                }
            }
        }
        pos += rel + needle.len();
    }
    String::new()
}

fn find_bytes(haystack: &[u8], needle: &[u8]) -> Option<usize> {
    if needle.is_empty() || needle.len() > haystack.len() {
        return None;
    }
    haystack.windows(needle.len()).position(|w| w == needle)
}

pub fn parse_key_names(content: &str) -> HashMap<String, String> {
    let mut map = HashMap::new();
    for line in content.lines() {
        let trimmed = line.trim_matches(|c| matches!(c, ' ' | '\t' | '\r'));
        let parts: Vec<&str> = trimmed
            .split(|c| c == ' ' || c == '\t')
            .filter(|s| !s.is_empty())
            .collect();
        if parts.len() == 2 && is_ident(parts[0]) && is_ident(parts[1]) {
            map.insert(parts[0].to_string(), parts[1].to_string());
        }
    }
    map
}

fn is_ident(s: &str) -> bool {
    !s.is_empty() && s.bytes().all(|b| b.is_ascii_alphanumeric() || b == b'_')
}

pub fn build_keycode_table(xkb_keymap: Option<&str>) -> HashMap<String, String> {
    let mut keycode_symbol: HashMap<String, String> = [
        ("10", "1"),
        ("11", "2"),
        ("12", "3"),
        ("13", "4"),
        ("14", "5"),
        ("15", "6"),
        ("16", "7"),
        ("17", "8"),
        ("18", "9"),
        ("19", "0"),
        ("20", "MINUS"),
        ("21", "EQUAL"),
        ("59", "COMMA"),
        ("60", "PERIOD"),
        ("61", "SLASH"),
    ]
    .into_iter()
    .map(|(k, v)| (k.to_string(), v.to_string()))
    .collect();

    if let Some(keymap) = xkb_keymap {
        let mut section = "";
        let mut code_by_name: HashMap<String, String> = HashMap::new();
        let mut sym_by_name: HashMap<String, String> = HashMap::new();
        let mut open_key = String::new();

        for line in keymap.lines() {
            if line.contains("xkb_keycodes") {
                section = "codes";
                continue;
            }
            if line.contains("xkb_symbols") {
                section = "syms";
                continue;
            }
            if section == "codes" {
                if let Some((name, code)) = parse_xkb_keycode_line(line) {
                    code_by_name.insert(name.to_string(), code.to_string());
                }
            } else if section == "syms" {
                if let Some((name, sym)) = parse_xkb_inline_sym_line(line) {
                    sym_by_name.insert(name.to_string(), sym.to_string());
                    open_key.clear();
                } else if let Some(name) = parse_xkb_open_key_line(line) {
                    open_key.clear();
                    open_key.push_str(name);
                } else if !open_key.is_empty() {
                    if let Some(sym) = parse_xkb_symbols_entry_line(line) {
                        sym_by_name.insert(open_key.clone(), sym.to_string());
                        open_key.clear();
                    }
                }
            }
        }

        for (name, code) in code_by_name {
            if let Some(symbol) = sym_by_name.get(&name) {
                if !code.is_empty() && !symbol.is_empty() && symbol != "NoSymbol" {
                    keycode_symbol.insert(code, symbol.to_ascii_uppercase());
                }
            }
        }
    }

    for sym in keycode_symbol.values_mut() {
        let replacement = match sym.as_str() {
            "GRAVE" | "DEAD_GRAVE" => Some("~"),
            "ASCIICIRCUM" | "DEAD_CIRCUMFLEX" => Some("^"),
            "ONEHALF" => Some("½"),
            "SECTION" => Some("§"),
            "TWOSUPERIOR" => Some("²"),
            "MASCULINE" => Some("º"),
            "BAR" => Some("|"),
            "PLUS" => Some("+"),
            "ASTERISK" => Some("*"),
            "PARENRIGHT" => Some(")"),
            "DEAD_ACUTE" => Some("´"),
            "EXCLAMDOWN" => Some("¡"),
            "GUILLEMOTLEFT" => Some("«"),
            "SSHARP" => Some("ß"),
            "IGRAVE" => Some("Ì"),
            "UDIAERESIS" => Some("Ü"),
            "OACUTE" => Some("Ó"),
            "EXCLAM" => Some("!"),
            _ => None,
        };
        if let Some(r) = replacement {
            *sym = r.to_string();
        }
    }

    keycode_symbol
}

fn parse_xkb_keycode_line(line: &str) -> Option<(&str, &str)> {
    let lt = line.find('<')?;
    let after_lt = &line[lt + 1..];
    let gt = after_lt.find('>')?;
    let name = &after_lt[..gt];
    if !is_ident(name) {
        return None;
    }
    let rest = after_lt[gt + 1..].trim_start();
    let rest = rest.strip_prefix('=')?.trim_start();
    let digits_end = rest
        .bytes()
        .take_while(|b| b.is_ascii_digit())
        .count();
    if digits_end == 0 {
        return None;
    }
    let code = &rest[..digits_end];
    let tail = rest[digits_end..].trim_start();
    if tail.starts_with(';') {
        Some((name, code))
    } else {
        None
    }
}

fn parse_xkb_inline_sym_line(line: &str) -> Option<(&str, &str)> {
    let (name, after_brace) = parse_xkb_key_brace(line)?;
    let rest = after_brace.trim_start();
    let rest = rest.strip_prefix('[')?.trim_start();
    let sym = take_xkb_sym_token(rest)?;
    Some((name, sym))
}

fn parse_xkb_open_key_line(line: &str) -> Option<&str> {
    let (name, _) = parse_xkb_key_brace(line)?;
    Some(name)
}

fn parse_xkb_key_brace(line: &str) -> Option<(&str, &str)> {
    let mut idx = 0;
    while let Some(rel) = line[idx..].find("key") {
        let start = idx + rel + 3;
        let rest = line[start..].trim_start();
        if let Some(after_lt) = rest.strip_prefix('<') {
            if let Some(gt) = after_lt.find('>') {
                let name = &after_lt[..gt];
                if is_ident(name) {
                    let after_gt = after_lt[gt + 1..].trim_start();
                    if let Some(after_brace) = after_gt.strip_prefix('{') {
                        return Some((name, after_brace));
                    }
                }
            }
        }
        idx = start;
    }
    None
}

fn parse_xkb_symbols_entry_line(line: &str) -> Option<&str> {
    let sym_pos = line.find("symbols[")?;
    let after_open = &line[sym_pos + "symbols[".len()..];
    let close = after_open.find(']')?;
    let rest = after_open[close + 1..].trim_start();
    let rest = rest.strip_prefix('=')?.trim_start();
    let rest = rest.strip_prefix('[')?.trim_start();
    take_xkb_sym_token(rest)
}

fn take_xkb_sym_token(s: &str) -> Option<&str> {
    let end = s
        .find(|c| c == ',' || c == ' ' || c == ']')
        .unwrap_or(s.len());
    if end == 0 {
        None
    } else {
        Some(&s[..end])
    }
}

pub fn has_keycode_reference(records: &[String]) -> bool {
    records.iter().any(|r| find_tagged_digits(r, "code:").is_some())
}

fn find_tagged_digits<'a>(s: &'a str, prefix: &str) -> Option<(usize, usize, &'a str)> {
    let mut pos = 0;
    while let Some(rel) = s[pos..].find(prefix) {
        let start = pos + rel;
        let dstart = start + prefix.len();
        let dlen = s[dstart..]
            .bytes()
            .take_while(|b| b.is_ascii_digit())
            .count();
        if dlen > 0 {
            return Some((start, dstart + dlen, &s[dstart..dstart + dlen]));
        }
        pos = dstart;
    }
    None
}

pub fn resolve_keycodes(
    records: Vec<String>,
    keycode_symbol: &HashMap<String, String>,
    key_name: &HashMap<String, String>,
) -> Vec<String> {
    records
        .into_iter()
        .map(|line| {
            if let Some((start, end, code)) = find_tagged_digits(&line, "code:") {
                if let Some(sym) = keycode_symbol.get(code) {
                    let mut out = String::with_capacity(line.len());
                    out.push_str(&line[..start]);
                    out.push_str(sym);
                    out.push_str(&line[end..]);
                    return out;
                }
                return line;
            }
            if let Some((start, end, code)) = find_tagged_digits(&line, "mouse:") {
                let mouse_sym = match code {
                    "272" => Some("LEFT MOUSE BUTTON"),
                    "273" => Some("RIGHT MOUSE BUTTON"),
                    "274" => Some("MIDDLE MOUSE BUTTON"),
                    _ => None,
                };
                if let Some(sym) = mouse_sym {
                    let mut out = String::with_capacity(line.len());
                    out.push_str(&line[..start]);
                    out.push_str(sym);
                    out.push_str(&line[end..]);
                    return out;
                }
                return line;
            }
            if let Some(first) = line.find('\x1f') {
                let rest = &line[first + 1..];
                let (key, tail) = match rest.find('\x1f') {
                    Some(second) => (&rest[..second], &rest[second..]),
                    None => (rest, ""),
                };
                if let Some(renamed) = key_name.get(key) {
                    let mut out = String::with_capacity(line.len() + renamed.len());
                    out.push_str(&line[..first + 1]);
                    out.push_str(renamed);
                    out.push_str(tail);
                    return out;
                }
            }
            line
        })
        .collect()
}

struct FormattedEntry {
    chord: String,
    action: String,
    dispatcher: String,
    arg: String,
}

pub fn parse_binding_records(records: &[String]) -> Vec<String> {
    let mut entries: Vec<FormattedEntry> = Vec::with_capacity(records.len());
    let mut leads: HashMap<(String, String, String), usize> = HashMap::new();

    for rec in records {
        let fields: Vec<&str> = rec.split('\x1f').collect();
        let f1 = fields.first().copied().unwrap_or("");
        let f2 = fields.get(1).copied().unwrap_or("");
        let f3 = fields.get(2).copied().unwrap_or("");
        let f4 = fields.get(3).copied().unwrap_or("");
        let f5 = fields.get(4).copied().unwrap_or("");

        let raw_combo = format!("{f1} + {f2}");
        let mut key_combo = clean_key_combo(&raw_combo);

        let mut action = f3.to_string();
        let dispatcher = f4.to_string();
        let arg = f5.to_string();

        if action.is_empty() {
            let mut reconstructed = String::new();
            for (idx, field) in fields.iter().enumerate().skip(3) {
                reconstructed.push_str(field);
                if idx + 1 < fields.len() {
                    reconstructed.push(',');
                }
            }
            if reconstructed.ends_with(',') {
                reconstructed.pop();
            }
            reconstructed = strip_exec_tokens(&reconstructed);
            reconstructed = strip_launcher_prefixes(&reconstructed);
            action = reconstructed
                .trim_matches(|c| c == ' ' || c == '\t')
                .to_string();
            key_combo = collapse_spaces(&key_combo);
        }

        if !action.is_empty() {
            let action_key = (action.clone(), dispatcher.clone(), arg.clone());
            let shares_a_row = matches!(action.as_str(), "Close window" | "Calculator");

            if shares_a_row && !dispatcher.is_empty() {
                if let Some(&lead_idx) = leads.get(&action_key) {
                    let together = format!("{} / {}", entries[lead_idx].chord, key_combo);
                    if together.chars().count() <= CHORD_COLUMN_WIDTH {
                        entries[lead_idx].chord = together;
                        continue;
                    }
                }
            }

            let new_idx = entries.len();
            entries.push(FormattedEntry {
                chord: key_combo,
                action,
                dispatcher,
                arg,
            });
            leads.insert(action_key, new_idx);
        }
    }

    entries
        .into_iter()
        .map(|e| {
            let pad = CHORD_COLUMN_WIDTH.saturating_sub(e.chord.chars().count());
            format!(
                "{}{} → {}\t{}\t{}",
                e.chord,
                " ".repeat(pad),
                e.action,
                e.dispatcher,
                e.arg
            )
        })
        .collect()
}

fn clean_key_combo(raw: &str) -> String {
    let mut s = raw.trim_start_matches(|c| c == ' ' || c == '\t');
    if let Some(after_plus) = s.strip_prefix('+') {
        s = after_plus.trim_start_matches(|c| c == ' ' || c == '\t');
    }
    s.trim_end_matches(|c| c == ' ' || c == '\t').to_string()
}

fn collapse_spaces(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    let mut in_space = false;
    for ch in s.chars() {
        if ch == ' ' || ch == '\t' {
            if !in_space {
                out.push(' ');
                in_space = true;
            }
        } else {
            out.push(ch);
            in_space = false;
        }
    }
    out
}

/// Removes all matches of `(^|,)[[:space:]]*exec[[:space:]]*,?`.
fn strip_exec_tokens(input: &str) -> String {
    let bytes = input.as_bytes();
    let mut out = String::with_capacity(input.len());
    let mut i = 0;

    while i < bytes.len() {
        let mut matched_end = None;
        if i == 0 || bytes[i] == b',' {
            let mut j = if bytes[i] == b',' { i + 1 } else { i };
            while j < bytes.len() && bytes[j].is_ascii_whitespace() {
                j += 1;
            }
            if bytes[j..].starts_with(b"exec") {
                j += 4;
                while j < bytes.len() && bytes[j].is_ascii_whitespace() {
                    j += 1;
                }
                if j < bytes.len() && bytes[j] == b',' {
                    j += 1;
                }
                matched_end = Some(j);
            }
        }

        if let Some(end) = matched_end {
            i = end;
        } else {
            let ch = input[i..].chars().next().unwrap();
            out.push(ch);
            i += ch.len_utf8();
        }
    }
    out
}

/// Removes all matches of `(^|[[:space:]])(omarchy-launch-app|uwsm(-app| app))[[:space:]]+--[[:space:]]+`.
fn strip_launcher_prefixes(input: &str) -> String {
    let bytes = input.as_bytes();
    let mut out = String::with_capacity(input.len());
    let mut i = 0;

    while i < bytes.len() {
        let mut matched_end = None;
        let is_start_or_ws = i == 0 || bytes[i].is_ascii_whitespace();
        if is_start_or_ws {
            let mut j = if i == 0 && !bytes[i].is_ascii_whitespace() {
                0
            } else {
                i + 1
            };
            let rest = &bytes[j..];
            let launcher_len = if rest.starts_with(b"omarchy-launch-app") {
                Some("omarchy-launch-app".len())
            } else if rest.starts_with(b"uwsm-app") {
                Some("uwsm-app".len())
            } else if rest.starts_with(b"uwsm app") {
                Some("uwsm app".len())
            } else {
                None
            };
            if let Some(llen) = launcher_len {
                j += llen;
                let ws1_start = j;
                while j < bytes.len() && bytes[j].is_ascii_whitespace() {
                    j += 1;
                }
                if j > ws1_start && bytes[j..].starts_with(b"--") {
                    j += 2;
                    let ws2_start = j;
                    while j < bytes.len() && bytes[j].is_ascii_whitespace() {
                        j += 1;
                    }
                    if j > ws2_start {
                        matched_end = Some(j);
                    }
                }
            }
        }

        if let Some(end) = matched_end {
            i = end;
        } else {
            let ch = input[i..].chars().next().unwrap();
            out.push(ch);
            i += ch.len_utf8();
        }
    }
    out
}

pub fn prioritize_entries(records: Vec<String>) -> Vec<String> {
    let mut tagged: Vec<(u32, String)> = records
        .into_iter()
        .map(|rec| {
            let col1 = rec.split('\t').next().unwrap_or("");
            let prio = entry_priority(col1);
            (prio, rec)
        })
        .collect();

    tagged.sort_by(|(pa, ra), (pb, rb)| {
        pa.cmp(pb)
            .then_with(|| sort_field2(ra).cmp(sort_field2(rb)))
            .then_with(|| ra.as_bytes().cmp(rb.as_bytes()))
    });

    tagged.into_iter().map(|(_, r)| r).collect()
}

/// Extracts the `-k2,2` sort key of `"<prio>\t<record>"` (without the shared leading `\t`):
/// leading blanks followed by the first non-blank token.
fn sort_field2(record: &str) -> &[u8] {
    let bytes = record.as_bytes();
    let mut i = 0;
    while i < bytes.len() && (bytes[i] == b' ' || bytes[i] == b'\t') {
        i += 1;
    }
    while i < bytes.len() && bytes[i] != b' ' && bytes[i] != b'\t' {
        i += 1;
    }
    &bytes[..i]
}

fn entry_priority(col1: &str) -> u32 {
    let stripped: String;
    let line = if let Some(slash_pos) = col1.find(" / ") {
        if let Some(arrow_rel) = col1[slash_pos + 3..].find('→') {
            let arrow_end = slash_pos + 3 + arrow_rel + '→'.len_utf8();
            stripped = format!("{} →{}", &col1[..slash_pos], &col1[arrow_end..]);
            stripped.as_str()
        } else {
            col1
        }
    } else {
        col1
    };

    let mut prio = 50;
    if line.contains("Keybindings") {
        prio = 0;
    }
    if line.contains("Omarchy menu") {
        prio = 1;
    }
    if line.contains("Terminal") {
        prio = 2;
    }
    if line.contains("Browser")
        && !matches_browser_paren(line)
        && !matches_super_shift_b_browser(line)
    {
        prio = 3;
    }
    if line.contains("File manager") && !line.contains("File manager (cwd)") {
        prio = 4;
    }
    if line.contains("Launch apps") {
        prio = 5;
    }
    if line.contains("System menu") {
        prio = 6;
    }
    if line.contains("Theme menu") {
        prio = 7;
    }
    if line.contains("Full screen") {
        prio = 8;
    }
    if line.contains("Full width") {
        prio = 9;
    }
    if line.contains("Close window") {
        prio = 10;
    }
    if line.contains("Close all windows") {
        prio = 11;
    }
    if line.contains("Lock system") {
        prio = 12;
    }
    if line.contains("Toggle window floating") {
        prio = 13;
    }
    if line.contains("Toggle window split") {
        prio = 14;
    }
    if line.contains("Pop window") {
        prio = 15;
    }
    if line.contains("Universal") {
        prio = 16;
    }
    if line.contains("Clipboard") {
        prio = 17;
    }
    if line.contains("Audio controls") {
        prio = 18;
    }
    if line.contains("Bluetooth controls") {
        prio = 19;
    }
    if line.contains("Wifi controls") {
        prio = 20;
    }
    if line.contains("Emojis") {
        prio = 21;
    }
    if line.contains("Color picker") {
        prio = 22;
    }
    if line.contains("Screenshot") {
        prio = 23;
    }
    if line.contains("Screenrecording") {
        prio = 24;
    }
    if line.contains("Tmux") {
        prio = 25;
    }
    if line.contains("Herdr") {
        prio = 26;
    }
    if matches_super_shift_b_browser(line) {
        prio = 27;
    }
    if line.contains("File manager (cwd)") {
        prio = 28;
    }
    if matches_workspace_nav(line) {
        prio = 29;
    }
    if line.contains("Move window to workspace") {
        prio = 30;
    }
    if line.contains("Move window silently to workspace") {
        prio = 31;
    }
    if line.contains("Swap window") {
        prio = 32;
    }
    if line.contains("Focus") {
        prio = 33;
    }
    if line.ends_with("Move window") {
        prio = 34;
    }
    if line.contains("Resize window") {
        prio = 35;
    }
    if line.contains("Expand window") {
        prio = 36;
    }
    if line.contains("Shrink window") {
        prio = 37;
    }
    if line.contains("scratchpad") || line.contains("Quake console") {
        prio = 38;
    }
    if line.contains("notification") {
        prio = 39;
    }
    if line.contains("Toggle window transparency") {
        prio = 40;
    }
    if line.contains("Toggle workspace gaps") {
        prio = 41;
    }
    if line.contains("Toggle nightlight") {
        prio = 42;
    }
    if line.contains("Toggle locking") {
        prio = 43;
    }
    if line.contains("group") {
        prio = 94;
    }
    if line.contains("Scroll active workspace") {
        prio = 95;
    }
    if line.contains("Cycle to") {
        prio = 96;
    }
    if line.contains("Reveal active") {
        prio = 97;
    }
    if line.contains("Apple Display") {
        prio = 98;
    }
    if line.contains("XF86") {
        prio = 99;
    }
    if line.contains("Tmux keybindings") {
        prio = 100;
    }
    if line.contains("Herdr keybindings") {
        prio = 101;
    }

    prio
}

fn matches_browser_paren(line: &str) -> bool {
    let mut pos = 0;
    while let Some(rel) = line[pos..].find("Browser") {
        let after = &line[pos + rel + "Browser".len()..];
        if after.trim_start().starts_with('(') {
            return true;
        }
        pos += rel + "Browser".len();
    }
    false
}

fn matches_super_shift_b_browser(line: &str) -> bool {
    let Some(p1) = line.find("SUPER SHIFT") else {
        return false;
    };
    let rest = &line[p1 + "SUPER SHIFT".len()..];
    let Some(p2) = rest.find('+') else {
        return false;
    };
    let rest = &rest[p2 + 1..];
    let Some(p3) = rest.find('B') else {
        return false;
    };
    let rest = &rest[p3 + 1..];
    let Some(p4) = rest.find('→') else {
        return false;
    };
    rest[p4 + '→'.len_utf8()..].contains("Browser")
}

fn matches_workspace_nav(line: &str) -> bool {
    for kw in ["Switch", "Next", "Former", "Previous"] {
        if let Some(pos) = line.find(kw) {
            if line[pos + kw.len()..].contains("workspace") {
                return true;
            }
        }
    }
    false
}

pub fn translate_records(records: Vec<String>, catalog: &HashMap<String, String>) -> Vec<String> {
    if catalog.is_empty() {
        return records;
    }
    records
        .into_iter()
        .map(|line| translate_single_record(&line, catalog))
        .collect()
}

pub fn translate_single_record(line: &str, catalog: &HashMap<String, String>) -> String {
    let fields: Vec<&str> = line.split('\t').collect();
    let col0 = fields[0];
    let parts: Vec<&str> = col0.split(" → ").collect();
    if parts.len() < 2 {
        return line.to_string();
    }

    let action = parts[1..].join(" → ");
    let numbers = extract_numbers(&action);

    let found = catalog.get(&action).or_else(|| {
        if numbers.is_empty() {
            None
        } else {
            let pattern = build_number_pattern(&action, numbers.len());
            catalog.get(&pattern)
        }
    });

    let Some(template) = found else {
        return line.to_string();
    };
    if template.is_empty() {
        return line.to_string();
    }

    let mut shown = template.clone();
    for (idx, num) in numbers.iter().enumerate() {
        let placeholder = format!("%{}", idx + 1);
        shown = shown.replace(&placeholder, num);
    }

    let mut out = format!("{} → {}", parts[0], shown);
    for field in &fields[1..] {
        out.push('\t');
        out.push_str(field);
    }
    out
}

fn extract_numbers(s: &str) -> Vec<&str> {
    let bytes = s.as_bytes();
    let mut nums = Vec::new();
    let mut i = 0;
    while i < bytes.len() {
        if bytes[i].is_ascii_digit() {
            let start = i;
            while i < bytes.len() && bytes[i].is_ascii_digit() {
                i += 1;
            }
            nums.push(&s[start..i]);
        } else {
            i += 1;
        }
    }
    nums
}

/// Replicates jq's `reduce range(0; $numbers | length) as $i ($action; sub("(?<![%0-9])[0-9]+"; "%\($i + 1)"))`.
fn build_number_pattern(action: &str, count: usize) -> String {
    let mut current = action.to_string();
    for i in 0..count {
        let bytes = current.as_bytes();
        let mut pos = 0;
        let mut found_span = None;
        while pos < bytes.len() {
            if bytes[pos].is_ascii_digit() {
                let preceded_by_pct_or_digit =
                    pos > 0 && (bytes[pos - 1] == b'%' || bytes[pos - 1].is_ascii_digit());
                let start = pos;
                while pos < bytes.len() && bytes[pos].is_ascii_digit() {
                    pos += 1;
                }
                if !preceded_by_pct_or_digit {
                    found_span = Some((start, pos));
                    break;
                }
            } else {
                pos += 1;
            }
        }
        if let Some((start, end)) = found_span {
            let mut next = String::with_capacity(current.len());
            next.push_str(&current[..start]);
            next.push('%');
            next.push_str(&(i + 1).to_string());
            next.push_str(&current[end..]);
            current = next;
        }
    }
    current
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_binds_and_resolves_lua_cache() {
        let lua_out = "64\tClose window\tW\tlua\thl.dsp.close()\n64\tClose window\tQ\tlua\thl.dsp.close()\n64\tTerminal\tRETURN\texec\tomarchy-launch-terminal\n";
        let lua_cache = LuaBindCache::parse(lua_out);
        let raw = "\
bind
\tmodmask: 64
\tsubmap: 
\tkey: SUPER + W
\tkeycode: 0
\tcatchall: false
\tdescription: Close window
\tdispatcher: __lua
\targ: 
bind
\tmodmask: 64
\tsubmap: 
\tkey: SUPER + Q
\tkeycode: 0
\tcatchall: false
\tdescription: Close window
\tdispatcher: HL.Dispatcher(close)
\targ: 102
bind
\tmodmask: 64
\tsubmap: 
\tkey: SUPER + RETURN
\tkeycode: 0
\tcatchall: false
\tdescription: Terminal
\tdispatcher: function: 0x55c70da57d20
\targ: 18
bind
\tmodmask: 0
\tkey: switch:on:Lid Switch
\tkeycode: 0
\tdescription: 
\tdispatcher: HL.Dispatcher(exec_cmd)
\targ: 77
bind
\tmodmask: 64
\tkey: code:201
\tkeycode: 201
\tdescription: Copilot
\tdispatcher: exec
\targ: true
";
        let dyn_recs = parse_dynamic_bindings(raw, &lua_cache);
        assert_eq!(dyn_recs.len(), 3);
        let formatted = parse_binding_records(&dyn_recs);
        assert_eq!(formatted.len(), 2);
        assert!(formatted[0].starts_with("SUPER + W / SUPER + Q"));
        assert!(formatted[0].ends_with("→ Close window\tlua\thl.dsp.close()"));
        assert!(formatted[1].ends_with("→ Terminal\texec\tomarchy-launch-terminal"));
    }

    #[test]
    fn parses_xkb_keymap_multiline_german_and_iso() {
        let keymap = r#"
xkb_keycodes "evdev+aliases(qwerty)" {
    <TLDE> = 49;
    <AE11> = 20;
    <AE12> = 21;
};
xkb_symbols "pc+de" {
    key <TLDE> { [ dead_circumflex, degree ] };
    key <AE11> {
        type= "FOUR_LEVEL",
        symbols[Group1]= [ ssharp, question, backslash, questiondown ]
    };
    key <AE12> { [ dead_acute, dead_grave ] };
};
"#;
        let table = build_keycode_table(Some(keymap));
        assert_eq!(table.get("49").map(String::as_str), Some("^"));
        assert_eq!(table.get("20").map(String::as_str), Some("ß"));
        assert_eq!(table.get("21").map(String::as_str), Some("´"));
    }

    #[test]
    fn refuses_wide_alternative_chord_and_does_not_jump_queue() {
        let recs = vec![
            "SUPER\x1fA\x1fCalculator\x1fexec\tomacalc".to_string(),
            "SUPER SHIFT CTRL ALT\x1fBACKSPACE\x1fCalculator\x1fexec\tomacalc".to_string(),
            "SUPER\x1fB\x1fCalculator\x1fexec\tomacalc".to_string(),
        ];
        // Note: use \x1f for all 5 fields
        let recs: Vec<String> = recs
            .into_iter()
            .map(|r| r.replace('\t', "\x1f"))
            .collect();
        let out = parse_binding_records(&recs);
        assert_eq!(out.len(), 3);
    }

    #[test]
    fn prioritizes_shared_calculator_by_leading_chord() {
        let recs = vec![
            "SUPER SHIFT\x1fQ\x1fCalculator\x1fexec\x1fomacalc".to_string(),
            "\x1fXF86Calculator\x1fCalculator\x1fexec\x1fomacalc".to_string(),
            "ALT\x1fTAB\x1fReveal active window on top\x1fexec\x1ftrue".to_string(),
        ];
        let formatted = parse_binding_records(&recs);
        let sorted = prioritize_entries(formatted);
        assert_eq!(sorted.len(), 2);
        assert!(sorted[0].contains("→ Calculator"));
        assert!(sorted[1].contains("→ Reveal active window on top"));
    }

    #[test]
    fn translates_exact_and_numbered_patterns() {
        let mut catalog = HashMap::new();
        catalog.insert("Terminal".to_string(), "Terminal (da)".to_string());
        catalog.insert(
            "Switch to workspace %1".to_string(),
            "Skift til arbejdsområde %1".to_string(),
        );

        let lines = vec![
            "SUPER + RETURN                      → Terminal\texec\tomarchy-launch-terminal"
                .to_string(),
            "SUPER + 3                           → Switch to workspace 3\tworkspace\t3".to_string(),
            "SUPER + X                           → My own thing\texec\tmy-thing".to_string(),
        ];
        let out = translate_records(lines, &catalog);
        assert_eq!(
            out[0],
            "SUPER + RETURN                      → Terminal (da)\texec\tomarchy-launch-terminal"
        );
        assert_eq!(
            out[1],
            "SUPER + 3                           → Skift til arbejdsområde 3\tworkspace\t3"
        );
        assert_eq!(
            out[2],
            "SUPER + X                           → My own thing\texec\tmy-thing"
        );
    }

    #[test]
    fn parses_key_names_with_crlf_and_skips_invalid() {
        let raw = "XF86MonBrightnessUp F2\r\n  XF86MonBrightnessDown\tF1 \r\nnot a line\nBad-Sym F3\n";
        let names = parse_key_names(raw);
        assert_eq!(names.len(), 2);
        assert_eq!(names.get("XF86MonBrightnessUp").map(String::as_str), Some("F2"));
        assert_eq!(names.get("XF86MonBrightnessDown").map(String::as_str), Some("F1"));
    }

    #[test]
    fn parses_hyprctl_option_json() {
        assert_eq!(parse_hyprctl_str_option(r#"{"str": "de,us"}"#), "de");
        assert_eq!(parse_hyprctl_str_option(r#"{"str": "bad;cmd"}"#), "");
        assert_eq!(parse_hyprctl_str_option(""), "");
    }
}
