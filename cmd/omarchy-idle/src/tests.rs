use std::cell::RefCell;
use std::rc::Rc;

use super::*;
use crate::bus::tests::{Pipe, received};

/// What the shell has read, or nothing once it is gone.
#[derive(Clone, Default)]
struct Shell(Rc<RefCell<Option<String>>>);

impl Shell {
    fn last(&self) -> String {
        self.0
            .borrow()
            .as_deref()
            .unwrap_or_default()
            .lines()
            .last()
            .unwrap_or_default()
            .into()
    }
}

impl Write for Shell {
    fn write(&mut self, data: &[u8]) -> io::Result<usize> {
        let mut read = self.0.borrow_mut();
        let text = read.as_mut().ok_or(ErrorKind::BrokenPipe)?;
        text.push_str(str::from_utf8(data).unwrap());
        Ok(data.len())
    }

    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

fn helper() -> (Helper<Pipe, Shell>, Shell) {
    let shell = Shell(Rc::new(RefCell::new(Some(String::new()))));
    (
        Helper::new(Bus::new(Pipe::default()), shell.clone(), 1),
        shell,
    )
}

/// The answer to a call, and its bytes.
fn ask(helper: &mut Helper<Pipe, Shell>, texts: [&str; 4], body: Vec<Value>) -> (Message, Vec<u8>) {
    let [sender, path, interface, member] = texts;
    let texts = [
        (SENDER, sender),
        (PATH, path),
        (INTERFACE, interface),
        (MEMBER, member),
    ];
    let call = Message {
        serial: 3,
        ..Message::new(CALL, &texts, body)
    };
    helper.answer(&received(&call.encode())[0]).unwrap();
    let sent = helper.bus.sent();
    (received(&sent).remove(0), sent)
}

fn call(helper: &mut Helper<Pipe, Shell>, sender: &str, member: &str, body: Vec<Value>) -> Message {
    ask(helper, [sender, "/ScreenSaver", NAME, member], body).0
}

fn inhibit(helper: &mut Helper<Pipe, Shell>, sender: &str, app: &str, reason: &str) -> u32 {
    match call(helper, sender, "Inhibit", vec![app.into(), reason.into()]).body[..] {
        [Value::Number(cookie)] => cookie,
        ref other => panic!("no cookie but {other:?}"),
    }
}

fn from_bus(member: &str, body: Vec<Value>) -> Message {
    Message::new(SIGNAL, &[(SENDER, BUS), (MEMBER, member)], body)
}

fn left(who: &str) -> Message {
    from_bus("NameOwnerChanged", vec![who.into(), who.into(), "".into()])
}

const NONE: &str = r#"{"inhibitors":[]}"#;

#[test]
fn inhibits_are_held_and_released() {
    let (mut helper, shell) = helper();
    let first = inhibit(&mut helper, ":1.1", "firefox", "video");
    assert_eq!(
        shell.last(),
        r#"{"inhibitors":[{"app":"firefox","reason":"video"}]}"#
    );
    let second = inhibit(
        &mut helper,
        ":1.2",
        "a \"b\"\\\n\u{1}ø",
        &"ø".repeat(MAX_TEXT + 1),
    );
    assert!(first != 0 && first != second);
    assert!(
        shell
            .last()
            .contains(r#"{"app":"a \"b\"\\\u000a\u0001ø","reason":"øø"#)
    );
    assert_eq!(helper.inhibitors[1].reason, "ø".repeat(MAX_TEXT));

    call(&mut helper, ":1.2", "UnInhibit", vec![first.into()]);
    helper.notice(&left("org.mpris.MediaPlayer2.firefox"));
    assert_eq!(
        helper.inhibitors.len(),
        2,
        "another program released an inhibit"
    );
    helper.notice(&left(":1.2"));
    assert_eq!(helper.inhibitors.len(), 1);
    call(&mut helper, ":1.1", "UnInhibit", vec![first.into()]);
    assert_eq!(shell.last(), NONE);
}

#[test]
fn only_a_name_that_was_owned_can_be_lost() {
    let (mut helper, shell) = helper();
    inhibit(&mut helper, ":1.1", "a", "");
    helper.notice(&from_bus("NameLost", vec![NAME.into()]));
    assert_eq!(helper.inhibitors.len(), 1, "waiting in line loses nothing");
    helper.notice(&from_bus("NameAcquired", vec![NAME.into()]));
    helper.notice(&from_bus("NameLost", vec![":1.9".into()]));
    helper.notice(&Message::new(
        SIGNAL,
        &[(SENDER, ":1.7"), (MEMBER, "NameLost")],
        vec![NAME.into()],
    ));
    assert_eq!(helper.inhibitors.len(), 1);
    helper.notice(&from_bus("NameLost", vec![NAME.into()]));
    assert_eq!(shell.last(), NONE);
}

#[test]
fn standard_calls_are_answered() {
    let (mut helper, _) = helper();
    let mut standard =
        |path, interface, member, body| ask(&mut helper, [":1.1", path, interface, member], body);
    for path in ["/", "/org", "/org/freedesktop"] {
        let (answer, _) = standard(
            path,
            "org.freedesktop.DBus.Introspectable",
            "Introspect",
            vec![],
        );
        assert_eq!(answer.body, [children(path).unwrap().into()]);
    }
    let (answer, _) = standard(
        "/ScreenSaver",
        "org.freedesktop.DBus.Introspectable",
        "Introspect",
        vec![],
    );
    assert_eq!(answer.body, [INTROSPECTION.into()]);
    let (answer, bytes) = standard(
        "/ScreenSaver",
        "org.freedesktop.DBus.Properties",
        "GetAll",
        vec![NAME.into()],
    );
    assert_eq!(answer.texts[bus::SIGNATURE], "a{sv}");
    assert!(bytes.ends_with(&[0; 8]));
    let (answer, _) = standard("/any", "org.freedesktop.DBus.Peer", "GetMachineId", vec![]);
    let id = fs::read_to_string("/etc/machine-id").unwrap_or_default();
    assert!(id.is_empty() || answer.body == [id.trim().into()]);
    let (answer, _) = standard("/any", "org.freedesktop.DBus.Peer", "Ping", vec![]);
    assert_eq!(
        (
            answer.reply_serial,
            answer.body.len(),
            answer.texts[ERROR_NAME].as_str()
        ),
        (3, 0, "")
    );
}

#[test]
fn nobody_gets_cookie_zero() {
    let (mut helper, _) = helper();
    helper.next_cookie = u32::MAX;
    assert_eq!(inhibit(&mut helper, ":1.1", "a", ""), u32::MAX);
    assert_eq!(inhibit(&mut helper, ":1.1", "b", ""), 1);
}

#[test]
fn a_call_that_wants_no_answer_gets_none() {
    let (mut helper, shell) = helper();
    let texts = [
        (SENDER, ":1.1"),
        (PATH, "/ScreenSaver"),
        (MEMBER, "Inhibit"),
    ];
    let call = Message {
        flags: 1,
        ..Message::new(CALL, &texts, vec!["a".into(), "b".into()])
    };
    helper.answer(&call).unwrap();
    assert_eq!(helper.bus.sent(), []);
    assert_eq!(shell.last(), r#"{"inhibitors":[{"app":"a","reason":"b"}]}"#);
}

#[test]
fn refusals_say_why() {
    let (mut helper, shell) = helper();
    for _ in 0..MAX_INHIBITORS {
        inhibit(&mut helper, ":1.1", "a", "");
    }
    for (member, body, want) in [
        ("Inhibit", vec!["a".into(), "".into()], "LimitsExceeded"),
        ("Inhibit", vec!["a".into()], "InvalidArgs"),
        ("UnInhibit", vec!["a".into()], "InvalidArgs"),
        ("Lock", vec![], "UnknownMethod"),
    ] {
        let answer = call(&mut helper, ":1.1", member, body);
        assert_eq!(
            answer.texts[ERROR_NAME],
            format!("org.freedesktop.DBus.Error.{want}")
        );
    }

    helper.notice(&left(":1.1"));
    *shell.0.borrow_mut() = None;
    let answer = call(&mut helper, ":1.1", "Inhibit", vec!["a".into(), "".into()]);
    assert_eq!(answer.body, ["idle service disconnected".into()]);
    assert!(helper.shell_gone);
}

#[test]
fn an_error_from_the_bus_ends_it() {
    let error = |serial| Message {
        reply_serial: serial,
        ..Message::new(
            ERROR,
            &[
                (SENDER, BUS),
                (ERROR_NAME, "org.freedesktop.DBus.Error.Failed"),
            ],
            vec![],
        )
    };
    // The second one is about a caller that has left, and only the end of the
    // connection after it stops the helper.
    for (serial, want) in [(3, ErrorKind::Other), (4, ErrorKind::UnexpectedEof)] {
        let pipe = Pipe {
            from_bus: io::Cursor::new(error(serial).encode()),
            sent: vec![],
        };
        let (_, shell) = helper();
        let mut helper = Helper::new(Bus::new(pipe), shell.clone(), 1);
        assert_eq!(helper.serve().unwrap_err().kind(), want);
        assert_eq!(shell.last(), NONE);
    }
}
