# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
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

Two interfaces share the engine:

* chwd-compatible flags (`-i/--install`, `-r/--remove`, `-c/--check`,
  `-a/--autoconfigure`, `--list`, `--list-all`, `--list-installed`,
  `-d/--detail`, `-f/--force`, `--ai_sdk`, `--pmcachedir`, `--pmconfig`,
  `--pmroot`) run with chwd's raw pacman backend by default.
* Omarchy subcommands (`plan`, `apply`, `remove`, `install`, `check`,
  `autoconfigure`, `list`, `detail`) default to Omarchy's package helpers so
  hardware setup keeps its deferred package queue, and accept `--backend
  pacman` for raw chwd package mode.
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
    from chwd_profile_engine import console_writer
    from chwd_profile_engine import script as script_module
    from chwd_profile_engine.data import (
        DEFAULT_IDS_DIR,
        DEFAULT_PROFILES_ROOT,
        Data,
        EngineError,
        find_profile,
        get_installed_profile,
        get_working_profile,
        prepare_autoconfigure,
        resolve_conflict_groups,
        select_autoconfigure_profiles,
    )
    from chwd_profile_engine.script import (
        TransactionOptions,
        plan_profile,
    )
    from chwd_profile_engine.transactions import (
        Action,
        Status,
        perform_transaction,
        print_status_error,
    )
else:
    from . import console_writer
    from . import script as script_module
    from .data import (
        DEFAULT_IDS_DIR,
        DEFAULT_PROFILES_ROOT,
        Data,
        EngineError,
        find_profile,
        get_installed_profile,
        get_working_profile,
        prepare_autoconfigure,
        resolve_conflict_groups,
        select_autoconfigure_profiles,
    )
    from .script import (
        TransactionOptions,
        plan_profile,
    )
    from .transactions import (
        Action,
        Status,
        perform_transaction,
        print_status_error,
    )

SUBCOMMANDS = {
    "plan",
    "apply",
    "remove",
    "install",
    "check",
    "autoconfigure",
    "list",
    "detail",
}


def _add_common_options(parser: argparse.ArgumentParser) -> None:
    parser.add_argument(
        "--profiles-root",
        help="Profile database root (default: ported chwd profiles/)",
    )
    parser.add_argument(
        "--state-root",
        dest="state_root",
        help=(
            "Installed-profile state root containing local/pci and local/usb "
            "(default: $OMARCHY_PROFILE_STATE_ROOT or "
            "/var/lib/omarchy/chwd-profile-engine; under --pmroot when a "
            "target root is given)"
        ),
    )
    parser.add_argument(
        "--installed-root",
        dest="installed_root",
        help=(
            "Legacy chwd-style installed profile tree (category dirs directly; "
            "alias for --state-root when it contains local/, or $OMARCHY_PROFILE_INSTALLED_ROOT)"
        ),
    )
    parser.add_argument("--ids-dir", help="Ported chwd .ids directory")
    parser.add_argument(
        "--pci-devices-path",
        help="sysfs PCI devices directory (default: $OMARCHY_PCI_DEVICES_PATH or /sys/bus/pci/devices)",
    )
    parser.add_argument("--pci-ids-path", help="hwdata pci.ids path")
    parser.add_argument(
        "--usb-devices-path",
        help="sysfs USB devices directory (default: $OMARCHY_USB_DEVICES_PATH or /sys/bus/usb/devices)",
    )
    parser.add_argument("--usb-ids-path", help="hwdata usb.ids path")
    parser.add_argument(
        "--pacman-conf",
        "--pmconfig",
        dest="pacman_conf",
        help="pacman.conf for multilib detection and pacman --config (default: $OMARCHY_PACMAN_CONF or /etc/pacman.conf)",
    )
    parser.add_argument(
        "--pmcachedir",
        default="/var/cache/pacman/pkg",
        help="pacman --cachedir argument (raw pacman backend)",
    )
    parser.add_argument(
        "--pmroot",
        default="/",
        help=(
            "pacman -r target root; a non-/ target also roots profile hooks, "
            "installed-profile state and target kernel/package checks"
        ),
    )
    parser.add_argument(
        "--root",
        help=(
            "Prefix for profile hook file writes (test seam; default: "
            "$OMARCHY_PROFILE_ROOT, or the --pmroot target root)"
        ),
    )
    parser.add_argument(
        "--backend",
        choices=("omarchy", "pacman"),
        help="Package transaction backend (subcommands default to omarchy, chwd flags to pacman)",
    )
    parser.add_argument(
        "--omit-lib32",
        action="store_true",
        help="Omit all lib32-* packages from the plan (Omarchy NVIDIA hardware mode)",
    )
    parser.add_argument(
        "--allow-non-root",
        action="store_true",
        help="Skip chwd's root check for install/remove transactions (tests and unprivileged dry runs)",
    )
    parser.add_argument(
        "--ai_sdk",
        "--ai-sdk",
        dest="ai_sdk",
        action="store_true",
        help="Toggle AI SDK profiles instead of regular hardware profiles",
    )
    parser.add_argument("--quiet", action="store_true", help="Only print errors")


def _add_selection_options(parser: argparse.ArgumentParser) -> None:
    selection = parser.add_mutually_exclusive_group()
    selection.add_argument("--profile", help="Explicit profile name")
    selection.add_argument(
        "--autoconfigure",
        action="store_true",
        help="Run chwd's priority/conflict-group autoconfigure selection",
    )
    parser.add_argument("--class", dest="class_id", default="any", help="Device class ID/prefix or any")
    parser.add_argument(
        "--vendor",
        help="Optional PCI vendor filter (comma-separated, e.g. 10de); Omarchy hardware extension",
    )
    parser.add_argument("--force", action="store_true", help="Do not skip installed profiles")
    parser.add_argument("--json", action="store_true", help="Print machine-readable JSON")


def _build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="chwd_profile_engine",
        description="Omarchy port of the CachyOS chwd profile engine",
    )
    parser.add_argument("--verbose", action="store_true")
    subparsers = parser.add_subparsers(dest="command", required=True)

    plan = subparsers.add_parser(
        "plan", help="Select profile(s) and print the package/hook plan"
    )
    _add_common_options(plan)
    _add_selection_options(plan)

    apply_cmd = subparsers.add_parser(
        "apply", help="Select profile(s) and run idempotent install transactions"
    )
    _add_common_options(apply_cmd)
    _add_selection_options(apply_cmd)
    apply_cmd.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the plan without running install hooks or package changes",
    )

    remove = subparsers.add_parser(
        "remove", help="Run the remove transaction for an installed profile"
    )
    _add_common_options(remove)
    remove.add_argument("--profile", required=True, help="Installed profile name to remove")

    install = subparsers.add_parser(
        "install", help="Install a profile using chwd's installed-profile semantics"
    )
    _add_common_options(install)
    install.add_argument("--profile", required=True, help="Profile name to install")
    install.add_argument("--force", action="store_true", help="Reinstall an installed profile")

    check = subparsers.add_parser(
        "check", help="Check that a profile exists and matches a current device"
    )
    _add_common_options(check)
    check.add_argument("profile", nargs="?", help="Profile name to check")
    check.add_argument("--profile", dest="profile_opt", help="Profile name to check")

    autoconfigure = subparsers.add_parser(
        "autoconfigure", help="Autoconfigure and install profiles for detected devices"
    )
    _add_common_options(autoconfigure)
    autoconfigure.add_argument("--class", dest="class_id", default="any", help="Device class ID/prefix or any")
    autoconfigure.add_argument("--vendor", help="Optional PCI vendor filter")
    autoconfigure.add_argument("--force", action="store_true", help="Reinstall installed profiles")
    autoconfigure.add_argument("--dry-run", action="store_true", help="Print the plan only")
    autoconfigure.add_argument("--json", action="store_true", help="Print JSON with --dry-run")

    list_cmd = subparsers.add_parser(
        "list", help="List available, installed, or all profiles"
    )
    _add_common_options(list_cmd)
    list_cmd.add_argument("--all", action="store_true", help="List every profile in the database")
    list_cmd.add_argument("--installed", action="store_true", help="List installed profiles")
    list_cmd.add_argument(
        "--available", action="store_true", help="List available profiles for devices (default)"
    )
    list_cmd.add_argument("--detail", action="store_true", help="Show detailed profile information")
    list_cmd.add_argument("--json", action="store_true", help="Print machine-readable JSON")

    detail = subparsers.add_parser(
        "detail", help="Show detailed profile information"
    )
    _add_common_options(detail)
    detail.add_argument("--profile", help="Print details for one profile in the database")
    detail.add_argument("--all", action="store_true", help="Detail every profile")
    detail.add_argument("--installed", action="store_true", help="Detail installed profiles")
    detail.add_argument("--available", action="store_true", help="Detail available device profiles")
    detail.add_argument("--json", action="store_true", help="Print machine-readable JSON")

    return parser


def _build_chwd_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="chwd_profile_engine",
        description=(
            "chwd-compatible interface for Omarchy's ported profile engine "
            "(raw pacman backend by default)"
        ),
    )
    parser.add_argument("--verbose", action="store_true")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("-i", "--install", metavar="profile", help="Install profile")
    group.add_argument("-r", "--remove", metavar="profile", help="Remove profile")
    group.add_argument(
        "-a",
        "--autoconfigure",
        nargs="?",
        const="any",
        metavar="classid",
        help="Autoconfigure profiles for devices, optionally filtered by classid",
    )
    parser.add_argument("-c", "--check", metavar="profile", help="Check profile")
    parser.add_argument("-d", "--detail", action="store_true", help="Show detailed info for listings")
    parser.add_argument("-f", "--force", action="store_true", help="Force reinstall")
    parser.add_argument("--list-installed", action="store_true", help="List installed profiles")
    parser.add_argument("--list-all", action="store_true", help="List all profiles")
    parser.add_argument("--list", dest="list_available", action="store_true", help="List available profiles for all devices")
    _add_common_options(parser)
    return parser


def _normalize_root(root: str | None) -> str:
    if root is None:
        root = os.environ.get("OMARCHY_PROFILE_ROOT", "")
    return root.rstrip("/")


def _normalize_pmroot(pmroot: str | None) -> str:
    return script_module.normalize_pmroot(pmroot or "/")


def _resolve_options(
    args: argparse.Namespace, default_backend: str = "omarchy"
) -> TransactionOptions:
    ids_dir_arg = args.ids_dir or os.environ.get("OMARCHY_PROFILE_IDS_DIR")
    ids_dir = Path(ids_dir_arg) if ids_dir_arg else DEFAULT_IDS_DIR
    pacman_conf = (
        args.pacman_conf
        or os.environ.get("OMARCHY_PACMAN_CONF")
        or script_module.DEFAULT_PACMAN_CONF
    )
    backend = (
        getattr(args, "backend", None)
        or os.environ.get("OMARCHY_PROFILE_ENGINE_BACKEND")
        or default_backend
    )
    if backend not in ("omarchy", "pacman"):
        raise EngineError(f"unknown package backend '{backend}'")
    pmroot = _normalize_pmroot(getattr(args, "pmroot", "/"))
    if pmroot != "/" and backend == "omarchy":
        # omarchy-pkg-add/drop only operate on the live host, so any non-/
        # target root must transact packages through the raw pacman backend.
        backend = "pacman"
    explicit_root = getattr(args, "root", None)
    if pmroot != "/":
        # A target root owns hooks and config writes as well as package
        # transactions; host-side OMARCHY_PROFILE_ROOT test prefixes must not
        # redirect a --pmroot install back onto the host filesystem.
        hook_root = pmroot
    elif explicit_root:
        hook_root = _normalize_root(explicit_root)
    else:
        hook_root = _normalize_root(None)
    return TransactionOptions(
        ids_dir=ids_dir,
        pacman_conf=Path(pacman_conf),
        hook_root=hook_root,
        backend=backend,
        pmcachedir=getattr(args, "pmcachedir", "/var/cache/pacman/pkg"),
        pmroot=pmroot,
        omit_lib32=bool(getattr(args, "omit_lib32", False)),
    )


def _make_data(args: argparse.Namespace) -> Data:
    profiles_root = getattr(args, "profiles_root", None) or DEFAULT_PROFILES_ROOT
    ids_dir_arg = getattr(args, "ids_dir", None) or os.environ.get("OMARCHY_PROFILE_IDS_DIR")
    ids_dir = Path(ids_dir_arg) if ids_dir_arg else DEFAULT_IDS_DIR
    pmroot = _normalize_pmroot(getattr(args, "pmroot", "/"))
    explicit_state = getattr(args, "state_root", None)
    explicit_installed = getattr(args, "installed_root", None)
    state_root = None
    installed_root = None
    if pmroot != "/":
        # Keep target install state inside the target root so a host-side
        # install never observes a false "already installed" record.
        state_root = str(
            Path(pmroot) / "var/lib/omarchy/chwd-profile-engine"
        )
    elif explicit_state:
        state_root = explicit_state
    elif explicit_installed:
        installed_root = explicit_installed
    else:
        state_root = os.environ.get("OMARCHY_PROFILE_STATE_ROOT")
        if not state_root:
            installed_root = os.environ.get("OMARCHY_PROFILE_INSTALLED_ROOT")
    return Data(
        profiles_root=profiles_root,
        state_root=state_root,
        installed_root=installed_root,
        is_ai_sdk=bool(getattr(args, "ai_sdk", False)),
        pci_devices_path=getattr(args, "pci_devices_path", None),
        pci_ids_path=getattr(args, "pci_ids_path", None),
        ids_dir=ids_dir,
        usb_devices_path=getattr(args, "usb_devices_path", None),
        usb_ids_path=getattr(args, "usb_ids_path", None),
    )


def _select_profiles(args: argparse.Namespace, data: Data, apply_mode: bool = False) -> list:
    profile_name = getattr(args, "profile", None)
    if profile_name:
        return [get_working_profile(data, profile_name.lower())]
    class_id = getattr(args, "class_id", "any")
    vendors = getattr(args, "vendor", None)
    # Omarchy's apply mode is idempotent: it re-applies profiles already in the
    # installed database instead of skipping them. chwd's strict selection
    # (plan/install/autoconfigure) keeps the installed skip unless --force.
    force = apply_mode or getattr(args, "force", False)
    return select_autoconfigure_profiles(
        data,
        class_id=class_id,
        installed_profiles=data.installed_profiles(),
        force=force,
        vendors=vendors,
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


def _profile_summary(profile) -> dict[str, object]:
    return {
        "name": profile.name,
        "desc": profile.desc,
        "priority": profile.priority,
        "packages": script_module.split_packages(profile.packages),
        "conditional_packages": script_module.split_packages(profile.conditional_packages),
        "is_ai_sdk": profile.is_ai_sdk,
        "driver_conflict_group": profile.driver_conflict_group,
        "prof_path": profile.prof_path,
    }


def _plan_payload(selected, options: TransactionOptions, data: Data) -> dict[str, object]:
    resolution = resolve_conflict_groups(data.pci_devices)
    return {
        "profiles": [plan_profile(profile, options) for profile in selected],
        "selected": [profile.name for profile in selected],
        "ai_sdk": data.is_ai_sdk_target,
        "matched_devices": _device_summary(
            [
                device
                for device in data.pci_devices + data.usb_devices
                if device.available_profiles or device.installed_profiles
            ]
        ),
        "devices": _device_summary(data.pci_devices + data.usb_devices),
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
        print("packages " + " ".join(entry.get("packages", [])))
        conditional = entry.get("conditional_packages", [])
        if conditional:
            print("conditional_packages " + " ".join(conditional))


def _is_root() -> bool:
    return os.geteuid() == 0


def _allow_non_root(args: argparse.Namespace) -> bool:
    return bool(getattr(args, "allow_non_root", False)) or (
        os.environ.get("OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT") == "1"
    )


def _require_root(args: argparse.Namespace) -> bool:
    if _allow_non_root(args) or _is_root():
        return True
    print("Error: You cannot perform this operation unless you are root!", file=sys.stderr)
    return False


def _run_transactions(
    args: argparse.Namespace,
    data: Data,
    options: TransactionOptions,
    profiles: list,
    action: Action,
    force: bool,
    strict_installed: bool,
) -> int:
    for profile in profiles:
        status = perform_transaction(
            data,
            options,
            profile,
            action,
            force=force,
            strict_installed=strict_installed,
        )
        if status != Status.SUCCESS:
            print_status_error(status, profile.name)
            return 1
    return 0


def _cmd_plan(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    selected = _select_profiles(args, data)
    payload = _plan_payload(selected, options, data)
    if args.json:
        print(json.dumps(payload, indent=2, sort_keys=True))
    else:
        _print_plan_text(payload)
    return 0


def _cmd_apply(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    selected = _select_profiles(args, data, apply_mode=True)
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
    if not _require_root(args):
        return 1
    return _run_transactions(
        args,
        data,
        options,
        selected,
        Action.INSTALL,
        force=args.force,
        strict_installed=False,
    )


def _cmd_remove(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    installed = get_installed_profile(data, args.profile.lower())
    if installed is None:
        status = Status.ERROR_NOT_INSTALLED
        print_status_error(status, args.profile)
        return 1
    if not _require_root(args):
        return 1
    return _run_transactions(
        args,
        data,
        options,
        [installed],
        Action.REMOVE,
        force=False,
        strict_installed=True,
    )


def _cmd_install(args: argparse.Namespace, data: Data, options: TransactionOptions) -> int:
    profile = get_working_profile(data, args.profile.lower())
    if not _require_root(args):
        return 1
    return _run_transactions(
        args,
        data,
        options,
        [profile],
        Action.INSTALL,
        force=args.force,
        strict_installed=True,
    )


def _cmd_check(args: argparse.Namespace, data: Data) -> int:
    name = args.profile_opt or args.profile
    if not name:
        print("Error: a profile name is required", file=sys.stderr)
        return 2
    try:
        get_working_profile(data, name)
    except EngineError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    return 0


def _cmd_autoconfigure(
    args: argparse.Namespace, data: Data, options: TransactionOptions
) -> int:
    names = prepare_autoconfigure(
        data,
        class_id=args.class_id,
        installed_profiles=data.installed_profiles(),
        force=args.force,
        vendors=args.vendor,
    )
    profiles = []
    for name in names:
        profile = find_profile(name, data.all_profiles())
        if profile is not None:
            profiles.append(profile)
    if args.dry_run:
        payload = _plan_payload(profiles, options, data)
        if args.json:
            print(json.dumps(payload, indent=2, sort_keys=True))
        else:
            _print_plan_text(payload)
        return 0
    if not profiles:
        return 0
    if not _require_root(args):
        return 1
    return _run_transactions(
        args,
        data,
        options,
        profiles,
        Action.INSTALL,
        force=args.force,
        strict_installed=True,
    )


def _cmd_list(args: argparse.Namespace, data: Data) -> int:
    want_all = bool(args.all)
    want_installed = bool(args.installed)
    want_available = bool(args.available)
    if not (want_all or want_installed or want_available):
        want_available = True
    if args.detail and not (want_all or want_installed or want_available):
        print("Error: --detail requires a listing option", file=sys.stderr)
        return 2

    if args.detail:
        if want_all:
            if not data.all_pci_profiles:
                print("Warning: No PCI profiles found!")
            else:
                for profile in data.all_pci_profiles:
                    console_writer.print_profile_details(profile)
            if not data.all_usb_profiles:
                print("Warning: No USB profiles found!")
            else:
                for profile in data.all_usb_profiles:
                    console_writer.print_profile_details(profile)
        if want_installed:
            console_writer.print_installed_profiles(data.installed_profiles())
        if want_available:
            console_writer.print_available_profiles(data, detail=True)
        return 0

    if args.json:
        payload: dict[str, object] = {}
        if want_all or (not args.json and not want_installed and not want_available):
            payload["all"] = [_profile_summary(p) for p in data.all_profiles()]
        if want_available and not (want_all or want_installed):
            payload["available"] = _device_summary(
                [
                    device
                    for device in data.pci_devices + data.usb_devices
                    if device.available_profiles or device.installed_profiles
                ]
            )
        elif want_available:
            payload["available"] = _device_summary(
                [
                    device
                    for device in data.pci_devices + data.usb_devices
                    if device.available_profiles or device.installed_profiles
                ]
            )
        if want_installed:
            payload["installed"] = [_profile_summary(p) for p in data.installed_profiles()]
        print(json.dumps(payload, indent=2, sort_keys=True))
        return 0

    if want_all:
        if not data.all_pci_profiles:
            print("Warning: No PCI profiles found!")
        else:
            console_writer.list_profiles(data.all_pci_profiles, "All PCI profiles:")
        if not data.all_usb_profiles:
            print("Warning: No USB profiles found!")
        else:
            console_writer.list_profiles(data.all_usb_profiles, "All USB profiles:")
    if want_installed:
        installed = data.installed_profiles()
        if installed:
            console_writer.list_profiles(installed, "Installed profiles:")
        else:
            print("Warning: No installed profiles!")
    if want_available:
        console_writer.print_available_profiles(data, detail=False)
    return 0


def _cmd_detail(args: argparse.Namespace, data: Data) -> int:
    if args.profile:
        profile = find_profile(args.profile.lower(), data.all_profiles())
        if profile is None:
            print(f"Error: profile '{args.profile}' does not exist", file=sys.stderr)
            return 1
        if args.json:
            print(json.dumps(_profile_summary(profile), indent=2, sort_keys=True))
        else:
            console_writer.print_profile_details(profile)
        return 0
    want_all = bool(args.all)
    want_installed = bool(args.installed)
    want_available = bool(args.available)
    if not (want_all or want_installed or want_available):
        want_available = True
    if args.json:
        payload = {}
        if want_all:
            payload["all"] = [_profile_summary(p) for p in data.all_profiles()]
        if want_installed:
            payload["installed"] = [_profile_summary(p) for p in data.installed_profiles()]
        if want_available:
            payload["available"] = _device_summary(
                [
                    device
                    for device in data.pci_devices + data.usb_devices
                    if device.available_profiles or device.installed_profiles
                ]
            )
        print(json.dumps(payload, indent=2, sort_keys=True))
        return 0
    if want_all:
        for profile in data.all_pci_profiles + data.all_usb_profiles:
            console_writer.print_profile_details(profile)
    if want_installed:
        console_writer.print_installed_profiles(data.installed_profiles())
    if want_available:
        console_writer.print_available_profiles(data, detail=True)
    return 0


def _cmd_legacy(
    args: argparse.Namespace, data: Data, options: TransactionOptions
) -> int:
    list_all = bool(args.list_all)
    list_installed = bool(args.list_installed)
    list_available = bool(args.list_available)
    if args.detail and not (list_all or list_installed or list_available):
        print("Error: --detail requires a listing option", file=sys.stderr)
        return 2
    if not (
        args.install is not None
        or args.remove is not None
        or args.autoconfigure is not None
        or args.check is not None
        or list_all
        or list_installed
        or list_available
    ):
        list_available = True

    if list_all or list_installed or list_available:
        console_writer.handle_listings(
            data,
            list_all=list_all,
            list_installed=list_installed,
            list_available=list_available,
            detail=args.detail,
        )
    else:
        console_writer.print_invalid_profiles(data.invalid_profiles)

    install_mode = args.install is not None
    remove_mode = args.remove is not None
    working_profiles: list[str] = []
    if args.install is not None:
        working_profiles.append(args.install.lower())
    if args.remove is not None:
        working_profiles.append(args.remove.lower())
    if args.autoconfigure is not None:
        names = prepare_autoconfigure(
            data,
            class_id=args.autoconfigure.lower(),
            installed_profiles=data.installed_profiles(),
            force=args.force,
            vendors=getattr(args, "vendor", None),
        )
        working_profiles.extend(names)
        if names:
            install_mode = True

    if args.check is not None:
        get_working_profile(data, args.check)
        return 0

    if not install_mode and not remove_mode:
        return 0
    if not _require_root(args):
        return 1

    if install_mode:
        for profile_name in working_profiles:
            profile = get_working_profile(data, profile_name)
            status = perform_transaction(
                data,
                options,
                profile,
                Action.INSTALL,
                force=args.force,
                strict_installed=True,
            )
            if status != Status.SUCCESS:
                print_status_error(status, profile.name)
                return 1
        return 0

    for profile_name in working_profiles:
        installed = get_installed_profile(data, profile_name)
        if installed is None:
            print_status_error(Status.ERROR_NOT_INSTALLED, profile_name)
            return 1
        status = perform_transaction(
            data,
            options,
            installed,
            Action.REMOVE,
            force=args.force,
            strict_installed=True,
        )
        if status != Status.SUCCESS:
            print_status_error(status, installed.name)
            return 1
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
    raw_argv = list(sys.argv[1:] if argv is None else argv)
    legacy = not raw_argv or (
        raw_argv[0] not in SUBCOMMANDS and raw_argv[0] not in ("-h", "--help")
    )
    parser = _build_chwd_parser() if legacy else _build_parser()
    args = parser.parse_args(raw_argv)
    _configure_logging(args)
    default_backend = "pacman" if legacy else "omarchy"
    try:
        options = _resolve_options(args, default_backend=default_backend)
        data = _make_data(args)
        if legacy:
            return _cmd_legacy(args, data, options)
        console_writer.print_invalid_profiles(data.invalid_profiles)
        if args.command == "plan":
            return _cmd_plan(args, data, options)
        if args.command == "apply":
            return _cmd_apply(args, data, options)
        if args.command == "remove":
            return _cmd_remove(args, data, options)
        if args.command == "install":
            return _cmd_install(args, data, options)
        if args.command == "check":
            return _cmd_check(args, data)
        if args.command == "autoconfigure":
            return _cmd_autoconfigure(args, data, options)
        if args.command == "list":
            return _cmd_list(args, data)
        if args.command == "detail":
            return _cmd_detail(args, data)
    except EngineError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    except Exception as exc:  # keep hardware leaf failure readable
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    return 2


if __name__ == "__main__":
    sys.exit(main())
