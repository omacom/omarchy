//! The part of D-Bus that the helper needs, since Rust's standard library has none:
//! one connection to the session bus, and messages that carry strings and numbers.
//! <https://dbus.freedesktop.org/doc/dbus-specification.html>

use std::env;
use std::io::{self, BufRead, BufReader, ErrorKind, Read, Write};
use std::os::linux::net::SocketAddrExt;
use std::os::unix::net::{SocketAddr, UnixStream};

pub const CALL: u8 = 1;
const RETURN: u8 = 2;
pub const ERROR: u8 = 3;
pub const SIGNAL: u8 = 4;

const NO_REPLY: u8 = 1;

/// The largest message that the specification allows.
const MAX_MESSAGE: usize = 128 << 20;

// Header fields, by their code.
pub const PATH: usize = 1;
pub const INTERFACE: usize = 2;
pub const MEMBER: usize = 3;
pub const ERROR_NAME: usize = 4;
const REPLY_SERIAL: usize = 5;
const DESTINATION: usize = 6;
pub const SENDER: usize = 7;
pub const SIGNATURE: usize = 8;
const FIELDS: usize = 10;

pub const BUS: &str = "org.freedesktop.DBus";
const BUS_PATH: &str = "/org/freedesktop/DBus";

#[derive(Clone, Debug, PartialEq)]
pub enum Value {
    Text(String),
    Number(u32),
    /// A dictionary of properties without any in it.
    NoProperties,
}

impl From<&str> for Value {
    fn from(text: &str) -> Self {
        Self::Text(text.into())
    }
}

impl From<u32> for Value {
    fn from(number: u32) -> Self {
        Self::Number(number)
    }
}

#[derive(Clone, Debug, Default, PartialEq)]
pub struct Message {
    pub kind: u8,
    pub flags: u8,
    pub serial: u32,
    pub reply_serial: u32,
    /// The header fields that are text, by their code.
    pub texts: [String; FIELDS],
    pub body: Vec<Value>,
}

fn malformed() -> io::Error {
    io::Error::new(ErrorKind::InvalidData, "malformed message from the bus")
}

/// Lengths fit: no message is longer than `MAX_MESSAGE`.
fn length(data: &[u8]) -> [u8; 4] {
    u32::try_from(data.len()).unwrap_or(u32::MAX).to_le_bytes()
}

fn pad(data: &mut Vec<u8>, to: usize) {
    data.resize(data.len().next_multiple_of(to), 0);
}

fn put_text(data: &mut Vec<u8>, text: &str) {
    pad(data, 4);
    data.extend(length(text.as_bytes()));
    data.extend(text.as_bytes());
    data.push(0);
}

fn put_number(data: &mut Vec<u8>, number: u32) {
    pad(data, 4);
    data.extend(number.to_le_bytes());
}

impl Message {
    pub fn new(kind: u8, texts: &[(usize, &str)], body: Vec<Value>) -> Self {
        let mut message = Self {
            kind,
            body,
            ..Self::default()
        };
        for (field, text) in texts {
            message.texts[*field] = (*text).into();
        }
        message
    }

    pub fn encode(&self) -> Vec<u8> {
        let mut body = Vec::new();
        let mut signature = String::new();
        for value in &self.body {
            match value {
                Value::Text(text) => {
                    put_text(&mut body, text);
                    signature.push('s');
                }
                Value::Number(number) => {
                    put_number(&mut body, *number);
                    signature.push('u');
                }
                Value::NoProperties => {
                    put_number(&mut body, 0);
                    pad(&mut body, 8);
                    signature.push_str("a{sv}");
                }
            }
        }

        let mut fields = Vec::new();
        if self.reply_serial != 0 {
            fields.extend([5, 1, b'u', 0]);
            put_number(&mut fields, self.reply_serial);
        }
        for (code, text) in (0_u8..).zip(&self.texts) {
            let is_signature = usize::from(code) == SIGNATURE;
            let text = if is_signature { &signature } else { text };
            if text.is_empty() {
                continue;
            }
            pad(&mut fields, 8);
            fields.extend([code, 1]);
            if is_signature {
                fields.extend([b'g', 0, length(text.as_bytes())[0]]);
                fields.extend(text.as_bytes());
                fields.push(0);
            } else {
                fields.extend([
                    if usize::from(code) == PATH {
                        b'o'
                    } else {
                        b's'
                    },
                    0,
                ]);
                put_text(&mut fields, text);
            }
        }

        let mut data = vec![b'l', self.kind, self.flags, 1];
        data.extend(length(&body));
        data.extend(self.serial.to_le_bytes());
        data.extend(length(&fields));
        data.extend(fields);
        pad(&mut data, 8);
        data.extend(body);
        data
    }
}

/// Takes values out of a part of a message, or nothing once one does not fit.
struct Reader<'a> {
    data: &'a [u8],
    at: usize,
    big_endian: bool,
}

impl<'a> Reader<'a> {
    fn take(&mut self, count: usize) -> Option<&'a [u8]> {
        let taken = self.data.get(self.at..)?.get(..count)?;
        self.at += count;
        Some(taken)
    }

    fn align(&mut self, to: usize) -> Option<()> {
        self.take(self.at.next_multiple_of(to) - self.at)
            .map(|_| ())
    }

    fn number(&mut self) -> Option<u32> {
        self.align(4)?;
        let bytes = self.take(4)?.try_into().ok()?;
        Some(if self.big_endian {
            u32::from_be_bytes(bytes)
        } else {
            u32::from_le_bytes(bytes)
        })
    }

    /// Text of a known length, and the zero after it.
    fn string(&mut self, count: usize) -> Option<String> {
        let text = String::from_utf8_lossy(self.take(count)?).into_owned();
        self.take(1).map(|_| text)
    }

    fn text(&mut self) -> Option<String> {
        let count = self.number()?;
        self.string(usize::try_from(count).ok()?)
    }

    fn signature(&mut self) -> Option<String> {
        let count = self.take(1)?[0];
        self.string(count.into())
    }

    /// One header field into the message.
    fn field(&mut self, message: &mut Message) -> Option<()> {
        self.align(8)?;
        let code = usize::from(self.take(1)?[0]);
        let text = match self.signature()?.as_str() {
            "s" | "o" => self.text()?,
            "g" => self.signature()?,
            "u" => {
                let number = self.number()?;
                if code == REPLY_SERIAL {
                    message.reply_serial = number;
                }
                return Some(());
            }
            _ => return None,
        };
        if let Some(field) = message.texts.get_mut(code) {
            *field = text;
        }
        Some(())
    }
}

/// The sockets in an address such as
/// `unix:path=/run/user/1000/bus,guid=1234;unix:abstract=/tmp/dbus-1`.
fn sockets(address: &str) -> Vec<SocketAddr> {
    let mut found = Vec::new();
    for pair in address
        .split(';')
        .filter_map(|option| option.strip_prefix("unix:"))
        .flat_map(|keys| keys.split(','))
    {
        let Some((key, value)) = pair.split_once('=') else {
            continue;
        };
        let Some(value) = unescape(value).filter(|value| !value.is_empty()) else {
            continue;
        };
        found.extend(match key {
            "path" => SocketAddr::from_pathname(value).ok(),
            "abstract" => SocketAddr::from_abstract_name(value).ok(),
            _ => None,
        });
    }
    found
}

/// Turns `%20` back into a space, and nothing at all when a `%` is broken.
fn unescape(text: &str) -> Option<String> {
    let mut parts = text.split('%');
    let mut bytes = parts.next()?.as_bytes().to_vec();
    for part in parts {
        let digits = part
            .get(..2)
            .filter(|digits| digits.bytes().all(|digit| digit.is_ascii_hexdigit()))?;
        bytes.push(u8::from_str_radix(digits, 16).ok()?);
        bytes.extend(&part.as_bytes()[2..]);
    }
    String::from_utf8(bytes).ok()
}

/// Where the session bus listens. An address that is set but empty means that there
/// is none.
fn session_sockets() -> Vec<SocketAddr> {
    match env::var("DBUS_SESSION_BUS_ADDRESS") {
        Ok(address) => sockets(&address),
        Err(_) => env::var("XDG_RUNTIME_DIR")
            .ok()
            .and_then(|directory| SocketAddr::from_pathname(directory + "/bus").ok())
            .into_iter()
            .collect(),
    }
}

pub struct Bus<S> {
    stream: BufReader<S>,
    serial: u32,
}

impl Bus<UnixStream> {
    /// `None` where there is no session bus. After an error it is worth another try.
    pub fn session() -> io::Result<Option<Self>> {
        let mut result = Ok(None);
        for socket in session_sockets() {
            match UnixStream::connect_addr(&socket).and_then(Self::login) {
                Ok(bus) => return Ok(Some(bus)),
                Err(error) if error.kind() == ErrorKind::NotFound => {}
                Err(error) => result = Err(error),
            }
        }
        result
    }
}

impl<S: Read + Write> Bus<S> {
    pub fn new(stream: S) -> Self {
        Self {
            stream: BufReader::new(stream),
            serial: 0,
        }
    }

    /// The bus reads who we are from the socket itself.
    fn login(stream: S) -> io::Result<Self> {
        let mut bus = Self::new(stream);
        bus.stream
            .get_mut()
            .write_all(b"\0AUTH EXTERNAL\r\nDATA\r\n")?;
        loop {
            let mut answer = String::new();
            // More than any answer needs, so that a wrong socket cannot fill the memory.
            bus.stream.by_ref().take(1024).read_line(&mut answer)?;
            if answer.starts_with("OK ") {
                bus.stream.get_mut().write_all(b"BEGIN\r\n")?;
                return Ok(bus);
            }
            if !answer.starts_with("DATA") {
                return Err(ErrorKind::PermissionDenied.into());
            }
        }
    }

    pub fn call(&mut self, member: &str, body: Vec<Value>) -> io::Result<()> {
        let texts = [
            (PATH, BUS_PATH),
            (INTERFACE, BUS),
            (MEMBER, member),
            (DESTINATION, BUS),
        ];
        self.send(Message::new(CALL, &texts, body))
    }

    pub fn reply(&mut self, to: &Message, body: Vec<Value>) -> io::Result<()> {
        self.answer(
            to,
            Message::new(RETURN, &[(DESTINATION, &to.texts[SENDER])], body),
        )
    }

    pub fn reply_error(&mut self, to: &Message, name: &str, text: &str) -> io::Result<()> {
        let texts = [(DESTINATION, to.texts[SENDER].as_str()), (ERROR_NAME, name)];
        self.answer(to, Message::new(ERROR, &texts, vec![text.into()]))
    }

    fn answer(&mut self, to: &Message, mut message: Message) -> io::Result<()> {
        if to.flags & NO_REPLY != 0 {
            return Ok(());
        }
        message.reply_serial = to.serial;
        self.send(message)
    }

    fn send(&mut self, mut message: Message) -> io::Result<()> {
        self.serial = self.serial.checked_add(1).unwrap_or(1);
        message.serial = self.serial;
        self.stream.get_mut().write_all(&message.encode())
    }

    /// Waits for the next message. A body with anything but strings and numbers comes
    /// without its values: no method here takes one.
    pub fn receive(&mut self) -> io::Result<Message> {
        let mut start = [0; 16];
        self.stream.read_exact(&mut start)?;
        let big_endian = start[0] == b'B';
        let mut numbers = Reader {
            data: &start,
            at: 4,
            big_endian,
        };
        let mut number = || numbers.number().ok_or_else(malformed);
        let (body_size, serial, fields_size) = (number()? as usize, number()?, number()? as usize);
        let fields_padded = fields_size.next_multiple_of(8);
        if body_size.saturating_add(fields_padded) > MAX_MESSAGE {
            return Err(malformed());
        }
        let mut rest = vec![0; fields_padded + body_size];
        self.stream.read_exact(&mut rest)?;

        let mut message = Message {
            kind: start[1],
            flags: start[2],
            serial,
            ..Message::default()
        };
        let mut fields = Reader {
            data: &rest[..fields_size],
            at: 0,
            big_endian,
        };
        while fields.at < fields_size && fields.field(&mut message).is_some() {}

        let mut values = Reader {
            data: &rest[fields_padded..],
            at: 0,
            big_endian,
        };
        let value = |kind| match kind {
            's' => values.text().map(Value::Text),
            'u' => values.number().map(Value::Number),
            _ => None,
        };
        message.body = message.texts[SIGNATURE]
            .chars()
            .map(value)
            .collect::<Option<_>>()
            .unwrap_or_default();
        Ok(message)
    }
}

#[cfg(test)]
pub mod tests {
    use std::io::Cursor;

    use super::*;

    /// A connection whose other end is two buffers.
    #[derive(Default)]
    pub struct Pipe {
        pub from_bus: Cursor<Vec<u8>>,
        pub sent: Vec<u8>,
    }

    impl Read for Pipe {
        fn read(&mut self, data: &mut [u8]) -> io::Result<usize> {
            self.from_bus.read(data)
        }
    }

    impl Write for Pipe {
        fn write(&mut self, data: &[u8]) -> io::Result<usize> {
            self.sent.write(data)
        }

        fn flush(&mut self) -> io::Result<()> {
            Ok(())
        }
    }

    impl Bus<Pipe> {
        /// What was sent since the last time.
        pub fn sent(&mut self) -> Vec<u8> {
            std::mem::take(&mut self.stream.get_mut().sent)
        }
    }

    fn pipe(from_bus: &[u8]) -> Pipe {
        Pipe {
            from_bus: Cursor::new(from_bus.to_vec()),
            sent: Vec::new(),
        }
    }

    pub fn received(data: &[u8]) -> Vec<Message> {
        let mut bus = Bus::new(pipe(data));
        std::iter::from_fn(|| bus.receive().ok()).collect()
    }

    #[test]
    fn sockets_are_found_in_an_address() {
        let path = |path: &str| SocketAddr::from_pathname(path).unwrap();
        for (address, want) in [
            ("", vec![]),
            ("tcp:host=localhost,port=1", vec![]),
            (
                "unix:path=/run/user/1000/bus",
                vec![path("/run/user/1000/bus")],
            ),
            (
                "unix:path=/a%20b;unix:guid=1,path=c",
                vec![path("/a b"), path("c")],
            ),
            (
                "unix:path=%zz;unix:path=%+1;unix:path=/a%2;unixexec:path=/bin/sh",
                vec![],
            ),
        ] {
            let got: Vec<_> = sockets(address)
                .iter()
                .map(|socket| socket.as_pathname().map(Into::into))
                .collect();
            let want: Vec<Option<std::path::PathBuf>> = want
                .iter()
                .map(|socket| socket.as_pathname().map(Into::into))
                .collect();
            assert_eq!(got, want, "{address}");
        }
        let hidden = sockets("unix:abstract=/tmp/dbus-1,guid=12");
        assert_eq!(hidden[0].as_abstract_name(), Some(&b"/tmp/dbus-1"[..]));
    }

    #[test]
    fn messages_survive_the_wire() {
        let texts = [
            (PATH, "/ScreenSaver"),
            (MEMBER, "Inhibit"),
            (SENDER, ":1.5"),
        ];
        let body = vec!["å".into(), 5.into(), "".into(), "abc".into()];
        let mut sent = Message {
            serial: 7,
            reply_serial: 9,
            ..Message::new(CALL, &texts, body)
        };
        let got = received(&[sent.encode(), sent.encode()].concat());
        sent.texts[SIGNATURE] = "suss".into();
        assert_eq!(got, [sent.clone(), sent]);
    }

    #[test]
    fn big_endian_messages_are_understood() {
        let got =
            received(b"B\x01\0\x01\0\0\0\x04\0\0\0\x02\0\0\0\x07\x08\x01g\0\x01u\0\0\0\0\0\x2a");
        assert_eq!((got[0].serial, &got[0].body), (2, &vec![42.into()]));
    }

    #[test]
    fn broken_messages_do_no_harm() {
        let whole =
            Message::new(CALL, &[(MEMBER, "Inhibit")], vec!["text".into(), 1.into()]).encode();
        for at in 0..whole.len() {
            for value in [0, 1, 0x7f, 0xff] {
                let mut broken = whole.clone();
                broken[at] = value;
                received(&broken);
            }
            assert_eq!(received(&whole[..at]), []);
        }
    }

    #[test]
    fn login_waits_for_the_ok() {
        let mut bus = Bus::login(pipe(b"DATA\r\nOK 1234\r\n")).ok().unwrap();
        assert_eq!(bus.sent(), b"\0AUTH EXTERNAL\r\nDATA\r\nBEGIN\r\n");
        for refused in [&b"REJECTED ANONYMOUS\r\n"[..], b"DATA\r\n", b""] {
            assert!(Bus::login(pipe(refused)).is_err());
        }
    }
}
