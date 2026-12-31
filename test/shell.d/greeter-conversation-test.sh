#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The login screen's own handlers (default/splash/ui/greeter.qml) against a
# stand-in Greetd: what it sends greetd for each thing PAM says or asks.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const greeterQml = fs.readFileSync(path.join(root, 'default/splash/ui/greeter.qml'), 'utf8')

// The text of `function name(...) { ... }`, found by brace matching.
function qmlFunction(source, name) {
  const start = source.indexOf(`function ${name}(`)
  if (start < 0) fail(`greeter.qml defines ${name}`)
  let end = source.indexOf('{', start) + 1
  let depth = 1
  while (depth && end < source.length) {
    if (source[end] === '{') depth++
    if (source[end] === '}') depth--
    end++
  }
  return source.slice(start, end)
}

const heldTriggeredBody = greeterQml.match(/id: held\b[\s\S]*?onTriggered: \{([\s\S]*?)\n    \}/)[1]
const functions = ['dismiss', 'submit', 'restart', 'cancel', 'say', 'joined', 'refuse', 'onAuthMessage', 'onReadyToLaunch',
  'onAuthFailure', 'onError'].map(name => qmlFunction(greeterQml, name)).join('\n')
// The login screen's own starting values: every one-line string, real and
// bool property greeter.qml declares.
const properties = [...greeterQml.matchAll(/^  (?:readonly )?property (?:string|real|bool) (\w+): (.+)$/gm)]
const GreetdState = { Inactive: 0, Authenticating: 1, ReadyToLaunch: 2, Launching: 3, Launched: 4 }

// The login screen as it starts with OMARCHY_GREETER_USER set to namedUser,
// or '' to ask for the user (omarchy-system-login --ask-user).
function greeter(namedUser = 'alice', notice) {
  const s = {
    session: ['/usr/share/omarchy/default/splash/login-session'],
    Quickshell: { env: name => ({ OMARCHY_GREETER_USER: namedUser, OMARCHY_GREETER_NOTICE: notice })[name] },
    GreetdState,
    console: { warn() {} },
    password: {
      text: '',
      failed: false,
      take() { const text = this.text; this.text = ''; return text },
      clear() { this.text = '' }
    },
    fakeProgress: { running: false, restart() { this.running = true }, stop() { this.running = false } }
  }
  for (const [, name, value] of properties) s[name] = vm.runInNewContext(value, s)
  s.root = s
  s.held = {
    running: false,
    message: '',
    restart() { this.running = true },
    stop() { this.running = false },
    triggered() { this.running = false; s.heldTriggered() }
  }
  s.Greetd = {
    state: GreetdState.Inactive,
    sessions: [],
    replies: [],
    cancels: 0,
    launches: 0,
    createSession(user) { this.sessions.push(user); this.state = GreetdState.Authenticating },
    respond(response) { this.replies.push(response) },
    cancelSession() { this.cancels++; this.state = GreetdState.Inactive },
    launch() { this.launches++; this.state = GreetdState.Launching },
    // What greetd passes on from PAM.
    say(message, error = false) { s.onAuthMessage(message, error, false, false) },
    ask(message, echo = false) { s.onAuthMessage(message, false, true, echo) },
    ready() { this.state = GreetdState.ReadyToLaunch; s.onReadyToLaunch() },
    fail(message = '') { this.state = GreetdState.Inactive; s.onAuthFailure(message) }
  }
  vm.runInNewContext(`${functions}\nfunction heldTriggered() { var message = held.message; ${heldTriggeredBody} }`, s)
  s.type = text => { s.password.text = text; s.submit() }
  return s
}

let s = greeter()
assertEqual(`${s.step} ${s.echo}`, 'password false', 'the password for the named user is typed masked')
s.type('secret')
assertEqual(s.Greetd.sessions.join(), 'alice', 'the typed password starts a sign-in for the named user')
s.Greetd.ask('Password: ')
assertEqual(s.Greetd.replies.join(), 'secret', 'the typed password answers the first secret prompt')
s.Greetd.ready()
assertEqual(s.Greetd.launches, 1, 'a one-prompt password sign-in launches the session')

s = greeter()
s.type('dummy-pin')
s.Greetd.say('Use the Linux Hello PIN for this device.')
assertEqual(s.message, '', 'a message while the typed password waits is held at first')
s.Greetd.ask('PIN: ')
assertEqual(s.Greetd.replies.join(), 'dummy-pin', 'the typed PIN answers the prompt that follows')
assertEqual(s.held.running || s.message !== '', false, 'a message just before that prompt is dropped')

s = greeter()
s.type('dummy-password')
s.Greetd.say('Open your Authenticator app, and enter the number 76.')
s.held.triggered()
assertEqual(s.message, 'Open your Authenticator app, and enter the number 76.', 'a held message shows when no prompt follows at once')
assertEqual(s.pending, '', 'once a message has shown, the typed password answers nothing after it')
s.Greetd.say('Set up a PIN')
s.Greetd.ask('New PIN: ')
assertEqual(s.Greetd.replies.length, 0, 'a new PIN after a second factor is never the typed password')
assertEqual(s.step === 'prompt' && s.phase === 'password' && s.prompt, 'New PIN:', 'the new PIN is asked in the field')
assertEqual(s.message, 'Open your Authenticator app, and enter the number 76.\nSet up a PIN', 'messages in a row all show')
s.type('dummy-new-pin')
assertEqual(s.message, '', 'an answer clears what PAM said before it')
assertEqual(s.phase, 'progress', 'the field closes while PAM works on the answer')
assertEqual(s.fakeProgress.running, true, 'the bar moves while PAM works on the answer')
s.type('must-not-send')
s.Greetd.ask('Confirm PIN: ')
assertEqual(s.prompt, 'Confirm PIN:', 'the next prompt is asked in turn')
s.type('dummy-new-pin')
assertEqual(s.Greetd.replies.join(), 'dummy-new-pin,dummy-new-pin', 'each prompt gets the answer typed for it, once')
s.Greetd.ready()
assertEqual(s.Greetd.launches, 1, 'the session launches after the last prompt')

s = greeter()
s.type('dummy-password')
s.Greetd.say('Number: 76')
s.Greetd.ask('Continue? ', true)
assertEqual(s.message, 'Number: 76', 'a held message shows before a prompt the password does not answer')
assertEqual(s.echo && s.Greetd.replies.length === 0, true, 'a visible prompt is asked in the clear, not answered with the password')
s.type('')
assertEqual(s.Greetd.replies.length === 1 && s.Greetd.replies[0], '', 'an empty answer to a prompt goes to PAM')

s = greeter()
s.type('dummy-password')
s.Greetd.ask('One-time code: ', true)
s.type('424242')
assertEqual(s.Greetd.replies.join(), '424242', 'the code typed for a visible prompt goes to PAM')
s.Greetd.fail()
assertEqual(s.echo, false, 'after a visible prompt, a failure asks for the password masked')

s = greeter()
s.type('dummy-password')
s.Greetd.ask('One-time code: ', true)
s.dismiss()
assertEqual(s.echo, false, 'after a visible prompt, Escape asks for the password masked')

// pam_himmelblau after a wrong Hello PIN: why, then the PIN again.
s = greeter()
s.type('dummy-pin')
s.Greetd.say('Use the Linux Hello PIN for this device.')
s.Greetd.ask('PIN: ')
s.Greetd.say('Failed to authenticate with Hello PIN.')
s.Greetd.say('Use the Linux Hello PIN for this device.')
s.Greetd.ask('PIN: ')
assertEqual(s.message, 'Failed to authenticate with Hello PIN.\nUse the Linux Hello PIN for this device.', 'why PAM refused stays up while it asks again')
assertEqual(s.Greetd.replies.join(), 'dummy-pin', 'a repeated prompt is asked in the field')

s = greeter()
s.type('dummy-password')
s.Greetd.say('Challenge: 1234')
s.Greetd.say('Pass it to your token.')
s.Greetd.ask('Response: ', true)
assertEqual(s.message, 'Challenge: 1234\nPass it to your token.', 'messages held together all show')

s = greeter()
s.type('dummy-password')
s.Greetd.say('Number: 76')
let restarts = 0
s.held.restart = () => { restarts++ }
for (let i = 0; i < 9; i++) s.Greetd.say('Waiting for your phone.')
assertEqual(restarts, 0, 'later messages hold the typed password no longer')
s.held.triggered()
assertEqual(s.message, 'Number: 76\nWaiting for your phone.', 'a repeated message pushes nothing out, held ones too')
s.Greetd.say('That took too long.', true)
s.Greetd.say('Approve on your phone: 81')
assertEqual(s.message, 'That took too long.\nApprove on your phone: 81', 'what PAM says after an error shows under it')
assertEqual(s.messageIsError, false, 'and not as an error')
s.Greetd.fail()
assertEqual(s.message === 'That took too long.' && s.messageIsError, true, 'a failure keeps only what PAM said was wrong')

s = greeter()
s.type('dummy-password')
s.Greetd.ask('Password: ')
for (let i = 0; i < 3; i++) {
  s.Greetd.say('Place your finger on the reader.')
  s.Greetd.say('Failed to match.', true)
}
assertEqual(s.message, 'Failed to match.', 'a repeated error shows once')
// Himmelblau's authenticator setup: a QR code, whose rows can repeat, then
// the key to type instead.
s = greeter()
s.type('dummy-password')
s.Greetd.ask('Password: ')
const enrolment = 'Scan this code.\n█▀█ ▄\n█ █ ▀\n█▀█ ▄\nOr enter the key ABCD'
s.Greetd.say('Set up your authenticator.')
s.Greetd.say(enrolment)
assertEqual(s.message, `Set up your authenticator.\n${enrolment}`, 'a message of several lines shows as PAM sent it')

s = greeter()
s.type('dummy-pin')
s.Greetd.say('Use the Linux Hello PIN for this device.')
s.Greetd.say('The PIN is no longer valid.', true)
assertEqual(s.message === 'The PIN is no longer valid.' && s.messageIsError, true, 'an error shows at once, even while the typed password waits')
assertEqual(s.held.running, false, 'an error drops a held message')
assertEqual(s.pending, '', 'an error expires the typed password')
s.Greetd.ask('New PIN: ')
assertEqual(s.Greetd.replies.length === 0 && s.prompt, 'New PIN:', 'a prompt after an error is asked in the field')

s = greeter()
s.type('dummy-pin')
s.Greetd.say('Your account is locked.', true)
s.Greetd.fail()
assertEqual(s.message, 'Your account is locked.', 'a failure keeps what PAM said was wrong')
assertEqual(s.password.failed && s.step === 'password' && s.phase === 'password', true, 'a failure asks for the password again')

s = greeter()
s.type('dummy-password')
s.Greetd.ask('Password: ')
s.Greetd.say('Approve the sign-in on your phone.')
s.Greetd.fail()
assertEqual(s.message, '', 'a failure drops what PAM said along the way')

s = greeter()
s.type('dummy-password')
s.Greetd.ask('Password: ')
s.Greetd.ask('One-time code: ')
s.password.text = 'half-typed'
s.dismiss()
assertEqual(s.Greetd.cancels, 1, 'Escape at a prompt cancels the sign-in')
assertEqual(s.password.text + s.pending + s.step, 'password', 'Escape at a prompt clears what was typed and goes back to the password')
s.type('dummy-pin')
s.Greetd.ask('PIN: ')
assertEqual(s.Greetd.replies.join(), 'dummy-password,dummy-pin', 'the next sign-in starts afresh')

s = greeter()
s.type('dummy-password')
s.dismiss()
assertEqual(s.Greetd.cancels === 0 && s.phase === 'progress' && s.pending, 'dummy-password', 'Escape while PAM works does not cancel: greetd replies once PAM returns')

s = greeter()
s.type('dummy-pin')
s.Greetd.ask('PIN: ')
s.Greetd.ready()
s.cancel()
assertEqual(s.Greetd.cancels, 0, 'nothing cancels a launching session')

s = greeter()
s.type('dummy-pin')
s.onError('connection lost')
assertEqual(s.password.failed && s.pending === '' && s.step, 'password', 'a greetd error is a failure')

s = greeter('')
assertEqual(s.step === 'user' && s.echo && s.prompt, 'Username', 'with no user named, the field asks for the name in the clear')
s.type('')
assertEqual(s.Greetd.sessions.length, 0, 'an empty name starts nothing')
s.type('carol@example.com')
assertEqual(s.Greetd.sessions.join(), 'carol@example.com', 'the typed name starts the sign-in')
assertEqual(s.pending, '', 'the typed name is never an answer to PAM')
s.Greetd.ask('Password: ')
assertEqual(s.Greetd.replies.length === 0 && s.echo === false && s.prompt, 'Password:', "PAM's password prompt is asked in the field, masked")
s.type('dummy-password')
s.Greetd.say('Open your Authenticator app, and enter the number 76.')
assertEqual(s.message, 'Open your Authenticator app, and enter the number 76.', 'with no typed password waiting, a message shows at once')
s.Greetd.ask('New PIN: ')
s.type('dummy-new-pin')
s.Greetd.ask('Confirm PIN: ')
s.type('dummy-new-pin')
assertEqual(s.Greetd.replies.join(), 'dummy-password,dummy-new-pin,dummy-new-pin', 'a first sign-in for a typed name runs through the field')
s.Greetd.ready()
assertEqual(s.Greetd.launches, 1, 'and launches the session')

s = greeter('', 'No account named carol.')
assertEqual(s.message, 'No account named carol.', 'the login screen says why it asks for a name')
s.type('carol')
assertEqual(s.message, '', 'and stops once one is typed')

s = greeter('')
s.type('carol@example.com')
s.Greetd.ask('PIN: ')
s.dismiss()
assertEqual(s.Greetd.cancels === 1 && s.user === '' && s.step, 'user', 'Escape at a prompt goes back to the name')

s = greeter('')
s.type('carol@example.com')
s.Greetd.ask('Password: ')
s.type('wrong')
s.Greetd.say('Approve the sign-in on your phone.')
s.Greetd.fail()
assertEqual(s.user === '' && s.step === 'user' && s.prompt, 'Username', 'a failure asks for the name again')
JS
