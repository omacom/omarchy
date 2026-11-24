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

Omarchy supports 64-bit x86 CPUs at the v2 microarchitecture level and above. That means a CPU with SSE4.2 and POPCNT. The level does not include AVX2 or AVX-512, so CPUs without those instruction sets are supported.

The core system runs on that floor. Some applications are built for a higher level, and those are the ones that fail on a supported machine. Before installing a prebuilt package that may be built above the baseline, check which of the two flags your CPU has:

```
grep -q avx2 /proc/cpuinfo && echo "AVX2 present" || echo "no AVX2"
grep -q avx512f /proc/cpuinfo && echo "AVX-512 present" || echo "no AVX-512"
```

`lscpu` shows the same in the Flags row. Match the reported flags to what the package needs: `avx2` is the flag a v3 build needs, and a v4 build needs the whole v4 set (`avx512f` plus `avx512dq`, `avx512cd`, `avx512bw`, `avx512vl`), so `avx512f` alone does not mean a v4 build will run. On real CPUs `avx2` implies the rest of the v3 set. A package built above your CPU's level faults with an illegal instruction (SIGILL) the first time it runs an instruction your CPU does not have.

Third-party builds that assume AVX2 break the floor. `dettivo-linux` compiles its ggml speech and model engines for a fixed AVX2 and BMI2 baseline (`.cargo/config.toml` sets `GGML_AVX2=ON` and `GGML_BMI2=ON`), so its engine process dies with SIGILL on a v2 CPU such as an AMD FX-8350. 1password has been reported to fault with SIGILL on CPUs without AVX-512 (#10158); that report is open and the maintainer's analysis attributes the crash to a different, already-fixed shutdown abort, so treat it as unconfirmed. Bun needs only SSE4.2, so it runs on a v2 machine, though its runtime selects AVX2 and AVX-512 paths when present; agents below SSE4.2 are not supported (#7881).
