# Passkeys

Omarchy provides opt-in, TPM-backed FIDO2 / CTAP 2.1 passkeys behind **Setup > Security > Passkeys** (`omarchy security passkeys`) on machines with TPM 2.0 (`omarchy-hw-tpm2`). Because Linux desktop browsers do not yet expose a generic third-party platform-authenticator API (`PublicKeyCredential.isUserVerifyingPlatformAuthenticatorAvailable()`), the daemon exposes a virtual CTAP 2.1 USB HID security key via `/dev/uhid` while binding key material and PIN verification to `/dev/tpmrm0` and requiring physical keyboard confirmation through an isolated `/dev/input` helper.

## Architecture

```
Browser (WebAuthn CTAP2 ClientPIN / FIDO2)
  │  /dev/hidraw*  (systemd 60-fido-id.rules + 70-uaccess.rules)
  ▼
Linux UHID (/dev/uhid, passed via systemd OpenFile=/dev/uhid:uhid)
  │
  ▼
omarchy-passkeysd.service (omarchy-passkeys-core serve)
  │  User=omarchy-passkeys, OpenFile=/dev/tpmrm0:tpmrm + OpenFile=/dev/uhid:uhid
  │  InaccessiblePaths=-/dev/input, StateDirectory=omarchy-passkeys (0700)
  ├──► /dev/tpmrm0          TPM 2.0 SRK, P-256 ECDSA, HMAC, DA-protected sealed PIN secret
  ├──► /run/omarchy-passkeys/status.sock   (0666, read-only status/prompt stream)
  ├──► /run/omarchy-passkeys/manage.sock   (0666, SO_PEERCRED UID in config; list/delete with PIN+UP)
  ├──► /run/omarchy-passkeys/admin.sock    (0600, SO_PEERCRED uid == 0; pkexec/root admin ops)
  │
  └──► /run/omarchy-passkeys-presence/presence.sock (0600, SocketUser=omarchy-passkeys)
         │
         ▼
       omarchy-passkeys-presence.service (omarchy-passkeys-presence-core)
         User=omarchy-passkeys-presence, SupplementaryGroups=input
         DeviceAllow=char-input r, InaccessiblePaths=-/var/lib/omarchy-passkeys -/run/omarchy-passkeys
         └──► /dev/input/event* filtered via /sys/class/input (rejects /sys/devices/virtual)

Desktop UI (AuthServiceStore: shell/plugins/panels/passkeys/)
  ├──► ConfirmCard.qml  ──► read-only status.sock (WlrKeyboardFocus.None, no approval control)
  └──► Panel.qml        ──► manage.sock (list/delete) + pkexec bin/omarchy-security-passkeys panel
```

## Components

- `cmd/omarchy-passkeys/` (`omarchy-passkeys-core`): single Go binary (`CGO_ENABLED=0`) providing the system daemon (`serve`) and CLI subcommands (`status`, `doctor`, `watch`, `pin set|change`, `list`, `delete`, `reset`, `keys [set]`, `tpm protect`, `version`). Adapted from MIT-licensed `Divanyx/omapasskey` (`cmd/omarchy-passkeys/LICENSE`), carrying Omarchy AAGUID `6c8f3a14-7b2d-4e91-a4c3-6f6d72636879`, product string `"Omarchy Passkeys"` (`hidVendor=0x4F50`, `hidProduct=0x4B59`), `FIDO_2_0` + `FIDO_2_1`, `credProtect`, `hmac-secret` (PRF), `plat: false`, `alwaysUv: true`, `transports: ["usb"]`, and capacity limits of `1000` discoverable credentials / `5000` total credentials / `8` CTAP software PIN retries.
- `cmd/omarchy-passkeys-presence/` (`omarchy-passkeys-presence-core`): minimal standalone Go binary (`CGO_ENABLED=0`) with zero imports of TPM, CTAP, UHID, vault, or networking packages. Speaks a newline-delimited JSON protocol (`keyboards`, `wait`) over `/run/omarchy-passkeys-presence/presence.sock`, cancels pending waits on peer disconnect, and never forwards raw scancodes, keycodes, or evdev streams.
- `bin/omarchy-security-passkeys`: installs/removes on-demand units and `/etc/omarchy/passkeys.conf`, implements the unprivileged `--active` guard (`omarchy-menu.jsonc`), launches the desktop panel (`--interactive`) or terminal setup, and runs the `pkexec` line-protocol `panel` broker passing secrets only over `--pin-fd`, `--new-pin-fd`, and `--confirm-fd` pipes.
- `shell/plugins/panels/passkeys/`: first-party authentication service (`"kinds": ["service"]`, `"keepLoaded": true`, `"omarchy": { "capabilities": ["authentication"] }`) isolated inside `AuthServiceStore` (`shell/shell.qml`) so third-party plugins and generic `shell.summon` cannot drive it. Every `Text` item uses `Text.PlainText`, dynamic RP/user/error text is sanitized through `PasskeysModel.cleanText`, and zero plaintext PINs are persisted in QML properties or timers.
- `/etc/omarchy/passkeys.conf` (`0644`, root-owned): `users` (comma-separated numeric UIDs), `confirm_keys` (default `leftctrl+rightctrl`, 2–4 keys, `esc` disallowed), `min_pin_length` (default `6`, range `4..63`), `presence_timeout` (default `30`, range `5..120`), and `da_reserve` (`auto` or `>= 0`).

## Privilege separation & physical presence boundary

Omarchy never adds the logged-in desktop user to the `input` group (`test/acceptance.d/security-test.sh` enforces this invariant). Splitting `/dev/input` monitoring out of `omarchy-passkeys-core` preserves two boundaries:

- `omarchy-passkeys-presence-core` runs as dedicated system user `omarchy-passkeys-presence` with `SupplementaryGroups=input` and `DeviceAllow=char-input r`, while blocking access to `/dev/tpmrm0`, `/dev/uhid`, `/var/lib/omarchy-passkeys`, `/run/omarchy-passkeys`, and all networking (`PrivateNetwork=yes`, `IPAddressDeny=any`). `SO_PEERCRED` limits IPC clients to `uid == 0` and `omarchy-passkeys`.
- `omarchy-passkeysd.service` runs as `omarchy-passkeys` with `DeviceAllow=/dev/tpmrm0 rw` and `/dev/uhid rw` passed via systemd `OpenFile=/dev/tpmrm0:tpmrm` and `OpenFile=/dev/uhid:uhid` (avoiding any `tss` group or `tpm2-tss` udev dependency), `InaccessiblePaths=-/dev/input`, and zero access to `/dev/input`. `omarchy-passkeysd.service` scores `0.5 SAFE` and `omarchy-passkeys-presence.service` scores `0.6 SAFE` under `systemd-analyze security`.
- Presence inspection resolves `/sys/class/input/event*/device` and rejects symlinks resolving under `/sys/devices/virtual` or outside `/sys/devices`, preventing `uinput`, `ydotool`, `wtype`, remote-desktop virtual keyboards, or `uhid` BLE keyboards from confirming passkey operations or canceling prompts remotely.

## Root threat model & key hierarchy

The master secret `G` (32 bytes) is encrypted inside a TPM sealed object (`NoDA: false`) protected by `HKDF(PIN, salt)` (`salt` stored in `/var/lib/omarchy-passkeys/state.json`), and every credential's P-256 ECDSA key and `hmac-secret` key is created inside the TPM with `fixedTPM | fixedParent` (non-exportable) and authorized via `HKDF(G, ...)`. Credential metadata (RP ID, user handle, user name, display name) is AES-256-GCM encrypted under a key derived from `G`.

What this stops:

- **Offline file theft**: copying `/var/lib/omarchy-passkeys/state.json` yields only TPM-wrapped blobs and AES-GCM ciphertext bound to one TPM's primary SRK; guessing the PIN offline against the blob is impossible without that chip.
- **Unprivileged session snooping**: browser WebAuthn over `/dev/hidraw*` reaches only standard CTAP2 operations gated by `alwaysUv: true` (`CTAP2 clientPIN` handled natively by Chromium/Firefox over HID) and physical keyboard confirmation. `manage.sock` allows configured UIDs to list and delete credentials only after proving the PIN (subject to TPM DA limits) and confirming physically; `ConfirmCard.qml` only observes read-only `status.sock` events and has `WlrKeyboardFocus.None`.
- **Credential-free `pkexec` escalation**: `bin/omarchy-security-passkeys panel` validates `PKEXEC_UID` (non-zero existing user), resets `PATH` and `OMARCHY_PATH=/usr/share/omarchy`, and avoids argv/env secret leakage by reading PINs over pipe FDs.

What this does **not** stop (honest local-root limits):

- An attacker who already holds live root execution on a running desktop can inspect kernel/process memory while `G` or user sessions exist, impersonate `uid 0` over `admin.sock`, or—when `TPM_RH_LOCKOUT` has empty auth—call `TPM2_DictionaryAttackLockReset` to brute-force the PIN online without TPM lockout throttling. Enabling opt-in `tpm protect` closes the online DA reset vector as long as the one-time lockout recovery code is kept off the machine.

## TPM dictionary-attack headroom guard with LUKS

`systemd-cryptenroll --tpm2-with-pin` and passkey PIN unsealing (`NoDA: false`) share the chip's single hardware `TPMPT_LOCKOUT_COUNTER`. Per the TPM 2.0 specification, a **successful** `TPM2_Unseal` does not reset `TPMPT_LOCKOUT_COUNTER`; the counter increments on every wrong TPM auth and only decays once per `TPMPT_LOCKOUT_INTERVAL` seconds of powered-on time. On laptops whose firmware sets `TPMPT_MAX_AUTH_FAIL` as low as `3`, mistyped passkey PINs across boots could otherwise trip `TPM_RC_LOCKOUT` and break LUKS auto-unlock at the next boot.

To protect boot unlock:

1. Before calling `TPM2_Unseal` (and before triggering a physical confirmation prompt), `ctap2.Authenticator` queries `TPMPT_MAX_AUTH_FAIL`, `TPMPT_LOCKOUT_COUNTER`, and `TPMPT_Permanent.InLockout`.
2. `tpm.DefaultDAReserve` computes `min(2, max(0, maxAuthFail - 1))` (configurable in `/etc/omarchy/passkeys.conf` via `da_reserve = <N>` or `auto`; disabled if `MaxAuthFail == 0`). On a 3-try chip (`MaxAuthFail == 3`), `Reserve == 2`, leaving 2 attempts preserved for LUKS.
3. Whenever `InLockout` is true or `MaxAuthFail - LockoutCounter <= Reserve`, unsealing fails closed (`ErrLockout` -> CTAP `ERR_PIN_BLOCKED`) **without** touching `TPM2_Unseal`, **without** decrementing CTAP's 8 software `Retries`, and **never** calling `TPM2_DictionaryAttackLockReset`.
4. `status`, `doctor`, `status.sock`, `ConfirmCard.qml`, and `Panel.qml` surface the distinct headroom cooldown state alongside `LockoutCounter / MaxAuthFail` and `Reserve`.

## Opt-in `tpm protect` tradeoffs

`omarchy-passkeys-core tpm protect` sets an authorization secret on `TPM_RH_LOCKOUT` using a newly generated 32-character code (`tpm.AuthValue`) and requires the operator to verify its final 6 characters after displaying the full code before committing `TPM2_HierarchyChangeAuth`:

- **Stays opt-in**: locking `TPM_RH_LOCKOUT` with a single-purpose secret prevents root from calling `TPM2_DictionaryAttackLockReset`, which is irreversible without knowing the code or clearing the entire TPM.
- **Dual-boot safety**: if `TPMPT_Permanent.LockoutAuthSet` is already set (e.g., Windows BitLocker owns `TPM_RH_LOCKOUT`), `ProtectLockout` refuses cleanly (`ErrLockoutAuthSet`) rather than disturbing another OS's TPM hierarchy.
- **Shared clear blast radius**: clearing the TPM in UEFI firmware resets all hierarchies and permanently destroys both `/var/lib/omarchy-passkeys/` sealed keys and LUKS `--tpm2-with-pin` enrollment; always keep a LUKS Disk Lock recovery key and account backup sign-in methods.

## On-demand install & polkit integration

Unlike core system services packaged unconditionally in `omarchy-pkgs`, Passkeys keeps zero idle footprint for users who never enable it:

- `default/sysusers.d/omarchy-passkeys.conf`, `default/modules-load.d/omarchy-passkeys.conf`, `default/systemd/system/omarchy-passkeys-presence.{socket,service}`, and `default/systemd/system/omarchy-passkeysd.service` ship as passive templates under `/usr/share/omarchy/default/` and are copied atomically into `/etc/` only when enabled, and removed on `--disable` (leaving `/var/lib/omarchy-passkeys/state.json` intact unless `--wipe` is requested).
- `default/polkit/org.omarchy.security-passkeys.policy` is packaged into `/usr/share/polkit-1/actions/` automatically via the `omarchy` PKGBUILD glob; un-packaged developer checkouts fall back cleanly to `omarchy-shell -q omarchy.polkit expect "omarchy-security-passkeys panel" ...` + `PolkitModel.js` localization.

## Browser routing & future `credentialsd` criteria

Today `GetInfo` advertises `plat: false` and `transports: ["usb"]` so Chromium-family browsers and Firefox talk to the authenticator as a standard FIDO2 CTAP 2.1 device without relying on browser extensions or enterprise policies. Sites whose primary WebAuthn call specifies `authenticatorAttachment: "platform"` (such as Google's primary *Create a passkey* button) must use their roaming security-key path (*Use another device*).

Revisit moving to `credentialsd` / `webAuthenticationProxy` delegation (as a first-class `"platform"` option rather than replacing CTAP 2.1 HID) only when upstream Chromium and Firefox ship native Linux portal/daemon WebAuthn delegation in standard Arch packages without custom patches or extensions.
