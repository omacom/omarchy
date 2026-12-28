//! Owns org.freedesktop.ScreenSaver for the shell's idle service, which runs this as a
//! child and reads one JSON line per change in the outstanding inhibits. Browsers and
//! players request idle inhibition over this D-Bus name (xdg-desktop-portal-gtk forwards
//! the Inhibit portal here too), and QML has no way to export a D-Bus object of its own.
//!
//! Only `ScreenSaver` is owned. Chromium sends audio, downloads, and `WebRTC` to
//! org.freedesktop.PowerManagement, which stays unowned so background music cannot pin
//! the screensaver and lock off.
//!
//! `shell/plugins/services/idle/screensaver.py` does the same where this is not built.

mod bus;

use std::fmt::Write as _;
use std::fs;
use std::hash::{BuildHasher, RandomState};
use std::io::{self, ErrorKind, Read, Write};
use std::process::{self, ExitCode};
use std::thread;

use bus::{
    BUS, Bus, CALL, ERROR, ERROR_NAME, INTERFACE, MEMBER, Message, PATH, SENDER, SIGNAL, Value,
};

const NAME: &str = "org.freedesktop.ScreenSaver";
const MAX_INHIBITORS: usize = 256;
const MAX_TEXT: usize = 4096;

/// The idle service does not start the helper again after this one.
const NO_SESSION_BUS: u8 = 78;

/// Only programs that leave the bus: the last argument is the new owner.
const LEAVERS: &str = "type='signal',sender='org.freedesktop.DBus',path='/org/freedesktop/DBus',\
                       interface='org.freedesktop.DBus',member='NameOwnerChanged',arg2=''";

const INTROSPECTION: &str = r#"<!DOCTYPE node PUBLIC "-//freedesktop//DTD D-BUS Object Introspection 1.0//EN"
 "http://www.freedesktop.org/standards/dbus/1.0/introspect.dtd">
<node>
  <interface name="org.freedesktop.ScreenSaver">
    <method name="Inhibit">
      <arg name="application_name" type="s" direction="in"/>
      <arg name="reason_for_inhibit" type="s" direction="in"/>
      <arg name="cookie" type="u" direction="out"/>
    </method>
    <method name="UnInhibit">
      <arg name="cookie" type="u" direction="in"/>
    </method>
  </interface>
  <interface name="org.freedesktop.DBus.Properties">
    <method name="GetAll">
      <arg name="interface_name" type="s" direction="in"/>
      <arg name="properties" type="a{sv}" direction="out"/>
    </method>
  </interface>
  <interface name="org.freedesktop.DBus.Introspectable">
    <method name="Introspect">
      <arg name="xml_data" type="s" direction="out"/>
    </method>
  </interface>
  <interface name="org.freedesktop.DBus.Peer">
    <method name="Ping"/>
    <method name="GetMachineId">
      <arg name="machine_uuid" type="s" direction="out"/>
    </method>
  </interface>
</node>
"#;

/// What tools find on their way down to the two paths.
fn children(path: &str) -> Option<&'static str> {
    match path {
        "/" => Some(r#"<node><node name="org"/><node name="ScreenSaver"/></node>"#),
        "/org" => Some(r#"<node><node name="freedesktop"/></node>"#),
        "/org/freedesktop" => Some(r#"<node><node name="ScreenSaver"/></node>"#),
        _ => None,
    }
}

struct Inhibitor {
    app: String,
    reason: String,
    owner: String,
    cookie: u32,
}

fn put_json(line: &mut String, text: &str) {
    line.push('"');
    for letter in text.chars() {
        match letter {
            '"' | '\\' => line.extend(['\\', letter]),
            '\0'..=' ' if letter != ' ' => {
                let _ = write!(line, "\\u{:04x}", u32::from(letter));
            }
            _ => line.push(letter),
        }
    }
    line.push('"');
}

struct Helper<S, W> {
    bus: Bus<S>,
    out: W,
    inhibitors: Vec<Inhibitor>,
    next_cookie: u32,
    owns_name: bool,
    shell_gone: bool,
}

impl<S: Read + Write, W: Write> Helper<S, W> {
    fn new(bus: Bus<S>, out: W, next_cookie: u32) -> Self {
        Self {
            bus,
            out,
            inhibitors: Vec::new(),
            next_cookie,
            owns_name: false,
            shell_gone: false,
        }
    }

    fn publish(&mut self) {
        let mut line = String::from("{\"inhibitors\":[");
        for (index, held) in self.inhibitors.iter().enumerate() {
            line.push_str(if index == 0 {
                "{\"app\":"
            } else {
                ",{\"app\":"
            });
            put_json(&mut line, &held.app);
            line.push_str(",\"reason\":");
            put_json(&mut line, &held.reason);
            line.push('}');
        }
        line.push_str("]}\n");
        self.shell_gone = self
            .out
            .write_all(line.as_bytes())
            .and_then(|()| self.out.flush())
            .is_err();
    }

    /// Never 0, which xdg-desktop-portal-gtk skips on `UnInhibit`.
    fn new_cookie(&mut self) -> u32 {
        loop {
            let cookie = self.next_cookie;
            self.next_cookie = cookie.wrapping_add(1);
            if cookie != 0 && self.inhibitors.iter().all(|held| held.cookie != cookie) {
                return cookie;
            }
        }
    }

    fn release(&mut self, gone: impl Fn(&Inhibitor) -> bool) {
        let before = self.inhibitors.len();
        self.inhibitors.retain(|held| !gone(held));
        if self.inhibitors.len() != before {
            self.publish();
        }
    }

    fn inhibit(&mut self, message: &Message, app: &str, reason: &str) -> io::Result<()> {
        if self.inhibitors.len() >= MAX_INHIBITORS {
            let name = "org.freedesktop.DBus.Error.LimitsExceeded";
            return self
                .bus
                .reply_error(message, name, "too many outstanding inhibits");
        }
        let cookie = self.new_cookie();
        let short = |text: &str| text.chars().take(MAX_TEXT).collect();
        let owner = message.texts[SENDER].clone();
        self.inhibitors.push(Inhibitor {
            app: short(app),
            reason: short(reason),
            owner,
            cookie,
        });
        self.publish();
        if self.shell_gone {
            let name = "org.freedesktop.DBus.Error.Failed";
            return self
                .bus
                .reply_error(message, name, "idle service disconnected");
        }
        self.bus.reply(message, vec![cookie.into()])
    }

    fn answer(&mut self, message: &Message) -> io::Result<()> {
        let [path, interface, member] =
            [PATH, INTERFACE, MEMBER].map(|field| message.texts[field].as_str());
        // Chromium, Chrome, Electron, Steam, and xdg-desktop-portal-gtk call the standard
        // path; Firefox, Zen, and VLC call the legacy KDE path.
        let ours = matches!(path, "/org/freedesktop/ScreenSaver" | "/ScreenSaver");
        let invalid = "org.freedesktop.DBus.Error.InvalidArgs";
        match (interface, member) {
            ("org.freedesktop.DBus.Peer", "Ping") => self.bus.reply(message, vec![]),
            ("org.freedesktop.DBus.Peer", "GetMachineId") => {
                match fs::read_to_string("/etc/machine-id") {
                    Ok(id) => self.bus.reply(message, vec![id.trim().into()]),
                    Err(error) => {
                        let name = "org.freedesktop.DBus.Error.Failed";
                        self.bus.reply_error(message, name, &error.to_string())
                    }
                }
            }
            ("org.freedesktop.DBus.Introspectable", "Introspect") if ours => {
                self.bus.reply(message, vec![INTROSPECTION.into()])
            }
            ("org.freedesktop.DBus.Properties", "GetAll") if ours => {
                self.bus.reply(message, vec![Value::NoProperties])
            }
            (NAME | "", "Inhibit") if ours => match message.body.as_slice() {
                [Value::Text(app), Value::Text(reason)] => self.inhibit(message, app, reason),
                _ => self
                    .bus
                    .reply_error(message, invalid, "Inhibit takes two strings"),
            },
            (NAME | "", "UnInhibit") if ours => match message.body.as_slice() {
                [Value::Number(cookie)] => {
                    let result = self.bus.reply(message, vec![]);
                    // Only the caller that took an inhibit can release it.
                    self.release(|held| {
                        held.cookie == *cookie && held.owner == message.texts[SENDER]
                    });
                    result
                }
                _ => self
                    .bus
                    .reply_error(message, invalid, "UnInhibit takes a cookie"),
            },
            _ => match children(path).filter(|_| member == "Introspect") {
                Some(children) => self.bus.reply(message, vec![children.into()]),
                None => self.bus.reply_error(
                    message,
                    "org.freedesktop.DBus.Error.UnknownMethod",
                    "no such method",
                ),
            },
        }
    }

    fn notice(&mut self, message: &Message) {
        if message.texts[SENDER] != BUS {
            return;
        }
        match (message.texts[MEMBER].as_str(), message.body.as_slice()) {
            // A caller that leaves the bus without UnInhibit, by crashing or quitting
            // mid-video, releases everything it held. Only the unique name vanishing means
            // it disconnected; dropping a well-known name (like an MPRIS name) leaves it
            // connected and inhibiting, and holds nothing here.
            ("NameOwnerChanged", [Value::Text(name), _, Value::Text(owner)])
                if owner.is_empty() =>
            {
                self.release(|held| held.owner == *name);
            }
            ("NameAcquired", [Value::Text(name)]) if name == NAME => self.owns_name = true,
            ("NameLost", [Value::Text(name)]) if name == NAME && self.owns_name => {
                self.owns_name = false;
                self.release(|_| true);
            }
            _ => {}
        }
    }

    fn serve(&mut self) -> io::Result<()> {
        self.bus.call("Hello", vec![])?;
        self.bus.call("AddMatch", vec![LEAVERS.into()])?;
        // 0 waits in line: a replacement shell can start before the old helper has seen its
        // pipe close.
        self.bus.call("RequestName", vec![NAME.into(), 0.into()])?;
        self.publish();
        while !self.shell_gone {
            let message = self.bus.receive()?;
            match message.kind {
                CALL if !message.texts[SENDER].is_empty() => self.answer(&message)?,
                SIGNAL => self.notice(&message),
                // One of the three calls above, without which nothing works. A reply to a
                // caller that has left meanwhile fails too, and matters to nobody.
                ERROR if message.texts[SENDER] == BUS && message.reply_serial <= 3 => {
                    eprintln!("omarchy-idle: {}", message.texts[ERROR_NAME]);
                    return Err(ErrorKind::Other.into());
                }
                _ => {}
            }
        }
        Ok(())
    }
}

fn main() -> ExitCode {
    let bus = match Bus::session() {
        Ok(Some(bus)) => bus,
        Ok(None) => return ExitCode::from(NO_SESSION_BUS),
        // The shell tries again.
        Err(_) => return ExitCode::FAILURE,
    };
    // The shell holds this pipe open for as long as it runs, so its closing means the
    // shell is gone, however it went.
    thread::spawn(|| {
        let _ = io::copy(&mut io::stdin(), &mut io::sink());
        process::exit(0);
    });
    // A random start keeps a stale cookie from before a restart from matching one handed
    // out since. The standard library has no other source of random numbers.
    let random = RandomState::new().hash_one(NAME) % 0x7FFF_FFFF;
    let next_cookie = u32::try_from(random).unwrap_or(0) + 1;
    match Helper::new(bus, io::stdout(), next_cookie).serve() {
        Ok(()) => ExitCode::SUCCESS,
        Err(_) => ExitCode::FAILURE,
    }
}

#[cfg(test)]
mod tests;
