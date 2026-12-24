# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
#
# This file is a port of CachyOS chwd src/main.rs + src/args.rs (and the
# transaction entry point) at revision 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86.
#
# This program is free software: you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the Free
# Software Foundation, version 3 of the License.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
# more details.
#
# You should have received a copy of the GNU General Public License along with
# this program. If not, see <https://www.gnu.org/licenses/>. The full GPL-3.0
# text is in LICENSE-GPL-3.0 at the repository root. See NOTICE.md.

"""Command-line entry point for Omarchy's ported chwd profile engine.

Subcommands used by the hardware setup leaf and tests:

  plan    select a profile (explicit or autoconfigured) and print its plan
  apply   select a profile and run its install transaction
  remove  run the remove transaction for an explicit profile

The parser/selection/conflict logic follows chwd's main.rs; package
installation is delegated to Omarchy's package helpers by script.py.
"""

from __future__ import annotations

import argparse
import json
import logging
import os
import sys
from pathlib import Path

if __package__ in (None, ""):
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
    from chwd_profile_engine import script as script_module
    from chwd_profile_engine.data import (
        DEFAULT_IDS_DIR,
        DEFAULT_PROFILES_ROOT,
        Data,
        EngineError,
        find_profile,
        get_installed_profile,
        get_working_profile,
        resolve_conflict_groups,
        select_autoconfigure_profiles,
    )
    from chwd_profile_engine.script import (
        TransactionOptions,
        plan_profile,
        run_transaction,
    )
else:
    from . import script as script_module
    from .data import (
        DEFAULT_IDS_DIR,
        DEFAULT_PROFILES_ROOT,
        Data,
        EngineError,
        find_profile,
        get_installed_profile,
        get_working_profile,
        resolve_conflict_groups,
        select_autoconfigure_profiles,
    )
    from .script import (
        TransactionOptions,
        plan_profile,
        run_transaction,
    )


def _common_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(add_help=False)
    parser.add_argument(
        "--profiles-root",
        help="Profile database directory/file (default: ported chwd profiles/pci)",
    )
    parser.add_argument("--installed-root", help="Optional chwd-style installed profile tree")
    parser.add_argument("--ids-dir", help="Ported chwd .ids directory")
    parser.add_argument(
        "--pci-devices-path",
        help="sysfs PCI devices directory (default: $OMARCHY_PCI_DEVICES_PATH or /sys/bus/pci/devices)",
    )
    parser.add_argument("--pci-ids-path", help="hwdata pci.ids path")
    parser.add_argument(
        "--pacman-conf",
        help="pacman.conf for multilib detection (default: $OMARCHY_PACMAN_CONF or /etc/pacman.conf)",
    )
    parser.add_argument(
        "--root",
        help="Prefix for profile hook file writes (test seam; default: $OMARCHY_PROFILE_ROOT or empty)",
    )
    parser.add_argument("--quiet", action="store_true", help="Only print command output")
    return parser


def _build_parser() -> argparse.ArgumentParser:
    common = _common_parser()
    parser = argparse.ArgumentParser(
        prog="chwd_profile_engine",
        description="Omarchy port of the CachyOS chwd profile engine",
    )
    parser.add_argument("--verbose", action="store_true")
    subparsers = parser.add_subparsers(dest="command", required=True)

    plan = subparsers.add_parser(
        "plan", parents=[common], help="Select profile(s) and print the package/hook plan"
    )
    selection = plan.add_mutually_exclusive_group()
    selection.add_argument("--profile", help="Explicit profile name (must match a device)")
    selection.add_argument(
        "--autoconfigure",
        action="store_true",
        help="Run chwd's priority/conflict-group autoconfigure selection",
    )
    plan.add_argument("--class", dest="class_id", default="any", help="Device class ID or any")
    plan.add_argument("--force", action="store_true", help="Do not skip installed profiles")
    plan.add_argument("--json", action="store_true", help="Print machine-readable JSON")

    apply_cmd = subparsers.add_parser(
        "apply", parents=[common], help="Select profile(s) and run install transactions"
    )
    selection = apply_cmd.add_mutually_exclusive_group()
    selection.add_argument("--profile", help="Explicit profile name (must match a device)")
    selection.add_argument(
        "--autoconfigure",
        action="store_true",
        help="Run chwd's priority/conflict-group autoconfigure selection",
    )
    apply_cmd.add_argument("--class", dest="class_id", default="any", help="Device class ID or any")
    apply_cmd.add_argument("--force", action="store_true", help="Do not skip installed profiles")
    apply_cmd.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the plan without running install hooks or package changes",
    )
    apply_cmd.add_argument("--json", action="store_true", help="JSON plan with --dry-run")

    remove = subparsers.add_parser(
        "remove", parents=[common], help="Run remove transactions for an explicit profile"
    )
    remove.add_argument("--profile", required=True, help="Profile name to remove")

    list_cmd = subparsers.add_parser(
        "list", parents=[common], help="List profiles in the database"
    )
    list_cmd.add_argument("--json", action="store_true", help="Print machine-readable JSON")

    return parser


def _normalize_root(root: str | None) -> str:
    if root is None:
        root = os.environ.get("OMARCHY_PROFILE_ROOT", "")
    root = root.rstrip("/")
    return root


def _resolve_options(args: argparse.Namespace) -> TransactionOptions:
    ids_dir_arg = args.ids_dir or os.environ.get("OMARCHY_PROFILE_IDS_DIR")
    ids_dir = Path(ids_dir_arg) if ids_dir_arg else DEFAULT_IDS_DIR
    pacman_conf = (
        args.pacman_conf
        or os.environ.get("OMARCHY_PACMAN_CONF")
        or script_module.DEFAULT_PACMAN_CONF
    )
    return TransactionOptions(
        ids_dir=ids_dir,
        pacman_conf=Path(pacman_conf),
        hook_root=_normalize_root(args.root),
    )


def _make_data(args: argparse.Namespace) -> Data:
    profiles_root = args.profiles_root or DEFAULT_PROFILES_ROOT
    ids_dir_arg = args.ids_dir or os.environ.get("OMARCHY_PROFILE_IDS_DIR")
    ids_dir = Path(ids_dir_arg) if ids_dir_arg else DEFAULT_IDS_DIR
    installed_root = args.installed_root or os.environ.get("OMARCHY_PROFILE_INSTALLED_ROOT")
    return Data(
        profiles_root=profiles_root,
        installed_root=installed_root,
        devices=None,
        pci_devices_path=args.pci_devices_path,
        pci_ids_path=args.pci_ids_path,
        ids_dir=ids_dir,
    )


def _select_profiles(
    args: argparse.Namespace, data: Data
) -> list:
    if args.profile:
        return [get_working_profile(data, args.profile.lower())]
    if args.autoconfigure:
        return select_autoconfigure_profiles(
            data,
            class_id=args.class_id,
            installed_profiles=data.installed_profiles(),
            force=getattr(args, "force", False),
        )
    # Without an explicit flag, follow chwd's autoconfigure default.
    return select_autoconfigure_profiles(
        data,
        class_id=getattr(args, "class_id", "any"),
        installed_profiles=data.installed_profiles(),
        force=getattr(args, "force", False),
    )


def _device_summary(devices) -> list[dict[str, object]]:
    summary = []
    for device in devices:
        summary.append(
            {
                "busid": device.sysfs_busid,
                "class_id": device.class_id,
                "vendor_id": device.vendor_id,
                "device_id": device.device_id,
                "class_name": device.class_name,
                "vendor_name": device.vendor_name,
                "device_name": device.device_name,
                "available_profiles": [p.name for p in device.available_profiles],
                "installed_profiles": [p.name for p in device.installed_profiles],
            }
        )
    return summary


def _plan_payload(
    selected,
    options: TransactionOptions,
    data: Data,
) -> dict[str, object]:
    resolution = resolve_conflict_groups(data.pci_devices)
    return {
        "profiles": [plan_profile(profile, options) for profile in selected],
        "selected": [profile.name for profile in selected],
        "matched_devices": _device_summary(
            [
                device
                for device in data.pci_devices + data.usb_devices
                if device.available_profiles or device.installed_profiles
            ]
        ),
        "conflicts": {
            "device_profile_map": [list(item) for item in resolution.device_profile_map],
            "skipped_devices": resolution.skipped_devices,
            "warnings": resolution.warnings,
        },
    }


def _print_plan_text(payload: dict[str, object]) -> None:
    profiles = payload.get("profiles", [])
    if not profiles:
        print("No profile selected.")
        return
    for entry in profiles:
        print(f"profile {entry['name']} priority {entry['priority']}")
        packages = entry.get("packages", [])
        print("packages " + " ".join(packages))
        conditional = entry.get("conditional_packages", [])
        if conditional:
            print("conditional_packages " + " ".join(conditional))


def _cmd_plan(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    selected = _select_profiles(args, data)
    payload = _plan_payload(selected, options, data)
    if args.json:
        print(json.dumps(payload, indent=2, sort_keys=True))
    else:
        _print_plan_text(payload)
    return 0


def _cmd_apply(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    selected = _select_profiles(args, data)
    if args.dry_run:
        payload = _plan_payload(selected, options, data)
        if args.json:
            print(json.dumps(payload, indent=2, sort_keys=True))
        else:
            _print_plan_text(payload)
        return 0
    if not selected:
        logging.getLogger("chwd_profile_engine.cli").warning("No matching profile found")
        return 0
    for profile in selected:
        if not run_transaction(profile, "install", options):
            return 1
    return 0


def _cmd_remove(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    profile = get_installed_profile(data, args.profile.lower())
    if profile is None:
        profile = find_profile(args.profile.lower(), data.all_profiles())
    if profile is None:
        raise EngineError(f"profile '{args.profile}' does not exist")
    if not run_transaction(profile, "remove", options):
        return 1
    return 0


def _cmd_list(args: argparse.Namespace, data: Data) -> int:
    profiles = data.all_profiles()
    if args.json:
        print(
            json.dumps(
                [
                    {
                        "name": profile.name,
                        "desc": profile.desc,
                        "priority": profile.priority,
                        "packages": script_module.split_packages(profile.packages),
                    }
                    for profile in profiles
                ],
                indent=2,
                sort_keys=True,
            )
        )
    else:
        for profile in profiles:
            print(f"{profile.name}\tpriority={profile.priority}\t{profile.desc}")
    return 0


def _configure_logging(args: argparse.Namespace) -> None:
    if getattr(args, "quiet", False):
        level = logging.ERROR
    elif getattr(args, "verbose", False):
        level = logging.DEBUG
    else:
        level = logging.INFO
    logging.basicConfig(level=level, format="%(message)s", stream=sys.stderr)


def main(argv: list[str] | None = None) -> int:
    parser = _build_parser()
    args = parser.parse_args(argv)
    _configure_logging(args)
    try:
        options = _resolve_options(args)
        data = _make_data(args)
        if args.command == "plan":
            return _cmd_plan(args, data, options)
        if args.command == "apply":
            return _cmd_apply(args, data, options)
        if args.command == "remove":
            return _cmd_remove(args, data, options)
        if args.command == "list":
            return _cmd_list(args, data)
    except EngineError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    except Exception as exc:  # keep hardware leaf failure readable
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    return 2


if __name__ == "__main__":
    sys.exit(main())
