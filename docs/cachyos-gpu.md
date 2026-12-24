# Opt-in CachyOS GPU backend

`OMARCHY_GPU_BACKEND` is a single opt-in switch for NVIDIA machines on x86_64 Omarchy. It accepts `arch` (the default and unset behavior, which is stock Omarchy) or `cachyos`. The backend was originally developed against Omarchy v4.6.2 and ported to current Omarchy `quattro`. The `cachyos` backend pairs a CachyOS CPU-tier kernel with the exact matching CachyOS prebuilt NVIDIA module, keeps Omarchy's signed `linux-omarchy` kernel and module installed as the fallback and recovery path, and leaves AMD-only, Intel-only, pre-Maxwell, N1x/aarch64, and mixed-generation machines untouched or failed closed as described below.

The implementation is clean-room Omarchy shell code written from public facts. See [`NOTICE.md`](../NOTICE.md) for provenance and license findings. CachyOS's `chwd`, `cachyos-drm-awaiter`, `cachyos-hooks`, `cachyos-settings`, `cachyos-branding`, `systemd-boot-manager`, `cachyos-ananicy-rules`, `cachyos-rate-mirrors`, and CachyOS `pacman` are never installed or invoked. No CachyOS package is added to the default pacman templates, ISO offline mirror, `[omarchy]` repository, or prebuilt images.

Intel GPU hardware setup is separate from `OMARCHY_GPU_BACKEND` and always uses Arch official packages on Intel display devices.

## Behavior matrix

| Switch | Hardware | Result |
| --- | --- | --- |
| unset / `arch` | Turing or newer | Stock Omarchy: `linux-omarchy-nvidia-open`, stock userspace, stock drop-ins and boot behavior. No CachyOS code runs beyond switch resolution. |
| unset / `arch` | Maxwell/Pascal/Volta x86 | Stock Omarchy 580xx selection, unchanged. |
| unset / `arch` | Pre-Maxwell | Stock "No compatible driver…" message and exit 0. |
| unset / `arch` | AMD-only, Intel-only, no NVIDIA, N1x/aarch64 | Stock no-op; no GPU changes. |
| `cachyos` | Turing or newer x86 | CachyOS tier kernel + `linux-cachyos-nvidia-open`, stock `nvidia-utils`/`libva-nvidia-driver`/`nvidia-container-toolkit`, signed `linux-omarchy-nvidia-open` fallback; backups; Omarchy boot pipeline; preferred kernel switch on live apply. |
| `cachyos` | Maxwell/Pascal/Volta x86 | CachyOS tier kernel + `linux-cachyos-nvidia-580xx`, `nvidia-580xx-utils`/`nvidia-container-toolkit`, signed `linux-omarchy-nvidia-580xx` fallback; backups; boot pipeline. |
| `cachyos` | Pre-Maxwell or unsupported NVIDIA ID | No-op with a log message; no repositories, keys, packages, or config. |
| `cachyos` | AMD-only, Intel-only, headless, N1x/aarch64 | No-op; no repositories, keys, packages, config, or state. |
| `cachyos` | Mixed Open + 580xx (or other incompatible NVIDIA branches) | Fail closed with the device IDs; no changes. |
| `cachyos` | Secure Boot enabled | Refused with an explanation; a fresh ISO install falls back to the stock `arch` driver with a warning. |
| invalid value | any | Error naming the allowed values (`arch`, `cachyos`) and exit non-zero with no changes. |

CPU tiers are selected from `/proc/cpuinfo` facts without `lscpu`: `generic` (`cachyos` repository), x86-64-v3 (`cachyos-v3`, `cachyos`), x86-64-v4 (`cachyos-v4`, `cachyos`), and AMD Zen 4/5 `znver4` (`cachyos-znver4`, `cachyos`, using the v4 mirrorlist for the tier section). Missing, partial, or ambiguous facts downgrade to a lower tier; detection never selects a tier above the CPU's detected capability.

## What it changes when enabled

- `/etc/omarchy/gpu-backend`: the persisted switch marker, written only when an opt-in apply succeeds (or when you explicitly run `set arch`/`set cachyos`). It is parsed as data, never sourced. Removing it returns to the default `arch` behavior.
- `/etc/pacman.d/omarchy-cachyos-repos.conf`: managed CachyOS repository sections in tier-then-generic order, using signed CachyOS mirrorlists after bootstrap. `/etc/pacman.conf` gets the managed `Include` block **at the bottom only**, after `[omarchy]`, `[core]`, `[extra]`, and `[multilib]`, so Omarchy and Arch keep every shared package name and CachyOS supplies only CachyOS-exclusive names. No `cachyos-core-*`, `cachyos-extra-*`, `cachyos-testing*`, or `cachyos-toolchain-*` repositories are added.
- The pinned CachyOS signing key (`882DCFE48E2051D48E2562ABF3B607488DB35A47`) is fetched over HTTPS from its pinned source, checked against a pinned SHA-512 and the exact fingerprint, added to the pacman keyring, and locally signed only on the explicit opt-in path.
- `cachyos-keyring` and the selected signed mirrorlist packages are installed from CachyOS repositories. The tier kernel (`linux-cachyos`) and its exact-version module (`linux-cachyos-nvidia-open` or `linux-cachyos-nvidia-580xx`) are installed together with the stock userspace and signed Omarchy fallback packages. No DKMS package, virtual provider, or forbidden CachyOS integration package is requested.
- Driver configuration matches stock Omarchy exactly: `/etc/modprobe.d/nvidia.conf` contains `options nvidia_drm modeset=1` and `/etc/mkinitcpio.conf.d/nvidia.conf` contains `MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)`. `nvidia-powerd.service` is enabled only under the same stock conditions (Turing+/GSP branch, battery present, ACPI `NVDA0820:*` device), and is disabled on rollback only if this backend enabled it.
- Live apply rebuilds boot images exclusively through `omarchy-boot-rebuild` and switches the preferred kernel through `omarchy-kernel set linux-cachyos` only after the rebuild succeeds. The helper never calls `mkinitcpio -P`, `limine-mkinitcpio`, `limine-update`, or edits loader files directly.

## How to enable

Run the status command to inspect the switch, GPU branch, CPU tier, Secure Boot state, repository and backup state:

```sh
omarchy gpu backend status
```

On an installed, online x86_64 NVIDIA system with Secure Boot **off**, enable and apply the backend:

```sh
sudo omarchy gpu backend set cachyos
sudo omarchy gpu backend apply
```

`set cachyos` only persists the switch; it does not install packages or change repositories. `apply` performs the preflight, backups, keyring/repository bootstrap, package transaction, config writes, boot rebuild, and preferred-kernel switch. Alternatively, export `OMARCHY_GPU_BACKEND=cachyos` for `omarchy apply hardware --install-user <user>` (or `--defer-provisioning`) or an install run; the environment takes precedence over the marker. Unsetting the variable and leaving no marker resolves to `arch`.

The backend requires network access to CachyOS mirrors at apply time. Run `omarchy update` first on a host that has not updated recently: `apply` uses a repository sync plus package install rather than a full system upgrade, so an older host can hit Arch partial-upgrade skew. It verifies free space on `/`, existing kernel coverage, installed package conflicts, repository ordering, and exact kernel/module/userspace lockstep before changing packages; the lockstep check runs again after switching to the signed CachyOS mirrorlists and before installing packages. Existing driver packages are never silently overwritten: a pre-existing userspace or fallback driver whose version differs from the planned lockstep fails closed with both versions named; run normal Omarchy updates or roll back instead. DKMS packages, the opposite NVIDIA branch, unknown installed kernels, CachyOS-owned `pacman`, mixed generations, and any unexpected forbidden package in the resolved transaction abort and roll back.

### Install contexts

- **ISO install finalization:** if online, the helper installs packages and writes config/repositories but does not build boot images or switch the preferred kernel. The installer's final boot build creates images for every installed kernel. After booting that install, run `sudo omarchy gpu backend apply` to complete the deferred boot activation and preferred-kernel switch.
- **Image first boot:** if online, the helper installs/configures and touches the image's provided `OMARCHY_IMAGE_BOOT_REBUILD` request file so provisioning performs one deferred rebuild; preferred-kernel activation remains deferred until a live `apply`. Offline or preflight failure fails closed and leaves the image's stock hardware setup intact.
- **Offline or unavailable mirrors:** preflight fails closed with no repository, key, package, or config changes, and a fresh install falls back to the stock Omarchy NVIDIA setup with a warning.

## Backups and state

Before any mutation, apply writes a root-owned mode-0700 backup directory:

```text
/var/lib/omarchy/gpu-backend/backups/<timestamp>/
```

The backup contains `/etc/pacman.conf`, `/etc/pacman.d/mirrorlist`, the managed repo file if it existed, existing `/etc/pacman.d/cachyos*.conf` files, `/etc/omarchy/gpu-backend` if it existed, `/etc/mkinitcpio.conf` and `/etc/mkinitcpio.conf.d/`, `/etc/modprobe.d/nvidia.conf`, and the managed bootloader configuration for every loader reported by `omarchy-boot-backend --managed` (Limine: `/etc/default/limine`, `/etc/limine-entry-tool.d/`, `/etc/limine-entry-tool.conf`, `/boot/limine.conf`; systemd-boot: `/etc/kernel/cmdline`, `/etc/cmdline.d/`, `/var/lib/omarchy/boot/state` and `entries`, and the ESP `loader/loader.conf` when readable via `omarchy-boot-partitions`). A `manifest` records branch, tier, planned and pre-existing packages and a checksum inventory; the current state is parsed key/value data in `/var/lib/omarchy/gpu-backend/state`.

On a live Snapper-configured system, apply also requests an Omarchy snapshot before switching kernels and records it when available. Snapshot failure is warned; the mandatory configuration backups are still created. Idempotent no-op runs create no backup churn.

## Rollback and recovery

Restore the previous driver/configuration and rebuild boot through Omarchy's pipeline:

```sh
sudo omarchy gpu backend rollback
```

Rollback restores `/etc/pacman.conf`, `/etc/pacman.d/mirrorlist`, `/etc/mkinitcpio.conf`, `/etc/mkinitcpio.conf.d/`, `/etc/modprobe.d/nvidia.conf`, the previous `/etc/omarchy/gpu-backend` marker (or removes it if it did not exist before), and the recorded bootloader files byte-for-byte. It removes only packages and keyring/mirrorlist packages installed by this attempt, never pre-existing `nvidia-utils`, `nvidia-580xx-utils`, or `linux-omarchy*` packages, deletes the CachyOS key only when it was absent before and no CachyOS package remains, cleans CachyOS sync database files, disables `nvidia-powerd` only if this attempt enabled it, restores the previous preferred kernel (falling back to `linux-omarchy` if needed), and rebuilds boot images via `omarchy-boot-rebuild`. A second rollback is a safe no-op.

If rollback's own boot rebuild fails, rollback does **not** delete prior boot images or alter loader defaults: it leaves the previous boot configuration intact, prints the backup path, and exits non-zero. Boot the `linux-omarchy` entry (`Omarchy (previous)`) or a snapshot, then retry `sudo omarchy gpu backend rollback`. Never use direct `mkinitcpio -P` or manual Limine shortcuts as recovery. If the boot menu is unreachable, use Omarchy's snapshot restore; because the boot store is outside snapshots, verify/rollback boot state with `omarchy gpu backend rollback` and rebuild via `omarchy-boot-rebuild` after restoring.

If a live apply fails at any step (key fetch/verification, repository sync, lockstep check, package transaction, post-install module verification, config write, boot rebuild, or preferred-kernel switch), the helper automatically rolls back its changes. Re-running `apply` after an incomplete attempt completes the stored rollback before starting a new backup. A successful applied state is reported as already applied with no package, backup, config, or boot churn.

To return to the default switch without applying anything, run `sudo omarchy gpu backend set arch` (or remove `/etc/omarchy/gpu-backend`); this is separate from `rollback`, which restores the stored driver/configuration.

## Secure Boot limitation

Secure Boot is unsupported for the CachyOS backend and fails closed. Preflight reads both Omarchy's boot state (`secure_boot=enabled` in `/var/lib/omarchy/boot/state`) and the firmware `SecureBoot` efivar (and `mokutil --sb-state` when available). If Secure Boot is enabled, `cachyos` is refused with a clear explanation: the CachyOS kernel is not signed by Omarchy's Root CA, and CachyOS-signed modules are not trusted by Omarchy's kernel lockdown/trust configuration; Omarchy's boot sync verification of a CachyOS kernel fails against Omarchy's CA. Stock `arch`/`linux-omarchy` remains the only supported Secure Boot path. If you enabled Secure Boot after applying CachyOS, boot `linux-omarchy` and run `sudo omarchy gpu backend rollback` before keeping Secure Boot enabled.

## Opt-in repository and keyring policy

CachyOS repositories and keyring changes are strictly opt-in until accepted on mainstream. The CachyOS backend adds no CachyOS package to default pacman templates (`default/pacman/pacman-*.conf`), ISO offline mirrors, image builds, package lists, or `[omarchy]` repository contents. Repositories are added only when the switch explicitly resolves to `cachyos`, the machine is x86_64 with a supported NVIDIA branch, preflight passes, and backups exist. The managed block is appended at the bottom only. `omarchy-apply-pacman` re-adds the bottom `Include` after template rendering only while the target root's marker is `cachyos` and its managed repo file exists as a root-owned regular file, covering install finalization, `omarchy refresh pacman`, and channel switches. `omarchy-refresh-pacman` fails closed after `pre-refresh-pacman` user hooks if the bottom `Include` disappeared while the managed repo file is in place; a marker-only `set cachyos` before `apply` (or on a no-op host) has no managed repo file and leaves pacman.conf alone. `omarchy-update-keyring` refreshes and verifies `cachyos-keyring` only when the backend marker is `cachyos`, the managed repo file exists, and `cachyos-keyring` is installed; an untrusted key is repaired only from the pinned HTTPS key with SHA-512 and exact-fingerprint verification, never a public keyserver, and a stale keyring or missing ownertrust no longer blocks the keyring package transaction before the final verification retry. With the backend off, all of these paths behave exactly as stock Omarchy.

## Out of scope

Pre-Maxwell/nouveau fallback, Secure Boot signing for CachyOS kernels/modules, CachyOS `chwd` or `cachyos-drm-awaiter` ordering, CachyOS hooks/settings/branding, lib32 drivers, hybrid early-module ordering fixes, NVIDIA suspend/runtime-PM defaults, migrations changes, and automatic ISO preferred-kernel activation are not part of this backend. Live booted-Omarchy validation of the hardware matrix remains pending; the repository's stub/unit tests do not claim live hardware validation.
