# Omarchy on the Dell PowerEdge T410

My T410 runs Omarchy, Plex and Home Assistant.

- Disk SMART data, chassis temperature and ECC counts in Home Assistant. [Server health setup](poweredge-t410/)
- Local chat on two Xeon X5650s. Six llama.cpp workers finished a short reply faster than all 24 threads. [Benchmark and raw results](poweredge-t410/benchmarks/2026-12-08-qwen2.5/)
- Qwen2.5-0.5B and LFM2.5-1.2B on WinoGrande and HellaSwag. [Scores and raw runs](poweredge-t410/benchmarks/2026-12-08-winogrande-hellaswag/)
- Three mixture-of-experts models on the same Xeons, up to 24B parameters. [MoE benchmarks](poweredge-t410/benchmarks/2026-12-08-moe/)
- Qwen4-35B-A3B is my pick when accuracy matters most. It scored 80/100 on HellaSwag and 16/16 on GSM8K. I’d still use MiniCPM5 for chat. Its median math reply took 26 seconds to Qwen4’s 104. [Head-to-head results and raw data](poweredge-t410/benchmarks/2026-12-09-qwen4/)
- Qwen4 loaded faster from the Plex volume. The system volume was faster for writes. [Model placement and fio results](poweredge-t410/benchmarks/2026-12-09-raid/)

If you try this on another PowerEdge, share your model, RAID controller, Linux distribution, and what worked or failed.

## Upstream Omarchy

Omarchy is a beautiful, fun & agentic Linux distribution by DHH.

Read more at [omarchy.org](https://omarchy.org).

## The Omarchy Manual

The manual lives in [`manual/`](manual/), which is its authoritative source.

- [Welcome to Omarchy!](manual/01-welcome-to-omarchy.md)

**Installing**

- [Installing Omarchy](manual/02-getting-started.md)
- [Supported Hardware & Virtual Machines](manual/03-omarchy-on.md)
- [Dual Boot with Windows](manual/04-dual-boot-install.md)
- [Mac Support](manual/05-mac-support.md)
- [Unattended Installs](manual/06-unattended-installs.md)

**The Desktop**

- [Coming From Mac or Windows](manual/07-coming-from-mac-or-windows.md)
- [Windows & Workspaces](manual/08-navigation.md)
- [The Top Bar](manual/09-the-top-bar.md)
- [Hotkeys](manual/10-hotkeys.md)
- [Clipboard](manual/11-unified-clipboard-history.md)
- [Notifications & Notices](manual/12-notices.md)
- [Reminders](manual/13-reminders.md)
- [Screenshots & Recording](manual/14-screenshots-recording.md)
- [Text Extraction & Dictation](manual/15-text-extraction-dictation.md)
- [Toggles, Idle & the Screensaver](manual/16-toggles-idle-screensaver.md)

**Apps**

- [Installing and Removing Software](manual/17-other-packages.md)
- [Browsers](manual/18-browsers.md)
- [Web Apps](manual/19-web-apps.md)
- [Desktop Apps](manual/20-guis.md)
- [Filling Out and Signing PDFs](manual/21-filling-out-pdfs.md)
- [Commercial Apps & Services](manual/22-commercial-apps-services.md)
- [Gaming](manual/23-gaming.md)
- [Windows VM](manual/24-windows-vm.md)

**Terminal & Development**

- [Terminal](manual/25-terminal.md)
- [Prompt](manual/26-prompt.md)
- [Shell Tools](manual/27-shell-tools.md)
- [Shell Functions](manual/28-shell-functions.md)
- [Terminal Apps](manual/29-tuis.md)
- [Neovim](manual/30-neovim.md)
- [Development Tools](manual/31-development-tools.md)
- [AI Agents](manual/32-ai.md)
- [The omarchy Command](manual/33-omarchy-cli.md)

**Hardware**

- [Monitors](manual/34-monitors.md)
- [Keyboard, Mouse, Trackpad](manual/35-keyboard-mouse-trackpad.md)
- [Networking](manual/36-networking.md)
- [Power, Sleep & Hibernation](manual/37-system-sleep.md)
- [Hardware Authentication](manual/38-hardware-authentication.md)

**Making It Yours**

- [Themes](manual/39-themes.md)
- [Backgrounds](manual/40-backgrounds.md)
- [Fonts](manual/41-fonts.md)
- [Branding](manual/42-branding.md)
- [Making Your Own Theme](manual/43-making-your-own-theme.md)
- [Configuration Files (Dotfiles)](manual/44-dotfiles.md)
- [Common Tweaks](manual/45-common-tweaks.md)
- [Shell Plugins](manual/46-shell-plugins.md)

**Keeping It Safe**

- [Updates](manual/47-updates.md)
- [System Snapshots](manual/48-system-snapshots.md)
- [Security](manual/49-security.md)

**Help**

- [Troubleshooting](manual/50-troubleshooting.md)
- [FAQ](manual/51-faq.md)

## License

Omarchy is released under the [MIT License](https://opensource.org/licenses/MIT).
