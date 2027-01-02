---
name: omarchy-diagnose-crash
description: >
  Diagnose why a program crashed on this machine, from a systemd-coredump core dump,
  or why the whole computer froze, panicked, went black, or restarted by itself.
  Use when a process has segfaulted, aborted, or otherwise dumped core, when asked
  why an application crashed or disappeared, when a "Process crashed:" desktop
  notification is acted on, or when the machine stopped with a kernel panic screen
  or QR code. Triggers: crash, segfault, SIGSEGV, SIGABRT, core dump, coredumpctl,
  "why did X crash", "X keeps crashing", backtrace symbolization, kernel panic,
  panic QR code, frozen, black screen, "my computer keeps shutting down", pstore.
  Reporting a confirmed Omarchy bug upstream follows the omarchy-contribute skill.
---

# Diagnosing a Crash

Work from evidence. The goal is an honest account of what happened, not a
plausible-sounding story.

When the whole computer stopped rather than one program, there is no core dump;
go to [When the whole computer stopped](#when-the-whole-computer-stopped).

## Establish the facts

`coredumpctl info <pid>` is the starting point. Beyond the backtrace, note the
**command line** the process was started with — it usually reveals what the
program was working on when it died, which is often the whole answer.

`coredumpctl list` shows whether this crash is a one-off or a pattern. Repeated
crashes of the same program, or several programs dying together, point somewhere
different than a single failure does.

## Rule out the boring causes first

Check resource exhaustion before blaming the program: `free -h`, and the journal
for OOM kills. A process killed by the OOM killer is not a bug in that process.

## Correlate against the timeline

The crash timestamp is the most underused piece of evidence. Compare it against:

- **Filesystem mtimes.** A directory or file whose mtime lands on the same second
  as the crash strongly suggests what triggered it.
- **The journal** around that moment, for related warnings from the same or
  neighbouring processes.
- **Recent package updates.** A crash that starts right after an update points at
  the update.

## Read the whole core, not just frame 0

Thread stacks other than the crashing one show what work was **in flight** —
thumbnailers, image loaders, IPC readers, GPU queues. That context often explains
the trigger even when the crashing frame itself cannot be symbolized.

Note any third-party code in the address space: file-manager or browser
extensions, plugins, out-of-tree drivers. In-process third-party code is a common
crash source and worth flagging — but do not pin blame on it without evidence
that it is actually implicated.

## Symbolize when you can

This is Arch, which runs a public debuginfod server:

```bash
core=$(mktemp -t crash-XXXXXX.core)
trap 'rm -f "$core"' EXIT
coredumpctl dump <pid> --output="$core"
DEBUGINFOD_URLS="https://debuginfod.archlinux.org" \
  gdb -q <executable> "$core" \
  -batch -ex 'set debuginfod enabled on' -ex 'bt'
```

A core is a verbatim copy of the process's memory and can hold passwords, tokens,
and private documents. Write it to a fresh `mktemp` path rather than a predictable
shared one, and delete it when you are done — never leave it lying in `/tmp`.

Many packages publish no debug symbols. When frames stay unresolved, say so —
never invent function names to fill the gap. An unsymbolized stack still has
shape: which library each frame belongs to, and whether the crash came from a
signal handler, a main loop, or a worker thread.

## When the whole computer stopped

A frozen screen, a black screen, a panic screen with a QR code, or a machine
that restarted or switched off by itself is a kernel, firmware or hardware
failure. The evidence is different, and much of it may not exist.

**Find the boot that ended badly.** `journalctl --list-boots` shows when each
boot's journal starts and stops, and `last -x reboot shutdown` marks a boot that
never shut down cleanly as `crash`. Read the end of that boot with
`journalctl -b -1 -n 80` (or its index). A clean shutdown ends with systemd
stopping units and unmounting filesystems. A journal that stops mid-routine means
the machine died between one line and the next, and journald reporting the
previous journal as "corrupted or uncleanly shut down" early in the next boot
confirms it.

**Look for the kernel's own report.** A panic reaches disk only if the kernel
stored it somewhere that survives the reset. `systemd-pstore` copies what the
kernel left in firmware storage to `/var/lib/systemd/pstore/` on the next boot
and logs it: `journalctl -u systemd-pstore`. On a default install that is
usually empty, because the kernel ships EFI pstore switched off and the service
is not enabled. Check before relying on it:
`cat /sys/module/efi_pstore/parameters/pstore_disable` (`Y` means off) and
`systemctl is-enabled systemd-pstore`.

**The panic screen's QR code is the report.** Omarchy's kernel draws a QR code
that links to `https://panic.omarchy.org/#...`, and that page decodes the kernel
log carried in the link. If the user has a photo or screenshot of it,
`zbarimg --raw <image>` recovers the link; have them open it, or open it with a
browser tool, and read the panic reason, the faulting function (`RIP:`) and the
loaded modules. Do not decode the payload by hand. Panics already reported from
that page appear on omacom/omarchy as "Kernel panic: ..." issues; search them
for the same faulting function before treating a panic as new.

**Rule out the boring causes.** Read the minutes before the stop for OOM kills,
`nvme`, `ata`, `scsi`, `I/O error` or `BTRFS` errors, `mce` or `Hardware Error`,
GPU ring timeouts or resets, and thermal messages. A failing disk can stop the
journal itself, so check the system drive while you are there: list drives with
`smartctl --scan` (or `lsblk -dno NAME,TYPE,MODEL,TRAN`), then inspect the root
drive with `smartctl -a <device>` for overall SMART health, NVMe critical
warning and media errors, or SATA reallocated, pending and uncorrectable
sectors. `smartctl` needs root, so follow the Privilege Escalation rules in the
`omarchy` skill (`pkexec` with a reason when you have no password terminal, or
give the user the `sudo` command to run in their terminal).

**Say what the silence means.** A journal that stops on ordinary lines, with no
pstore record and no panic screen, leaves a short list: a hard lockup (Omarchy
turns off the NMI hard-lockup detector in `/etc/sysctl.d/99-omarchy-nmi-watchdog.conf`,
so a CPU stuck with interrupts off leaves no trace), a panic that reached no
storage, or the firmware cutting power over heat or power delivery. Say so
plainly; do not promote one of them to the cause without evidence.

**Offer to catch the next one.** When the evidence runs out, offer the settings
that would record the next crash, and apply them only when the user agrees.
Do not run `sudo` directly from an agent without a password terminal: give these
commands for the user to run in their terminal, or run each privileged step
through `pkexec` with an `omarchy-shell -q omarchy.polkit expect` reason as
described in the `omarchy` skill's Privilege Escalation section:

```bash
sudo omarchy-boot-cmdline set pstore efi_pstore.pstore_disable=0
sudo omarchy-boot-rebuild
sudo systemctl enable systemd-pstore
printf 'kernel.panic = 60\nkernel.panic_on_oops = 1\nkernel.softlockup_panic = 1\n' |
  sudo tee /etc/sysctl.d/90-crash-capture.conf
sudo sysctl --system
```

Give the trade-offs in the same breath. The panic record is a few KB written to
the firmware's variable store, which `systemd-pstore` moves to disk and clears on
the next boot. `kernel.panic = 60` restarts a panicked machine after a minute,
which still leaves time to photograph the QR code. `softlockup_panic` turns a
CPU stuck for about 20 seconds into a panic, so a machine that would have
recovered from a long stall restarts instead. Catching hard lockups too means
`kernel.nmi_watchdog = 1` and `kernel.hardlockup_panic = 1` in a file that sorts
after `99-omarchy-nmi-watchdog.conf`, at a small battery cost. To undo, run
`omarchy-boot-cmdline unset pstore`, `omarchy-boot-rebuild`, and
`systemctl disable systemd-pstore` (with `sudo` in a terminal or `pkexec` with
a reason), delete the sysctl files, and reboot.

## Report

1. What crashed, and what it was doing at the time.
2. The most likely mechanism — separating clearly what the evidence **proves**
   from what you are **inferring**.
3. Whether any user data was lost, and where it can be recovered from. Check the
   trash before concluding anything is gone.
4. Whether it is likely to recur, and what would avoid or fix it.

Be straight about the limits of the evidence. If the cause is genuinely
ambiguous, say so rather than assembling confidence out of guesswork.

**Leave the system as you found it.** Diagnosis reads; it does not fix, tidy, or
reconfigure. The one thing to clean up is your own: delete the core you extracted
above, which is a copy of the crashed process's memory. The only changes a
diagnosis may make are the crash capture above and the mute below, and only when
the user asks for them.

## Offer to stop the notifications for this program

A crash you have explained often keeps happening anyway. Finish by offering to
silence notifications for **that one program**, and never run it unprompted. Say
how to lift it in the same breath, so it is not a one-way door.

```bash
omarchy-crash-mute '<program>'        # silence it
omarchy-crash-mute '<program>' off    # let it speak again
omarchy-crash-mute                    # list what is muted
```

Pass the `binary:` path from the crash facts, or the `process:` name where no
binary was recorded; the command reduces either to the name the watcher keys on.
A diagnosis run by hand from `omarchy agent crash <pid>` has neither, so take
them from `coredumpctl info`. Prefer the binary: a process name is truncated to
15 characters and a basename is not, so muting the truncated form matches
nothing, forever, while looking like it worked.

Quote it. The name is whatever the crashed program's author called a file, and a
single quote inside one closes yours and runs the rest as your shell.

The key is a bare name, so anything run through an interpreter is keyed as the
interpreter: muting `python3.13` silences every Python program on the machine.
Say so rather than quietly doing it.

None of this fixes anything, and a mute offered in place of a fix that was within
reach is the wrong answer. For every program rather than one, the switch is
_Trigger > Toggle > Crash Capture_.

## If it is an Omarchy bug

Most application crashes are upstream bugs in those applications, not Omarchy's
doing. In the minority of cases where the cause really does sit within Omarchy's
sphere of control, follow the omarchy-contribute skill
(`$OMARCHY_PATH/default/agents/skills/omarchy-contribute/SKILL.md`) before
offering to file anything.
