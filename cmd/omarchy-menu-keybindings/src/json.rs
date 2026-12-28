//! Minimal zero-dependency JSON parser for i18n catalogs and locales.json.

use std::collections::HashMap;

struct Parser<'a> {
    bytes: &'a [u8],
    pos: usize,
}

impl<'a> Parser<'a> {
    fn new(input: &'a str) -> Self {
        Self {
            bytes: input.as_bytes(),
            pos: 0,
        }
    }

    fn skip_ws(&mut self) {
        while self.pos < self.bytes.len() {
            match self.bytes[self.pos] {
                b' ' | b'\t' | b'\n' | b'\r' => self.pos += 1,
                _ => break,
            }
        }
    }

    fn peek(&self) -> Option<u8> {
        self.bytes.get(self.pos).copied()
    }

    fn parse_string(&mut self) -> Option<String> {
        self.skip_ws();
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
                    b'f' => out.push('\u{000C}'),
                    b'n' => out.push('\n'),
                    b'r' => out.push('\r'),
                    b't' => out.push('\t'),
                    b'u' => {
                        let code = self.parse_hex4()?;
                        if (0xD800..=0xDBFF).contains(&code) {
                            if self.bytes.get(self.pos) == Some(&b'\\')
                                && self.bytes.get(self.pos + 1) == Some(&b'u')
                            {
                                self.pos += 2;
                                let low = self.parse_hex4()?;
                                if (0xDC00..=0xDFFF).contains(&low) {
                                    let combined = 0x10000
                                        + (((code as u32 - 0xD800) << 10) | (low as u32 - 0xDC00));
                                    out.push(char::from_u32(combined)?);
                                } else {
                                    return None;
                                }
                            } else {
                                return None;
                            }
                        } else {
                            out.push(char::from_u32(code as u32)?);
                        }
                    }
                    _ => return None,
                }
            } else if b < 0x20 {
                return None;
            } else {
                let start = self.pos;
                while self.pos < self.bytes.len() {
                    let c = self.bytes[self.pos];
                    if c == b'"' || c == b'\\' || c < 0x20 {
                        break;
                    }
                    self.pos += 1;
                }
                let s = std::str::from_utf8(&self.bytes[start..self.pos]).ok()?;
                out.push_str(s);
            }
        }
        None
    }

    fn parse_hex4(&mut self) -> Option<u16> {
        if self.pos + 4 > self.bytes.len() {
            return None;
        }
        let s = std::str::from_utf8(&self.bytes[self.pos..self.pos + 4]).ok()?;
        let val = u16::from_str_radix(s, 16).ok()?;
        self.pos += 4;
        Some(val)
    }

    fn skip_value(&mut self) -> Option<()> {
        self.skip_ws();
        match self.peek()? {
            b'"' => {
                self.parse_string()?;
                Some(())
            }
            b'{' => {
                self.pos += 1;
                self.skip_ws();
                if self.peek() == Some(b'}') {
                    self.pos += 1;
                    return Some(());
                }
                loop {
                    self.parse_string()?;
                    self.skip_ws();
                    if self.peek() != Some(b':') {
                        return None;
                    }
                    self.pos += 1;
                    self.skip_value()?;
                    self.skip_ws();
                    match self.peek()? {
                        b',' => self.pos += 1,
                        b'}' => {
                            self.pos += 1;
                            return Some(());
                        }
                        _ => return None,
                    }
                }
            }
            b'[' => {
                self.pos += 1;
                self.skip_ws();
                if self.peek() == Some(b']') {
                    self.pos += 1;
                    return Some(());
                }
                loop {
                    self.skip_value()?;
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
            b't' => {
                if self.bytes[self.pos..].starts_with(b"true") {
                    self.pos += 4;
                    Some(())
                } else {
                    None
                }
            }
            b'f' => {
                if self.bytes[self.pos..].starts_with(b"false") {
                    self.pos += 5;
                    Some(())
                } else {
                    None
                }
            }
            b'n' => {
                if self.bytes[self.pos..].starts_with(b"null") {
                    self.pos += 4;
                    Some(())
                } else {
                    None
                }
            }
            b'-' | b'0'..=b'9' => {
                if self.peek() == Some(b'-') {
                    self.pos += 1;
                }
                let start = self.pos;
                while matches!(self.peek(), Some(b'0'..=b'9')) {
                    self.pos += 1;
                }
                if self.pos == start {
                    return None;
                }
                if self.peek() == Some(b'.') {
                    self.pos += 1;
                    let frac_start = self.pos;
                    while matches!(self.peek(), Some(b'0'..=b'9')) {
                        self.pos += 1;
                    }
                    if self.pos == frac_start {
                        return None;
                    }
                }
                if matches!(self.peek(), Some(b'e' | b'E')) {
                    self.pos += 1;
                    if matches!(self.peek(), Some(b'+' | b'-')) {
                        self.pos += 1;
                    }
                    let exp_start = self.pos;
                    while matches!(self.peek(), Some(b'0'..=b'9')) {
                        self.pos += 1;
                    }
                    if self.pos == exp_start {
                        return None;
                    }
                }
                Some(())
            }
            _ => None,
        }
    }
}

/// Checks whether `input` is a valid JSON object containing top-level key `target`.
pub fn object_has_key(input: &str, target: &str) -> bool {
    let mut p = Parser::new(input);
    p.skip_ws();
    if p.peek() != Some(b'{') {
        return false;
    }
    p.pos += 1;
    p.skip_ws();
    if p.peek() == Some(b'}') {
        return false;
    }
    let mut found = false;
    loop {
        let Some(key) = p.parse_string() else {
            return false;
        };
        if key == target {
            found = true;
        }
        p.skip_ws();
        if p.peek() != Some(b':') {
            return false;
        }
        p.pos += 1;
        if p.skip_value().is_none() {
            return false;
        }
        p.skip_ws();
        match p.peek() {
            Some(b',') => p.pos += 1,
            Some(b'}') => {
                p.pos += 1;
                p.skip_ws();
                return found && p.pos == p.bytes.len();
            }
            _ => return false,
        }
    }
}

/// Parses a top-level JSON object into a map of string keys to non-empty string values.
/// Non-string or empty string values are skipped (matching `translate_binding_records`).
pub fn parse_string_catalog(input: &str) -> Option<HashMap<String, String>> {
    let mut p = Parser::new(input);
    p.skip_ws();
    if p.peek() != Some(b'{') {
        return None;
    }
    p.pos += 1;
    p.skip_ws();
    let mut map = HashMap::new();
    if p.peek() == Some(b'}') {
        p.pos += 1;
        p.skip_ws();
        return if p.pos == p.bytes.len() {
            Some(map)
        } else {
            None
        };
    }
    loop {
        let key = p.parse_string()?;
        p.skip_ws();
        if p.peek() != Some(b':') {
            return None;
        }
        p.pos += 1;
        p.skip_ws();
        if p.peek() == Some(b'"') {
            let val = p.parse_string()?;
            if !val.is_empty() {
                map.insert(key, val);
            }
        } else {
            p.skip_value()?;
        }
        p.skip_ws();
        match p.peek() {
            Some(b',') => p.pos += 1,
            Some(b'}') => {
                p.pos += 1;
                p.skip_ws();
                return if p.pos == p.bytes.len() {
                    Some(map)
                } else {
                    None
                };
            }
            _ => return None,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_catalog_with_unicode_and_escapes() {
        let raw = r#"{
            "Terminal": "Terminal (da)",
            "Switch to workspace %1": "Skift til arbejdsomr\u00e5de %1",
            "Empty": "",
            "Ignored": 42,
            "Emoji": "\uD83D\uDE80"
        }"#;
        let map = parse_string_catalog(raw).expect("valid json");
        assert_eq!(map.get("Terminal").map(String::as_str), Some("Terminal (da)"));
        assert_eq!(
            map.get("Switch to workspace %1").map(String::as_str),
            Some("Skift til arbejdsområde %1")
        );
        assert!(!map.contains_key("Empty"));
        assert!(!map.contains_key("Ignored"));
        assert_eq!(map.get("Emoji").map(String::as_str), Some("🚀"));
    }

    #[test]
    fn checks_top_level_keys_in_locales() {
        let raw = r#"{
            "en": {"locale": "en_US.UTF-8", "name": "English"},
            "da": {"locale": "da_DK.UTF-8", "name": "Dansk"}
        }"#;
        assert!(object_has_key(raw, "en"));
        assert!(object_has_key(raw, "da"));
        assert!(!object_has_key(raw, "locale"));
        assert!(!object_has_key(raw, "xx"));
    }
}
