use std::collections::HashMap;
use std::env;
use std::fs;
use std::path::{Path, PathBuf};

pub struct I18n {
    decimal: String,
    zero_digit: char,
    lang_catalog: HashMap<String, String>,
    en_catalog: HashMap<String, String>,
}

impl I18n {
    pub fn load() -> Self {
        let omarchy_path = env::var_os("OMARCHY_PATH")
            .filter(|v| !v.is_empty())
            .map(PathBuf::from);
        let lang_file = env::var_os("OMARCHY_LANGUAGE_FILE")
            .filter(|v| !v.is_empty())
            .map(PathBuf::from)
            .unwrap_or_else(|| {
                let config_home = env::var_os("XDG_CONFIG_HOME")
                    .filter(|v| !v.is_empty())
                    .map(PathBuf::from)
                    .unwrap_or_else(|| {
                        let home = env::var_os("HOME").unwrap_or_default();
                        PathBuf::from(home).join(".config")
                    });
                config_home.join("omarchy").join("language")
            });

        Self::load_from(omarchy_path.as_deref(), &lang_file)
    }

    pub fn load_from(omarchy_path: Option<&Path>, lang_file: &Path) -> Self {
        let Some(root) = omarchy_path else {
            return Self::empty();
        };
        let i18n_dir = root.join("default").join("i18n");

        let mut language = String::from("en");
        if let Ok(content) = fs::read_to_string(lang_file) {
            let first_line = content.lines().next().unwrap_or("");
            let candidate: String = first_line.chars().filter(|c| !c.is_whitespace()).collect();
            if is_valid_language_code(&candidate)
                && i18n_dir.join(&candidate).join("cli.json").is_file()
            {
                language = candidate;
            }
        }

        let (decimal, zero_digit) = load_locale_number_format(&i18n_dir.join("locales.json"), &language);
        let lang_catalog = load_catalog(&i18n_dir.join(&language).join("cli.json"));
        let en_catalog = if language == "en" {
            HashMap::new()
        } else {
            load_catalog(&i18n_dir.join("en").join("cli.json"))
        };

        Self {
            decimal,
            zero_digit,
            lang_catalog,
            en_catalog,
        }
    }

    pub fn empty() -> Self {
        Self {
            decimal: String::from("."),
            zero_digit: '0',
            lang_catalog: HashMap::new(),
            en_catalog: HashMap::new(),
        }
    }

    pub fn number(&self, value: &str) -> String {
        localize_number(value, &self.decimal, self.zero_digit)
    }

    pub fn get(&self, key: &str, args: &[&str]) -> String {
        let template = self
            .lang_catalog
            .get(key)
            .filter(|s| !s.is_empty())
            .or_else(|| self.en_catalog.get(key).filter(|s| !s.is_empty()))
            .map(String::as_str)
            .unwrap_or(key);

        if args.is_empty() {
            return template.to_string();
        }

        let localized_args: Vec<String> = args
            .iter()
            .map(|a| localize_number(a, &self.decimal, self.zero_digit))
            .collect();

        // Substitute through sentinels so an argument containing %N is never
        // substituted twice (matching bin/omarchy-i18n).
        let mut out = template.to_string();
        for i in 1..=localized_args.len() {
            let token = format!("%{i}");
            let sentinel = format!("\x01{i}\x02");
            out = out.replace(&token, &sentinel);
        }
        for (idx, val) in localized_args.iter().enumerate() {
            let sentinel = format!("\x01{}\x02", idx + 1);
            out = out.replace(&sentinel, val);
        }
        out
    }
}

fn is_valid_language_code(s: &str) -> bool {
    let bytes = s.as_bytes();
    let (lang, region) = match bytes.iter().position(|&b| b == b'-') {
        Some(pos) => (&bytes[..pos], Some(&bytes[pos + 1..])),
        None => (bytes, None),
    };
    if !(lang.len() == 2 || lang.len() == 3) || !lang.iter().all(|b| b.is_ascii_lowercase()) {
        return false;
    }
    if let Some(reg) = region {
        if reg.len() != 2 || !reg.iter().all(|b| b.is_ascii_alphabetic()) {
            return false;
        }
    }
    true
}

pub fn is_plain_number(s: &str) -> bool {
    let bytes = s.as_bytes();
    if bytes.is_empty() {
        return false;
    }
    let mut i = 0;
    if bytes[i] == b'-' {
        i += 1;
        if i == bytes.len() {
            return false;
        }
    }
    let start_digits = i;
    while i < bytes.len() && bytes[i].is_ascii_digit() {
        i += 1;
    }
    if i == start_digits {
        return false;
    }
    if i == bytes.len() {
        return true;
    }
    if bytes[i] != b'.' {
        return false;
    }
    i += 1;
    let frac_start = i;
    while i < bytes.len() && bytes[i].is_ascii_digit() {
        i += 1;
    }
    i > frac_start && i == bytes.len()
}

pub fn localize_number(s: &str, decimal: &str, zero_digit: char) -> String {
    if !is_plain_number(s) {
        return s.to_string();
    }
    if decimal == "." && zero_digit == '0' {
        return s.to_string();
    }
    let z = zero_digit as u32;
    let mut out = String::with_capacity(s.len() + 4);
    for c in s.chars() {
        if c.is_ascii_digit() {
            let offset = (c as u32) - ('0' as u32);
            out.push(char::from_u32(z + offset).unwrap_or(c));
        } else if c == '.' {
            out.push_str(decimal);
        } else {
            out.push(c);
        }
    }
    out
}

fn load_locale_number_format(path: &Path, language: &str) -> (String, char) {
    let default = (String::from("."), '0');
    let Ok(text) = fs::read_to_string(path) else {
        return default;
    };
    let mut parser = JsonParser::new(&text);
    let Some(JsonValue::Object(root)) = parser.parse_value() else {
        return default;
    };
    let Some(JsonValue::Object(entry)) = root.get(language) else {
        return default;
    };
    let decimal = match entry.get("decimal") {
        Some(JsonValue::String(s)) if !s.is_empty() => s.clone(),
        _ => String::from("."),
    };
    let zero_digit = match entry.get("zeroDigit") {
        Some(JsonValue::String(s)) => s.chars().next().unwrap_or('0'),
        _ => '0',
    };
    (decimal, zero_digit)
}

fn load_catalog(path: &Path) -> HashMap<String, String> {
    let mut map = HashMap::new();
    let Ok(text) = fs::read_to_string(path) else {
        return map;
    };
    let mut parser = JsonParser::new(&text);
    let Some(JsonValue::Object(root)) = parser.parse_value() else {
        return map;
    };
    for (k, v) in root {
        match v {
            JsonValue::String(s) if !s.is_empty() => {
                map.insert(k, s);
            }
            JsonValue::Object(mut obj) => {
                if let Some(JsonValue::String(other)) = obj.remove("other") {
                    if !other.is_empty() {
                        map.insert(k, other);
                    }
                }
            }
            _ => {}
        }
    }
    map
}

enum JsonValue {
    Object(HashMap<String, JsonValue>),
    String(String),
    Other,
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
        while self.pos < self.bytes.len() && matches!(self.bytes[self.pos], b' ' | b'\t' | b'\r' | b'\n') {
            self.pos += 1;
        }
    }

    fn peek(&self) -> Option<u8> {
        self.bytes.get(self.pos).copied()
    }

    fn parse_value(&mut self) -> Option<JsonValue> {
        self.skip_ws();
        match self.peek()? {
            b'{' => self.parse_object().map(JsonValue::Object),
            b'"' => self.parse_string().map(JsonValue::String),
            b'[' => {
                self.skip_array()?;
                Some(JsonValue::Other)
            }
            _ => {
                self.skip_primitive()?;
                Some(JsonValue::Other)
            }
        }
    }

    fn parse_object(&mut self) -> Option<HashMap<String, JsonValue>> {
        self.pos += 1; // '{'
        let mut map = HashMap::new();
        self.skip_ws();
        if self.peek() == Some(b'}') {
            self.pos += 1;
            return Some(map);
        }
        loop {
            self.skip_ws();
            let key = self.parse_string()?;
            self.skip_ws();
            if self.peek() != Some(b':') {
                return None;
            }
            self.pos += 1;
            let val = self.parse_value()?;
            map.insert(key, val);
            self.skip_ws();
            match self.peek()? {
                b',' => self.pos += 1,
                b'}' => {
                    self.pos += 1;
                    return Some(map);
                }
                _ => return None,
            }
        }
    }

    fn skip_array(&mut self) -> Option<()> {
        self.pos += 1; // '['
        self.skip_ws();
        if self.peek() == Some(b']') {
            self.pos += 1;
            return Some(());
        }
        loop {
            let _ = self.parse_value()?;
            self.skip_ws();
            match self.peek()? {
                b',' => self.pos += 1,
                b']' => {
                    self.pos += 1;
                    return Some(());
                }
                _ => return None,
            }
        }
    }

    fn skip_primitive(&mut self) -> Option<()> {
        let start = self.pos;
        while self.pos < self.bytes.len()
            && !matches!(
                self.bytes[self.pos],
                b' ' | b'\t' | b'\r' | b'\n' | b',' | b'}' | b']'
            )
        {
            self.pos += 1;
        }
        if self.pos > start {
            Some(())
        } else {
            None
        }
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
            if b == b'\\' {
                self.pos += 1;
                let esc = *self.bytes.get(self.pos)?;
                self.pos += 1;
                match esc {
                    b'"' => out.push('"'),
                    b'\\' => out.push('\\'),
                    b'/' => out.push('/'),
                    b'b' => out.push('\u{0008}'),
                    b'f' => out.push('\u{000c}'),
                    b'n' => out.push('\n'),
                    b'r' => out.push('\r'),
                    b't' => out.push('\t'),
                    b'u' => {
                        let code = self.parse_hex4()?;
                        if (0xD800..=0xDBFF).contains(&code) {
                            if self.bytes.get(self.pos..self.pos + 2) == Some(b"\\u") {
                                self.pos += 2;
                                let low = self.parse_hex4()?;
                                if (0xDC00..=0xDFFF).contains(&low) {
                                    let combined = 0x10000
                                        + (((code as u32) - 0xD800) << 10)
                                        + ((low as u32) - 0xDC00);
                                    if let Some(c) = char::from_u32(combined) {
                                        out.push(c);
                                    }
                                }
                            }
                        } else if let Some(c) = char::from_u32(code as u32) {
                            out.push(c);
                        }
                    }
                    _ => return None,
                }
            } else {
                // Quotes and backslashes are ASCII, so neither can split a UTF-8
                // character. Validate each unescaped run once, not the entire
                // remaining catalog for every character.
                let start = self.pos;
                while self.pos < self.bytes.len() && !matches!(self.bytes[self.pos], b'"' | b'\\') {
                    self.pos += 1;
                }
                out.push_str(std::str::from_utf8(&self.bytes[start..self.pos]).ok()?);
            }
        }
        None
    }

    fn parse_hex4(&mut self) -> Option<u16> {
        let slice = self.bytes.get(self.pos..self.pos + 4)?;
        let s = std::str::from_utf8(slice).ok()?;
        let val = u16::from_str_radix(s, 16).ok()?;
        self.pos += 4;
        Some(val)
    }
}
