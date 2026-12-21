# Installing Omarchy

On an Apple Silicon Mac, you install from macOS instead, with no ISO or USB stick. See [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

On other supported machines, Omarchy installs from a USB stick in under a minute on the fastest modern machines and no more than 5 minutes even on an older computer. The installation is always fully encrypted, and a full-disk install wipes the selected drive, so be sure to take a backup before using an existing one!

1. [Download the Omarchy ISO](https://omarchy.org/) for your machine (see [which ISO](#which-iso) below).
2. Put it on a USB stick. Use [Rufus](https://rufus.ie/) on Windows, [balenaEtcher](https://etcher.balena.io/) on Mac, or [caligula](https://github.com/ifd3f/caligula) on Linux.
3. Turn off **Secure Boot** in your UEFI settings (the firmware screen older PCs call the BIOS), but leave **TPM 2.0** on. Omarchy supports Secure Boot, but the USB stick itself can't start with it on yet, so you [set it up](49-security.md#secure-boot) once Omarchy is installed.
4. Boot off the stick.
5. Answer the configuration questions, and confirm them like this:

![The installer's review table of your answers, with Yes and "No, change it" below](images/install-config.webp)

6. Select a drive for your installation, and sit back and watch the installation show go.

![The installer reporting that Omarchy was installed in 2.51 seconds, with a Reboot Now button](images/install-done.webp)

Now you're ready to Omarchy!

Not ready to install? Press `Space` on the installer's welcome screen to try the full Omarchy desktop without touching your disks. Your machine's hardware and drivers are set up for the session, so you can test Wi-Fi, sound, themes, and apps for real.

### Which ISO

There are three ISOs, so pick the one for your machine:

- **x86** for PCs with an Intel or AMD processor.
- **ARM** for the NVIDIA DGX Spark, RTX Spark laptops from ASUS and Dell, and the Raspberry Pi 4.
- **Snapdragon** for laptops with a Qualcomm Snapdragon processor.

In mainland China, download the China edition's ISOs from [omarchy.cn](https://omarchy.cn/) instead.

### Full disk or dual boot

The installer offers two kinds of install:

- A **full-disk install** takes over the entire drive and wipes it.
- A **free-space install** puts Omarchy in the unallocated space on a drive. That's how you dual boot alongside Windows or another OS. You'll need to turn off BitLocker in Windows first. See [dual-boot install](04-dual-boot-install.md).

### Hardware requirements

Omarchy supports 64-bit x86 CPUs at the [x86-64-v2 level](https://gitlab.com/x86-psABIs/x86-64-ABI/-/blob/master/x86-64-ABI/low-level-sys-info.tex) and above. SSE4.2 and POPCNT are among the features v2 requires. The level does not include AVX2 or AVX-512.

Some application builds, including versions of preinstalled apps, may require a higher ISA level. Before installing a prebuilt package that may be built above the baseline, check which of the two flags your CPU has:

```
grep -q avx2 /proc/cpuinfo && echo "AVX2 present" || echo "no AVX2"
grep -q avx512f /proc/cpuinfo && echo "AVX-512F present" || echo "no AVX-512F"
```

`lscpu` shows the same in the Flags row. Match the reported flags to the actual build requirements. A build targeting x86-64-v3 needs the full v2 set plus AVX, AVX2, BMI1, BMI2, F16C, FMA, LZCNT (which Linux may list as `abm`) and MOVBE, with AVX state enabled by the operating system. A v4 build additionally needs `avx512f`, `avx512dq`, `avx512cd`, `avx512bw` and `avx512vl`. The two commands above report individual extensions, not a complete ISA level; virtual machines can expose AVX2 while masking another required feature. The system may refuse to launch an incompatible binary. If the binary runs an instruction your CPU lacks, it can stop with an illegal-instruction error (SIGILL).

Third-party builds that assume AVX2 break the floor. `dettivo-linux` compiles its ggml speech and model engines for a fixed AVX2 and BMI2 baseline (`.cargo/config.toml` sets `GGML_AVX2=ON` and `GGML_BMI2=ON`), so its engine process dies with SIGILL on a v2 CPU such as an AMD FX-8350. 1password has been reported to fault with SIGILL on CPUs without AVX-512 (#10158); that report remains unconfirmed. The investigation by omarchybot did not establish that an AVX-512 instruction executed and identified a previously fixed shutdown abort as a plausible alternative, pending the reporter's crash details. Packaged Bun-based agents require SSE4.2 and POPCNT, both part of x86-64-v2; CPUs below that level are unsupported (#7881). Bun selects AVX2 and AVX-512 paths at runtime when available.

### Use a wired or 2.4ghz keyboard!

The full-disk encryption won't allow you to enter the password from a Bluetooth keyboard at startup, just like you can't use a Bluetooth keyboard to enter the BIOS on a PC. You'll need a keyboard that either uses a 2.4ghz dongle or a cable (which is much nicer for latency anyway!). I personally love the [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installing for another owner

If you're setting up a machine for someone else (a family member, a new employee, a buyer), you shouldn't be answering the personal questions on their behalf. Hit `Ctrl + C` on the very first screen of the installer (the keyboard selection), and Omarchy will offer to prepare the machine for another owner instead.

The system installs right away, but all the personal setup (keyboard layout, username, password) is deferred until the machine boots for the first time. The drive is still encrypted, and the password the new owner picks on that first boot becomes the encryption password too.

A machine you've already been using can be handed over without a reinstall too. See [resetting the computer](49-security.md).

### Unattended installs

The ISO can also install completely on its own, with no keyboard and no wizard, when it's handed its configuration on a second drive. That's the way to treat Omarchy as a base image for VMs and fleet machines. See [unattended installs](06-unattended-installs.md).

### Encryption

There's no option to install without encryption. It's the safe, responsible choice for any computer that can possibly be lost or stolen. You don't want anyone with access to your hardware to be able to get your data!

For a machine that has to boot with nobody there to type the disk password, like a remote machine or one you've handed to an agent, turn on [Passwordless login](49-security.md#passwordless-login) instead.

### Language

Omarchy speaks 50 languages, the same set as omarchy.org, and English is the default. To switch, open the Omarchy menu and go to _Setup > Region > Language_, or run `omarchy language <code>` in a terminal (`omarchy language list` shows the codes). The menu, desktop, and Omarchy's own notifications change language immediately, and every app you open afterwards follows too. Apps that were already open switch once you restart them.

![The Omarchy menu switching between English, Catalan, Greek, Polish, and Sinhala](images/language-menu.webp)

To keep the language but write dates, times, numbers, money, units and paper sizes the way another region does (English with European dates and a 24-hour clock, say), pick a region under _Setup > Region > Formats_, where each choice shows a sample, or run `omarchy region formats <code>` (`omarchy region formats list` shows the codes). _Same as language_ goes back to the language's own formats. Like a language switch, it reaches the apps you open afterwards.

Omarchy comes in two editions. The China edition has Omarchy's China mirrors (the servers updates download from), and apps that work in mainland China in place of blocked ones, with their hotkeys. The global edition is everything else. The installer picks the China edition from a mainland China timezone.

To switch, pick _China_ or _Global_ under _Setup > Region > Edition_, or run `omarchy region set cn` or `omarchy region set global`. It adds the edition's apps and hotkeys and updates the system from its mirrors straight away; developer tools such as npm, pip and Go follow after your next restart.

### Help if you're stuck

If you get stuck, you can usually find someone willing to help in the _#omarchy-help_ channel on [the community Discord](https://omarchy.org/discord).
