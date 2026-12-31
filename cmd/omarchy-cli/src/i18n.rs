use crate::json::{self, JsonValue};
use std::env;
use std::ffi::OsString;
use std::fs;
use std::io::{self, Write};
use std::path::{Path, PathBuf};

pub fn run(raw_args: &[OsString]) -> i32 {
    let args: Vec<String> = raw_args
        .iter()
        .map(|a| a.to_string_lossy().into_owned())
        .collect();
    if args.first().map(|s| s.as_str()) == Some("--number") {
        let Some(val) = args.get(1) else {
            eprintln!("Usage: omarchy-i18n --number <value>");
            return 1;
        };
        if !is_plain_number(val) {
            eprintln!("Usage: omarchy-i18n --number <value>");
            return 1;
        }
        let i18n_dir = i18n_dir();
        let language = resolve_language(&i18n_dir);
        let (decimal, zero_digit) = load_number_format(&i18n_dir, &language);
        let formatted = localize_number(val, &decimal, &zero_digit);
        let _ = io::stdout().write_all(formatted.as_bytes());
        return 0;
    }

    let mut count: Option<i64> = None;
    let mut idx = 0;

    if args.first().map(|s| s.as_str()) == Some("--count") {
        let Some(raw_count) = args.get(1) else {
            eprintln!("Usage: omarchy-i18n [--count <n>] <key> [args...]");
            return 1;
        };
        if !is_valid_integer(raw_count) {
            eprintln!("Usage: omarchy-i18n [--count <n>] <key> [args...]");
            return 1;
        }
        count = match raw_count.parse::<i64>() {
            Ok(n) => Some(n),
            Err(_) => {
                eprintln!("Usage: omarchy-i18n [--count <n>] <key> [args...]");
                return 1;
            }
        };
        idx = 2;
    }

    let Some(key) = args.get(idx) else {
        eprintln!("Usage: omarchy-i18n [--count <n>] <key> [args...]");
        return 1;
    };
    if key.is_empty() {
        eprintln!("Usage: omarchy-i18n [--count <n>] <key> [args...]");
        return 1;
    }
    let positional = &args[idx + 1..];

    let i18n_dir = i18n_dir();
    let language = resolve_language(&i18n_dir);

    let output = lookup_and_format(&i18n_dir, &language, key, count, positional);
    let _ = io::stdout().write_all(output.as_bytes());
    0
}

fn i18n_dir() -> PathBuf {
    let omarchy_path = env::var("OMARCHY_PATH").unwrap_or_default();
    Path::new(&omarchy_path).join("default/i18n")
}

fn language_file_path() -> PathBuf {
    if let Ok(path) = env::var("OMARCHY_LANGUAGE_FILE") {
        if !path.is_empty() {
            return PathBuf::from(path);
        }
    }
    if let Ok(xdg) = env::var("XDG_CONFIG_HOME") {
        if !xdg.is_empty() {
            return Path::new(&xdg).join("omarchy/language");
        }
    }
    let home = env::var("HOME").unwrap_or_default();
    Path::new(&home).join(".config/omarchy/language")
}

pub fn resolve_language(i18n_dir: &Path) -> String {
    let lang_file = language_file_path();
    resolve_language_from_file(i18n_dir, &lang_file)
}

pub fn resolve_language_from_file(i18n_dir: &Path, lang_file: &Path) -> String {
    if let Ok(content) = fs::read_to_string(lang_file) {
        let first_line = content.lines().next().unwrap_or("");
        let candidate: String = first_line
            .chars()
            .filter(|c| !c.is_whitespace())
            .collect();
        if is_valid_lang_code(&candidate) && i18n_dir.join(&candidate).join("cli.json").is_file() {
            return candidate;
        }
    }
    "en".to_string()
}

pub fn is_valid_lang_code(s: &str) -> bool {
    let bytes = s.as_bytes();
    let (base, region) = match s.find('-') {
        Some(pos) => (&bytes[..pos], Some(&bytes[pos + 1..])),
        None => (bytes, None),
    };
    if !(2..=3).contains(&base.len()) || !base.iter().all(|b| b.is_ascii_lowercase()) {
        return false;
    }
    if let Some(reg) = region {
        if reg.len() != 2 || !reg.iter().all(|b| b.is_ascii_alphabetic()) {
            return false;
        }
    }
    true
}

pub fn is_valid_integer(s: &str) -> bool {
    let bytes = s.as_bytes();
    if bytes.is_empty() {
        return false;
    }
    let rest = if bytes[0] == b'-' { &bytes[1..] } else { bytes };
    !rest.is_empty() && rest.iter().all(|b| b.is_ascii_digit())
}

pub fn is_plain_number(s: &str) -> bool {
    let bytes = s.as_bytes();
    if bytes.is_empty() {
        return false;
    }
    let rest = if bytes[0] == b'-' { &bytes[1..] } else { bytes };
    if rest.is_empty() {
        return false;
    }
    match rest.iter().position(|&b| b == b'.') {
        Some(dot) => {
            let int_part = &rest[..dot];
            let frac_part = &rest[dot + 1..];
            !int_part.is_empty()
                && !frac_part.is_empty()
                && int_part.iter().all(|b| b.is_ascii_digit())
                && frac_part.iter().all(|b| b.is_ascii_digit())
        }
        None => rest.iter().all(|b| b.is_ascii_digit()),
    }
}

fn read_json_file(path: &Path) -> Option<JsonValue> {
    let content = fs::read_to_string(path).ok()?;
    json::parse(&content).ok()
}

fn load_number_format(i18n_dir: &Path, language: &str) -> (String, String) {
    if language == "en" {
        return (".".to_string(), "0".to_string());
    }
    if let Some(registry) = read_json_file(&i18n_dir.join("locales.json")) {
        if let Some(entry) = registry.get(language) {
            let decimal = entry
                .get("decimal")
                .and_then(|v| v.as_str())
                .unwrap_or(".")
                .to_string();
            let zero_digit = entry
                .get("zeroDigit")
                .and_then(|v| v.as_str())
                .unwrap_or("0")
                .to_string();
            return (decimal, zero_digit);
        }
    }
    (".".to_string(), "0".to_string())
}

fn is_present(val: Option<&JsonValue>) -> bool {
    match val {
        None | Some(JsonValue::Null) => false,
        Some(JsonValue::String(s)) => !s.is_empty(),
        Some(_) => true,
    }
}

pub fn lookup_and_format(
    i18n_dir: &Path,
    language: &str,
    key: &str,
    count: Option<i64>,
    positional: &[String],
) -> String {
    let lang_catalog = read_json_file(&i18n_dir.join(language).join("cli.json"));
    let en_catalog = if language == "en" {
        None
    } else {
        read_json_file(&i18n_dir.join("en/cli.json"))
    };

    let lang_entry = lang_catalog.as_ref().and_then(|c| c.get(key));
    let en_entry = en_catalog.as_ref().and_then(|c| c.get(key));

    let (entry_opt, from_lang) = if is_present(lang_entry) {
        (lang_entry, language)
    } else if is_present(en_entry) {
        (en_entry, "en")
    } else {
        (None, "en")
    };

    let template = match entry_opt {
        Some(JsonValue::String(s)) => s.clone(),
        Some(JsonValue::Object(map)) => {
            let picked = match count {
                None => map.get("other").and_then(|v| v.as_str()),
                Some(n) => {
                    let cat = plural_category(from_lang, n);
                    map.get(cat)
                        .and_then(|v| v.as_str())
                        .or_else(|| map.get("other").and_then(|v| v.as_str()))
                }
            };
            picked.unwrap_or(key).to_string()
        }
        _ => key.to_string(),
    };

    if positional.is_empty() {
        return template;
    }

    let needs_num_fmt = positional.iter().any(|a| is_plain_number(a));
    let localized_args: Vec<String> = if needs_num_fmt {
        let (decimal, zero_digit) = load_number_format(i18n_dir, language);
        positional
            .iter()
            .map(|a| localize_number(a, &decimal, &zero_digit))
            .collect()
    } else {
        positional.to_vec()
    };

    substitute_placeholders(&template, &localized_args)
}

pub fn plural_category(code: &str, count: i64) -> &'static str {
    let n = count.unsigned_abs();
    let n10 = n % 10;
    let n100 = n % 100;
    let millions = n != 0 && n % 1_000_000 == 0;

    match code {
        "ja" | "ko" | "zh-CN" | "zh-TW" | "th" | "vi" | "id" | "ms" => "other",
        "hi" | "bn" | "fa" | "si" => {
            if n <= 1 {
                "one"
            } else {
                "other"
            }
        }
        "fr" | "pt-BR" => {
            if n <= 1 {
                "one"
            } else if millions {
                "many"
            } else {
                "other"
            }
        }
        "ca" | "es-MX" | "it" | "pt" => {
            if n == 1 {
                "one"
            } else if millions {
                "many"
            } else {
                "other"
            }
        }
        "fil" => {
            if n10 == 4 || n10 == 6 || n10 == 9 {
                "other"
            } else {
                "one"
            }
        }
        "is" => {
            if n10 == 1 && n100 != 11 {
                "one"
            } else {
                "other"
            }
        }
        "cs" | "sk" => {
            if n == 1 {
                "one"
            } else if (2..=4).contains(&n) {
                "few"
            } else {
                "other"
            }
        }
        "pl" => {
            if n == 1 {
                "one"
            } else if (2..=4).contains(&n10) && !(12..=14).contains(&n100) {
                "few"
            } else {
                "many"
            }
        }
        "ru" | "uk" => {
            if n10 == 1 && n100 != 11 {
                "one"
            } else if (2..=4).contains(&n10) && !(12..=14).contains(&n100) {
                "few"
            } else {
                "many"
            }
        }
        "hr" | "sr" => {
            if n10 == 1 && n100 != 11 {
                "one"
            } else if (2..=4).contains(&n10) && !(12..=14).contains(&n100) {
                "few"
            } else {
                "other"
            }
        }
        "sl" => {
            if n100 == 1 {
                "one"
            } else if n100 == 2 {
                "two"
            } else if (3..=4).contains(&n100) {
                "few"
            } else {
                "other"
            }
        }
        "lt" => {
            if (11..=19).contains(&n100) {
                "other"
            } else if n10 == 1 {
                "one"
            } else if n10 >= 2 {
                "few"
            } else {
                "other"
            }
        }
        "lv" => {
            if n10 == 0 || (11..=19).contains(&n100) {
                "zero"
            } else if n10 == 1 {
                "one"
            } else {
                "other"
            }
        }
        "ro" => {
            if n == 1 {
                "one"
            } else if n == 0 || (1..=19).contains(&n100) {
                "few"
            } else {
                "other"
            }
        }
        "ar" => match n {
            0 => "zero",
            1 => "one",
            2 => "two",
            _ if (3..=10).contains(&n100) => "few",
            _ if n100 >= 11 => "many",
            _ => "other",
        },
        "he" => {
            if n == 1 {
                "one"
            } else if n == 2 {
                "two"
            } else {
                "other"
            }
        }
        "ga" => {
            if n == 1 {
                "one"
            } else if n == 2 {
                "two"
            } else if (3..=6).contains(&n) {
                "few"
            } else if (7..=10).contains(&n) {
                "many"
            } else {
                "other"
            }
        }
        _ => {
            if n == 1 {
                "one"
            } else {
                "other"
            }
        }
    }
}

pub fn localize_number(val: &str, decimal: &str, zero_digit: &str) -> String {
    if !is_plain_number(val) {
        return val.to_string();
    }
    let zero_char = zero_digit.chars().next().unwrap_or('0');
    let mut out = String::with_capacity(val.len() * 2);
    for ch in val.chars() {
        if ch.is_ascii_digit() {
            if zero_char == '0' {
                out.push(ch);
            } else {
                let offset = (ch as u32) - ('0' as u32);
                out.push(char::from_u32(zero_char as u32 + offset).unwrap_or(ch));
            }
        } else if ch == '.' {
            out.push_str(decimal);
        } else {
            out.push(ch);
        }
    }
    out
}

pub fn substitute_placeholders(template: &str, args: &[String]) -> String {
    if args.is_empty() || !template.contains('%') {
        return template.to_string();
    }

    let bytes = template.as_bytes();
    let mut out = String::with_capacity(template.len() + 16);
    let mut i = 0;

    while i < bytes.len() {
        if bytes[i] == b'%' && i + 1 < bytes.len() && bytes[i + 1].is_ascii_digit() {
            // Find longest digit sequence that represents a valid 1-based index <= args.len()
            let mut best_end = None;
            let mut best_idx = 0usize;
            let mut acc = 0usize;
            let mut j = i + 1;
            while j < bytes.len() && bytes[j].is_ascii_digit() {
                if j == i + 1 && bytes[j] == b'0' {
                    break;
                }
                acc = match acc.checked_mul(10).and_then(|v| v.checked_add((bytes[j] - b'0') as usize)) {
                    Some(v) => v,
                    None => break,
                };
                if acc >= 1 && acc <= args.len() {
                    best_end = Some(j + 1);
                    best_idx = acc;
                } else {
                    break;
                }
                j += 1;
            }
            if let Some(end) = best_end {
                out.push_str(&args[best_idx - 1]);
                i = end;
                continue;
            }
        }
        // Copy one UTF-8 character safely
        let ch = template[i..].chars().next().unwrap();
        out.push(ch);
        i += ch.len_utf8();
    }

    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cldr_plural_rules() {
        assert_eq!(plural_category("en", 0), "other");
        assert_eq!(plural_category("en", 1), "one");
        assert_eq!(plural_category("en", -1), "one");
        assert_eq!(plural_category("en", 2), "other");

        assert_eq!(plural_category("ru", 21), "one");
        assert_eq!(plural_category("ru", 22), "few");
        assert_eq!(plural_category("ru", 25), "many");
        assert_eq!(plural_category("ru", 11), "many");

        assert_eq!(plural_category("ar", 0), "zero");
        assert_eq!(plural_category("ar", 1), "one");
        assert_eq!(plural_category("ar", 2), "two");
        assert_eq!(plural_category("ar", 3), "few");
        assert_eq!(plural_category("ar", 11), "many");
        assert_eq!(plural_category("ar", 100), "other");

        assert_eq!(plural_category("fr", 0), "one");
        assert_eq!(plural_category("fr", 1), "one");
        assert_eq!(plural_category("fr", 2), "other");
        assert_eq!(plural_category("fr", 1_000_000), "many");

        assert_eq!(plural_category("ja", 1), "other");
        assert_eq!(plural_category("pl", 1), "one");
        assert_eq!(plural_category("pl", 2), "few");
        assert_eq!(plural_category("pl", 5), "many");
        assert_eq!(plural_category("sl", 102), "two");
        assert_eq!(plural_category("lt", 11), "other");
        assert_eq!(plural_category("lt", 21), "one");
        assert_eq!(plural_category("lv", 0), "zero");
        assert_eq!(plural_category("ro", 0), "few");
        assert_eq!(plural_category("ga", 7), "many");
        assert_eq!(plural_category("he", 2), "two");
        assert_eq!(plural_category("fil", 4), "other");
        assert_eq!(plural_category("fil", 5), "one");
    }

    #[test]
    fn number_localization() {
        assert_eq!(localize_number("13.1", ",", "0"), "13,1");
        assert_eq!(localize_number("13.5", "٫", "۰"), "۱۳٫۵");
        assert_eq!(localize_number("-0.5", ",", "0"), "-0,5");
        assert_eq!(localize_number("10.0.0.1", ",", "0"), "10.0.0.1");
        assert_eq!(localize_number("abc", ",", "0"), "abc");
    }

    #[test]
    fn non_recursive_substitution() {
        let args = vec!["%2".to_string(), "world".to_string()];
        assert_eq!(substitute_placeholders("Hello %1 %2", &args), "Hello %2 world");

        let tr_args = vec!["80".to_string()];
        assert_eq!(substitute_placeholders("%%%1", &tr_args), "%%80");

        let amp_args = vec!["Research & Development".to_string()];
        assert_eq!(
            substitute_placeholders("Switched to %1", &amp_args),
            "Switched to Research & Development"
        );
    }

    #[test]
    fn lang_code_validation() {
        assert!(is_valid_lang_code("en"));
        assert!(is_valid_lang_code("fil"));
        assert!(is_valid_lang_code("pt-BR"));
        assert!(is_valid_lang_code("zh-CN"));
        assert!(!is_valid_lang_code("en_US"));
        assert!(!is_valid_lang_code("../etc"));
        assert!(!is_valid_lang_code("a"));
    }

    #[test]
    fn malformed_multibyte_unicode_escape_falls_back_to_english() {
        let tmp = env::temp_dir().join(format!(
            "omarchy-i18n-malformed-test-{}",
            std::process::id()
        ));
        let _ = fs::remove_dir_all(&tmp);
        fs::create_dir_all(tmp.join("en")).unwrap();
        fs::create_dir_all(tmp.join("da")).unwrap();
        fs::write(tmp.join("en/cli.json"), r#"{"hello": "Hello %1"}"#).unwrap();
        // Malformed \u escape whose 4-byte window ends inside a multibyte UTF-8 char.
        fs::write(tmp.join("da/cli.json"), "{\"hello\": \"\\u12🚀\"}").unwrap();

        let out = lookup_and_format(&tmp, "da", "hello", None, &["world".to_string()]);
        assert_eq!(out, "Hello world");

        let _ = fs::remove_dir_all(&tmp);
    }
}
