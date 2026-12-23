#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

node - "$ROOT" <<'NODE'
const path = require('path')
const root = process.argv[2]
const fp = require(path.join(root, 'shell/plugins/lock/FingerprintModel.js'))

const assert = (cond, msg) => {
  if (!cond) {
    console.log('not ok - ' + msg)
    process.exit(1)
  }
  console.log('ok - ' + msg)
}

const neededTrue = "/net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged ('net.reactivated.Fprint.Device', {'finger-needed': <true>}, @as [])"
const neededFalse = "/net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged ('net.reactivated.Fprint.Device', {'finger-needed': <false>}, @as [])"
const bothProps = "/net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged ('net.reactivated.Fprint.Device', {'finger-needed': <true>, 'finger-present': <true>}, @as [])"

assert(fp.parseFingerNeeded(neededTrue) === true, 'parseFingerNeeded reads true')
assert(fp.parseFingerNeeded(neededFalse) === false, 'parseFingerNeeded reads false')
assert(fp.parseFingerNeeded(bothProps) === true, 'parseFingerNeeded reads true when paired with finger-present')
assert(fp.parseFingerPresent(bothProps) === true, 'parseFingerPresent reads true when paired with finger-needed')
assert(fp.parseFingerNeeded("unrelated line") === null, 'parseFingerNeeded ignores unrelated lines')

assert(
  fp.parseVerifyStatus("/net/reactivated/Fprint/Device/0: net.reactivated.Fprint.Device.VerifyStatus ('verify-match', true)") === 'match',
  'parseVerifyStatus classifies verify-match'
)
assert(
  fp.parseVerifyStatus("/net/reactivated/Fprint/Device/0: net.reactivated.Fprint.Device.VerifyStatus ('verify-no-match', false)") === 'reject',
  'parseVerifyStatus classifies verify-no-match as reject'
)
assert(
  fp.parseVerifyStatus("/net/reactivated/Fprint/Device/0: net.reactivated.Fprint.Device.VerifyStatus ('verify-retry-scan', false)") === 'reject',
  'parseVerifyStatus classifies verify-retry-scan as reject'
)
assert(
  fp.parseVerifyStatus("/net/reactivated/Fprint/Device/0: net.reactivated.Fprint.Device.VerifyStatus ('verify-disconnected', true)") === 'error',
  'parseVerifyStatus classifies verify-disconnected as error'
)
assert(fp.parseVerifyStatus("unrelated line") === null, 'parseVerifyStatus ignores unrelated lines')

assert(
  fp.parseNameOwnerLost("The name net.reactivated.Fprint does not have an owner") === true,
  'parseNameOwnerLost catches gdbus no-owner notice'
)
assert(
  fp.parseNameOwnerLost("/org/freedesktop/DBus: org.freedesktop.DBus.NameOwnerChanged ('net.reactivated.Fprint', ':1.42', '')") === true,
  'parseNameOwnerLost catches NameOwnerChanged with empty new owner'
)
assert(
  fp.parseNameOwnerLost("/org/freedesktop/DBus: org.freedesktop.DBus.NameOwnerChanged ('net.reactivated.Fprint', '', ':1.42')") === false,
  'parseNameOwnerLost ignores NameOwnerChanged when fprintd starts'
)
NODE
