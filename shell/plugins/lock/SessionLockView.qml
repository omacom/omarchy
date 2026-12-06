import QtQuick

// The lock view as the session lock shows it: bound to the lock service's
// state, with its edits and requests sent back to the service. Its own file so
// the tests drive the password text and reveal wiring rather than a copy of it.
LockView {
  required property var service

  fingerprintConfigured: service.fingerprintConfigured || service.fingerprintUnavailable
  fingerprintUnavailable: service.fingerprintUnavailable
  authenticatingPassword: service.authenticatingPassword
  failureMessage: service.failureMessage
  failedAttempts: service.failedAttempts
  inputEnabled: service.lockRequested
  loadBackground: service.locked
  passwordText: service.enteredPassword
  passwordVisible: service.passwordVisible
  onPasswordTextEdited: function(password) { service.enteredPassword = password }
  onPasswordVisibleEdited: function(visible) { service.passwordVisible = visible }
  onSubmitPassword: function(password) { service.submitPassword(password) }
  onClearFailureRequested: service.failureMessage = ""
  onWakeRequested: service.runWake()
}
