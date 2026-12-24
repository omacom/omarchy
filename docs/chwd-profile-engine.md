# CachyOS `chwd` profile engine port

`install/helpers/chwd_profile_engine/` is a port of the profile-driven engine from CachyOS `chwd` to Omarchy. It ports the actual `chwd` schema, profile database/matching/selection semantics, conditional packages, and hook/transaction behavior instead of hand-coding an Intel package helper. The first ported profile is the `chwd` Intel GPU profile. NVIDIA, AMD, and the remaining `chwd` profiles are intentionally not ported yet; the engine is generic so they can be added with the same schema.

This is GPL-3.0-only code and profile data, not clean-room MIT code. See [`../NOTICE.md`](../NOTICE.md) and [`../LICENSE-GPL-3.0`](../LICENSE-GPL-3.0).

## Files

| Path | Purpose |
| --- | --- |
| `install/helpers/chwd_profile_engine/profile.py` | Portable profile schema (`class_ids`, `vendor_ids`, `device_ids`, blacklists, patterns, priority, `driver_conflict_group`, `packages`, `conditional_packages`, `pre_install`, `post_install`, `pre_remove`, `post_remove`, CPU/chassis/environment/GC filters, external ID files) and TOML parsing with parent/child inheritance. Port of `chwd` `src/profile.rs`. |
| `install/helpers/chwd_profile_engine/device.py` | Device model and cached-sysfs PCI discovery, plus hwdata `pci.ids` name lookup replacing `libpci`. Port of `chwd` `src/device.rs` and the device fields from `src/data.rs`. |
| `install/helpers/chwd_profile_engine/hwd_misc.py` | CPU/hybrid/GC-version/DMI/environment helpers. Port of `chwd` `src/hwd_misc.rs` with Omarchy test seams. |
| `install/helpers/chwd_profile_engine/data.py` | Profile directory loading, matching filters, priority-sorted per-device profile lists, `driver_conflict_group` resolution, and autoconfigure selection. Port of `chwd` `src/data.rs` and `src/main.rs` selection logic. |
| `install/helpers/chwd_profile_engine/script.py` | Hook execution order, conditional package concatenation, multilib `lib32-*` filtering, `mesa`/`lib32-mesa` removal exclusion, and install/remove transaction flow. Port of `chwd` `scripts/chwd`, using Omarchy's `omarchy-pkg-add`, `omarchy-pkg-drop`, and `omarchy-pkg-present` helpers. |
| `install/helpers/chwd_profile_engine/cli.py` | `plan`, `apply`, `remove`, and `list` entry points used by the hardware leaf and tests. |
| `install/helpers/chwd_profile_engine/profiles/pci/graphic_drivers/profiles.toml` | Ported portable profile definitions (currently the `chwd` Intel profile). |
| `install/helpers/chwd_profile_engine/ids/intel-vaapi.ids`, `ids/intel-media-sdk.ids` | Ported Intel ID lists used by the profile's conditional packages. |

## How the Intel leaf uses it

`install/hardware/intel/video-acceleration.sh` guards on an Intel display device with cached sysfs (`omarchy-hw-pci --class 03 8086:*`) and runs:

```bash
OMARCHY_PKG_DEFER=1 python3 "$OMARCHY_PATH/install/helpers/chwd_profile_engine/cli.py" apply --profile intel
```

`apply` discovers PCI devices from cached sysfs, matches the `intel` profile against current hardware, runs the profile's `pre_install` and `conditional_packages` hooks, queues the resulting packages through `omarchy-pkg-add`, and runs `post_install`. The leaf's `omarchy-hw-pci` guard leaves non-Intel machines untouched. The engine needs `python3` with `tomllib` (Python 3.11+), which Omarchy's base package set already provides through its Python desktop packages. `install/hardware/vulkan.sh` no longer adds `vulkan-intel` on x86 because the ported Intel profile owns it; the non-x86 fallback remains because `install/hardware/intel/*` leaves are skipped outside x86.

Profile hooks use `omarchy-hw-pci` and `omarchy-hw-pci-id` instead of `lspci`, so they never read PCI config space or resume a runtime-suspended GPU. The profile ID paths come from `OMARCHY_PROFILE_IDS_DIR` (exported by the engine). Tests can set `OMARCHY_PROFILE_ROOT` to prefix hook file writes and `OMARCHY_PACMAN_CONF` to choose a multilib fixture.

## Adding a profile

Drop the ported TOML into `install/helpers/chwd_profile_engine/profiles/pci/<category>/profiles.toml` (or add it to the existing category file), port any `ids/*.ids` files it references, and add its package names to `install/omarchy-other.packages` if hardware setup can install them. Profile matching, priority sorting, conflict groups, conditional packages, and hooks are all driven by the TOML data; vendor-specific code should not be added to the engine. Update `NOTICE.md` with the new `chwd` source revision and any adaptations, and add tests to `test/shell.d/chwd-profile-engine-test.sh`.

## Useful commands for tests

```bash
# Show the selected profile and package plan for the current machine.
PATH="$OMARCHY_PATH/bin:$PATH" python3 "$OMARCHY_PATH/install/helpers/chwd_profile_engine/cli.py" \
  plan --profile intel --json

# Select through chwd's priority/conflict-group autoconfigure path.
python3 install/helpers/chwd_profile_engine/cli.py plan --autoconfigure --class 0300 --json
```

The engine never saves an installed-profile database during Omarchy hardware setup. An optional `--installed-root` loads a `chwd`-style installed tree for testing or future use.
