# Esperanto (`eo`) translation — review sheet

Omarchy ships in 51 languages. Esperanto was added because it has no
country: glibc provides it as `eo.UTF-8` rather than `eo_XX.UTF-8`,
so `bin/omarchy-locale-generate` needed its locale pattern widened to
accept a country-less locale.

This sheet lists every translated string, grouped by catalog, so a
native speaker can check wording, register and consistency. Please flag
anything that sounds unnatural, too literal, or inconsistent with
another string.

## Conventions already applied

- **Left in English on purpose:** brand and product names (Omarchy,
  Hyprland, Neovim, Firefox, Steam, Rust…), technical tokens (DNS, DHCP,
  SSH, AUR, TUI, GPU), commands, file paths, URLs and key names.
- **Plurals:** Esperanto uses only `one` (n = 1) and `other` per CLDR, so
  plural entries carry those two categories. Esperanto marks the plural in
  the noun (`-oj` for a count), so forms read `1 memorigo` /
  `5 memorigoj`.
- **Placeholders:** every `%1`, `%2`… is preserved from the English source,
  order sometimes changed to suit Esperanto word order.
- **Register:** consumer desktop software — short, direct, imperative.

## Things a reviewer should look hardest at

1. **Verb forms.** Esperanto has one past, one present, and a conditional;
   English has more tenses than that. Check that each CLI string reads as
   a natural state or instruction rather than a forced translation.
2. **Imperatives.** Menu actions and toggles were rendered as infinitives
   (`Ŝalti`, `Forigi`). Check these feel right for menu items.
3. **Capitalisation of ALL-CAPS headers** (`BAR, KONEKTOJ, FONTOJ`).
4. **Register of `trigger.*` status labels** such as
   `Stay Awake` → `Resti veka` — English uses adjectives here in some
   places and verb phrases in others; the Esperanto may need to follow
   the surrounding pattern more strictly.
5. **The loading phrases** (`bluetooth.phrase1…`, `power.chargingPhrase…`,
   `network.phrase1…`, `tailscale.phrase1…`, `dropbox.phrase1…`). These are
   playful rotating status text. They were translated literally in tone;
   check whether they still feel light rather than technical.
6. **Idioms in the notifications panel**, e.g.
   `Step aside for …` → `Paŝi flanken por …` and
   `stay on %1` (Wi-Fi band) → `Resti sur %1`.

## Open questions for the reviewer

- Esperanto has no fixed UI convention for a *Settings / Setup* menu.
  `setup` was translated as **Agordo** (singular, “arrangement/setup”).
  Some Esperanto localisation guides prefer **Agordoj** or
  **Konfigurado**. Which reads most naturally here?
- `appearance` became **Aspekto**, `trigger` became **Ŝaltilo**. Both are
  fine literally, but `Ŝaltilo` reads slightly like “switch” rather than
  “the toggles section”. Is there a better collective noun?
- The `clock.*` entries that are Qt date patterns (`MMMM d`, `%1 %2`) were
  left in English because the shell hands them straight to Qt, which
  formats them through the `formatLocale`. Please confirm Esperanto’s
  month names do come out localised through `Qt.locale("eo")` on a real
  install — this has not been verified on-device yet.

## Menu (`menu.json`) — 413 keys

258 strings translated, 252 intentionally left in
English (brand names and technical tokens).

<details>
<summary>Translated strings</summary>

| Key | English | Esperanto |
| --- | --- | --- |
| `root` | label: Go | label: Iri |
| `apps` | label: Apps | label: Aplikaĵoj |
| `learn` | label: Learn | label: Lerni |
| `appearance` | label: Appearance | label: Aspekto |
| `trigger` | label: Trigger | label: Ŝaltilo |
| `setup` | label: Setup | label: Agordo |
| `install` | label: Install | label: Instali |
| `remove` | label: Remove | label: Forigi |
| `update` | label: Update | label: Ĝisdatigi |
| `system` | label: System | label: Sistemo |
| `system.about` | label: About | label: Pri |
| `system.screensaver` | label: Screensaver | label: Ecranŝildilo |
| `system.lock` | label: Lock | label: Ŝlosi |
| `system.suspend` | label: Suspend | label: Dormi |
| `system.hibernate` | label: Hibernate | label: Hibernigi |
| `system.logout` | label: Logout | label: Elsaluti |
| `system.reboot` | label: Reboot | label: Rekomenci |
| `system.firmware` | label: Reboot to BIOS / description: Restart into the UEFI firmware setup | label: Rekomenci en BIOS / description: Rekomenci en la UEFI-firmvarajn agordojn |
| `system.tiny` | label: Reboot into Tiny / description: Hyprland alone, for little memory or as a way back in. Nothing locks on sleep. Until omarchy system tiny off | label: Rekomenci en Tiny / description: Nur Hyprland, por malmulta memoro aŭ kiel revenvojo. Nenio ŝlosiĝas dum dormo. Ĝis omarchy system tiny off |
| `system.shutdown` | label: Shutdown | label: Malŝalti |
| `system.snapshots` | label: Snapshots | label: Momentfotoj |
| `system.snapshots.restore` | label: Restore This Snapshot | label: Restarigi ĉi tiun momentfoton |
| `learn.keybindings` | label: Keybindings | label: Klavkombinoj |
| `learn.community` | label: Community | label: Komunumo |
| `appearance.theme` | label: Theme | label: Etoso |
| `appearance.background` | label: Background | label: Fono |
| `appearance.font` | label: Font | label: Tiparo |
| `appearance.icons` | label: Icons | label: Piktogramoj |
| `appearance.top-bar` | label: Menu Bar | label: Menu-stripo |
| `appearance.top-bar.hide` | label: Hide Bar | label: Kaŝi stripon |
| `appearance.top-bar.show` | label: Show Bar | label: Montri stripon |
| `appearance.top-bar.position` | label: Position Bar | label: Pozicio de stripo |
| `appearance.top-bar.background` | label: Bar Background | label: Fono de stripo |
| `appearance.top-bar.background.opaque` | label: Opaque Bar | label: Nedurnebla stripo |
| `appearance.top-bar.background.glassy` | label: Glassy Bar | label: Vitra stripo |
| `appearance.top-bar.background.clear` | label: Clear Bar | label: Travglasita stripo |
| `appearance.top-bar.indicators` | label: Bar Indicators | label: Indikiloj de stripo |
| `appearance.top-bar.indicators.battery-percentage-on` | label: Show Battery % | label: Montri baterion % |
| `appearance.top-bar.indicators.battery-percentage-off` | label: Hide Battery % | label: Kaŝi baterion % |
| `appearance.top-bar.indicators.clock` | label: Clock | label: Horloĝo |
| `appearance.top-bar.indicators.clock.sunday-24h` | label: Sunday 14:30 | label: dimanĉo 14:30 |
| `appearance.top-bar.indicators.clock.sunday-12h` | label: Sunday 2:30 PM | label: dimanĉo 2:30 PM |
| `appearance.top-bar.indicators.clock.sunday-seconds-24h` | label: Sunday 14:30:05 | label: dimanĉo 14:30:05 |
| `appearance.top-bar.indicators.clock.sunday-seconds-12h` | label: Sunday 2:30:05 PM | label: dimanĉo 2:30:05 PM |
| `appearance.top-bar.indicators.clock.date-24h` | label: Sun 3 May 14:30 | label: dim 3 majo 14:30 |
| `appearance.top-bar.indicators.clock.date-12h` | label: Sun 3 May 2:30 PM | label: dim 3 majo 2:30 PM |
| `appearance.top-bar.indicators.clock.week` | label: 3 May W18 2026 | label: 3 majo S18 2026 |
| `appearance.top-bar.indicators.clock.stacked-date` | label: 03 May W18 '26 | label: 03 majo S18 '26 |
| `appearance.top-bar.position.top` | label: Top Bar | label: Supra stripo |
| `appearance.top-bar.position.bottom` | label: Bottom Bar | label: Suba stripo |
| `appearance.top-bar.position.left` | label: Left Bar | label: Maldekstra stripo |
| `appearance.top-bar.position.right` | label: Right Bar | label: Dekstra stripo |
| `appearance.windows` | label: Windows | label: Fenestroj |
| `appearance.windows.gaps-on` | label: Window Gaps On | label: Fenestraj interspacoj aktivaj |
| `appearance.windows.gaps-off` | label: Window Gaps Off | label: Fenestraj interspacoj neaktivaj |
| `appearance.windows.corners` | label: Window Corners | label: Fenestraj anguloj |
| `appearance.windows.corners.theme` | label: Theme Corners | label: Etosaj anguloj |
| `appearance.windows.corners.sharp` | label: Sharp Corners | label: Pikaj anguloj |
| `appearance.windows.corners.rounded` | label: Rounded Corners | label: Rondaj anguloj |
| `appearance.windows.transparency` | label: Window Opacity | label: Fenestra transparenteco |
| `appearance.windows.transparency.opaque` | label: Opaque Windows | label: Nedurneblaj fenestroj |
| `appearance.windows.transparency.transparent` | label: Transparent Windows | label: Travaglasaj fenestroj |
| `appearance.windows.transparency.glassy` | label: Glassy Windows | label: Vitraj fenestroj |
| `appearance.windows.one-window-ratio-on` | label: 1-Window Ratio On | label: Unu-fenestra rativo aktivaj |
| `appearance.windows.one-window-ratio-off` | label: 1-Window Ratio Off | label: Unu-fenestra rativo neaktivaj |
| `appearance.voice-effect` | label: Voice Effect | label: Voĉefekto |
| `appearance.voice-effect.ribbons` | label: Harmonic Ribbons | label: Harmoniaj rubandoj |
| `appearance.voice-effect.halo` | label: Eclipse Halo | label: Eklipsa haloo |
| `appearance.branding` | label: Branding | label: Markilo |
| `appearance.branding.screensaver` | label: Screensaver | label: Ecranŝildilo |
| `appearance.branding.about` | label: About | label: Pri |
| `appearance.branding.about.text` | label: Edit Text | label: Redakti tekston |
| `appearance.branding.about.image` | label: Set From Image | label: Agordi per bildo |
| `appearance.branding.about.default` | label: Restore Default | label: Restarigi defaŭlton |
| `appearance.branding.screensaver.text` | label: Edit Text | label: Redakti tekston |
| `appearance.branding.screensaver.image` | label: Set From Image | label: Agordi per bildo |
| `appearance.branding.screensaver.default` | label: Restore Default | label: Restarigi defaŭlton |
| `appearance.dock` | label: Dock | label: Doko |
| `appearance.dock.background` | label: Dock Background | label: Fono de doko |
| `appearance.dock.background.auto` | label: Auto Dock | label: Aŭtomata doko |
| `appearance.dock.background.clear` | label: Clear Dock | label: Travidebla doko |
| `appearance.dock.background.glassy` | label: Glassy Dock | label: Vitra doko |
| `appearance.dock.position` | label: Dock Position | label: Pozicio de doko |
| `appearance.dock.position.top` | label: Top Dock | label: Supra doko |
| `appearance.dock.position.bottom` | label: Bottom Dock | label: Suba doko |
| `appearance.dock.position.left` | label: Left Dock | label: Maldekstra doko |
| `appearance.dock.position.right` | label: Right Dock | label: Dekstra doko |
| `appearance.dock.visibility` | label: Dock Visibility | label: Videbleco de doko |
| `appearance.dock.visibility.always` | label: Show Dock | label: Montri dokon |
| `appearance.dock.visibility.first-app` | label: Hide Dock on App | label: Kaŝi dokon kun aplikaĵo |
| `appearance.dock.visibility.hidden` | label: Hide Dock | label: Kaŝi dokon |
| `appearance.dock.visibility.off` | label: Disable Dock | label: Malŝalti dokon |
| `appearance.workspace-layout` | label: Workspace Layout / title: Default Workspace Layout | label: Laborspaca aranĝo / title: Defaŭlta laborspaca aranĝo |
| `appearance.workspace-layout.dwindle` | label: Tiling | label: Mosaikado |
| `appearance.workspace-layout.floating` | label: Floating | label: Ŝveba |
| `appearance.workspace-layout.scrolling` | label: Scrolling | label: Ruliĝo |
| `appearance.animations-on` | label: Animations On | label: Animacioj aktivaj |
| `appearance.animations-off` | label: Animations Off | label: Animacioj neaktivaj |
| `trigger.toggle` | label: Toggle | label: Ŝalteti |
| `trigger.toggle.idle-lock-on` | label: Stay Awake | label: Resti veka |
| `trigger.toggle.idle-lock-off` | label: Allow Sleep | label: Permesi dormon |
| `trigger.toggle.notifications-on` | label: Notifications On | label: Sciigoj aktivaj |
| `trigger.toggle.notifications-off` | label: Silence Notifications | label: Silentigi sciigojn |
| `trigger.toggle.nightlight-on` | label: Nightlight On | label: Nokta lumo aktiva |
| `trigger.toggle.nightlight-off` | label: Nightlight Off | label: Nokta lumo malaktiva |
| `trigger.toggle.screensaver-on` | label: Screensaver On | label: Ecranŝildilo aktiva |
| `trigger.toggle.screensaver-off` | label: Screensaver Off | label: Ecranŝildilo malaktiva |
| `trigger.toggle.crash-capture-on` | label: Crash Capture On | label: Kaptado de kraŝoj aktiva |
| `trigger.toggle.crash-capture-off` | label: Crash Capture Off | label: Kaptado de kraŝoj malaktiva |
| `trigger.emoji` | label: Emoji | label: Emojioj |
| `trigger.clipboard-history` | label: Clipboard History | label: Historio de tonubo |
| `trigger.reminder` | label: Reminder | label: Memorigo |
| `trigger.capture` | label: Capture | label: Kapti |
| `trigger.capture.screenshot` | label: Screenshot | label: Ekrankopio |
| `trigger.capture.screenrecord.stop` | label: Stop Screenrecording | label: Halti ekranregistradon |
| `trigger.capture.screenrecord` | label: Screenrecord | label: Ecranregistrado |
| `trigger.capture.text` | label: Text | label: Teksto |
| `trigger.capture.qr` | label: QR Code | label: QR-kodo |
| `trigger.capture.color` | label: Color | label: Koloro |
| `trigger.capture.screenrecord.no-audio` | label: With no audio | label: Sen audio |
| `trigger.capture.screenrecord.desktop-audio` | label: With desktop audio | label: Kun labortabla audio |
| `trigger.capture.screenrecord.microphone` | label: With desktop + microphone audio | label: Kun labortabla + mikrofona audio |
| `trigger.capture.screenrecord.webcam` | label: With desktop + microphone audio + webcam | label: Kun labortabla + mikrofona audio + retokamera |
| `trigger.transcode` | label: Transcode | label: Konverti formaton |
| `trigger.share` | label: Share | label: Kunhavigi |
| `trigger.hardware` | label: Hardware | label: Aparataro |
| `trigger.tests` | label: Speed Test | label: Rapideca testo |
| `trigger.hardware.laptop-display-on` | label: Laptop Display On | label: Ekrano de tekomejo aktiva |
| `trigger.hardware.laptop-display-off` | label: Laptop Display Off | label: Ekrano de tekomejo malaktiva |
| `trigger.hardware.mirror-display-on` | label: Mirror Display On | label: Spegulado de ekrano aktiva |
| `trigger.hardware.mirror-display-off` | label: Mirror Display Off | label: Spegulado de ekrano malaktiva |
| `trigger.hardware.hybrid-gpu-on` | label: Switch to dGPU / description: Enable hybrid dedicated GPU | label: Ŝalti al dGPU / description: Aktivigi hibridan dediĉitan GPU |
| `trigger.hardware.hybrid-gpu-off` | label: Switch to iGPU / description: Use integrated GPU only | label: Ŝalti al iGPU / description: Uzi nur integritan GPU |
| `trigger.hardware.touchpad-on` | label: Enable Touchpad | label: Ŝalti tuŝpladon |
| `trigger.hardware.touchpad-off` | label: Disable Touchpad | label: Malŝalti tuŝpladon |
| `trigger.hardware.touchpad-haptics` | label: Touchpad Haptics | label: Tuŝpladaj haptikoj |
| `trigger.hardware.touchpad-haptics.low` | label: low | label: malalta |
| `trigger.hardware.touchpad-haptics.mid` | label: mid | label: meza |
| `trigger.hardware.touchpad-haptics.high` | label: high | label: alta |
| `trigger.hardware.touchscreen-on` | label: Enable Touchscreen | label: Ŝalti tuŝekranon |
| `trigger.hardware.touchscreen-off` | label: Disable Touchscreen | label: Malŝalti tuŝekranon |
| `trigger.reminder.set` | label: Set one | label: Agordi unu |
| `trigger.reminder.show` | label: Show all | label: Montri ĉiujn |
| `trigger.reminder.clear` | label: Clear all | label: Vakigi ĉiujn |
| `trigger.share.clipboard` | label: Clipboard | label: Tonubo |
| `trigger.share.file` | label: File | label: Dosiero |
| `trigger.share.folder` | label: Folder | label: Dosierujo |
| `trigger.share.receive` | label: Receive | label: Akcepti |
| `trigger.tests.network-speedtest` | label: Network Speed Test | label: Retrapideca testo |
| `trigger.tests.disk-speedtest` | label: Disk Speed Test | label: Diskrapideca testo |
| `setup.keyboard` | label: Keyboard | label: Klavaro |
| `setup.keyboard.keybindings` | label: Keybindings | label: Klavkombinoj |
| `setup.keyboard.inputs` | label: Keyboard Inputs | label: Klavaraj enigoj |
| `setup.keyboard.input-methods` | label: Input Methods | label: Enigmetodoj |
| `setup.input` | label: Input | label: Enigo |
| `setup.region` | label: Region | label: Regiono |
| `setup.region.language` | label: Language | label: Lingvo |
| `setup.region.formats` | label: Formats / description: How dates, times, numbers and units are written | label: Formatoj / description: Kiel datoj, horoj, nombroj kaj unuoj estas skribataj |
| `setup.region.timezone` | label: Timezone | label: Horzono |
| `setup.region.edition` | label: Edition / description: China or global apps, hotkeys and mirrors | label: Eldono / description: Ĉinaj aŭ tutmondaj aplikaĵoj, klavkombinoj kaj speguloj |
| `setup.region.edition.global` | label: Global | label: Tutmonda |
| `setup.region.edition.cn` | label: China | label: Ĉinio |
| `setup.network` | label: Network | label: Reto |
| `setup.network.dns.custom` | label: Custom | label: Propra |
| `setup.network.hostname` | label: Hostname | label: Gastignomo |
| `setup.network.qr` | label: QR Code | label: QR-kodo |
| `setup.default` | label: Defaults | label: Defaŭltoj |
| `setup.default.browser` | label: Browser / title: Default Browser | label: Retumilo / title: Defaŭlta retumilo |
| `setup.default.dictation` | label: Dictation / title: Default Dictation | label: Dikcio / title: Defaŭlta dikcio |
| `setup.default.voice` | label: Voice / title: Default Voice | label: Voĉo / title: Defaŭlta voĉo |
| `setup.default.voice-brain` | label: Voice Brain | label: Voĉcerbo |
| `setup.default.voice.woman` | label: Woman | label: Virino |
| `setup.default.voice.man` | label: Man | label: Viro |
| `setup.default.voice.install` | label: Install Voice | label: Instali voĉon |
| `setup.default.terminal` | label: Terminal / title: Default Terminal | label: Terminalo / title: Defaŭlta terminalo |
| `setup.default.editor` | label: Editor / title: Default Editor | label: Redaktilo / title: Defaŭlta redaktilo |
| `setup.plugin` | label: Plugins | label: Kromprogramoj |
| `setup.plugin.enable` | label: Enable Plugin | label: Ŝalti kromprogramon |
| `setup.plugin.disable` | label: Disable Plugin | label: Malŝalti kromprogramon |
| `setup.plugin.add` | label: Add Plugin | label: Aldoni kromprogramon |
| `setup.plugin.clone` | label: Clone Plugin | label: Kloni kromprogramon |
| `setup.plugin.remove` | label: Remove Plugin | label: Forigi kromprogramon |
| `setup.security` | label: Security | label: Sekureco |
| `setup.config` | label: Config | label: Agordo |
| `setup.security.fingerprint` | label: Fingerprint | label: Fingrospuro |
| `setup.security.fido2` | label: Security Key / description: Use a YubiKey or other FIDO2 key for sudo and admin prompts | label: Sekurecŝlosilo / description: Uzi YubiKey aŭ alian FIDO2-ŝlosilon por sudo kaj administraj petoj |
| `setup.security.ssh.publish` | label: Publish SSH Key to GitHub / description: Create this computer's SSH key and add it to GitHub | label: Publikigi SSH-ŝlosilon al GitHub / description: Krei la SSH-ŝlosilon de ĉi tiu komputilo kaj aldoni ĝin al GitHub |
| `setup.security.ssh.revoke` | label: Revoke SSH Key on GitHub / description: Delete this or a lost computer's SSH key from GitHub | label: Revoki SSH-ŝlosilon en GitHub / description: Forigi la SSH-ŝlosilon de ĉi tiu aŭ perdita komputilo el GitHub |
| `setup.security.ssh.sync` | label: Sync SSH Keys from GitHub / description: Let the SSH keys on GitHub log in here, and drop the ones removed there | label: Sinkronigi SSH-ŝlosilojn el GitHub / description: Permesi al la SSH-ŝlosiloj en GitHub ensaluti ĉi tie, kaj forigi tiujn forigitajn tie |
| `setup.security.ssh.sshd` | label: Allow SSH Logins / description: Let other computers log in to this one over SSH with an authorized key | label: Permesi SSH-ensalutojn / description: Permesi al aliaj komputiloj ensaluti en ĉi tiun per SSH kun rajtigita ŝlosilo |
| `setup.security.ssh.stop-logins` | label: Stop SSH Logins / description: Turn off the SSH server and close its port | label: Haltigi SSH-ensalutojn / description: Malŝalti la SSH-servilon kaj fermi ĝian pordon |
| `setup.security.ssh.switch` | label: Switch SSH to TPM / description: Replace gcr's SSH agent with the TPM agent that holds this computer's key | label: Ŝalti SSH al TPM / description: Anstataŭigi la SSH-agenton de gcr per la TPM-agento, kiu tenas la ŝlosilon de ĉi tiu komputilo |
| `setup.security.ssh.gcr-off` | label: Turn Off gcr SSH Agent / description: Stop gcr's SSH agent, so SSH uses one you set up yourself | label: Malŝalti gcr SSH-agenton / description: Haltigi la SSH-agenton de gcr, por ke SSH uzu unu agorditan de vi |
| `setup.security.sudoless-docker` | label: Sudoless Docker | label: Docker sen sudo |
| `setup.security.passwordless-sudo` | label: Passwordless Sudo | label: Sudo sen pasvorto |
| `setup.security.passwordless-login` | label: Passwordless Login | label: Senpasvorta ensaluto |
| `remove.factory-reset` | label: Factory Reset | label: Fabrika restarigo |
| `install.package` | label: Package | label: Pakaĵo |
| `install.ai.desktop` | label: Desktop | label: Labortablo |
| `install.service` | label: Service | label: Servo |
| `install.development` | label: Development | label: Programado |
| `install.editor` | label: Editor | label: Redaktilo |
| `install.style` | label: Style | label: Stilo |
| `install.style.theme` | label: Theme | label: Etoso |
| `install.style.background` | label: Background | label: Fono |
| `install.style.icons` | label: Icons | label: Piktogramoj |
| `install.style.font` | label: Font | label: Tiparo |
| `install.gaming` | label: Gaming | label: Ludoj |
| `install.browser` | label: Browser | label: Retumilo |
| `install.webapp` | label: Web App | label: Reta aplikaĵo |
| `install.terminal` | label: Terminal | label: Terminalo |
| `install.phone` | label: Phone | label: Telefono |
| `install.preinstalls` | label: Preinstalls | label: Preinstalaĵoj |
| `install.gaming.xbox-controllers` | label: Xbox Controllers | label: Xbox-regililoj |
| `install.gaming.tools` | label: Gaming Tools / description: MangoHud, Gamescope, GameMode | label: Ludaj iloj / description: MangoHud, Gamescope, GameMode |
| `remove.package` | label: Package | label: Pakaĵo |
| `remove.ai` | label: AI / title: Remove | label: AI / title: Forigi |
| `remove.cli` | label: CLI / title: Remove | label: CLI / title: Forigi |
| `remove.ai.desktop` | label: Desktop / title: Remove | label: Labortablo / title: Forigi |
| `remove.ai.cli` | label: CLI / title: Remove | label: CLI / title: Forigi |
| `remove.dictation` | label: Dictation | label: Dikcio |
| `remove.service` | label: Services / title: Remove | label: Servoj / title: Forigi |
| `remove.development` | label: Development / title: Remove | label: Programado / title: Forigi |
| `remove.theme` | label: Theme | label: Etoso |
| `remove.icons` | label: Icons | label: Piktogramoj |
| `remove.gaming` | label: Gaming / title: Remove | label: Ludoj / title: Forigi |
| `remove.browser` | label: Browser / title: Remove | label: Retumilo / title: Forigi |
| `remove.webapp` | label: Web App | label: Reta aplikaĵo |
| `remove.phone` | label: Phone | label: Telefono |
| `remove.preinstalls` | label: Preinstalls | label: Preinstalaĵoj |
| `remove.security` | label: Security / title: Remove | label: Sekureco / title: Forigi |
| `remove.security.fingerprint` | label: Fingerprint | label: Fingrospuro |
| `remove.security.fido2` | label: Security Key | label: Sekurecŝlosilo |
| `remove.security.sudoless-docker` | label: Sudoless Docker | label: Docker sen sudo |
| `remove.gaming.xbox-controllers` | label: Xbox Controllers (󰂯) | label: Xbox-regililoj (󰂯) |
| `remove.gaming.vibes` | label: Game Vibes Game | label: Ludo de Game Vibes |
| `remove.gaming.tools` | label: Gaming Tools / description: MangoHud, Gamescope, GameMode | label: Ludaj iloj / description: MangoHud, Gamescope, GameMode |
| `remove.development.javascript` | label: JavaScript / title: Remove | label: JavaScript / title: Forigi |
| `remove.development.php` | label: PHP / title: Remove | label: PHP / title: Forigi |
| `remove.development.elixir` | label: Elixir / title: Remove | label: Elixir / title: Forigi |
| `update.channel` | label: Channel | label: Kanalo |
| `update.kernel` | label: Kernel | label: Kerno |
| `update.config` | label: Config / title: Reset to default | label: Agordo / title: Restarigi al defaŭlto |
| `update.themes` | label: Extra Themes | label: Extra etosoj |
| `update.icons` | label: Extra Icons | label: Aldonaj piktogramoj |
| `update.games` | label: Game Vibes Games | label: Ludoj de Game Vibes |
| `update.process` | label: Process / title: Restart | label: Procezo / title: Rekomenci |
| `update.hardware` | label: Hardware | label: Aparataro |
| `update.firmware` | label: Firmware | label: Firmvero |
| `update.password` | label: Password | label: Pasvorto |
| `update.time` | label: Time | label: Tempo |
| `update.channel.stable` | label: Stable | label: Stabla |
| `update.process.browser` | label: Browser | label: Retumilo |
| `update.process.shell` | label: Shell | label: Ŝelo |
| `update.config.shell` | label: Shell | label: Ŝelo |
| `update.config.dock` | label: Dock | label: Doko |
| `update.hardware.trackpad` | label: Trackpad | label: Tuŝplado |
| `update.hardware.ram-tuning` | label: RAM Tuning / description: Retune zram, reclaim, and GPU memory for installed RAM | label: RAM-agordado / description: Reagordi zram, reakiron kaj GPU-memoron por instalita RAM |

</details>

<details>
<summary>Left in English (252, for reference)</summary>

- `learn.omarchy`: label: Omarchy
- `learn.hyprland`: label: Hyprland
- `learn.herdr-keybindings`: label: Herdr
- `appearance.top-bar.indicators.clock.time-24h`: label: 14:30
- `appearance.top-bar.indicators.clock.time-12h`: label: 2:30 PM
- `appearance.top-bar.indicators.clock.iso`: label: 2026-05-03 14:30
- `appearance.top-bar.indicators.clock.stacked-24h`: label: 14 — 30
- `appearance.top-bar.indicators.clock.stacked-12h`: label: 2 — 30 PM
- `appearance.top-bar.indicators.clock.stacked-time`: label: 14 30
- `setup.network.dns`: label: DNS
- `setup.network.dns.dhcp`: label: DHCP
- `setup.network.dns.cloudflare`: label: Cloudflare
- `setup.network.dns.google`: label: Google
- `setup.network.dns.alidns`: label: AliDNS
- `setup.default.browser.chromium`: label: Chromium
- `setup.default.browser.chrome`: label: Chrome
- `setup.default.browser.brave`: label: Brave
- `setup.default.browser.brave-origin`: label: Brave Origin
- `setup.default.browser.edge`: label: Edge
- `setup.default.browser.firefox`: label: Firefox
- `setup.default.browser.zen`: label: Zen
- `setup.default.browser.ladybird`: label: Ladybird
- `setup.default.dictation.hex`: label: Hex
- `setup.default.dictation.superwhisper`: label: Superwhisper
- `setup.default.dictation.voxtype`: label: Voxtype
- `setup.default.terminal.alacritty`: label: Alacritty
- `setup.default.terminal.foot`: label: Foot
- `setup.default.terminal.ghostty`: label: Ghostty
- `setup.default.terminal.kitty`: label: Kitty
- `setup.default.editor.plain`: label: Plain
- `setup.default.editor.neovim`: label: Neovim
- `setup.default.editor.vscode`: label: VSCode
- `setup.default.editor.cursor`: label: Grok Build
- `setup.default.editor.zed`: label: Zed
- `setup.default.editor.sublime`: label: Sublime Text
- `setup.default.editor.helix`: label: Helix
- `setup.default.editor.vim`: label: Vim
- `setup.default.editor.emacs`: label: Emacs
- `setup.security.ssh`: label: SSH
- `setup.security.secure-boot`: label: Secure Boot
- `setup.security.tpm`: label: TPM
- `setup.git`: label: Git
- `setup.config.hyprland`: label: Hyprland
- `setup.config.hyprsunset`: label: Hyprsunset
- `setup.config.xcompose`: label: XCompose
- `install.ai`: label: AI
- `install.cli`: label: CLI
- `install.ai.cli`: label: CLI
- `install.style.font.cascadia`: label: Cascadia Mono
- `install.style.font.meslo`: label: Meslo LG Mono
- `install.style.font.fira`: label: Fira Code
- `install.style.font.victor`: label: Victor Code
- `install.style.font.bitstream`: label: Bitstream Vera Mono
- `install.style.font.iosevka`: label: Iosevka
- `install.style.font.maple`: label: Maple Mono CN
- `install.tui`: label: TUI
- `install.windows`: label: Windows
- `install.aur`: label: AUR
- `install.browser.chromium`: label: Chromium
- `install.browser.chrome`: label: Chrome
- `install.browser.edge`: label: Edge
- `install.browser.brave`: label: Brave
- `install.browser.brave-origin`: label: Brave Origin
- `install.browser.firefox`: label: Firefox
- `install.browser.zen`: label: Zen
- `install.browser.ladybird`: label: Ladybird
- `install.service.1password`: label: 1Password
- `install.service.dropbox`: label: Dropbox
- `install.service.dingtalk`: label: DingTalk
- `install.service.signal`: label: Signal
- `install.service.slack`: label: Slack
- `install.service.tailscale`: label: Tailscale
- `install.service.wechat`: label: WeChat
- `install.service.nordvpn`: label: NordVPN
- `install.service.notion`: label: Notion
- `install.service.once`: label: ONCE
- `install.service.bitwarden`: label: Bitwarden
- `install.service.microsoft`: label: Microsoft
- `install.editor.vscode`: label: VSCode
- `install.editor.cursor`: label: Grok Build
- `install.editor.zed`: label: Zed
- `install.editor.sublime`: label: Sublime Text
- `install.editor.helix`: label: Helix
- `install.editor.vim`: label: Vim
- `install.editor.emacs`: label: Emacs
- `install.terminal.alacritty`: label: Alacritty
- `install.terminal.foot`: label: Foot
- `install.terminal.ghostty`: label: Ghostty
- `install.terminal.kitty`: label: Kitty
- `install.ai.desktop.amp`: label: Amp Desktop
- `install.ai.desktop.antigravity`: label: Antigravity Desktop
- `install.ai.desktop.chatgpt`: label: ChatGPT Desktop
- `install.ai.desktop.claude`: label: Claude Desktop
- `install.ai.desktop.grok-bot`: label: Grok Bot
- `install.ai.desktop.herdr`: label: Herdr Desktop
- `install.ai.desktop.hermes`: label: Hermes Desktop
- `install.ai.desktop.lm-studio`: label: LM Studio
- `install.ai.cli.ollama`: label: Ollama
- `install.cli.basecamp`: label: Basecamp
- `install.cli.cloudflare`: label: Cloudflare
- `install.cli.github`: label: GitHub
- `install.cli.hey`: label: HEY
- `install.cli.hunk`: label: Hunk
- `install.ai.cli.claude`: label: Claude Code
- `install.ai.cli.codex`: label: Codex
- `install.ai.cli.opencode`: label: OpenCode
- `install.ai.cli.amp`: label: Amp
- `install.ai.cli.antigravity`: label: Antigravity
- `install.ai.cli.copilot`: label: GitHub Copilot
- `install.ai.cli.crush`: label: Crush
- `install.ai.cli.cursor`: label: Cursor CLI
- `install.ai.cli.deepseek`: label: DeepSeek Harness
- `install.ai.cli.devin`: label: Devin
- `install.ai.cli.freebuff`: label: Freebuff
- `install.ai.cli.grok`: label: Grok Build
- `install.ai.cli.kilo`: label: Kilo
- `install.ai.cli.kimi`: label: Kimi Code
- `install.ai.cli.minimax`: label: MiniMax Code
- `install.ai.cli.muse`: label: Muse Code
- `install.ai.cli.oh-my-pi`: label: Oh My Pi
- `install.ai.cli.ori`: label: Ori
- `install.ai.cli.qwen`: label: Qwen Code
- `install.ai.desktop.openclaw`: label: OpenClaw
- `install.ai.desktop.opencode`: label: OpenCode Desktop
- `install.ai.desktop.perplexity`: label: Perplexity
- `install.ai.desktop.t3-code`: label: T3 Code
- `install.gaming.steam`: label: Steam
- `install.gaming.epic`: label: Epic Games
- `install.gaming.retroarch`: label: RetroArch
- `install.gaming.minecraft`: label: Minecraft
- `install.gaming.vibes`: label: Game Vibes
- `install.gaming.geforce-now`: label: NVIDIA GeForce NOW
- `install.gaming.xbox-cloud`: label: Xbox Cloud Gaming
- `install.gaming.moonlight`: label: Moonlight
- `install.gaming.battlenet`: label: Battle.net
- `install.gaming.lutris`: label: Lutris
- `install.gaming.heroic`: label: Heroic Launcher
- `install.gaming.retro-launcher`: label: RetroArch Game Launcher
- `install.development.rails`: label: Ruby on Rails
- `install.development.docker-dbs`: label: Docker DB
- `install.development.javascript`: label: JavaScript
- `install.development.go`: label: Go
- `install.development.php`: label: PHP
- `install.development.python`: label: Python
- `install.development.elixir`: label: Elixir
- `install.development.zig`: label: Zig
- `install.development.rust`: label: Rust
- `install.development.java`: label: Java
- `install.development.dotnet`: label: .NET
- `install.development.ocaml`: label: OCaml
- `install.development.clojure`: label: Clojure
- `install.development.scala`: label: Scala
- `install.development.javascript.node`: label: Node.js
- `install.development.javascript.bun`: label: Bun
- `install.development.javascript.deno`: label: Deno
- `install.development.php.php`: label: PHP
- `install.development.php.laravel`: label: Laravel
- `install.development.php.symfony`: label: Symfony
- `install.development.elixir.elixir`: label: Elixir
- `install.development.elixir.phoenix`: label: Phoenix
- `remove.tui`: label: TUI
- `remove.windows`: label: Windows
- `remove.ai.desktop.hermes`: label: Hermes Desktop
- `remove.browser.chromium`: label: Chromium
- `remove.browser.chrome`: label: Chrome
- `remove.browser.edge`: label: Edge
- `remove.browser.brave`: label: Brave
- `remove.browser.brave-origin`: label: Brave Origin
- `remove.browser.firefox`: label: Firefox
- `remove.browser.zen`: label: Zen
- `remove.browser.ladybird`: label: Ladybird
- `remove.service.1password`: label: 1Password
- `remove.service.dropbox`: label: Dropbox
- `remove.service.tailscale`: label: Tailscale
- `remove.service.microsoft`: label: Microsoft
- `remove.ai.desktop.amp`: label: Amp Desktop
- `remove.ai.desktop.antigravity`: label: Antigravity Desktop
- `remove.ai.desktop.chatgpt`: label: ChatGPT Desktop
- `remove.ai.desktop.claude`: label: Claude Desktop
- `remove.dictation.hex`: label: Hex
- `remove.dictation.superwhisper`: label: Superwhisper
- `remove.dictation.voxtype`: label: Voxtype
- `remove.ai.desktop.grok-bot`: label: Grok Bot
- `remove.ai.desktop.lm-studio`: label: LM Studio
- `remove.ai.cli.ollama`: label: Ollama
- `remove.cli.basecamp`: label: Basecamp
- `remove.cli.cloudflare`: label: Cloudflare
- `remove.cli.github`: label: GitHub
- `remove.cli.hey`: label: HEY
- `remove.cli.hunk`: label: Hunk
- `remove.ai.cli.claude`: label: Claude Code
- `remove.ai.cli.codex`: label: Codex
- `remove.ai.cli.opencode`: label: OpenCode
- `remove.ai.cli.amp`: label: Amp
- `remove.ai.cli.antigravity`: label: Antigravity
- `remove.ai.cli.copilot`: label: GitHub Copilot
- `remove.ai.cli.crush`: label: Crush
- `remove.ai.cli.cursor`: label: Cursor CLI
- `remove.ai.cli.deepseek`: label: DeepSeek Harness
- `remove.ai.cli.devin`: label: Devin
- `remove.ai.cli.freebuff`: label: Freebuff
- `remove.ai.cli.grok`: label: Grok Build
- `remove.ai.cli.kilo`: label: Kilo
- `remove.ai.cli.kimi`: label: Kimi Code
- `remove.ai.cli.minimax`: label: MiniMax Code
- `remove.ai.cli.muse`: label: Muse Code
- `remove.ai.cli.oh-my-pi`: label: Oh My Pi
- `remove.ai.cli.ori`: label: Ori
- `remove.ai.cli.qwen`: label: Qwen Code
- `remove.ai.desktop.openclaw`: label: OpenClaw
- `remove.ai.desktop.opencode`: label: OpenCode Desktop
- `remove.ai.desktop.perplexity`: label: Perplexity
- `remove.ai.desktop.t3-code`: label: T3 Code
- `remove.gaming.steam`: label: Steam
- `remove.gaming.epic`: label: Epic Games
- `remove.gaming.retroarch`: label: RetroArch
- `remove.gaming.minecraft`: label: Minecraft
- `remove.gaming.geforce-now`: label: NVIDIA GeForce NOW
- `remove.gaming.xbox-cloud`: label: Xbox Cloud Gaming
- `remove.gaming.moonlight`: label: Moonlight
- `remove.gaming.battlenet`: label: Battle.net
- `remove.gaming.lutris`: label: Lutris
- `remove.gaming.heroic`: label: Heroic Launcher
- `remove.development.rails`: label: Ruby on Rails
- `remove.development.go`: label: Go
- `remove.development.python`: label: Python
- `remove.development.zig`: label: Zig
- `remove.development.rust`: label: Rust
- `remove.development.java`: label: Java
- `remove.development.dotnet`: label: .NET
- `remove.development.ocaml`: label: OCaml
- `remove.development.clojure`: label: Clojure
- `remove.development.scala`: label: Scala
- `remove.development.javascript.node`: label: Node.js
- `remove.development.javascript.bun`: label: Bun
- `remove.development.javascript.deno`: label: Deno
- `remove.development.php.php`: label: PHP
- `remove.development.php.laravel`: label: Laravel
- `remove.development.php.symfony`: label: Symfony
- `remove.development.elixir.elixir`: label: Elixir
- `remove.development.elixir.phoenix`: label: Phoenix
- `update.omarchy`: label: Omarchy
- `update.channel.rc`: label: RC
- `update.channel.edge`: label: Edge
- `update.channel.dev`: label: Dev
- `update.process.hyprsunset`: label: Hyprsunset
- `update.config.hyprland`: label: Hyprland
- `update.config.hyprsunset`: label: Hyprsunset
- `update.config.tmux`: label: Tmux
- `update.hardware.audio`: label: Audio
- `update.hardware.wifi`: label: Wi-Fi
- `update.hardware.bluetooth`: label: Bluetooth

</details>

## Shell (`shell.json`) — 558 keys

674 strings translated, 41 intentionally left in
English (brand names and technical tokens).

<details>
<summary>Translated strings</summary>

| Key | English | Esperanto |
| --- | --- | --- |
| `agents.addKinds` | Subscription, per use, or local | Abono, laŭ uzo, aŭ loka |
| `agents.addTitle` | Add an agent | Aldoni agenton |
| `agents.blockNetworkModel` | USE A NETWORK MODEL | UZI RETAN MODELON |
| `agents.blockOwnModel` | USE A LOCAL MODEL | UZI LOKAN MODELON |
| `agents.noFittingLocalModel` | No local text model fits this machine. Run omarchy models list for details. | Neniu loka teksta modelo taŭgas por ĉi tiu maŝino. Rulu omarchy models list por detaloj. |
| `agents.blockProviders` | USE PAY AS YOU GO | UZI LAŬ UZO |
| `agents.blockSubscriptions` | USE A SUBSCRIPTION | UZI ABONON |
| `agents.firstBecomesDefault` | The first one is your default | La unua fariĝas via defaŭlto |
| `agents.app` | App | Aplikaĵo |
| `agents.backToLimits` | Back to the limits | Reen al limojn |
| `agents.balance` | Balance | Saldo |
| `agents.balanceUnavailable` | Balance unavailable | Saldo neatingebla |
| `agents.busiestDay` | Busiest day: %1 | Plej okupata tago: %1 |
| `agents.checkingCode` | Checking the code… | Kontrolado de la kodo… |
| `agents.checkingKey` | Checking the key… | Kontrolante la ŝlosilon… |
| `agents.enterApiKey` | Paste your API key | Algluu vian API-ŝlosilon |
| `agents.confirmCode` | Confirm this code in your browser | Konfirmu ĉi tiun kodon en via retumilo |
| `agents.durationDaysHours` | %1d %2h | %1t %2h |
| `agents.durationNow` | now | nun |
| `agents.freeResets` | one: %1 free reset / other: %1 free resets | one: %1 senpaga restarigo / other: %1 senpagaj restarigoj |
| `agents.freeResetsExpires` | one: %1 free reset · next expires in %2 / other: %1 free resets · next expires in %2 | one: %1 senpaga restarigo · la sekva eksvalidiĝas post %2 / other: %1 senpagaj restarigoj · la sekva eksvalidiĝas post %2 |
| `agents.game` | Game | Ludo |
| `agents.helpFireworksSignIn` | Set %1, run %2, or sign in to Fireworks in pi or opencode. | Agordu %1, rulu %2, aŭ(signi en Fireworks per pi aŭ opencode. |
| `agents.helpNotInPath` | %1 not found in PATH | %1 ne trovita en PATH |
| `agents.helpRunToAuthenticate` | Run %1 to authenticate. | Rulu %1 por aŭtentigi. |
| `agents.helpRunToRestoreUsage` | Run %1 to restore authoritative usage. | Rulu %1 por restarigi la aŭtoritativan uzon. |
| `agents.helpScanFailed` | %1 usage scan failed | %1 uzskanado malsukcesis |
| `agents.helpSignInExpired` | %1's saved sign-in expired. Start %1 to refresh it. | Konservita enloko de %1 eksvalidiĝis. Startu %1 por aktualigi ĝin. |
| `agents.helpStartOrRunToSignIn` | Start %1, or run %2, to sign in. | Startu %1, aŭ rulu %2, por enlokiĝi. |
| `agents.helpStartToSeeLimits` | Start %1 to see its limits; signing in again is not needed. | Startu %1 por vidi ĝiajn limojn; re-enlokiĝo ne necesas. |
| `agents.lastUpdatedAgo` | Last updated %1 ago | Laste aktualigita antaŭ %1 |
| `agents.lastUpdatedJustNow` | Last updated less than a minute ago | Laste aktualigita antaŭ malpli ol minuto |
| `agents.lastUpdatedUnknown` | Last updated time unavailable | Tempo de lasta aktualigo neatingebla |
| `agents.limitsPaused` | Limits paused | Limoj paŭzitaj |
| `agents.makeSomethingCool` | MAKE SOMETHING COOL | FARU ION BONEGAN |
| `agents.merged` | one: Merged from %1 device / other: Merged from %1 devices | one: Kombinitaj el %1 aparato / other: Kombinitaj el %1 aparatoj |
| `agents.modelMonthly` | %1 Monthly | %1 monata |
| `agents.modelSession` | %1 Session | %1 seanca |
| `agents.modelWeekly` | %1 Weekly | %1 semajna |
| `agents.mostlyModel` | Mostly %1 | Plejparte %1 |
| `agents.nameAccount` | Name this account. It signs in through a private window, so your browser's current account isn't picked up. | Nomu ĉi tiun konton. Ĝi enlokiĝas tra privata fenestro, do la aktuala konto de via retumilo ne estas uzata. |
| `agents.outOfCredits` | Out of credits | Kreditoj elĉerpitaj |
| `agents.pasteCode` | If the page shows a code instead of finishing, paste it here. | Se la paĝo montras kodon anstataŭ fini, glu ĝin ĉi tie. |
| `agents.pasteCodeLink` | Page showing a code instead? | Ĉu la paĝo montras kodon anstataŭe? |
| `agents.placeholderApiKey` | API key | API-ŝlosilo |
| `agents.placeholderCode` | Code | Kodo |
| `agents.placeholderWork` | Work | Laboro |
| `agents.plugin` | Plugin | Kromprogramo |
| `agents.promptsToday` | one: %1 prompt today / other: %1 prompts today | one: %1 prompto hodiaŭ / other: %1 promptoj hodiaŭ |
| `agents.providerLimitsUnavailable` | %1 limits unavailable | Limoj de %1 neatingeblaj |
| `agents.providerUnavailable` | %1 unavailable | %1 neatingebla |
| `agents.reopenSignIn` | Open the sign-in page again | Remalfermi la enlokigan paĝon |
| `agents.scopedMonthly` | %1: %2% of its monthly allowance | %1: %2% de sia monata kvoto |
| `agents.scopedOther` | %1: %2% of its %3 allowance | %1: %2% de sia %3 kvoto |
| `agents.scopedSession` | %1: %2% of its session allowance | %1: %2% de sia seanca kvoto |
| `agents.scopedWeekly` | %1: %2% of its weekly allowance | %1: %2% de sia semajna kvoto |
| `agents.sessionsToday` | one: %1 session today / other: %1 sessions today | one: %1 seanco hodiaŭ / other: %1 seancoj hodiaŭ |
| `agents.signInAgainAccount` | Sign in to this account again | Reenlokiĝi en ĉi tiun konton |
| `agents.signInAgainProvider` | Sign in to %1 again | Reenlokiĝi en %1 |
| `agents.signInExpired` | Sign-in expired | Enloko eksvalidiĝis |
| `agents.signInRequired` | Sign-in required | Enloko necesas |
| `agents.signInUnfinished` | The sign-in didn't finish. | La enloko ne finis. |
| `agents.downloadingMeter` | Downloading | Elŝutante |
| `agents.verifyingMeter` | Verifying | Kontrolante |
| `agents.installingMeter` | Installing | Instalante |
| `agents.loginBrowser` | Log in through your browser | Ensalutu per via retumilo |
| `agents.editInstructions` | Edit AGENTS.md, the instructions every agent follows | Redakti AGENTS.md, la instrukciojn sekvatajn de ĉiu agento |
| `agents.forgetAccountConfirm` | Remove %1? | Ĉu forigi %1? |
| `agents.removeFailed` | Couldn't remove %1 | Ne eblis forigi %1 |
| `agents.removeDefaultLocalModelConfirm` | Delete %1 from this machine? It stops, its download is deleted, + can set it up again, and the agent at the top becomes the default. | Ĉu forigi %1 el ĉi tiu maŝino? Ĝi haltas, ĝia elŝuto foriĝas, + povas agordi ĝin denove, kaj la supra agento fariĝas defaŭlta. |
| `agents.removeLocalModelConfirm` | Delete %1 from this machine? It stops, its download is deleted, and + can set it up again. | Ĉu forigi %1 el ĉi tiu maŝino? Ĝi haltas, ĝia elŝuto foriĝas, kaj + povas agordi ĝin denove. |
| `agents.memoryShort` | Needs %1 GB memory (only %2 GB free) | Bezonas %1 GB da memoro (nur %2 GB libera) |
| `agents.unlink` | Unlink | Malligi |
| `agents.unlinkModelConfirm` | Unlink %1? | Ĉu malligi %1? |
| `agents.hideProviderConfirm` | Hide %1 from the panel? Credentials and sign-in will be kept. | Ĉu kaŝi %1 el la panelo? Ensalutaj datumoj kaj seanco estos konservitaj. |
| `agents.isDefault` | Your default agent | Via defaŭlta agento |
| `agents.launchHarness` | Start %1 | Lanĉi %1 |
| `agents.more` | More | Pli |
| `agents.moreInOpenCode` | Another provider in OpenCode… | Alia provizanto en OpenCode… |
| `agents.openDesktopApp` | Open %1 | Malfermi %1 |
| `agents.makeSomethingWith` | Make something with %1 | Kreu ion per %1 |
| `agents.makeWith` | Make a new %1 with %2 | Krei novan %1 per %2 |
| `agents.makeDefault` | Make %1 your default agent | Fari %1 via defaŭlta agento |
| `agents.spendDayTokens` | one: %1: %2 for %3 token / other: %1: %2 for %3 tokens | one: %1: %2 por %3 ĵetono / other: %1: %2 por %3 ĵetonoj |
| `agents.spendLast30Days` | Last 30 days | Lastaj 30 tagoj |
| `agents.spendOfCap` | %1 of %2 | %1 el %2 |
| `agents.spendThisMonth` | This month | Ĉi-monate |
| `agents.startOnNew` | Start your default agent on a new %1 | Startu vian defaŭltan agenton en nova %1 |
| `agents.settingUp` | Setting up | Agordante |
| `agents.signingInAgain` | Signing in again | Reensalutante |
| `agents.starting` | Starting… | Startado… |
| `agents.letsMakeSomethingCool` | Let's make something cool | Ni kreu ion bonegan |
| `agents.syncMkdirFailed` | Usage sync mkdir failed | Kreado de dosierujo por uzsinkronizo malsukcesis |
| `agents.syncScanFailed` | Usage sync scan failed | Skanado por uzsinkronizo malsukcesis |
| `agents.theme` | Theme | Etoso |
| `agents.tierPrepaid` | Prepaid | Prepagita |
| `agents.setUpTitle` | Set up your agent | Agordu vian agenton |
| `agents.title` | Agents | Agentoj |
| `agents.tokensThisWeek` | one: %1 token this week / other: %1 tokens this week | one: %1 tokeno ĉi-semajne / other: %1 tokenoj ĉi-semajne |
| `agents.tokensToday` | one: %1 token today / other: %1 tokens today | one: %1 tokeno hodiaŭ / other: %1 tokenoj hodiaŭ |
| `agents.unknownModel` | Unknown | Nesciata |
| `agents.waitingForAuth` | Waiting for auth | Atendo de aŭtentigo |
| `agents.windowLimit` | Limit | Limo |
| `agents.windowMonthly` | Monthly | Monata |
| `agents.windowSession` | Session | Seanca |
| `agents.windowSpendLimit` | Spend limit | Eluzlima |
| `agents.windowUsed` | %1: %2% used | %1: %2% uzita |
| `agents.windowUsedResets` | %1: %2% used · resets in %3 | %1: %2% uzita · restarigas post %3 |
| `agents.windowWeekly` | Weekly | Semajna |
| `fingerprint.allEnrolled` | All ten fingers are registered | Ĉiuj dek fingroj estas registritaj |
| `fingerprint.authorize` | Set up fingerprint authentication | Agordi fingrospuran aŭtentigon |
| `fingerprint.done` | Fingerprint registered | Fingrospuro registrita |
| `fingerprint.failDenied` | Authorization was refused | Rajtigo estis rifuzita |
| `fingerprint.failDisconnected` | The reader was disconnected | La legilo estis malkonektita |
| `fingerprint.failDuplicate` | That finger is already registered | Tiu fingro jam estas registrita |
| `fingerprint.failEnroll` | The scan stopped before it finished | La skanado haltis antaŭ finiĝo |
| `fingerprint.failFull` | The reader has no room for another fingerprint | La legilo ne havas spacon por alia fingrospuro |
| `fingerprint.failNoMatch` | The new fingerprint didn't verify, so nothing else was changed | La nova fingrospuro ne konfirmiĝis, do nenio alia ŝanĝiĝis |
| `fingerprint.failNoReader` | No fingerprint reader found | Neniu fingrospura legilo trovita |
| `fingerprint.failStopped` | Fingerprint setup stopped unexpectedly | Agordo de fingrospuro neatendite haltis |
| `fingerprint.preparing` | Getting the reader ready | Preparante la legilon |
| `fingerprint.retryAgain` | That one didn't read, try again | Tio ne legiĝis, reprovu |
| `fingerprint.retryCenter` | Not centered: use the middle of the sensor | Ne centrita: uzu la mezon de la sensilo |
| `fingerprint.retryFast` | Too fast, try again | Tro rapide, reprovu |
| `fingerprint.retryLift` | Lift your finger off the sensor, then try again | Levu vian fingron de la sensilo, poste reprovu |
| `fingerprint.retryNoMatch` | No match, try again | Neniu kongruo, reprovu |
| `fingerprint.retryShort` | Too short, try again | Tro mallonge, reprovu |
| `fingerprint.secure` | Securing your system | Sekurigante vian sistemon |
| `fingerprint.swipe` | Swipe across the sensor | Glitu trans la sensilon |
| `fingerprint.swipeAgain` | Swipe again | Glitu denove |
| `fingerprint.touch` | Touch the sensor | Tuŝu la sensilon |
| `fingerprint.touchAgain` | Lift and touch again | Levu kaj tuŝu denove |
| `fingerprint.verifySwipe` | Swipe once more to verify | Glitu ankoraŭ unufoje por kontroli |
| `fingerprint.verifyTouch` | Touch once more to verify | Tuŝu ankoraŭ unufoje por kontroli |
| `localModels.contextFact` | %1K context | %1K kunteksto |
| `localModels.installingMeter` | Installing | Instalante |
| `localModels.linkOffer` | %1 is cabled to this Spark | %1 estas kabligita al ĉi tiu Spark |
| `localModels.linkOfferUnnamed` | Another DGX Spark is cabled to this one | Alia DGX Spark estas kabligita al ĉi tiu |
| `localModels.linkSetUp` | Set both up to run models across them | Agordu ambaŭ por ruli modelojn trans ili |
| `localModels.loadingMeter` | Loading | Ŝargante |
| `localModels.memoryFact` | %1 GiB memory | %1 GiB memoro |
| `localModels.networkPairFailed` | Couldn't pair with %1 | Ne eblis parigi kun %1 |
| `localModels.networkPairing` | Pairing with %1… | Parigante kun %1… |
| `localModels.networkShare` | Share on your tailnet | Kunhavigi en via tailnet |
| `localModels.networkSharedUsers` | one: Shared with %1 user · stop sharing / other: Shared with %1 users · stop sharing | one: Kunhavigita kun %1 uzanto · ĉesi kunhavigi / other: Kunhavigita kun %1 uzantoj · ĉesi kunhavigi |
| `localModels.networkStopSharing` | Shared on your tailnet · stop sharing | Kunhavigita en via tailnet · ĉesi kunhavigi |
| `localModels.notEnoughMemory` | Not enough memory | Ne sufiĉa memoro |
| `localModels.recommended` | Recommended | Rekomendita |
| `localModels.removingMeter` | Removing | Forigante |
| `localModels.setupFailed` | Setup failed | Agordo malsukcesis |
| `localModels.showLogsTip` | Open this model's logs in a terminal | Malfermi protokolojn de ĉi tiu modelo en terminalo |
| `localModels.start` | Start | Lanĉi |
| `localModels.stop` | Stop | Haltigi |
| `localModels.stoppingMeter` | Stopping | Haltigante |
| `localModels.update` | Update available · restarts the model | Ĝisdatigo disponebla · rekomencas la modelon |
| `localModels.updateDownloadGb` | Update available · %1 GB to download · restarts the model | Ĝisdatigo disponebla · %1 GB elŝutenda · rekomencas la modelon |
| `localModels.updateDownloadMb` | Update available · %1 MB to download · restarts the model | Ĝisdatigo disponebla · %1 MB elŝutenda · rekomencas la modelon |
| `localModels.updating` | Updating | Ĝisdatigante |
| `appLibrary.launching` | Launching %1… | Lanĉado de %1… |
| `appLibrary.launchingApp` | Launching application… | Lanĉado de aplikaĵo… |
| `audio.input` | INPUT | ENIGO |
| `audio.level.concertHall` | Concert hall | Konzertsalo |
| `audio.level.crankedUp` | Cranked up | Ĝis la maksimumo |
| `audio.level.easyListening` | Easy listening | Facila aŭskultado |
| `audio.level.muted` | Muted | Silentigita |
| `audio.level.partyMode` | Party mode | Fest modo |
| `audio.level.silenced` | Silenced | Silentigita |
| `audio.level.steadyGroove` | Steady groove | Konstanca ritmo |
| `audio.mute` | Mute | Silentigi |
| `audio.output` | OUTPUT | ELIGO |
| `audio.sources` | SOURCES | FONTOJ |
| `audio.stream` | Stream | Fluo |
| `audio.unknownDevice` | Unknown | Nesciata |
| `audio.unmute` | Unmute | Malsilentigi |
| `bar.allowIdleLock` | Allow Idle Lock & Screensaver | Permesi ŝlosadon kaj ekranŝildilon dum nezaktivado |
| `bar.allowNotifications` | Allow Notifications | Permesi sciigojn |
| `bar.dayLight` | Day Light | Taga lumo |
| `bar.disablePasswordlessLogin` | Disable Passwordless Login | Malŝalti senpasvortan ensaluton |
| `bar.disablePasswordlessSudo` | Disable Passwordless Sudo | Malŝalti sudo sen pasvorto |
| `bar.microphoneInUse` | Microphone in use | Mikrofono en uzo |
| `bar.microphoneLive` | Microphone live | Mikrofono aktiva |
| `bar.microphoneMuted` | Microphone muted | Mikrofono silentigita |
| `bar.nightLight` | Night Light | Nokta lumo |
| `bar.passwordlessSudoDisableFailed` | Could not disable passwordless sudo | Ne eblis malŝalti sudo sen pasvorto |
| `bar.passwordlessSudoDisableFailedBody` | Check the sudo configuration and try again. | Kontrolu la agordon de sudo kaj reprovu. |
| `bar.pendingUpdates` | Pending Omarchy Updates | Atendantaj ĝisdatigoj de Omarchy |
| `bar.remoteSession` | Remote session | Malproksima seanco |
| `bar.remoteSessionFrom` | Remote session from %1 | Malproksima seanco el %1 |
| `bar.screenRecording` | Screen Recording | Ecranregistrado |
| `bar.silenceNotifications` | Silence Notifications | Silentigi sciigojn |
| `bar.stayAwake` | Stay Awake | Resti veka |
| `bar.stopRecording` | Stop recording | Halti registradon |
| `bluetooth.available` | AVAILABLE | DISPONEBLA |
| `bluetooth.connect` | Connect | Konekti |
| `bluetooth.connected` | CONNECTED | KONEKTITA |
| `bluetooth.connectedStatus` | Connected | Konektita |
| `bluetooth.connecting` | Connecting… | Konektado… |
| `bluetooth.device` | Device | Aparato |
| `bluetooth.disconnect` | Disconnect | Malkonekti |
| `bluetooth.disconnecting` | Disconnecting… | Malkonektado… |
| `bluetooth.forget` | Forget | Forgesi |
| `bluetooth.forgetting` | Forgetting… | Forgesado… |
| `bluetooth.noAdapter` | No adapter | Neniu adaptilo |
| `bluetooth.noBluetoothAdapter` | No Bluetooth adapter | Neniu Bluetooth-adaptilo |
| `bluetooth.pair` | Pair | Parigi |
| `bluetooth.paired` | PAIRED | PARIGITA |
| `bluetooth.phrase1` | Untangling wires | Malnodoŝi kablojn |
| `bluetooth.phrase2` | Streaming vikings | Transmeti vikingojn |
| `bluetooth.phrase3` | Pairing mysteries | Mistikoj de parigado |
| `bluetooth.phrase4` | Herding headsets | Gvati kaskaŭojn |
| `bluetooth.phrase5` | Taming radios | Krotoligi radion |
| `bluetooth.phrase6` | Summoning speakers | Voki laŭtparolilojn |
| `bluetooth.phrase7` | Wrangling codecs | Kapti kodekojn |
| `bluetooth.phrase8` | Polishing packets | Poluri paketojn |
| `bluetooth.scanning` | Scanning for devices… | Skanado por aparatoj… |
| `bluetooth.turnOff` | Turn Bluetooth off | Malŝalti Bluetooth |
| `bluetooth.turnOn` | Turn Bluetooth on | Ŝalti Bluetooth |
| `bluetooth.turnOnToScan` | Turn Bluetooth on to scan | Ŝalti Bluetooth por skani |
| `bluetooth.turnedOff` | Turned Off | Malŝaltita |
| `clipboard.clearHistory` | Clear clipboard history | Malplenigi tondejan historion |
| `clipboard.deleteHistory` | Delete entire clipboard history? | Ĉu forigi la tutan historian de la tonubo? |
| `clipboard.empty` | Clipboard is empty | La tonubo estas malplena |
| `clipboard.files` | one: %1 file / other: %1 files | one: %1 dosiero / other: %1 dosieroj |
| `clipboard.image` | Image | Bildo |
| `clipboard.imageFrom` | Image from %1 | Bildo el %1 |
| `clipboard.screenshotFrom` | Screenshot from %1 | Ekrankopio el %1 |
| `clipboard.search` | Search clipboard… | Serĉi en tonubon… |
| `clipboard.send` | Send | Sendi |
| `clock.backToToday` | Back to today | Reen al hodiaŭ |
| `clock.born` | BORN | NASKITA |
| `clock.life` | LIFE | VIVO |
| `clock.liveTo` | LIVE TO | VIVA ĜIS |
| `clock.nextMonth` | Next month | Sekva monato |
| `clock.previousMonth` | Previous month | Antaŭa monato |
| `clock.startWeeksOn` | Start weeks on %1 | Semojn komenci ĉe %1 |
| `clock.toggleFormat` | Right-click to toggle format | Klaku dekstre por ŝalti formaton |
| `clock.year` | year | jaro |
| `common.apply` | Apply | Apliki |
| `common.back` | Back | Reen |
| `common.cancel` | Cancel | Nuligi |
| `common.confirm` | Confirm | Konfirmi |
| `common.copy` | Copy | Kopii |
| `common.delete` | Delete | Forigi |
| `common.loading` | Loading… | Ŝargado… |
| `common.noMatches` | No matches | Neniu kongruo |
| `common.noMatchesFor` | No matches for “%1” | Neniu kongruo por “%1” |
| `common.noOptions` | No options | Neniu elekteblo |
| `common.noneSelected` | None selected | Nenio elektita |
| `common.open` | Open | Malfermi |
| `common.search` | Search... | Serĉi... |
| `common.uninstall` | Uninstall | Malinstali |
| `common.uninstallConfirm` | Do you want to uninstall %1? | Ĉu vi volas malinstali %1? |
| `diskSpeedtest.failed` | Disk speed test failed | Diskrapideca testo malsukcesis |
| `diskSpeedtest.read` | READ | LEGI |
| `diskSpeedtest.write` | WRITE | SKRIBI |
| `dock.keepInDock` | Keep in Dock | Teni en la doko |
| `dock.layout` | Layout | Aranĝo |
| `dock.layoutFloating` | Floating | Ŝveba |
| `dock.layoutScrolling` | Scrolling | Ruliĝa |
| `dock.layoutTiling` | Tiling | Kahela |
| `dock.newWindow` | New Window | Nova fenestro |
| `dock.noAppsMatch` | No apps match “%1” | Neniu aplikaĵo kongruas kun “%1” |
| `dock.open` | Open | Malfermi |
| `dock.position` | Position | Pozicio |
| `dock.positionBottom` | Bottom | Suba |
| `dock.positionLeft` | Left | Maldekstra |
| `dock.positionRight` | Right | Dekstra |
| `dock.positionTop` | Top | Supra |
| `dock.quit` | Quit | Ĉesi |
| `dock.removeFromDock` | Remove from Dock | Forigi el la doko |
| `dock.searchApps` | Search apps… | Serĉi aplikaĵojn… |
| `dock.uninstall` | Uninstall | Malinstali |
| `dock.visibility` | Visibility | Videbleco |
| `dock.visibilityAlways` | Always on | Ĉiam videbla |
| `dock.visibilityFirstApp` | First app hides | Unua aplikaĵo kaŝas |
| `dock.visibilityHidden` | Always hidden | Ĉiam kaŝita |
| `dropbox.commandFailed` | Dropbox command failed | Komando de Dropbox malsukcesis |
| `dropbox.daysAgo` | %1d ago | antaŭ %1t |
| `dropbox.hoursAgo` | %1h ago | antaŭ %1h |
| `dropbox.installHelp` | Install Dropbox from the service menu | Instali Dropbox el la serv-menuo |
| `dropbox.justNow` | Just now | Nun |
| `dropbox.login` | Login to Dropbox | Enlokiĝi en Dropbox |
| `dropbox.loginFailed` | Dropbox login failed | Enloko en Dropbox malsukcesis |
| `dropbox.loginHelp` | Start the authentication flow | Komenci la aŭtentigan fluon |
| `dropbox.minutesAgo` | %1m ago | antaŭ %1m |
| `dropbox.monthsAgo` | %1mo ago | antaŭ %1mo |
| `dropbox.noFiles` | No synced files found. | Neniu sinkronigita dosiero trovita. |
| `dropbox.notInstalled` | Dropbox CLI is not installed | La CLI de Dropbox ne estas instalita |
| `dropbox.openedLogin` | Opened Dropbox login | Malfermita enloko en Dropbox |
| `dropbox.pauseSyncing` | Pause syncing | Paŭzi sinkronigon |
| `dropbox.phrase1` | Filing files | Arkivi dosierojn |
| `dropbox.phrase10` | Cataloging chaos | Katalogi kaosojn |
| `dropbox.phrase2` | Distributing data | Distribui datumojn |
| `dropbox.phrase3` | Shuffling folders | Miksi dosierujojn |
| `dropbox.phrase4` | Boxing bytes | Enpakigi bajtojn |
| `dropbox.phrase5` | Sorting stuff | Ordigi aferojn |
| `dropbox.phrase6` | Syncing secrets | Sinkronigi sekretojn |
| `dropbox.phrase7` | Packing packets | Paki paketojn |
| `dropbox.phrase8` | Moving memories | Movi memorojn |
| `dropbox.phrase9` | Wrangling revisions | Kapti reviziojn |
| `dropbox.recentFiles` | RECENT FILES | RECENTAJ DOSIEROJ |
| `dropbox.resumeSyncing` | Resume syncing | Daŭrigi sinkronigon |
| `dropbox.startingLogin` | Starting Dropbox login… | Komenco de enloko en Dropbox… |
| `dropbox.statusParseFailed` | Failed to parse Dropbox status | Ne eblis analizi la staton de Dropbox |
| `dropbox.statusReadFailed` | Could not read Dropbox status | Ne eblis legi la staton de Dropbox |
| `dropbox.syncing` | Syncing… | Sinkronigante… |
| `dropbox.syncingFiles` | Syncing %1 files | Sinkronigante %1 dosierojn |
| `dropbox.syncingOne` | Syncing %1 file | Sinkronigante %1 dosieron |
| `dropbox.downloadingFiles` | Downloading %1 files | Elŝutante %1 dosierojn |
| `dropbox.downloadingOne` | Downloading %1 file | Elŝutante %1 dosieron |
| `dropbox.uploadingFiles` | Uploading %1 files | Alŝutante %1 dosierojn |
| `dropbox.uploadingOne` | Uploading %1 file | Alŝutante %1 dosieron |
| `dropbox.etaSeconds` | %1 secs | %1 sek |
| `dropbox.etaSecondsOne` | %1 sec | %1 sek |
| `dropbox.etaMinutes` | %1 mins | %1 min |
| `dropbox.etaHours` | %1 hours | %1 horoj |
| `dropbox.etaHoursOne` | %1 hour | %1 horo |
| `dropbox.etaDays` | %1 days | %1 tagoj |
| `dropbox.etaDaysOne` | %1 day | %1 tago |
| `dropbox.stored` | Stored | Konservita |
| `dropbox.syncingPaused` | Syncing paused | Sinkronigo paŭzita |
| `dropbox.unknownTime` | Unknown time | Nesciata tempo |
| `dropbox.untitled` | Untitled | Sentitola |
| `dropbox.usedOfQuota` | %1 of %2 | %1 el %2 |
| `dropbox.yearsAgo` | %1y ago | antaŭ %1j |
| `elsewhen.addCity` | +  Add a city | +  Aldoni urbon |
| `elsewhen.badgeHome` | home | hejmo |
| `elsewhen.badgeTracked` | tracked | sekvatata |
| `elsewhen.clock` | Clock | Horloĝo |
| `elsewhen.daysAhead` | one: +%1 day / other: +%1 days | one: +%1 tago / other: +%1 tagoj |
| `elsewhen.daysBehind` | one: -%1 day / other: -%1 days | one: -%1 tago / other: -%1 tagoj |
| `elsewhen.daysShort` | %1d | %1t |
| `elsewhen.editPeople` | Who's here | Kiu ĉeestas |
| `elsewhen.here` | It's %1 here | Estas %1 ĉi tie |
| `elsewhen.hereIn` | It's %1 here in %2 | Estas %1 ĉi tie en %2 |
| `elsewhen.jumpToCity` | Jump to a city | Salti al urbon |
| `elsewhen.loadingCities` | Loading cities… | Ŝargado de urboj… |
| `elsewhen.loadingZones` | Loading zones… | Ŝargado de zonoj… |
| `elsewhen.peoplePlaceholder` | Names or @github handles, comma separated | Nomoj aŭ @github-aliasoj, komigaj |
| `elsewhen.remove` | Remove | Forigi |
| `elsewhen.searchCities` | Search cities… | Serĉi urbojn… |
| `elsewhen.searchingPlaces` | Searching places… | Serĉado de lokoj… |
| `elsewhen.sunriseAt` | Sunrise %1 | Sunlevigo %1 |
| `elsewhen.sunsetAt` | Sunset %1 | Sunsubiro %1 |
| `elsewhen.timezoneChanged` | Now in %1, and the clock is on %2 | Nun en %1, kaj la horloĝo estas je %2 |
| `elsewhen.timezoneFailed` | Couldn't move the clock to %1 | Ne eblis movi la horloĝon al %1 |
| `elsewhen.tomorrow` | Tomorrow | Morgaŭ |
| `elsewhen.whereAreYou` | Where are you? | Kie vi estas? |
| `elsewhen.world` | World | Mondo |
| `elsewhen.worldClock` | World clock | Mondaj horloĝo |
| `elsewhen.yesterday` | Yesterday | Hieraŭ |
| `emojis.noMatches` | No matches for “%1” | Neniu kongruo por “%1” |
| `emojis.search` | Search emojis… | Serĉi emoji… |
| `imagePicker.deleteTheme` | Do you want to delete %1? | Ĉu vi volas forigi %1? |
| `theme.noBackground` | No background was found for theme | Neniu fono trovita por etoso |
| `lock.authenticationFailed` | Authentication failed (%1) | Aŭtentigo malsukcesis (%1) |
| `lock.checking` | Checking… | Kontrolado… |
| `lock.enterPassword` | Enter Password | Enigu pasvorton |
| `lock.fingerprintUnavailable` | Fingerprint reader unavailable | Fingrospura legilo neatingebla |
| `media.mediaSource` | Media source | Media fonto |
| `media.next` | Next | Sekva |
| `media.nothingPlaying` | Nothing playing | Nenio ludas |
| `media.pause` | Pause | Paŭzi |
| `media.play` | Play | Ludi |
| `media.previous` | Previous | Antaŭa |
| `media.source` | Source | Fonto |
| `menu.inputPrompt` | Input | Enigo |
| `menu.nothingHere` | Nothing here yet | Ankoraŭ nenio ĉi tie |
| `menu.powerProfileBalanced` | balanced | balancita |
| `menu.powerProfilePerformance` | performance | rendimenta |
| `menu.powerProfilePowerSaver` | power-saver | ŝpara reĝimo |
| `menu.selectPrompt` | Select | Elektu |
| `menu.selectedCount` | one: %1 selected / other: %1 selected | one: %1 elektita / other: %1 elektitaj |
| `monitor.brightness` | BRIGHTNESS | HELECO |
| `monitor.builtInDisplay` | Built-in Display | Enkonstruita ekrano |
| `monitor.display` | Display | Ekrano |
| `monitor.extend` | Extend | Etendi |
| `monitor.layout` | LAYOUT | ARANĜO |
| `monitor.layoutHint` | ctrl+arrows or drag to arrange · r to rotate | ctrl+sagoj aŭ trenu por aranĝi · r por turni |
| `monitor.mirror` | Mirror | Speguli |
| `monitor.refreshRate` | REFRESH RATE | REFREŜIGFREKVENCO |
| `monitor.resolution` | RESOLUTION | DISTINGIVO |
| `monitor.rotateHint` | r or right-click to rotate | r aŭ dekstra klako por turni |
| `monitor.rotateNormal` | Normal | Normala |
| `monitor.scale` | SCALE | SKALO |
| `monitor.textSize` | TEXT SIZE | TEKSTA GRANDO |
| `mv7plus.compressorDesc` | Evens out the gap between quiet and loud speech | Egaligas la diferencon inter mallaŭta kaj laŭta parolo |
| `mv7plus.compressorHeavy` | Heavy | Forta |
| `mv7plus.compressorLabel` | Compressor | Kompresilo |
| `mv7plus.compressorLight` | Light | Malpeza |
| `mv7plus.compressorMedium` | Medium | Meza |
| `mv7plus.compressorOff` | Off | Malŝaltita |
| `mv7plus.denoiserDesc` | Suppresses steady background and room noise in real time | Subpremas konstantan fonan kaj ĉambran bruon en reala tempo |
| `mv7plus.denoiserLabel` | Denoiser | Bruforigilo |
| `mv7plus.errorPermission` | Cannot open MV7+ HID device. Check %1. | Ne eblas malfermi MV7+ HID-aparaton. Kontrolu %1. |
| `mv7plus.gainLabel` | Gain | Amplifo |
| `mv7plus.hpfDesc` | Cuts low-frequency rumble below the chosen frequency | Forigas malaltfrekvencan brueton sub la elektita frekvenco |
| `mv7plus.hpfLabel` | High-Pass Filter | Alttrapasa filtrilo |
| `mv7plus.hpfOff` | Off | Malŝaltita |
| `mv7plus.limiterDesc` | Prevents clipping on loud vocal peaks | Malhelpas tondadon ĉe laŭtaj voĉaj pintoj |
| `mv7plus.limiterLabel` | Limiter | Limigilo |
| `mv7plus.metaAuto` | Auto Level | Aŭtomata nivelo |
| `mv7plus.metaManual` | Manual · %1 dB | Permana · %1 dB |
| `mv7plus.metaMuted` | Muted | Silentigita |
| `mv7plus.modeAuto` | Auto Level | Aŭtomata nivelo |
| `mv7plus.modeManual` | Manual | Permana |
| `mv7plus.monitorMic` | Mic | Mikrofono |
| `mv7plus.monitorMicDesc` | How much of your own voice you hear in the headphones | Kiom de via propra voĉo vi aŭdas en la aŭdiloj |
| `mv7plus.monitorPlayback` | Playback | Reludigo |
| `mv7plus.monitorPlaybackDesc` | How much computer audio you hear in the headphones | Kiom de la komputila sono vi aŭdas en la aŭdiloj |
| `mv7plus.mute` | Mute microphone | Silentigi mikrofonon |
| `mv7plus.popperDesc` | Softens harsh P and B plosives digitally | Moligas krudajn P- kaj B-eksplodsonojn ciferece |
| `mv7plus.presetFactory` | Factory Defaults | Fabrikaj defaŭltoj |
| `mv7plus.presetFactoryDesc` | Auto Level, flat tone, and full monitor levels | Aŭtomata nivelo, plata tono kaj plenaj monitoraj niveloj |
| `mv7plus.presetNeutral` | Neutral (DSP Off) | Neŭtrala (DSP malŝaltita) |
| `mv7plus.presetNeutralDesc` | Manual level with every processor switched off | Permana nivelo kun ĉiu procesilo malŝaltita |
| `mv7plus.reverbHall` | Hall | Halo |
| `mv7plus.reverbIntensity` | Intensity | Intenseco |
| `mv7plus.reverbLabel` | Reverb | Resono |
| `mv7plus.reverbMonitor` | Direct Monitor | Rekta monitoro |
| `mv7plus.reverbMonitorDesc` | Hear the reverb in the microphone's headphone jack | Aŭdu la resonon en la aŭdila ingo de la mikrofono |
| `mv7plus.reverbOutputDesc` | Add room reverb to the microphone signal | Aldoni ĉambran resonon al la mikrofona signalo |
| `mv7plus.reverbPlate` | Plate | Plato |
| `mv7plus.reverbType` | Type | Tipo |
| `mv7plus.sectionDsp` | Voice Processing | Voĉa prilaborado |
| `mv7plus.sectionLevel` | Level | Nivelo |
| `mv7plus.sectionMonitor` | Monitor Mix | Monitora mikso |
| `mv7plus.sectionPresets` | Presets | Antaŭagordoj |
| `mv7plus.toneBright` | Bright +%1% | Hela +%1% |
| `mv7plus.toneDark` | Dark %1% | Malhela %1% |
| `mv7plus.toneLabel` | Tone | Tono |
| `mv7plus.toneNatural` | Natural | Natura |
| `mv7plus.tooltipMuted` | Shure MV7+ · Muted | Shure MV7+ · Silentigita |
| `mv7plus.unmute` | Unmute microphone | Malsilentigi mikrofonon |
| `multiSelect.exited` | Options command exited %1 | Komando de elekteblo eliris %1 |
| `multiSelect.invalidJson` | Options command emitted invalid JSON | Komando de elekteblo liveris nevalidan JSON |
| `multiSelect.selectedCount` | one: %1 selected / other: %1 selected | one: %1 elektita / other: %1 elektitaj |
| `multiSelect.timedOut` | Options command timed out | Komando de elekteblo eksvalidiĝis |
| `network.automatic` | AUTOMATIC | AUTOMATA |
| `network.bandAutoTooltip` | Let Wi-Fi pick the band | Lasu Wi-Fi elekti la bandon |
| `network.connect` | Connect | Konekti |
| `network.connected` | Connected | Konektita |
| `network.connecting` | Connecting… | Konektado… |
| `network.connectionFailed` | Connection failed | Konekto malsukcesis |
| `network.copyGateway` | Copy gateway | Kopii enirejon |
| `network.copyIp` | Copy IP | Kopii IP |
| `network.copyToClipboard` | Copy to clipboard | Kopii al tonubo |
| `network.disconnected` | Disconnected | Malkonektita |
| `network.disconnecting` | Disconnecting… | Malkonektado… |
| `network.dnsCustom` | Custom | Propra |
| `network.dnsFromDhcp` | Use DNS from DHCP | Uzi DNS de DHCP |
| `network.dnsProvider` | DNS PROVIDER | DNS-PROVIDERO |
| `network.downloaded` | Downloaded | Elŝutita |
| `network.failed` | Failed | Malsukcesis |
| `network.failedToConnect` | Failed to connect | Ne eblis konekti |
| `network.forgetNetwork` | Forget network | Forgesi reton |
| `network.forgetting` | Forgetting… | Forgesado… |
| `network.gateway` | Gateway | Enirejo |
| `network.hidden` | Hidden | Kaŝita |
| `network.hidePassword` | Hide password | Kaŝi pasvorton |
| `network.identity` | Identity (user@domain) | Identeco (uzanto@domeino) |
| `network.ipAddress` | IP Address | IP-adreso |
| `network.knownNetworks` | KNOWN NETWORKS | KONATAJ RETOJ |
| `network.limitedAccess` | Limited internet access | Limigita interreta aliro |
| `network.limitedAccessHeader` | LIMITED INTERNET ACCESS | LIMIGITA INTERRETA ALIRO |
| `network.networkLost` | Network lost | Reto perdita |
| `network.noConnection` | No connection | Neniu konekto |
| `network.notConnected` | NOT CONNECTED | NEKONEKTITA |
| `network.openCaptivePortal` | Sign into network | Enlokiĝi en la reto |
| `network.otherNetworks` | OTHER NETWORKS | ALIAJ RETOJ |
| `network.packetLoss` | Packet Loss | Paka perdo |
| `network.passphrase` | Passphrase | Pasfrazo |
| `network.passphraseRequired` | Passphrase required | Pasfrazo necesas |
| `network.phrase1` | Wiring bits | Konekti bitojn |
| `network.phrase2` | Handling packets | Trakti paketojn |
| `network.phrase3` | Sorting frames | Ordini kadrojn |
| `network.phrase4` | Hauling bytes | Transporti bajtojn |
| `network.phrase5` | Routing crumbs | Marĉi crumbojn |
| `network.phrase6` | Counting collisions | Kalkuli koliziojn |
| `network.phrase7` | Bending light | Fleksi lumon |
| `network.receiving` | Receiving | Ricevado |
| `network.runSpeedTest` | Run a speed test | Ruli rapidecan teston |
| `network.scanningWifi` | SCANNING WI-FI… | SKANADO DE WI-FI… |
| `network.sending` | Sending | Sendado |
| `network.setCustomDns` | Set custom DNS servers | Agordi proprajn DNS-servilojn |
| `network.setDnsTo` | Set DNS to %1 | Agordi DNS al %1 |
| `network.showPassword` | Show password | Montri pasvorton |
| `network.showQrCode` | Show QR code | Montri QR-kodon |
| `network.signInRequired` | Sign-in required | Enloko necesas |
| `network.signInToNetwork` | Sign in to this network | Enlokiĝi en ĉi tiun reton |
| `network.stayOnBand` | Stay on %1 | Resti sur %1 |
| `network.timedOutConnecting` | Timed out connecting | Konektado eksvalidiĝis |
| `network.timedOutDisconnecting` | Timed out disconnecting | Malkonektado eksvalidiĝis |
| `network.timedOutForgetting` | Timed out forgetting | Forgesado eksvalidiĝis |
| `network.timeout` | Timeout | Eksvalidiĝo |
| `network.turnWifiOff` | Turn Wi-Fi off | Malŝalti Wi-Fi |
| `network.turnWifiOn` | Turn Wi-Fi on | Ŝalti Wi-Fi |
| `network.uploaded` | Uploaded | Alŝutita |
| `network.wifiBand` | WI-FI BAND | WI-FI-BANDO |
| `network.wifiBandCurrent` | WI-FI BAND: %1 | WI-FI-BANDO: %1 |
| `network.wrongPassword` | Wrong password | Malĝusta pasvorto |
| `notifications.copyCode` | Copy code | Kopii kodon |
| `notifications.copyThisCode` | Copy %1 | Kopii %1 |
| `notifications.noneRecent` | No recent notifications | Neniu lasta sciigo |
| `notifications.redactedBody` | Code hidden | Kodo kaŝita |
| `notifications.redactedSummary` | Verification notification | Kontrola sciigo |
| `notifications.yesterday` | yesterday | hieraŭ |
| `polkit.authenticationNeeded` | Authentication is needed... | Aŭtentigo necesas... |
| `polkit.authorizeAgentCommand` | Authorize %1 to run command | Rajtigi %1 ruli komandon |
| `polkit.authorizeCommand` | Authorize running command | Rajtigi ruladon de komando |
| `polkit.authorizeFormatting` | Authorize formatting of %1 | Rajtigi formatadon de %1 |
| `polkit.checking` | Checking... | Kontrolado... |
| `polkit.enterPassword` | Enter password | Enigu pasvorton |
| `polkit.unlockDrive` | Unlock %1 | Malŝlosi %1 |
| `polkit.wrong` | Wrong | Malĝusta |
| `power.battery` | Battery | Baterio |
| `power.batteryHealth` | Battery health | Bateria sano |
| `power.batteryHistory` | BATTERY HISTORY | BATERIA HISTORIO |
| `power.batterySaver` | BATTERY SAVER | BATERIŜPARADO |
| `power.batteryState` | Battery state | Bateria stato |
| `power.batteryUsed` | Used (24h) | Uzita (24h) |
| `power.chargeLimit` | Charge limit | Ŝarga limo |
| `power.chargeLimitFailed` | Could not update charge limit | Ne eblis ĝisdatigi ŝarglimon |
| `power.chargeLimitTo` | Charge to only %1 | Ŝargi nur ĝis %1 |
| `power.charging` | Charging | Ŝargado |
| `power.chargingPhrase1` | Pumping power | Pumpi energion |
| `power.chargingPhrase2` | Injecting electrons | Injekti elektronojn |
| `power.chargingPhrase3` | Pouring juice | Verŝi sucon |
| `power.chargingPhrase4` | Amassing watts | Amasi vatojn |
| `power.chargingPhrase5` | Hoarding joules | Ŝrumi ĵulojn |
| `power.chargingPhrase6` | Sucking volts | Glutĉi voltojn |
| `power.chargingPhrase7` | Topping reserves | Topi rezervojn |
| `power.chargingPhrase8` | Soaking amps | Sorbi amperojn |
| `power.chargingPhrase9` | Inhaling kilowatts | Inhali kilovatojn |
| `power.deepSleep` | Deep sleep | Profunda dormo |
| `power.discharging` | Discharging | Malŝargado |
| `power.dischargingPhrase1` | Slurping power | Gladi energion |
| `power.dischargingPhrase2` | Spending joules | Elspezi ĵulojn |
| `power.dischargingPhrase3` | Draining watts | Malplenigi vatojn |
| `power.dischargingPhrase4` | Burning electrons | Bruli elektronojn |
| `power.dischargingPhrase5` | Sipping juice | Trinki sucon |
| `power.dischargingPhrase6` | Spending coulombs | Elspezi kulombojn |
| `power.dischargingPhrase7` | Bleeding amps | Gurgli amperojn |
| `power.dischargingPhrase8` | Guzzling volts | Trinki voltojn |
| `power.dischargingPhrase9` | Munching reserves | Mastumi rezervojn |
| `power.durationDays` | %1d | %1t |
| `power.durationDaysHours` | %1d %2h | %1t %2h |
| `power.fullyCharged` | Fully charged | Plene ŝargita |
| `power.holding` | Holding | Tenado |
| `power.holdingAt` | Holding at %1 | Tenante ĉe %1 |
| `power.onBattery` | On battery | Per baterio |
| `power.powerProfile` | POWER PROFILE | ENERGIREĜIMO |
| `power.profileBalanced` | Balanced | Balancita |
| `power.profilePerformance` | Performance | Rendimenta |
| `power.profilePowerSaver` | Power-saver | Ŝpara reĝimo |
| `power.screenOn` | Screen on (24h) | Ekrano ŝaltita (24h) |
| `power.shallowSleep` | Last sleep stayed shallow (S0ix %1) | Lasta dormo restis malprofunda (S0ix %1) |
| `power.standby` | Stand-by | Atendostato |
| `power.threshold` | Threshold | Sojlo |
| `power.timeLeft` | Time left | Restanta tempo |
| `power.timeToFull` | Time to full | Tempo ĝis plena |
| `power.topUpOnce` | Top up to 100% once | Plenŝargi ĝis 100% unufoje |
| `power.usageHourGained` | %1 – %2 gained %3 | %1 – %2 gajnis %3 |
| `power.usageHourUsed` | %1 – %2 used %3 | %1 – %2 uzis %3 |
| `recoverykey.copied` | Copied to clipboard | Kopiita al tondejo |
| `recoverykey.copyButton` | Copy to clipboard | Kopii al tondejo |
| `recoverykey.copyHint` | Keep it safe in your password manager | Konservu ĝin sekure en via pasvortadministrilo |
| `recoverykey.doneButton` | Done | Finita |
| `recoverykey.missing` | No recovery key is waiting to be saved | Neniu reakira ŝlosilo atendas konservadon |
| `recoverykey.subtitle` | Your disk encryption is locked to this computer | Via diskĉifrado estas ligita al ĉi tiu komputilo |
| `recoverykey.title` | DISK RECOVERY KEY | DISKA REAKIRA ŜLOSILO |
| `recoverykey.toastTitle` | Save your disk recovery key | Konservu vian diskan reakiran ŝlosilon |
| `reminders.invalidBody` | Enter the number of minutes | Enigu la nombron da minutoj |
| `reminders.invalidTitle` | Invalid reminder | Nevalida memorigo |
| `reminders.messagePrompt` | Reminder message... | Mesaĝo de memorigo... |
| `reminders.minutesPrompt` | Remind in minutes... | Memorigi post minutoj... |
| `speedtest.failed` | Speed test failed | Rapideca testo malsukcesis |
| `speedtest.measureAgain` | Measure again | Mesi denove |
| `speedtest.measureAgainVia` | Measure again via %1 | Mesi denove per %1 |
| `speedtest.runAgain` | Run Again | Ruli Denove |
| `tailscale.account` | Account | Konto |
| `tailscale.addAccount` | Add account | Aldoni konton |
| `tailscale.addAccountFailed` | Could not add Tailscale account | Ne eblis aldoni konton de Tailscale |
| `tailscale.addingAccount` | Adding Tailscale account… | Aldonante konton de Tailscale… |
| `tailscale.authorizationFailed` | Tailscale authorization failed | Rajtigo de Tailscale malsukcesis |
| `tailscale.authorizeDevice` | Authorize this device | Rajtigi ĉi tiun aparaton |
| `tailscale.authorizeHelp` | Allow this user to operate this Tailscale profile | Permesi al ĉi tiu uzanto uzi ĉi tiun Tailscale-profilon |
| `tailscale.authorizeOperator` | Authorize Tailscale operator | Rajtigi Tailscale-operatoron |
| `tailscale.authorizeToShowConnections` | Authorize Tailscale operator to show connections | Rajtigi Tailscale-operatoron por montri konektojn |
| `tailscale.authorizingOperator` | Authorizing Tailscale operator... | Rajtigo de Tailscale-operatoro... |
| `tailscale.chooseMullvadRegion` | Choose Mullvad region | Elektu regionon de Mullvad |
| `tailscale.commandFailed` | Tailscale command failed | Komando de Tailscale malsukcesis |
| `tailscale.connect` | Connect | Konekti |
| `tailscale.connections` | CONNECTIONS | KONEKTOJ |
| `tailscale.disconnect` | Disconnect | Malkonekti |
| `tailscale.disconnectedMeta` | Tailscale is disconnected | Tailscale estas malkonektita |
| `tailscale.exitNodeFailed` | Exit node selection failed | Elekto de elireja nodo malsukcesis |
| `tailscale.exitNodes` | EXIT NODES | ELIREJAJ NODOJ |
| `tailscale.listConnectionsFailed` | Could not list Tailscale connections | Ne eblis listigi Tailscale-konektojn |
| `tailscale.loadingMachines` | Loading machines… | Ŝargado de maŝinoj… |
| `tailscale.loginLinkUnavailable` | Tailscale login link not available yet | La Tailscale-enloka ligilo ankoraŭ ne disponeblas |
| `tailscale.machines` | MACHINES | MAŜINOJ |
| `tailscale.machinesCount` | MACHINES · %1 | MAŜINOJ · %1 |
| `tailscale.machinesFiltered` | MACHINES · %1 OF %2 | MAŜINOJ · %1 EL %2 |
| `tailscale.noMachines` | No machines found on this tailnet. | Neniu maŝino trovita en ĉi tiu retaro. |
| `tailscale.noMatchingMachines` | No machines match. | Neniu maŝino kongruas. |
| `tailscale.noRegions` | No Mullvad regions found. | Neniu regiono de Mullvad trovita. |
| `tailscale.notInstalled` | Tailscale CLI is not installed or not on PATH. | La CLI de Tailscale ne estas instalita aŭ ne estas en PATH. |
| `tailscale.operatorAuthorized` | Tailscale operator authorized | Tailscale-operatoro rajtigita |
| `tailscale.phrase1` | Encrypting connections | Ĉifri konektojn |
| `tailscale.phrase10` | Watching machines | Observi maŝinojn |
| `tailscale.phrase2` | Sending secrets | Sendi sekretojn |
| `tailscale.phrase3` | Guarding wires | Gvati kablojn |
| `tailscale.phrase4` | Braiding packets | Plekti paketojn |
| `tailscale.phrase5` | Polishing tunnels | Poluri tunelojn |
| `tailscale.phrase6` | Hiding routes | Kaŝi vojojn |
| `tailscale.phrase7` | Sealing ports | Fermi pordojn |
| `tailscale.phrase8` | Sorting tailnets | Ordini retarojn |
| `tailscale.phrase9` | Shuffling keys | Miksi ŝlosilojn |
| `tailscale.searchMachines` | Search machines  ( / ) | Serĉi maŝinojn  ( / ) |
| `tailscale.searchRegions` | Search regions | Serĉi regionojn |
| `tailscale.sendFiles` | Send files | Sendi dosierojn |
| `tailscale.startingLogin` | Starting Tailscale login… | Komenco de enloko en Tailscale… |
| `tailscale.statusParseFailed` | Failed to parse tailscale status | Ne eblis analizi la staton de tailscale |
| `tailscale.renameConnection` | Rename connection | Renomi konekton |
| `tailscale.renameFailed` | Could not rename Tailscale connection | Ne eblis renomi konekton de Tailscale |
| `tailscale.switchFailed` | Account switch failed | Ŝalto de konto malsukcesis |
| `tailscale.turnOff` | Turn Tailscale off | Malŝalti Tailscale |
| `tailscale.turnOn` | Turn Tailscale on | Ŝalti Tailscale |
| `tailscale.unknown` | Unknown | Nesciata |
| `tailscale.unknownAccount` | Unknown account | Nesciata konto |
| `tailscale.upFailed` | tailscale up failed | tailscale up malsukcesis |
| `tray.empty` | No tray items reporting. | Neniu langeto raportas. |
| `tray.help` | Pinned icons stay visible. Hidden icons never show. | Fiksitaj piktogramoj restas videblaj. Kaŝitaj piktogramoj neniam aperas. |
| `tray.hide` | Hide | Kaŝi |
| `tray.pin` | Pin | Fiksi |
| `tray.show` | Show | Montri |
| `tray.title` | Tray icons | Langetaj piktogramoj |
| `tray.unknown` | Unknown | Nesciata |
| `tray.unpin` | Unpin | Malfiksi |
| `weather.feels` | FEELS | SENTAS |
| `weather.fetching` | Fetching forecast… | Akirado de prognozo… |
| `weather.humid` | HUMID | HUMIDO |
| `weather.searchCity` | Search city | Serĉi urbon |
| `weather.useAutoLocation` | Use automatic location | Uzi aŭtomatan lokon |
| `weather.wind` | WIND | VENTO |
| `weather.status` | %1  ·  Temp %2  ·  Wind %3 | %1  ·  Temp %2  ·  Vento %3 |
| `weather.unavailable` | Weather unavailable | Vetero nedisponebla |
| `wifiqr.generateFailed` | Could not generate the Wi-Fi QR code | Ne eblis generi la Wi-Fi-QR-kodon |
| `wifiqr.generating` | Generating QR code… | Generado de QR-kodo… |
| `wifiqr.passwordFailed` | Could not read the Wi-Fi password | Ne eblis legi la pasvorton de Wi-Fi |
| `wifiqr.scanToJoin` | Scan to join this network | Skanu por aliĝi al ĉi tiu reto |
| `camera.brightness` | Brightness | Brileco |
| `camera.contrast` | Contrast | Kontrasto |
| `camera.gamma` | Gamma | Gamo |
| `camera.liveMeta` | Live tuning | Tujagordo |
| `camera.resetTooltip` | Restore default camera tuning | Restarigi defaŭltan kameraagordon |
| `camera.saturation` | Saturation | Satureco |
| `camera.tint` | Tint | Nuanco |
| `camera.title` | Camera | Kamerao |
| `camera.tooltipActive` | Camera active — click to tune image | Kamerao aktiva — alklaku por agordi bildon |
| `camera.warmth` | Warmth | Varmeco |
| `wifiqr.showPassword` | Show password | Montri pasvorton |
| `dock.background` | Background | Fono |
| `dock.backgroundAuto` | Auto | Aŭtomata |
| `dock.backgroundClear` | Clear | Travidebla |
| `dock.backgroundGlassy` | Glassy | Vitra |
| `voice.error` | Voice Error | Voĉa eraro |
| `voice.idle` | Idle | Senaktiva |
| `voice.listening` | Listening | Aŭskultante |
| `voice.speaking` | Speaking | Parolante |
| `voice.confirmDirectory` | In %1 | En %1 |
| `voice.tasks` | one: %1 task / other: %1 tasks | one: %1 tasko / other: %1 taskoj |
| `voice.thinking` | Thinking | Pensante |

</details>

<details>
<summary>Left in English (41, for reference)</summary>

- `agents.durationHoursMinutes`: %1h %2m
- `agents.durationMinutes`: %1m
- `agents.downloadRate`: %1 MB/s
- `agents.spendDay`: %1: %2
- `agents.spendEstimated`: ≈ %1
- `localModels.speedFact`: %1 tok/s
- `audio.level.murmur`: Murmur
- `audio.level.whisper`: Whisper
- `audio.title`: Audio
- `bluetooth.title`: Bluetooth
- `clock.dayMonthFormat`: MMMM d
- `clock.monthYear`: %1 %2
- `clock.weekShort`: W
- `dropbox.etaMinutesOne`: %1 min
- `dropbox.title`: Dropbox
- `elsewhen.dateFormat`: ddd MMM d
- `elsewhen.hoursShort`: %1h
- `elsewhen.minutesShort`: %1m
- `media.playPause`: Play/pause
- `monitor.rotate180`: 180°
- `monitor.rotate270`: 270°
- `monitor.rotate90`: 90°
- `mv7plus.gainValue`: %1 dB
- `mv7plus.heroTitle`: Shure MV7+
- `mv7plus.hpf150`: 150 Hz
- `mv7plus.hpf75`: 75 Hz
- `mv7plus.percentValue`: %1%
- `mv7plus.popperLabel`: Popper Stopper
- `mv7plus.reverbStudio`: Studio
- `mv7plus.tooltipLive`: Shure MV7+ · %1
- `network.bandAuto`: Auto
- `network.ethernet`: Ethernet
- `network.ping`: Ping
- `notifications.minutesAgo`: %1m
- `power.batterySize`: Battery size
- `power.durationHours`: %1h
- `power.durationHoursMinutes`: %1h %2m
- `power.durationMinutes`: %1m
- `power.usageHourEmpty`: %1 – %2
- `speedtest.download`: DOWNLOAD
- `speedtest.upload`: UPLOAD

</details>

## CLI and notifications (`cli.json`) — 306 keys

627 strings translated, 13 intentionally left in
English (brand names and technical tokens).

<details>
<summary>Translated strings</summary>

| Key | English | Esperanto |
| --- | --- | --- |
| `about.ageUptimeUpdate` | Age / Uptime / Update | Aĝo / Funkcitempo / Ĝisdatigo |
| `about.days` | one: %1 day / other: %1 days | one: %1 tago / other: %1 tagoj |
| `about.hardware` | Hardware | Aparataro |
| `about.osAge` | OS Age | Aĝo de OS |
| `about.software` | Software | Programaro |
| `about.update` | Update | Ĝisdatigo |
| `about.updatedAt` | %1 at %2 | %1 je %2 |
| `about.uptime` | Uptime | Funkcitempo |
| `agents.addFailed` | Couldn't add the %1 account | Ne eblis aldoni la konton %1 |
| `agents.added` | Added %1. | Aldonis %1. |
| `agents.addedNotSelected` | Added %1, but couldn't switch new sessions to it. | Aldonis %1, sed ne eblis ŝalti novajn seancojn al ĝi. |
| `agents.addedNotSelectedTitle` | %1 account added | Konto de %1 aldonita |
| `agents.addedNotSelectedBody` | Couldn't switch new sessions to it | Ne eblis ŝalti novajn seancojn al ĝi |
| `agents.allOver` | All %1 accounts are over %2% | Ĉiuj kontoj %1 superas %2% |
| `agents.atLimit` | %1 is at %2% of a %3 limit | %1 estas je %2% de limo %3 |
| `agents.durationDaysHours` | %1d %2h | %1t %2h |
| `agents.homeFailed` | Couldn't set up a home for the new account. | Ne eblis agordi hejmon por la nova konto. |
| `agents.installCliFailed` | Installing the %1 CLI didn't finish. | Instalado de la CLI %1 ne finis. |
| `agents.installingCli` | Installing the %1 CLI… | Instalado de la CLI %1… |
| `agents.instructionsBackedUp` | Kept your old agent instructions as backups | Viaj malnovaj agentaj instrukcioj konserviĝis kiel sekurkopioj |
| `agents.loginUnfinished` | The login didn't finish, so no account was added. | La enloko ne finis, do neniu konto estis aldonita. |
| `agents.newSessionsUse` | New %1 sessions now use %2 | Novaj seancoj %1 nun uzas %2 |
| `agents.noAccountNamed` | No %1 account named %2. | Neniu konto %1 nomita %2. |
| `agents.offerSwitch` | %1 is at %2%. Click to switch new sessions to it. | %1 estas je %2%. Klaku por ŝalti novajn seancojn al ĝi. |
| `agents.localMissing` | No local model to open | Neniu loka modelo por malfermi |
| `agents.localMissingBody` | Set one up with: omarchy models use best text | Agordu unu per: omarchy models use best text |
| `agents.chooseForPrompt` | Choose an agent for this task | Elektu agenton por ĉi tiu tasko |
| `agents.promptOnClipboard` | %1 takes no starting prompt | %1 ne akceptas komencan inviton |
| `agents.promptOnClipboardBody` | Your prompt is on the clipboard. Paste it into the session. | Via invito estas en la tondejo. Algluu ĝin en la seancon. |
| `agents.resumeDirMissing` | Agent resume skipped | Daŭrigo de agento preterlasita |
| `agents.resumeDirMissingBody` | Saved directory does not exist: %1 | Konservita dosierujo ne ekzistas: %1 |
| `agents.runningStayOn` | Running sessions stay on %1. | Funkciantaj seancoj restas je %1. |
| `agents.runningFollow` | Running sessions use it too. | Rulantaj seancoj ankaŭ uzas ĝin. |
| `agents.runningCaughtUp` | Running sessions on %1 moved over too. | Rulantaj seancoj ĉe %1 ankaŭ transiris. |
| `agents.sameAccount` | That's %1 (already added). Try again, and sign in as the other account in the private window. | Tio estas %1 (jam aldonita). Reprovu kaj enlokiĝu kiel la alia konto en la privata fenestro. |
| `agents.sameAccountEmail` | That's %1 (%2). Try again, and sign in as the other account in the private window. | Tio estas %1 (%2). Reprovu kaj enlokiĝu kiel la alia konto en la privata fenestro. |
| `agents.keyRefused` | %1 didn't accept that key. | %1 ne akceptis tiun ŝlosilon. |
| `agents.keyUnchecked` | Couldn't reach %1 to check that key. Try again in a moment. | Ne eblis atingi %1 por kontroli tiun ŝlosilon. Reprovu post momento. |
| `agents.apiKeyHint` | It's checked with %1, then saved in OpenCode. | Ĝi estas kontrolata ĉe %1, poste konservata en OpenCode. |
| `agents.pasteSignInCode` | Once you've signed in, paste the code the page shows here. | Post ensaluto, algluu ĉi tie la kodon montritan de la paĝo. |
| `agents.signInAgainBrowser` | Sign in to %1 again in the browser window that opens. | Reenlokiĝu je %1 en la retumila fenestro kiu malfermiĝas. |
| `agents.signInAgainPrivate` | Sign in again as this account in the private window that opens. | Reenlokiĝu kiel ĉi tiu konto en la privata fenestro kiu malfermiĝas. |
| `agents.signInBrowser` | Sign in to %1 in the browser window that opens. | Enlokiĝu je %1 en la retumila fenestro kiu malfermiĝas. |
| `agents.signInFailed` | The %1 sign-in didn't finish. | La enloko de %1 ne finis. |
| `agents.signInPrivate` | Sign in as the account you're adding in the private window that opens. | Enlokiĝu kiel la konto kiun vi aldonas en la privata fenestro kiu malfermiĝas. |
| `agents.readyToCode` | %1 is ready | %1 pretas |
| `agents.readyToCodeBody` | Make something cool | Kreu ion bonegan |
| `agents.readyForMore` | %1 is ready for more | %1 pretas por pli |
| `agents.readyForMoreBody` | Tokens now flowing from %1 account | Ĵetonoj nun fluas el konto %1 |
| `agents.readyAgain` | %1 is ready again | %1 denove pretas |
| `agents.readyAgainBody` | Let those tokens flow | Fluigu tiujn ĵetonojn |
| `agents.signedIn` | Signed in to %1. | Enlokiĝis je %1. |
| `agents.signedInAgain` | Signed in to %1 again. | Reenlokiĝis je %1. |
| `agents.sessionsUse` | %1 sessions now use %2 | Seancoj de %1 nun uzas %2 |
| `agents.stayingOn` | Staying on %1. | Restas je %1. |
| `agents.stayingOnUntil` | Staying on %1. %2 resets in %3. | Restas je %1. %2 restarigas post %3. |
| `agents.wrongAccount` | That's %1, not %2. Try again, and sign in as %2. | Tio estas %1, ne %2. Reprovu kaj ensalutu kiel %2. |
| `animations.disabled` | Animations disabled | Animacioj malaktivaj |
| `animations.enabled` | Animations enabled | Animacioj aktivaj |
| `animations.softwareRendering` | Animations off without a GPU | Animacioj malŝaltitaj sen GPU |
| `animations.softwareRenderingBody` | No GPU in use, so animations, blur and shadows are off. Appearance > Animations On brings them back. | Neniu GPU estas uzata, do animacioj, malklarigo kaj ombroj estas malŝaltitaj. Aspekto > Animacioj aktivaj reŝaltas ilin. |
| `audio.micMuted` | Microphone muted | Mikrofono silentigita |
| `audio.micOn` | Microphone on | Mikrofono aktiva |
| `audio.noDevices` | No audio devices found | Neniu audi-aparato trovita |
| `audio.noMicrophone` | No microphone found | Neniu mikrofono trovita |
| `battery.fullyCharged` | Fully charged | Plene ŝargita |
| `battery.holdingAt` | Holding at %1 | Tenado je %1 |
| `battery.lowBody` | Battery is down to %1% | La baterio estas malpliĝinta ĝis %1% |
| `battery.lowTitle` | Time to recharge! | Tempo por ŝargi! |
| `battery.statusLabel` | Battery %1% | Baterio %1% |
| `battery.timeLeft` | %1 left | %1 restas |
| `battery.toFull` | %1 to full | %1 ĝis plena |
| `battlenet.removeProton` | Also remove GE-Proton runtimes downloaded by umu? | Ĉu forigi ankaŭ la GE-Proton-runkigilojn elŝutitajn de umu? |
| `battlenet.removeUmu` | Also remove umu-launcher? It's only used by this command. | Ĉu forigi ankaŭ umu-launcher? Ĝi estas uzata nur de ĉi tiu komando. |
| `battlenet.wipePartial` | Wipe the partial prefix and start fresh? | Ĉu viŝi la partan prefikson kaj komenci denove? |
| `branding.pickAboutImage` | Pick PNG or SVG for About | Elektu PNG aŭ SVG por Pri |
| `branding.pickScreensaverImage` | Pick PNG or SVG for screensaver | Elektu PNG aŭ SVG por la ekranŝildilo |
| `browser.notFound` | No default browser found | Neniu defaŭlta retumilo trovita |
| `browser.notFoundHint` | Install a browser or set one with: omarchy default browser <browser> | Instalu retumilon aŭ agordu unu per: omarchy default browser <browser> |
| `browser.restartCloseWindows` | Close the browser's windows to restart it | Fermu la fenestrojn de la retumilo por rekomenci ĝin |
| `browser.webappNeedsChromium` | Web apps need a Chromium-based browser | Retaplikaĵoj bezonas retumilon bazitan sur Chromium |
| `browser.webappNeedsChromiumHint` | Install Chromium with: omarchy install browser chromium | Instalu Chromium per: omarchy install browser chromium |
| `camera.disabled` | Camera disabled | Kamerao malŝaltita |
| `camera.enabled` | Camera enabled | Kamerao ŝaltita |
| `capture.audioNotAdded` | The %1 audio could not be added to this recording. | La audio %1 ne povis esti aldonita al ĉi tiu registrado. |
| `capture.noRecordingDir` | Screen recording directory does not exist: %1 | La dosierujo por ekranregistrado ne ekzistas: %1 |
| `capture.noWebcam` | No webcam devices found | Neniu retokamera aparato trovita |
| `capture.qrCopied` | QR code copied to clipboard | QR-kodo kopiita al tonubo |
| `capture.qrHelp` | Select a region containing a QR code | Elektu regionon enhavan QR-kodon |
| `capture.qrNone` | No QR code found | Neniu QR-kodo trovita |
| `capture.recordingCut` | Cut | Eltondi |
| `capture.recordingError` | Screen recording error | Eraro pri ekranregistrado |
| `capture.recordingKilled` | Recording process had to be force-killed. Video may be corrupted. | La registra procezo devis esti forigita perforte. La video povas esti korupta. |
| `capture.recordingOpen` | Open | Malfermi |
| `capture.recordingSaved` | Screen recording saved | Ecranregistrado konservita |
| `capture.recordingWithoutAudio` | Recording without %1 audio | Registrado sen audio %1 |
| `capture.screenshotEdit` | Edit | Redakti |
| `capture.screenshotOpen` | Open | Malfermi |
| `capture.screenshotSaved` | Screenshot saved | Ekrankopio konservita |
| `capture.screenshotSavedCopied` | Screenshot saved and copied | Ekrankopio konservita kaj kopiita |
| `capture.selectWebcam` | Select Webcam | Elektu retokameron |
| `capture.textCopied` | Copied text from selection to clipboard | Teksto el la elekto kopiita al tonubo |
| `clipboard.deviceChooserFailed` | Could not choose a device | Ne eblis elekti aparaton |
| `clipboard.deviceOffline` | Offline | Eksterrete |
| `clipboard.noTaildropDevices` | No devices are available for Taildrop | Neniu aparato disponeblas por Taildrop |
| `clipboard.putOnClipboard` | Put on clipboard | Meti en tondejon |
| `clipboard.received` | Clipboard item received | Tondeja ero ricevita |
| `clipboard.receivedImage` | Image | Bildo |
| `clipboard.sendFailed` | Could not send clipboard item | Ne eblis sendi tondejan eron |
| `clipboard.sendToDevice` | Send clipboard item to… | Sendi tondejan eron al… |
| `clipboard.sent` | Clipboard item sent | Tondeja ero sendita |
| `clipboard.unsupportedImage` | This clipboard image format is unsupported | Ĉi tiu formato de tondeja bildo ne estas subtenata |
| `clipboard.urlCopied` | URL copied to clipboard | URL kopiita al tonubo |
| `common.disabled` | Disabled | Malaktiva |
| `common.enabled` | Enabled | Aktiva |
| `common.no` | No | Ne |
| `common.yes` | Yes | Jes |
| `corners.followTheme` | Corners follow the theme | Anguloj sekvas la etoson |
| `corners.rounded` | Rounded corners for all themes | Rondaj anguloj por ĉiuj etosoj |
| `corners.sharp` | Sharp corners for all themes | Pikaj anguloj por ĉiuj etosoj |
| `crash.captureDisabled` | Crash capture disabled | Kaptado de kraŝoj malaktiva |
| `crash.captureEnabled` | Crash capture enabled | Kaptado de kraŝoj aktiva |
| `crash.diagnose` | Click to diagnose with AI | Klaku por diagnozi per AI |
| `crash.processCrashed` | Process crashed: %1 | Procezo kraŝis: %1 |
| `default.browserSet` | %1 is now the default browser | %1 estas nun la defaŭlta retumilo |
| `default.chromeOffer` | Switch to Google Chrome? | Ĉu ŝalti al Google Chrome? |
| `default.chromeOfferBody` | It's faster and the new Omarchy default, but you'll be logged out of all sites. | Ĝi estas pli rapida kaj la nova defaŭlto de Omarchy, sed vi estos elsalutita el ĉiuj retejoj. |
| `default.chromeOfferDismiss` | Don't Switch | Ne ŝalti |
| `default.chromeOfferSwitch` | Switch to Chrome | Ŝalti al Chrome |
| `default.editorSet` | %1 is now the default editor | %1 estas nun la defaŭlta redaktilo |
| `default.terminalSet` | %1 is now the default terminal | %1 estas nun la defaŭlta terminalo |
| `dictation.hexReady` | Hex Dictation Ready | Diktado de Hex pretas |
| `dictation.hint` | Hold Right Alt to dictate, or toggle with Alt + Space. | Tenu Right Alt por dikti, aŭ ŝaltetu per Alt + Space. |
| `dictation.installVoxtype` | Install Voxtype + AI model (~150MB) to enable dictation? | Instali Voxtype + AI-modelon (~150MB) por ebligi diktion? |
| `dictation.superwhisperReady` | Superwhisper Dictation Ready | Dikcio de Superwhisper preta |
| `dictation.voxtypeReady` | Voxtype Dictation Ready | Dikcio de Voxtype preta |
| `display.restartFootForFontSize` | Restart Foot to apply the new terminal font size | Rekomenci Foot por apliki la novan grandecon de la terminala tiparo |
| `docker.enableSudoless` | Enable sudoless Docker? This gives anything running as you passwordless root. | Ŝalti Docker sen sudo? Ĉi tio donas al ĉio kio rulas kiel vi senpasvortan root. |
| `docker.rebootToApply` | Reboot now to apply? | Rekomenci nun por apliki? |
| `docker.selectDatabase` | Select database (return to install, esc to cancel) | Elektu datumbazon (reenu al instalado, esc por nuligi) |
| `done.failed` | Failed (exit code %1)! Press any key to close... | Malsukcesis (elira kodo %1)! Presu ajn klavon por fermi... |
| `done.success` | Done! Press any key to close... | Preta! Presu ajn klavon por fermi... |
| `download.complete` | Download complete | Elŝuto finita |
| `download.cut` | Cut | Eltondi |
| `download.failed` | Download failed | Elŝuto malsukcesis |
| `download.none` | No video found for download | Neniu video trovita por elŝuti |
| `download.open` | Open | Malfermi |
| `drive.confirmNewLoginPassword` | Confirm new password | Konfirmu novan pasvorton |
| `drive.confirmNewPassword` | Confirm new encryption password | Konfirmu la novan ĉifran pasvorton |
| `drive.currentPassword` | Current encryption password | Nuna ĉifra pasvorto |
| `drive.newLoginPassword` | New password for login and drive encryption | Nova pasvorto por ensaluto kaj diskĉifrado |
| `drive.newPassword` | New encryption password | Nova ĉifra pasvorto |
| `drive.passwordThatOpens` | Encryption password that opens %1 now (the new one if the change went through) | Ĉifra pasvorto kiu malfermas %1 nun (la nova, se la ŝanĝo sukcesis) |
| `drive.select` | Select drive | Elektu diskon |
| `files.selectFile` | Select file | Elektu dosieron |
| `firstRun.agentBody` | Let your favorite agent help with Omarchy. | Lasu vian ŝatatan agenton helpi pri Omarchy. |
| `firstRun.agentTitle` | Set up your agent | Agordu vian agenton |
| `firstRun.fingerprintBody` | Enable sudo and unlocking with your fingerprint. | Aktivigu sudo kaj malŝloson per via fingrospuro. |
| `firstRun.fingerprintTitle` | Setup Fingerprint Reader | Agordi fingrospuran legilon |
| `firstRun.keybindingsBody` | Super + K for cheatsheet.<br>Super + Space for Omarchy Menu. | Super + K por rapida gvidilo.<br>Super + Space por la Omarchy-menuo. |
| `firstRun.keybindingsTitle` | Learn Keybindings | Lerni klavkombinojn |
| `firstRun.recoveryKeyBody` | Your disk is locked to this computer. Save this key in case of a repair or reset. | Via disko estas ligita al ĉi tiu komputilo. Konservu ĉi tiun ŝlosilon kaze de riparo aŭ restarigo. |
| `firstRun.recoveryKeyTitle` | Save your disk recovery key | Konservu vian diskan reakiran ŝlosilon |
| `firstRun.themeBody` | Change it any time with Super + Ctrl + T | Ŝanĝu ĝin iam ajn per Super + Ctrl + T |
| `firstRun.themeTitle` | Try a different theme | Provu alian etoson |
| `firstRun.wifiBody` | Click to configure the wireless network. | Alklaku por agordi la sendratan reton. |
| `firstRun.wifiTitle` | Setup Wi-Fi | Agordi Wi-Fi |
| `font.cjkChanged` | Chinese, Japanese, and Korean glyph forms changed | Skribformoj de la ĉina, japanaj kaj koreaj lingvoj ŝanĝiĝis |
| `font.restartAppsToSeeChange` | Restart open apps to see the change | Rekomenci malfermitajn aplikaĵojn por vidi la ŝanĝon |
| `font.restartToSeeChange` | You must restart %1 to see font change | Vi devas rekomenci %1 por vidi la ŝanĝon de tiparo |
| `games.corePrompt` | RetroArch core | Kerno de RetroArch |
| `games.installed` | %1 installed | %1 instalita |
| `games.noCores` | No RetroArch cores found | Neniu kerno de RetroArch trovita |
| `games.pickGame` | Retro game | Retroludo |
| `games.startHint` | Start it with Super + Space | Startu ĝin per Super + Space |
| `games.vibesRemoveTitle` | Remove a Game Vibes game | Forigi ludon de Game Vibes |
| `games.vibesRemoved` | Game removed | Ludo forigita |
| `games.vibesRepoPlaceholder` | Git repo URL of a game (https or git@host:org/repo.git) | Git-deponeja URL de ludo (https aŭ git@host:org/repo.git) |
| `gitSetup.emailPrompt` | Email address>  | Retpoŝtadreso>  |
| `gitSetup.ghSignIn` | Sign in to GitHub? | Ĉu ensaluti en GitHub? |
| `gitSetup.ghSignedIn` | Already signed in to GitHub. | Jam ensalutinta en GitHub. |
| `gitSetup.ghTokenIntro` | Generate the token on the GitHub page opening in your browser, then paste it here. | Generu la ĵetonon en la paĝo de GitHub malfermiĝanta en via retumilo, poste algluu ĝin ĉi tie. |
| `gitSetup.ghTokenPrompt` | Token>  | Ĵetono>  |
| `gitSetup.intro` | Set the name and email used for your git commits. | Agordu la nomon kaj retpoŝtadreson uzatajn por viaj git-enmetoj. |
| `gitSetup.namePlaceholder` | Your full name | Via plena nomo |
| `gitSetup.namePrompt` | Full name>  | Plena nomo>  |
| `gpu.enableDedicated` | Enable dedicated GPU and reboot? | Ŝalti dediĉitan GPU kaj rekomenci? |
| `gpu.integratedActive` | Running on integrated GPU | Rulanta sur integrita GPU |
| `gpu.switchToDgpuHint` | Switch to your dedicated GPU in Trigger > Hardware > Switch to dGPU for better gaming performance. | Ŝaltu al via dediĉita GPU en Ŝaltilo > Aparataro > Ŝalti al dGPU por pli bona luda rendimento. |
| `gpu.useIntegrated` | Use only integrated GPU and reboot? | Uzi nur integritan GPU kaj rekomenci? |
| `hermes.deleteData` | Also delete ~/.hermes and ~/.config/Hermes (%1: chats, memories, skills, connections and tokens)? | Ĉu forigi ankaŭ ~/.hermes kaj ~/.config/Hermes (%1: babiladoj, memoroj, fakoj, konektoj kaj ĵetonoj)? |
| `icons.removeExtraTitle` | Remove extra icon set | Forigi aldonan piktogramaron |
| `icons.removed` | Icon set removed | Piktogramaro forigita |
| `icons.repoPlaceholder` | Git repo URL (https or git@host:org/repo.git) | Git-deponeja URL (https aŭ git@host:org/repo.git) |
| `input.inputMethodsFailed` | Input methods could not be updated | Ne eblis ĝisdatigi enigmetodojn |
| `input.keyboardLayoutsFailed` | Keyboard layouts could not be updated | Ne eblis ĝisdatigi klavararanĝojn |
| `input.keyboardLayoutRequired` | Select at least one keyboard layout | Elektu almenaŭ unu klavararanĝon |
| `input.keyboardLayoutOverride` | Your personal keyboard layout override takes precedence over this selection | Via persona klavararanĝa superrego havas prioritaton super ĉi tiu elekto |
| `input.installEngineToUse` | Install %1 to use %2 | Instalu %1 por uzi %2 |
| `input.touchpadDisabled` | Touchpad disabled | Tuŝplado malŝaltita |
| `input.touchpadEnabled` | Touchpad enabled | Tuŝplado ŝaltita |
| `input.touchscreenDisabled` | Touchscreen disabled | Tuŝekrano malŝaltita |
| `input.touchscreenEnabled` | Touchscreen enabled | Tuŝekrano ŝaltita |
| `kernel.nowUsing` | Now using %1 | Nun uzas %1 |
| `kernel.rebootToUse` | Reboot to use new default kernel | Rekomenci por uzi la novan defaŭltan kernon |
| `kernel.retryInTerminal` | Retry in a terminal | Reprovi en terminalo |
| `kernel.switchFailed` | Couldn't switch to %1 | Ne eblis ŝalti al %1 |
| `keybindings.herdrTitle` | Herdr keybindings | Klavkombinoj de Herdr |
| `keybindings.title` | Keybindings | Klavkombinoj |
| `keybindings.tmuxTitle` | Tmux keybindings | Klavkombinoj de Tmux |
| `language.changed` | Language is now set to %1 | La lingvo estas nun agordita al %1 |
| `language.newApps` | Apps you open from now on use it too; restart any that are already open | La aplikaĵojn, kiun vi malfermos de ĉi tie, uzos ĝin ankaŭ; rekomencu tiujn, kiuj jam estas malfermitaj |
| `layout.defaultFloating` | Default layout set to floating | Defaŭlta aranĝo agordita al ŝveba |
| `layout.defaultScrolling` | Default layout set to scrolling | Defaŭlta aranĝo agordita al ruliĝo |
| `layout.defaultTiling` | Default layout set to tiling | Defaŭlta aranĝo agordita al mosaikado |
| `layout.needsReload` | Workspace layout needs a Hyprland reload | La laborspaca aranĝo bezonas reŝargon de Hyprland |
| `layout.workspaceFloating` | Workspace layout set to floating | Laborspaca aranĝo agordita al ŝveba |
| `layout.workspaceFloatingUnsaved` | Workspace layout set to floating but could not be saved | Laborspaca aranĝo agordita al ŝveba, sed ne eblis konservi |
| `layout.workspaceScrolling` | Workspace layout set to scrolling | Laborspaca aranĝo agordita al ruliĝo |
| `layout.workspaceScrollingUnsaved` | Workspace layout set to scrolling but could not be saved | Laborspaca aranĝo agordita al ruliĝo, sed ne eblis konservi |
| `layout.workspaceTiling` | Workspace layout set to tiling | Laborspaca aranĝo agordita al mosaikado |
| `layout.workspaceTilingUnsaved` | Workspace layout set to tiling but could not be saved | Laborspaca aranĝo agordita al mosaikado, sed ne eblis konservi |
| `hibernate.wifiCancelledTitle` | Hibernation cancelled | Vintrodormo nuligita |
| `hibernate.wifiCancelledBody` | The Wi-Fi driver could not be unloaded, and waking with it loaded can hang this Mac. Try again in a moment. | La pelilo de Wi-Fi ne povis esti malŝargita, kaj vekiĝi kun ĝi ŝargita povas frostigi ĉi tiun Mac. Reprovu post momento. |
| `lock.didNotLock` | Screen did not lock before suspend | La ekrano ne ŝlosiĝis antaŭ dormo |
| `lock.unlockedNoLockScreen` | The session was left unlocked (no lock screen is configured). | La seanco restis neŝlosita (neniu ekranŝildilo estas agordita). |
| `lock.unlockedTimeout` | The session was left unlocked (the shell did not secure the session within %1ms). | La seanco restis neŝlosita (la ŝelo ne sekurigis la seanton ene de %1ms). |
| `migrate.clickToRun` | one: Click to run %1 pending migration. / other: Click to run %1 pending migrations. | one: Klaku por ruli %1 atendanta migrado. / other: Klaku por ruli %1 atendantaj migradoj. |
| `migrate.pending` | Pending Omarchy Migrations | Atendantaj migradoj de Omarchy |
| `monitor.laptopDisabled` | Laptop display disabled | Ekrano de tekomejo malŝaltita |
| `monitor.laptopEnabled` | Laptop display enabled | Ekrano de tekomejo ŝaltita |
| `monitor.noExternalForMirror` | No external monitors found for mirror | Neniu ekstera monitoro trovita por spegulado |
| `monitor.noLaptopDisplay` | No laptop display found | Neniu ekrano de tekomejo trovita |
| `monitor.noLaptopToMirror` | No laptop monitor found to mirror | Neniu monitoro de tekomejo trovita por spegulado |
| `monitor.onlyDisplay` | Can't disable the only active display | Ne eblas malŝalti la solan aktivan ekranon |
| `monitor.unsafeName` | Refusing unsafe monitor name | Refuzas nesekuran nomon de monitoro |
| `nordvpn.rebootNow` | Reboot now to make NordVPN usable? | Rekomenci nun por NordVPN funkciu? |
| `oom.closed` | Closed %1 to free memory | Fermis %1 por liberigi memoron |
| `oom.closedGeneric` | Closed an app to free memory | Fermis aplikaĵon por liberigi memoron |
| `oom.stoppedProcess` | Stopped a process in %1 to free memory | Haltigis procezon en %1 por liberigi memoron |
| `oom.stoppedProcessGeneric` | Stopped a process to free memory | Haltigis procezon por liberigi memoron |
| `oom.title` | Out of memory | Memoro elĉerpita |
| `openclaw.deleteData` | Also delete ~/.openclaw (%1: chats, memories, credentials, downloaded plugins, and OpenClaw itself)? | Ĉu forigi ankaŭ ~/.openclaw (%1: babiladoj, memoroj, akreditaĵoj, elŝutitaj kromprogramoj kaj OpenClaw mem)? |
| `ownerSetup.continuing` | Continuing setup for user: %1 | Daŭrigas agordon por uzanto: %1 |
| `ownerSetup.eulaAccept` | Accept | Akcepti |
| `ownerSetup.eulaDecline` | Decline | Rifuzi |
| `ownerSetup.eulaDeclined` | This machine can only be set up once the agreement is accepted. Nothing on it has changed, and setup starts again the next time it is turned on. | Ĉi tiu maŝino povas esti agordita nur post akcepto de la interkonsento. Nenio ŝanĝiĝis, kaj la agordo rekomenciĝos je la sekva ŝalto. |
| `ownerSetup.eulaPrompt` | Do you accept this agreement? | Ĉu vi akceptas ĉi tiun interkonsenton? |
| `ownerSetup.eulaScroll` | ↑ ↓ to read on | ↑ ↓ por plu legi |
| `ownerSetup.eulaShutDownNo` | No, back to the agreement | Ne, reen al la interkonsento |
| `ownerSetup.eulaShutDownPrompt` | Shut down this machine? | Ĉu malŝalti ĉi tiun maŝinon? |
| `ownerSetup.eulaShutDownYes` | Yes, shut down | Jes, malŝalti |
| `ownerSetup.eulaTitle` | %1 License Agreement | Licenca interkonsento de %1 |
| `ownerSetup.failed` | Setup hit an error (details in %1). | Agordo renkontis eraron (detaloj en %1). |
| `ownerSetup.finalizeWarning` | User finalization reported errors (see %1). | Fino de uzantagordo raportis erarojn (vidu %1). |
| `ownerSetup.keyboardFailed` | Setup could not set a keyboard layout on this machine. | Agordo ne povis starigi klavararanĝon en ĉi tiu maŝino. |
| `ownerSetup.keyboardRetry` | Could not set the %1 keyboard layout. Choose it again. | Ne eblis starigi la klavararanĝon %1. Elektu ĝin denove. |
| `ownerSetup.rebootNo` | No, keep setting up | Ne, daŭrigi agordon |
| `ownerSetup.rebootNote` | Setup starts again after the reboot. | Agordo rekomenciĝos post la rekomenco. |
| `ownerSetup.rebootPrompt` | Reboot this machine? | Ĉu rekomenci ĉi tiun maŝinon? |
| `ownerSetup.rebootYes` | Yes, reboot | Jes, rekomenci |
| `ownerSetup.retryNo` | Drop to console | Iri al konzolo |
| `ownerSetup.retryPrompt` | Retry first-boot setup? | Ĉu reprovi unuastartigan agordon? |
| `ownerSetup.retryYes` | Try again | Reprovi |
| `ownerSetup.samePassword` | Setup already set the disk password. Enter that same password. | Agordo jam starigis la diskpasvorton. Enigu tiun saman pasvorton. |
| `ownerSetup.tip.clipboard` | Super + Ctrl + V opens the clipboard manager | Super + Ctrl + V malfermas la tondejan administrilon |
| `ownerSetup.tip.colorPicker` | Super + Print picks a color from anywhere on screen | Super + Print elektas koloron ie ajn sur la ekrano |
| `ownerSetup.tip.keybindings` | Super + K shows all the key bindings | Super + K montras ĉiujn klavkombinojn |
| `ownerSetup.tip.localSend` | Share files with phones and laptops using LocalSend | Kunhavigu dosierojn kun telefonoj kaj tekokomputiloj per LocalSend |
| `ownerSetup.tip.media` | Edit images with Pinta, trim videos with Omacut, docs with LibreOffice | Redaktu bildojn per Pinta, stucu filmetojn per Omacut, dokumentojn per LibreOffice |
| `ownerSetup.tip.menu` | Super + Space opens the Omarchy menu for apps, settings, and more | Super + Space malfermas la Omarchy-menuon por aplikaĵoj, agordoj kaj pli |
| `ownerSetup.tip.ocr` | Super + Ctrl + Print grabs text off the screen with OCR | Super + Ctrl + Print kaptas tekston el la ekrano per OCR |
| `ownerSetup.tip.reminders` | Set a reminder with Super + Ctrl + R | Agordu memorigilon per Super + Ctrl + R |
| `ownerSetup.tip.screenshots` | Print takes a screenshot, Alt + Print records the screen | Print faras ekrankopion, Alt + Print registras la ekranon |
| `ownerSetup.tip.signPdfs` | Sign PDFs and fill them in with Signed | Subskribu kaj plenigu PDF-ojn per Signed |
| `ownerSetup.tip.superKey` | Super is the Windows or command key on your keyboard | Super estas la Windows- aŭ Command-klavo sur via klavaro |
| `ownerSetup.tip.terminal` | Super + Return opens a terminal, Super + Shift + Return the browser | Super + Return malfermas terminalon, Super + Shift + Return la retumilon |
| `ownerSetup.tip.themes` | Switch themes from Appearance > Theme in the Omarchy menu | Ŝanĝu etosojn el Aspekto > Etoso en la Omarchy-menuo |
| `ownerSetup.tip.transparentBar` | Double-click the menu bar to make it transparent | Duoble alklaku la menustripon por fari ĝin travidebla |
| `ownerSetup.tip.update` | Keep the system fresh with Update in the Omarchy menu | Tenu la sistemon aktuala per Ĝisdatigi en la Omarchy-menuo |
| `ownerSetup.tip.webApps` | Turn any website into an app with Install > Web App in the menu | Faru ajnan retejon aplikaĵo per Instali > Retaplikaĵo en la menuo |
| `ownerSetup.tip.windows` | Run a full Windows VM via Install > Windows in the menu | Rulu plenan Windows VM per Instali > Windows en la menuo |
| `ownerSetup.tip.workspaces` | Super + 1 through 0 switches workspaces, add Shift to bring the window | Super + 1 ĝis 0 ŝanĝas laborspacojn, aldonu Shift por kunporti la fenestron |
| `ownerSetup.tipLine` | Tip: %1 | Konsilo: %1 |
| `perplexity.deleteData` | Also delete your Perplexity data (%1: logins, settings, secret vault and device identity)? | Ĉu forigi ankaŭ viajn Perplexity-datojn (%1: enlokoj, agordoj, sekura trezoro kaj identeco de la aparato)? |
| `phone.allowDebugging` | Allow USB debugging on your phone | Permesu USB-sencimigon en via telefono |
| `phone.allowDebuggingBody` | Unlock the phone, accept the prompt, then open Phone again. | Malŝlosu la telefonon, akceptu la peton, poste malfermu Telefonon denove. |
| `phone.noApp` | Your phone has no %1 | Via telefono ne havas %1 |
| `phone.noAppBody` | Check the package name, or pick the app from Phone Apps. | Kontrolu la pakaĵnomon, aŭ elektu la aplikaĵon el Telefonaj aplikaĵoj. |
| `phone.openFailed` | Phone could not open | Telefono ne povis malfermiĝi |
| `plugin.barSection` | Place %1 in which bar section? | En kiun sekcion de la stripo meti %1? |
| `plugin.cloneTitle` | Clone plugin | Kloni kromprogramon |
| `plugin.confirmAdd` | Clone and add this plugin? | Kloni kaj aldoni ĉi tiun kromprogramon? |
| `plugin.confirmDelete` | Delete '%1'? Its git repo remains upstream. | Ĉu forigi “%1”? Ĝia git-repositorio restis suprestream. |
| `plugin.confirmEnable` | Enable '%1' now? | Ĉu ŝalti “%1” nun? |
| `plugin.confirmRemove` | Remove '%1'? The folder will be backed up. | Ĉu forigi “%1”? La dosierujo estos sekurkopita. |
| `plugin.confirmUnlink` | Unlink '%1' (symlink -> %2)? | Malkonekti “%1” (simbolik ligilo -> %2)? |
| `plugin.disableTitle` | Disable plugin | Malŝalti kromprogramon |
| `plugin.editingClone` | Editing Cloned Plugin | Redaktado de klonita kromprogramo |
| `plugin.enableTitle` | Enable plugin | Ŝalti kromprogramon |
| `plugin.gitUrlPrompt` | Git URL of the plugin repo:  | Git-URL de la repositorio de la kromprogramo:  |
| `plugin.noneToClone` | No plugin to clone | Neniu kromprogramo por kloni |
| `plugin.noneToDisable` | No plugin to disable | Neniu kromprogramo por malŝalti |
| `plugin.noneToEnable` | No plugin to enable | Neniu kromprogramo por ŝalti |
| `plugin.noneToRemove` | No plugin to remove | Neniu kromprogramo por forigi |
| `plugin.removeTitle` | Remove plugin | Forigi kromprogramon |
| `plugin.removeWhich` | Remove which plugin? | Kiun kromprogramon forigi? |
| `plugin.replacedByClone` | Original plugin has been replace by clone. | La originala kromprogramo estis anstataŭigita per la klono. |
| `powerprofiles.balanced` | Balanced | Ekvilibra |
| `powerprofiles.performance` | Performance | Rendimento |
| `powerprofiles.powerSaver` | Power-saver | Energiŝparo |
| `preinstalls.confirmRemove` | Are you sure you want to remove all preinstalled web apps, TUI wrappers, and desktop applications? | Ĉu vi certas, ke vi volas forigi ĉiujn preinstalajn retan aplikaĵojn, TUI-om wrapperojn kaj labortablajn aplikaĵojn? |
| `preinstalls.confirmRestore` | Are you sure you want to restore all preinstalled web apps, TUI wrappers, and desktop applications? | Ĉu vi certas, ke vi volas restarigi ĉiujn preinstalajn retan aplikaĵojn, TUI-om wrapperojn kaj labortablajn aplikaĵojn? |
| `region.changed` | Dates and numbers are now written as in %1 | Datoj kaj nombroj nun skribiĝas kiel en %1 |
| `region.followsLanguage` | Dates and numbers are now written as in your language | Datoj kaj nombroj nun skribiĝas laŭ via lingvo |
| `region.formatsTitle` | Formats | Formatoj |
| `region.sameAsLanguage` | Same as language | Same kiel lingvo |
| `reminder.cleared` | All reminders have been cleared | Ĉiuj memorigoj estis vakigita |
| `reminder.count` | one: %1 reminder / other: %1 reminders | one: %1 memorigo / other: %1 memorigoj |
| `reminder.customInMinutes` | one: %1 in %2 minute / other: %1 in %2 minutes | one: %1 post %2 minuto / other: %1 post %2 minutoj |
| `reminder.inRemaining` | %1 in %2 (%3) | %1 post %2 (%3) |
| `reminder.minuteLabel` | %1-min reminder | %1-minuta memorigo |
| `reminder.minutesUp` | one: Your %1 minute is up / other: Your %1 minutes are up | one: Via %1 minuto pasis / other: Viaj %1 minutoj pasis |
| `reminder.none` | No outstanding reminders | Neniu atendanta memorigo |
| `reminder.setForMinutes` | one: Reminder set for %1 minute / other: Reminder set for %1 minutes | one: Memorigo agordita post %1 minuto / other: Memorigo agordita post %1 minutoj |
| `reminder.setTooltip` | Set Reminder | Agordi Memorigon |
| `reminder.title` | Reminder | Memorigo |
| `reminder.upcoming` | Upcoming reminders | Venontaj memorigoj |
| `reminder.willRemindAt` | You'll be reminded at %1 | Vi estos memorigita je %1 |
| `reset.confirmPassphrase` | Confirm your disk encryption passphrase to authorize the re-key. | Konfirmu vian pasfrazon por disk-ĉifrado por rajtigi la ŝanĝon de ŝlosilo. |
| `reset.eraseAccounts` | All user accounts and everything in /home | Ĉiuj uzantkontoj kaj ĉio en /home |
| `reset.eraseIdentity` | Machine identity (network connections, host keys, machine-id) | Identeco de la maŝino (retkonektoj, hostaj ŝlosiloj, machine-id) |
| `reset.erasePackages` | All packages and system changes made since installation | Ĉiuj pakaĵoj kaj sistemaj ŝanĝoj faritaj ekde la instalado |
| `reset.nextBoot` | The next boot asks for a new user, exactly like a fresh install. | La venonta starto petas novan uzanton, ĝuste kiel ĉe freŝa instalado. |
| `reset.noSnapshot` | This machine has no factory snapshot to reset to. | Ĉi tiu maŝino havas neniun fabrikadan snapshoton por restarigi. |
| `reset.noSnapshotWhy` | A reset restores the @factory snapshot the Omarchy Quattro installer takes right after installing. Machines upgraded to Quattro from an earlier version, or installed some other way, never got one, so there is no baseline here to return to. | Restarigo restaŭras la @factory-snapshoton, kiun la instalilo de Omarchy Quattro faras tuj post la instalado. Maŝinoj ĝisdatigita al Quattro el pli malnova versio, aŭ instalita aliloke, neniam ricevis unu, do ne ekzistasreferenco por rev returni. |
| `reset.notSecureErase` | Note: on disks without encryption this is deletion, not secure erasure. | Noto: sur diskoj sen ĉifrado tio estas forigo, ne sekura malfaksado. |
| `reset.passphrasePlaceholder` | Current disk encryption passphrase | Nuna pasfrazo por disk-ĉifrado |
| `reset.passphrasePrompt` | Passphrase>  | Pasfrazo>  |
| `reset.passphraseWrong` | That passphrase does not unlock %1. Try again. | Tiu pasfrazo ne malfermas %1. Reprovu. |
| `reset.question` | Reset this computer to factory state? | Ĉu restarigi ĉi tiun komputilon al fabrika stato? |
| `reset.rebootLater` | Reboot later | Rekomenci poste |
| `reset.rebootNow` | Reboot now | Rekomenci nun |
| `reset.rebootQuestion` | Reboot to complete the reset? | Rekomenci por fini restarigon? |
| `reset.reinstallHint` | Reinstall from the Omarchy ISO to make this machine resettable. | Reinstali el la Omarchy-ISO por fari ĉi tiun maŝinon restarigebla. |
| `reset.staged` | Reset staged. The wipe finishes on the next boot. | Restarigo preparita. La forviŝo finiĝos ĉe la venonta starto. |
| `reset.stopUsing` | Do not keep using this machine — changes made now will be lost. | Ne plu uzi ĉi tiun maŝinon — ŝanĝoj faritaj nun estos perditaj. |
| `reset.typeToContinue` | Type '%1' to continue | Tajpu “%1” por daŭrigi |
| `reset.willErase` | This will permanently erase: | Ĉi tio permanente forviŝos: |
| `reset.switchPending` | Finish the switch to systemd-boot first, or undo it with omarchy-boot-switch revert. | Unue finu la transiron al systemd-boot, aŭ malfaru ĝin per omarchy-boot-switch revert. |
| `reset.switchFinishing` | The switch to systemd-boot is finishing. Reboot to let it finish, then reset. | La transiro al systemd-boot finiĝas. Rekomencu por lasi ĝin fini, poste restarigu. |
| `reset.restorePending` | A snapshot restore is waiting for a reboot. Reboot to finish it, or cancel it with omarchy-snapshot restore --cancel. | Restarigo de momentfoto atendas rekomencigon. Rekomencu por fini ĝin, aŭ nuligu ĝin per omarchy-snapshot restore --cancel. |
| `screensaver.disabled` | Screensaver disabled | Ecranŝildilo malaktiva |
| `screensaver.enabled` | Screensaver enabled | Ecranŝildilo aktiva |
| `setupForm.confirmPlaceholder` | Must match the password you just typed | Devas kongrui kun la pasvorto, kiun vi ĵus tajpis |
| `setupForm.confirmPrompt` | Confirm>  | Konfirmi>  |
| `setupForm.hostnameInvalid` | Hostname must be 1-63 letters, digits, or dashes, and cannot start or end with a dash | Gastignomo devas havi 1–63 literojn, ciferojn aŭ streketojn, kaj ne rajtas komenciĝi nek finiĝi per streketo |
| `setupForm.hostnamePrompt` | Hostname>  | Gastignomo>  |
| `setupForm.keyboardHeader` | Select keyboard layout | Elektu klavararanĝon |
| `setupForm.languageHeader` | Language | Lingvo |
| `setupForm.machineIntro` | Let's setup your machine... | Ni agordu vian maŝinon... |
| `setupForm.passwordBlank` | Your password can't be blank! | Via pasvorto ne rajtas esti malplena! |
| `setupForm.passwordMismatch` | Passwords didn't match! | La pasvortoj ne kongruis! |
| `setupForm.passwordPlaceholder` | Used for user + root, and disk encryption | Uzata por uzanto + root, kaj diskĉifrado |
| `setupForm.passwordPrompt` | Password>  | Pasvorto>  |
| `setupForm.reviewChange` | No, change it | Ne, ŝanĝi ĝin |
| `setupForm.reviewField` | Field | Kampo |
| `setupForm.reviewHostname` | Hostname | Gastignomo |
| `setupForm.reviewKeyboard` | Keyboard | Klavaro |
| `setupForm.reviewLanguage` | Language | Lingvo |
| `setupForm.reviewPassword` | Password | Pasvorto |
| `setupForm.reviewPrompt` | Does this look right? | Ĉu tio aspektas ĝusta? |
| `setupForm.reviewTimezone` | Timezone | Horzono |
| `setupForm.reviewUsername` | Username | Uzantnomo |
| `setupForm.reviewValue` | Value | Valoro |
| `setupForm.reviewYes` | Yes | Jes |
| `setupForm.timezoneHeader` | Timezone | Horzono |
| `setupForm.timezonePlaceholder` | Filter... | Filtri... |
| `setupForm.usernameInvalid` | Username must be alphanumeric with no spaces | Uzantnomo devas esti alfanumbra sen spacoj |
| `setupForm.usernamePlaceholder` | Alphanumeric without spaces (like dhh) | Alfanumbra sen spacoj (kiel dhh) |
| `setupForm.usernamePrompt` | Username>  | Uzantnomo>  |
| `setupForm.usernameReserved` | Username is reserved for system | Uzantnomo estas rezervita por la sistemo |
| `setupForm.usernameTaken` | That username already exists on this machine | Tiu uzantnomo jam ekzistas en ĉi tiu maŝino |
| `share.chooserClosed` | The file chooser did not open | La dosierelektilo ne malfermiĝis |
| `share.couldNot` | Could not share | Ne eblis kunhavigi |
| `share.filesTitle` | Share files | Kunhavigi dosierojn |
| `share.folderTitle` | Share folder | Kunhavigi dosierujon |
| `sshd.githubUserPrompt` | GitHub username>  | GitHub-uzantnomo>  |
| `sshd.howToAddKey` | How would you like to add your SSH key? | Kiel vi volas aldoni vian SSH-ŝlosilon? |
| `sshd.keyFromGithub` | Grab key from GitHub | Preni ŝlosilon de GitHub |
| `sshd.keyPaste` | Paste key manually | Glui ŝlosilon manŭe |
| `sshd.publicKeyPrompt` | Public key>  | Publika ŝlosilo>  |
| `sshd.removeAuthorizedKeys` | Also remove all authorized SSH keys (%1)? | Ĉu forigi ankaŭ ĉiujn rajtigitajn SSH-ŝlosilojn (%1)? |
| `suspend.availableInMenu` | Suspend now available in system menu | Dormo nun disponebla en la siste-menuo |
| `suspend.removedFromMenu` | Suspend removed from system menu | Dormo forigita el la siste-menuo |
| `suspend.turnedOffOnMachine` | Suspend is turned off on this machine | Dormo estas malŝaltita sur ĉi tiu maŝino |
| `system.firmwareFailed` | Reboot to BIOS failed | Rekomenco en BIOS malsukcesis |
| `system.firmwareRetry` | Could not reboot into the firmware setup. This machine may not support it. | Ne eblis rekomenci en la firmvarajn agordojn. Ĉi tiu maŝino eble ne subtenas tion. |
| `system.loggingOut` | Logging out | Elsalutado |
| `system.logoutFailed` | Logout failed | Elsaluto malsukcesis |
| `system.logoutRetry` | Could not complete logout. Please try again. | Ne eblis fini elsaluton. Bonvolu reprovi. |
| `system.rebootFailed` | Reboot failed | Rekomenco malsukcesis |
| `system.rebootRetry` | Could not complete reboot. Please try again. | Ne eblis fini rekomencon. Bonvolu reprovi. |
| `system.rebooting` | Rebooting | Rekomenco |
| `system.rebootingToFirmware` | Rebooting to BIOS | Rekomencante en BIOS |
| `system.shutdownFailed` | Shutdown failed | Malŝalto malsukcesis |
| `system.shutdownRetry` | Could not complete shutdown. Please try again. | Ne eblis fini malŝalton. Bonvolu reprovi. |
| `system.shuttingDown` | Shutting down | Malŝaltado |
| `t3code.nightly` | Nightly | Nokta |
| `t3code.selectChannel` | Install T3 Code from which channel? | Instali T3 Code el kiua kanalo? |
| `t3code.stable` | Stable | Stabla |
| `tailscale.exitNodePaused` | Tailscale exit node paused | Tailscale-elireja nodo paŭzita |
| `tailscale.exitNodePausedForSignIn` | It comes back once you're signed in | Ĝi revenas post vi enlokiĝos |
| `tailscale.exitNodeRestoreFailed` | Couldn't restore the Tailscale exit node | Ne eblis restarigi la Tailscale-elirejan nodon |
| `tailscale.exitNodeRestoreHint` | Turn it back on with Tailscale | Reŝaltu ĝin per Tailscale |
| `tailscale.exitNodeRestored` | Tailscale exit node restored | Tailscale-elireja nodo restarigita |
| `tailscale.dnsRestoreFailed` | Couldn't restore Tailscale DNS | Ne eblis restarigi Tailscale DNS |
| `tailscale.dnsRestoreHint` | Re-enable MagicDNS in Tailscale | Reŝaltu MagicDNS en Tailscale |
| `tailscale.fileCount` | one: %1 file / other: %1 files | one: %1 dosiero / other: %1 dosieroj |
| `tailscale.notInstalled` | Tailscale CLI is not installed or not on PATH. | Tailscale CLI ne estas instalita aŭ ne estas en PATH. |
| `tailscale.received` | Received %1 | Ricevis %1 |
| `tailscale.savedTo` | Saved to %1 | Konservis al %1 |
| `tailscale.sendFailed` | Could not send to %1 | Ne eblis sendi al %1 |
| `tailscale.sendToTitle` | Send to %1 | Sendi al %1 |
| `tailscale.sent` | Sent to %1 | Sendis al %1 |
| `tailscale.transferFailed` | Taildrop transfer failed | Transfero per Taildrop malsukcesis |
| `theme.backgroundIntros` | Background Intros | Fonaĵoj de temo |
| `theme.commandsFailed` | %1 failed. See %2 | %1 malsukcesis. Vidu %2 |
| `theme.noBackground` | No background was found for theme | Neniu fono trovita por la etoso |
| `theme.notAppliedEverywhere` | Theme not applied everywhere | Etoso ne aplikata ĉien |
| `theme.removeExtraTitle` | Remove extra theme | Forigi extra etoson |
| `theme.removed` | Theme removed | Etoso forigita |
| `theme.repoPlaceholder` | Git repo URL (https or git@host:org/repo.git) | Git-repo URL (https aŭ git@host:org/repo.git) |
| `themeSync.disabled` | Herdr theme sync disabled | Etosa sinkronigo de Herdr malaktiva |
| `themeSync.enabled` | Herdr theme sync enabled | Etosa sinkronigo de Herdr aktiva |
| `time.now` | %1  ·  %2  ·  Week %3 | %1  ·  %2  ·  Semajno %3 |
| `timezone.changed` | Timezone is now set to %1 | La zona horo estas nun agordita al %1 |
| `timezone.failed` | Couldn't switch to %1 | Ne eblis ŝalti al %1 |
| `timezone.keep` | Keep current | Konservi nunan |
| `timezone.preview` | Your clock would change from %1 to %2. | Via horloĝo ŝanĝiĝus de %1 al %2. |
| `timezone.setTitle` | Set timezone | Agordi zonan horon |
| `timezone.suggest` | Switch to %1 time? | Ĉu ŝalti al tempo de %1? |
| `timezone.switch` | Switch timezone | Ŝanĝi horzonon |
| `transcode.done` | Transcoded to %1 %2 | Konvertis al %1 %2 |
| `transcode.pickInput` | Transcode picture or video | Konverti bildon aŭ videon |
| `transcode.qualityHigh` | high | alta |
| `transcode.qualityLow` | low | malalta |
| `transcode.qualityMedium` | medium | meza |
| `transcode.saved` | Saved and copied to clipboard. | Konservita kaj kopiita al tonubo. |
| `transcode.selectFormat` | Select format | Elektu formaton |
| `transcode.selectResolution` | Select resolution | Elektu rezolucion |
| `transcode.working` | Transcoding video… | Konvertado de video… |
| `transcode.workingBody` | %1 to %2 (%3) | %1 al %2 (%3) |
| `tui.commandPlaceholder` | %1 or %2 | %1 aŭ %2 |
| `tui.commandPrompt` | Launch Command>  | Lanĉa komando>  |
| `tui.iconPlaceholder` | See %1 or enter an installed icon name | Vidu %1 aŭ enigu nomon de instalita piktogramo |
| `tui.iconPrompt` | Icon URL/name>  | URL/nomo de piktogramo>  |
| `tui.intro` | Let's create a TUI shortcut you can start with the app launcher. | Ni kreu TUI- mallongigon, kiun vi povas starti per la aplikaĵlanĉilo. |
| `tui.namePlaceholder` | My TUI | Mia TUI |
| `tui.namePrompt` | Name>  | Nomo>  |
| `tui.removed` | TUI removed | TUI forigita |
| `tui.selectRemove` | Select TUI to remove | Elektu TUI-n por forigi |
| `tui.windowStyle` | Window style | Stilo de fenestro |
| `update.cannotStop` | You cannot stop the update once you start! | Vi ne povas haltigi la ĝisdatigon unufoe ĝi komenciĝis! |
| `update.connectPower` | Make sure you're connected to power or have a full battery | Certiĝu, ke vi estas konektita al la kurento aŭ havas plenan baterion |
| `update.continue` | Continue with update? | Daŭrigi ĝisdatigon? |
| `update.hyprlandReboot` | Hyprland has been updated. Reboot? | Hyprland estis ĝisdatigita. Rekomenci? |
| `update.kernelReboot` | Linux kernel has been updated. Reboot? | La Linuk-kerno estis ĝisdatigita. Rekomenci? |
| `update.ready` | Ready to update? | Preta por ĝisdatigi? |
| `update.rebootRequired` | Updates require reboot. Ready? | Ĝisdatigoj postulas rekomencon. Preta? |
| `update.removeOrphans` | one: Remove %1 orphaned package? / other: Remove %1 orphaned packages? | one: Forigi %1 orfanan pakaĵon? / other: Forigi %1 orfanajn pakaĵojn? |
| `update.whatsNew` | What's new: %1 | Kio estas nova: %1 |
| `update.failed` | Something went wrong during the update! | Io misfunkciis dum la ĝisdatigo! |
| `update.failedReview` | Please review the output above carefully, correct the error, and retry the update. | Bonvolu zorge kontroli la supran eligon, korekti la eraron kaj reprovi la ĝisdatigon. |
| `update.failedHelp` | If you need assistance, get help from the community at %1 | Se vi bezonas helpon, petu la komunumon ĉe %1 |
| `update.noSnapshot` | Continuing the update without a snapshot. | Daŭrigas la ĝisdatigon sen momentfoto. |
| `update.miseFailed` | Some mise tools could not be updated. Review the errors above and run %1 to retry. | Kelkaj mise-iloj ne povis esti ĝisdatigitaj. Kontrolu la suprajn erarojn kaj rulu %1 por reprovi. |
| `update.aurFailed` | Some AUR packages could not be updated. Review the errors above and run %1 to retry. | Kelkaj AUR-pakaĵoj ne povis esti ĝisdatigitaj. Kontrolu la suprajn erarojn kaj rulu %1 por reprovi. |
| `update.bootUnverified` | The update is not finished: its boot files did not pass verification (see above). Do not reboot until %1 completes. | La ĝisdatigo ne finiĝis: ĝiaj startigaj dosieroj ne pasis kontrolon (vidu supre). Ne rekomencu ĝis %1 finiĝas. |
| `update.cancelled` | Update cancelled | Ĝisdatigo nuligita |
| `update.needsFreeSpace` | You need at least %1 GiB free to safely update Omarchy. | Vi bezonas almenaŭ %1 GiB liberan por sekure ĝisdatigi Omarchy. |
| `update.alreadyRunning` | An Omarchy update is already running. | Ĝisdatigo de Omarchy jam rulas. |
| `update.pruneCache` | Prune package cache | Purigi pakaĵan kaŝmemoron |
| `update.pruneFailed` | Could not prune the package cache. | Ne eblis purigi la pakaĵan kaŝmemoron. |
| `update.devCheckout` | Update Omarchy dev checkout | Ĝisdatigi programistan kopion de Omarchy |
| `update.devCheckoutSkipped` | Skip Omarchy dev checkout update (current branch has no upstream) | Preterlasi ĝisdatigon de programista kopio de Omarchy (nuna branĉo ne havas alfluon) |
| `update.legacyMacHeading` | Legacy Omarchy Mac configuration detected: | Malnova agordo de Omarchy Mac detektita: |
| `update.legacyMacRepo` | Legacy repository [omarchy-aarch64] is still configured in %1; it can shadow [omarchy] or fail database sync. | Malnova deponejo [omarchy-aarch64] restas agordita en %1; ĝi povas kaŝi [omarchy] aŭ malsukcesigi datumbazan sinkronigon. |
| `update.legacyMacAurRepo` | Legacy Arch Linux ARM repository [aur] is still configured in %1; a dead mirror there can fail database sync. | Malnova deponejo [aur] de Arch Linux ARM restas agordita en %1; morta spegulo tie povas malsukcesigi datumbazan sinkronigon. |
| `update.legacyMacUsage` | [omarchy] is restricted to Usage = %1; package sync, installs, or upgrades from [omarchy] may not apply. | [omarchy] estas limigita al Usage = %1; pakaĵa sinkronigo, instaloj aŭ ĝisdatigoj el [omarchy] eble ne aplikiĝos. |
| `update.legacyMacGuide` | To move cleanly onto the official Apple Silicon install, follow: | Por pure transiri al la oficiala instalo por Apple Silicon, sekvu: |
| `update.signingKeys` | Update signing keys | Ĝisdatigi subskribajn ŝlosilojn |
| `update.waitingKeyringSync` | Waiting for %1 to finish before updating... | Atendante finon de %1 antaŭ ol ĝisdatigi... |
| `update.keyringSyncTimeout` | %1 is still running; retry once it finishes. | %1 ankoraŭ rulas; reprovu kiam ĝi finiĝos. |
| `update.repairingKeyring` | Repairing pacman keyring... | Riparante ŝlosilringon de pacman... |
| `update.keyringUnavailable` | Warning: skipping %1 in %2: no configured repository carries it | Averto: preterlasas %1 en %2: neniu agordita deponejo portas ĝin |
| `update.keysCorrect` | Keys are correct | Ŝlosiloj estas ĝustaj |
| `update.systemPackages` | Update system packages | Ĝisdatigi sistemajn pakaĵojn |
| `update.appleGraphics` | Swap Apple Silicon GPU drivers (%1 -> %2) | Interŝanĝi GPU-pelilojn de Apple Silicon (%1 -> %2) |
| `update.appleGraphicsUnavailable` | linux-aurora %1 requires %2, but they are unavailable in [omarchy] (stock %3 still installed). | linux-aurora %1 bezonas %2, sed ili ne disponeblas en [omarchy] (norma %3 restas instalita). |
| `update.appleGraphicsFailed` | Failed to swap stock %1 to %2 for linux-aurora %3. | Malsukcesis interŝanĝi norman %1 al %2 por linux-aurora %3. |
| `update.appleGraphicsGuidance` | Run %1 again before rebooting. | Rulu %1 denove antaŭ ol rekomenci. |
| `update.appleGraphicsRetry` | To retry the graphics swap manually, run %1. | Por reprovi la grafikan interŝanĝon permane, rulu %1. |
| `update.migrationsWaiting` | Waiting for pacman transaction to finish before running Omarchy migrations... | Atendante finon de pacman-transakcio antaŭ ol ruli Omarchy-migradojn... |
| `update.migrationsDeferred` | Pacman transaction is still running; Omarchy migrations will retry on next login. | Transakcio de pacman ankoraŭ rulas; Omarchy-migradoj reprovos ĉe la sekva ensaluto. |
| `update.migration` | Running migration (%1) | Rulanta migradon (%1) |
| `update.migrationDeferred` | Migration %1 is waiting for a package update; it and the migrations after it will run on the next update or login. | Migrado %1 atendas pakaĵan ĝisdatigon; ĝi kaj la postaj migradoj rulos ĉe la sekva ĝisdatigo aŭ ensaluto. |
| `update.orphans` | Orphan system packages | Orfaj sistemaj pakaĵoj |
| `update.orphansFound` | one: %1 orphaned package found. Re-run %2 in a terminal to review or remove it. / other: %1 orphaned packages found. Re-run %2 in a terminal to review or remove them. | one: %1 orfa pakaĵo trovita. Rerulu %2 en terminalo por kontroli aŭ forigi ĝin. / other: %1 orfaj pakaĵoj trovitaj. Rerulu %2 en terminalo por kontroli aŭ forigi ilin. |
| `update.keepingOrphans` | Keeping orphaned packages. | Konservas orfajn pakaĵojn. |
| `update.removingOrphans` | Removing orphan system packages | Forigante orfajn sistemajn pakaĵojn |
| `update.rebootLater` | %1 Run %2 when ready. | %1 Rulu %2 kiam vi pretas. |
| `update.restartingService` | Restarting %1 | Rekomencante %1 |
| `update.restartingShell` | Restarting shell | Rekomencante ŝelon |
| `update.pluginsReloaded` | All plugins have been reloaded | Ĉiuj kromprogramoj estas reŝargitaj |
| `update.mise` | Update mise tools | Ĝisdatigi mise-ilojn |
| `update.aur` | Update AUR packages | Ĝisdatigi AUR-pakaĵojn |
| `update.aurUnavailable` | AUR is unavailable (so skipping updates) | AUR ne disponeblas (do preterlasas ĝisdatigojn) |
| `update.aurSkippedRepo` | Skipping non-AUR foreign packages: %1 | Preterlasas ne-AUR fremdajn pakaĵojn: %1 |
| `update.bootNotVerified` | The boot files were not verified. This machine predates its platform's boot package; updates verify them once it is installed. | La startigaj dosieroj ne estis kontrolitaj. Ĉi tiu maŝino estas pli malnova ol la startiga pakaĵo de sia platformo; ĝisdatigoj kontrolos ilin post ĝia instalado. |
| `update.authExpired` | Sudo authorization expired during the update; re-authentication is required to continue. | Rajtigo de sudo eksvalidiĝis dum la ĝisdatigo; reaŭtentigo necesas por daŭrigi. |
| `update.authExpiredTitle` | Update needs your password | Ĝisdatigo bezonas vian pasvorton |
| `update.authExpiredBody` | Sudo authorization expired during the update. Return to the update terminal to continue. | Rajtigo de sudo eksvalidiĝis dum la ĝisdatigo. Revenu al la ĝisdatiga terminalo por daŭrigi. |
| `snapshot.noConfigs` | No Snapper configs found, so no snapshot was created. | Neniu agordo de Snapper trovita, do neniu momentfoto estis kreita. |
| `snapshot.configure` | Configure Snapper with: %1 | Agordu Snapper per: %1 |
| `snapshot.create` | Create system snapshot | Krei sisteman momentfoton |
| `snapshot.bootSelectable` | Snapshots can be selected during boot. | Momentfotoj povas esti elektitaj dum starto. |
| `snapshot.bootEntryFailed` | The snapshot was taken but its boot entry could not be built. | La momentfoto estis farita, sed ĝia startiga ero ne povis esti konstruita. |
| `snapshot.bootFromLimine` | Pick a snapshot from the Limine boot menu instead. | Elektu momentfoton el la startmenuo de Limine anstataŭe. |
| `snapshot.noBootEntry` | Snapshot %1 has no boot entry. | Momentfoto %1 ne havas startigan eron. |
| `snapshot.bootImageMissing` | The boot image of snapshot %1 is missing. | La startbildo de momentfoto %1 mankas. |
| `snapshot.bootNext` | The next boot starts snapshot %1. Changes made while it runs are discarded at the reboot after; restore it to keep it. | La sekva starto lanĉos momentfoton %1. Ŝanĝoj faritaj dum ĝi rulas estos forigitaj ĉe la posta rekomenco; restarigu ĝin por konservi ĝin. |
| `snapshot.rebootIntoConfirm` | Reboot into snapshot %1 now? | Ĉu rekomenci en momentfoton %1 nun? |
| `snapshot.nextReboot` | It happens at the next reboot. | Ĝi okazos ĉe la sekva rekomenco. |
| `snapshot.restoreWhich` | Restore which snapshot? | Kiun momentfoton restarigi? |
| `snapshot.restoreBackupExplain` | This puts back the system as it was before the last restore. | Ĉi tio remetas la sistemon kiel ĝi estis antaŭ la lasta restarigo. |
| `snapshot.restoreExplain` | Snapshot %1 becomes the system. The system as it is now is kept, and can be booted from the menu as "Before restore" to go back. Your home directory is not affected. | Momentfoto %1 fariĝas la sistemo. La nuna sistemo restas konservita kaj povas esti startigita el la menuo kiel "Before restore" por reveni. Via hejma dosierujo ne estas tuŝata. |
| `snapshot.restoreConfirm` | Restore? | Ĉu restarigi? |
| `snapshot.restoreReboot` | The restore happens while the machine restarts. Reboot now? | La restarigo okazas dum la maŝino rekomencas. Ĉu rekomenci nun? |
| `boot.notice.restored.title` | System snapshot %1 restored | Sistema momentfoto %1 restarigita |
| `boot.notice.restored.body` | Old system available under "Before restore" | La malnova sistemo disponeblas sub "Before restore" |
| `boot.notice.restoreFailed.title` | The snapshot restore failed | La restarigo de momentfoto malsukcesis |
| `boot.notice.restoreFailed.body` | Nothing changed: %1 | Nenio ŝanĝiĝis: %1 |
| `boot.runningSnapshot.title` | Running snapshot %1 | Rulanta momentfoto %1 |
| `boot.runningSnapshot.body` | Changes made now are discarded at the next reboot. Click to make this snapshot the system. | Ŝanĝoj faritaj nun estos forigitaj ĉe la sekva rekomenco. Alklaku por fari ĉi tiun momentfoton la sistemo. |
| `voice.installOffer` | Install the %1 voice? | Ĉu instali la voĉon %1? |
| `voice.installOfferSpeech` | Voice can hear and speak %1 after a %2 GB download. | Voĉo povas aŭdi kaj paroli %1 post elŝuto de %2 GB. |
| `voice.installOfferText` | Voice can hear %1 after a %2 GB download. Replies appear as text. | Voĉo povas aŭdi %1 post elŝuto de %2 GB. Respondoj aperas kiel teksto. |
| `voice.installAction` | Install | Instali |
| `voice.notNowAction` | Not now | Ne nun |
| `voice.installing` | Installing the %1 voice… | Instalante la voĉon %1… |
| `voice.installed` | The %1 voice is installed | La voĉo %1 estas instalita |
| `voice.installFailed` | Couldn't install the %1 voice | Ne eblis instali la voĉon %1 |
| `voice.fillerWait` | Give me a second. | Donu al mi sekundon. |
| `voice.fillerWorking` | On it. | Farante. |
| `voice.fillerCheck` | Let me check. | Lasu min kontroli. |
| `voice.cleanupDeferred` | The previous voice is still installed. Cleanup can be retried after it stops or is no longer in use. | La antaŭa voĉo ankoraŭ estas instalita. Purigado povas esti reprovita post kiam ĝi haltos aŭ ne plu estos uzata. |
| `voice.englishRecognitionOnly` | Voice can only recognize English right now. | Voĉo povas rekoni nur la anglan nuntempe. |
| `voice.error` | Error: %1 | Eraro: %1 |
| `voice.voiceChanged` | Switched to the %1 voice. | Ŝaltis al la voĉo %1. |
| `voice.voiceSample` | Hi, I'm Omarchy using the %1 voice. | Saluton, mi estas Omarchy uzanta la voĉon %1. |
| `voice.replyInterrupted` | I couldn't finish that reply. | Mi ne povis fini tiun respondon. |
| `voice.brainWarming` | The local voice brain is still getting ready. | La loka voĉcerbo ankoraŭ prepariĝas. |
| `voice.brainUnavailable` | No voice brain is available right now. | Neniu voĉcerbo disponeblas nun. |
| `voice.agentUnavailable` | Sorry, %1 couldn't answer that right now. | Pardonu, %1 ne povis respondi tion nun. |
| `voice.agentUnsupported` | Your default agent %1 doesn't support voice replies yet. | Via defaŭlta agento %1 ankoraŭ ne subtenas voĉajn respondojn. |
| `voice.agentNotReady` | Your default agent %1 isn't available for voice replies yet. | Via defaŭlta agento %1 ankoraŭ ne disponeblas por voĉaj respondoj. |
| `voice.speechUnavailable` | There is no speech model for %1. | Ne ekzistas parolmodelo por %1. |
| `voice.stopPhrases` | stop | haltu\|ĉesu |
| `voice.confirmHome` | your home folder | vian hejman dosierujon |
| `voice.confirmQuestion` | Are you sure you want to %1? Say yes to proceed. | Ĉu vi certas, ke vi volas %1? Diru jes por daŭrigi. |
| `voice.confirmAnswers` | yes\|yes please\|yes confirm\|confirm\|confirm it | jes\|jes bonvolu\|jes konfirmu\|konfirmu\|konfirmu ĝin |
| `voice.confirmCancelled` | I cancelled the command. | Mi nuligis la komandon. |
| `voice.confirmDeleteFolder` | delete the folder %1 | forigi la dosierujon %1 |
| `voice.confirmDeletePath` | delete %1 | forigi %1 |
| `voice.confirmDeleteMany` | delete %1 paths in %2 | forigi %1 vojojn en %2 |
| `voice.confirmDeleteFiles` | delete %1 files in %2 | forigi %1 dosierojn en %2 |
| `voice.confirmDeleteParents` | delete %1 and its empty parent folders | forigi %1 kaj ĝiajn malplenajn gepatrajn dosierujojn |
| `voice.confirmDeleteManyParents` | delete the listed paths and their empty parent folders | forigi la listigitajn vojojn kaj iliajn malplenajn gepatrajn dosierujojn |
| `voice.confirmAndMore` | %1 and more | %1 kaj pli |
| `voice.confirmFindDelete` | delete matching files in %1 | forigi kongruajn dosierojn en %1 |
| `voice.confirmFindRoots` | delete matching files across %1 locations | forigi kongruajn dosierojn tra %1 lokoj |
| `voice.confirmDisk` | overwrite the disk %1 | superskribi la diskon %1 |
| `voice.confirmManyDisks` | overwrite %1 disk targets | superskribi %1 diskajn celojn |
| `voice.confirmFormat` | format the disk %1 | formati la diskon %1 |
| `voice.confirmOverwrite` | overwrite %1 | superskribi %1 |
| `voice.confirmManyOverwrites` | overwrite %1 targets | superskribi %1 celojn |
| `voice.confirmGitClean` | delete untracked files with Git clean in %1 | forigi nesekvatajn dosierojn per Git clean en %1 |
| `voice.confirmGitReset` | discard changes with Git reset in %1 | forĵeti ŝanĝojn per Git reset en %1 |
| `voice.confirmPackages` | remove %1 packages | forigi %1 pakaĵojn |
| `voice.confirmPackage` | remove the package %1 | forigi la pakaĵon %1 |
| `voice.confirmTrash` | empty the trash | malplenigi la rubujon |
| `voice.confirmShutdown` | shut down | malŝalti |
| `voice.confirmLogout` | log out | elsaluti |
| `voice.confirmEndSession` | end the session for %1 | fini la seancon por %1 |
| `voice.confirmReboot` | reboot | rekomenci |
| `voice.confirmFirmware` | reboot into firmware setup | rekomenci en firmvarajn agordojn |
| `voice.confirmSuspend` | suspend the computer | dormigi la komputilon |
| `voice.confirmHibernate` | hibernate the computer | vintrodormigi la komputilon |
| `voice.confirmUnknown` | run this command | ruli ĉi tiun komandon |
| `weather.status` | %1  ·  Temp %2  ·  Wind %3 | %1  ·  Temp %2  ·  Vento %3 |
| `weather.unavailable` | Weather unavailable | Vetero nedisponebla |
| `webapp.iconPlaceholder` | Could not fetch favicon automatically. Enter PNG icon URL or icon name | Ne eblis aŭtomate akiri la favikon. Enigu URL de PNG-piktogramo aŭ nomon de piktogramo |
| `webapp.intro` | Let's create a new web app you can start with the app launcher. | Ni kreu novan retan aplikaĵon, kiun vi povas starti per la aplikaĵlanĉilo. |
| `webapp.namePlaceholder` | My favorite web app | Mia amata reta aplikaĵo |
| `webapp.removed` | Web app removed | Reta aplikaĵo forigita |
| `webapp.selectRemove` | Select web app to remove | Elektu retan aplikaĵon por forigi |
| `window.noSavedWidth` | No saved width found for %1 on workspace %2 | Neniu konservita larĝo trovita por %1 sur laborspaco %2 |
| `window.restoreWidthHint` | Restore using Super + Home on this workspace. | Restarigu per Super + Home sur ĉi tiu laborspaco. |
| `window.saveWidthHint` | Use Super + Alt + Home to save one for this workspace. | Uzu Super + Alt + Home por konservi unu por ĉi tiu laborspaco. |
| `window.savedWidth` | Saved width for %1 on workspace %2 | Konservita larĝo por %1 sur laborspaco %2 |
| `window.squareOff` | Disable single-window square aspect ratio | Malŝalti unufenestran kvadratan rati(on) |
| `window.squareOn` | Enable single-window square aspect ratio | Ŝalti unufenestran kvadratan rati(on) |
| `window.tiled` | Window tiled | Fenestro kahelita |
| `window.tiledHint` | Float it again using Super + T. | Reŝvebigu ĝin per Super + T. |
| `windowsVm.configuration` | Windows VM Configuration | Agordo de Windows-VM |
| `windowsVm.confirmRemove` | Remove Windows VM and delete all associated data? | Forigi Windows-VM kaj forviŝi ĉiujn rilatajn datumojn? |
| `windowsVm.coresHeader` | How many CPU cores would you like to allocate to Windows VM? | Kiom da CPU-kernoj vi volas asigni al la Windows-VM? |
| `windowsVm.coresPlaceholder` | Number of CPU cores (1-%1) | Nombro da CPU-kernoj (1-%1) |
| `windowsVm.diskHeader` | How much disk space would you like to give Windows VM? (64GB+ recommended) | Kiom da diskospaco vi volas doni al la Windows-VM? (rekomende 64GB+) |
| `windowsVm.failed` | Failed to start Windows VM | Ne eblis starti la Windows-VM |
| `windowsVm.passwordHeader` | Enter Windows password: | Enigu la pasvorton de Windows: |
| `windowsVm.passwordPlaceholder` | Password (Press enter to use default: %1) | Pasvorto (presu Enter por uzi la defaŭltan: %1) |
| `windowsVm.proceed` | Proceed with this configuration? | Daŭrigi kun ĉi tiu agordo? |
| `windowsVm.ramHeader` | How much RAM would you like to allocate to Windows VM? | Kiom da RAM vi volas asigni al la Windows-VM? |
| `windowsVm.usernameHeader` | Enter Windows username: | Enigu la uzantnomon de Windows: |
| `windowsVm.usernamePlaceholder` | Username (Press enter to use default: %1) | Uzantnomo (presu Enter por uzi la defaŭltan: %1) |

</details>

<details>
<summary>Left in English (13, for reference)</summary>

- `battery.durationHours`: %1h
- `battery.durationHoursMinutes`: %1h %2m
- `battery.durationMinutes`: %1m
- `capture.recordingDetails`: %1 · %2
- `capture.recordingLength`: %1:%2
- `capture.recordingLengthHours`: %1:%2:%3
- `capture.recordingSizeB`: %1 B
- `capture.recordingSizeGB`: %1 GB
- `capture.recordingSizeKB`: %1 KB
- `capture.recordingSizeMB`: %1 MB
- `reminder.durationMinutesSeconds`: %1m %2s
- `reminder.durationSeconds`: %1s
- `voice.modelMissing`: Omarchy Voice

</details>

## Keybinding descriptions (`keybindings.json`) — 189 keys

168 strings translated, 34 intentionally left in
English (brand names and technical tokens).

<details>
<summary>Translated strings</summary>

| Key | English | Esperanto |
| --- | --- | --- |
| `Activity` | Activity | Aktivaĵo |
| `Agent dialogue` | Agent dialogue | Agenta dialogo |
| `Agents` | Agents | Agentoj |
| `Background switcher` | Background switcher | Ŝaltilo de fono |
| `Bar panel %1` | Bar panel %1 | Panelo de stripo %1 |
| `Brightness down` | Brightness down | Malbriligi |
| `Brightness down precise` | Brightness down precise | Malbriligi iomete |
| `Brightness maximum` | Brightness maximum | Maksimuma heleco |
| `Brightness minimum` | Brightness minimum | Minimuma heleco |
| `Brightness up` | Brightness up | Briligi |
| `Brightness up precise` | Brightness up precise | Briligi iomete |
| `Browser (private)` | Browser (private) | Retumilo (privata) |
| `Calculator` | Calculator | Kalkulilo |
| `Calendar` | Calendar | Kalendaro |
| `Capture menu` | Capture menu | Menuo de kaptado |
| `Clear reminders` | Clear reminders | Vakigi memorigojn |
| `Clipboard manager` | Clipboard manager | Vaturilo de tonubo |
| `Close all windows` | Close all windows | Fermi ĉiujn fenestrojn |
| `Close window` | Close window | Fermi fenestron |
| `Color picker` | Color picker | Elektilo de koloro |
| `Control notifications with the keyboard` | Control notifications with the keyboard | Regi sciigojn per la klavaro |
| `Cycle power profile` | Cycle power profile | Ŝanĝi energiprofilon |
| `Cycle workspace layout` | Cycle workspace layout | Cikli aranĝon de laborspaco |
| `Cycle workspace layout back` | Cycle workspace layout back | Cikli aranĝon de laborspaco inverse |
| `Direct input for the terminal prefix` | Direct input for the terminal prefix | Direta enigo por la prefikso de la terminalo |
| `Disable touchpad` | Disable touchpad | Malŝalti tuŝpladon |
| `Dismiss all notifications` | Dismiss all notifications | Forigi ĉiujn sciigojn |
| `Dismiss last notification` | Dismiss last notification | Forigi lastan sciigon |
| `Dismiss, invoke, or focus last notification` | Dismiss, invoke, or focus last notification | Forigi, voki aŭ fokusigi lastan sciigon |
| `Display` | Display | Ekrano |
| `Editor` | Editor | Redaktilo |
| `Eject media` | Eject media | Eligi portan amaskontenon |
| `Email` | Email | Retpoŝto |
| `Enable touchpad` | Enable touchpad | Ŝalti tuŝpladon |
| `Expand window down` | Expand window down | Etendi fenestron malsupren |
| `Expand window down a little` | Expand window down a little | Etendi fenestron malsupren iomete |
| `Expand window down a lot` | Expand window down a lot | Etendi fenestron malsupren multe |
| `Expand window left` | Expand window left | Etendi fenestron maldekstren |
| `Expand window left a little` | Expand window left a little | Etendi fenestron maldekstren iomete |
| `Expand window left a lot` | Expand window left a lot | Etendi fenestron maldekstren multe |
| `Extract text (OCR) from screenshot` | Extract text (OCR) from screenshot | Eligi tekston (OCR) el ekrankopio |
| `File manager` | File manager | Dosieradministrilo |
| `File manager (cwd)` | File manager (cwd) | Dosieradministrilo (nun) |
| `Focus on above window` | Focus on above window | Fokusi supren fenestron |
| `Focus on below window` | Focus on below window | Fokusi malsupren fenestron |
| `Focus on left window` | Focus on left window | Fokusi maldekstran fenestron |
| `Focus on next monitor` | Focus on next monitor | Fokusi sekvan monitoron |
| `Focus on next window` | Focus on next window | Fokusi sekvan fenestron |
| `Focus on previous monitor` | Focus on previous monitor | Fokusi antaŭan monitoron |
| `Focus on previous window` | Focus on previous window | Fokusi antaŭan fenestron |
| `Focus on right window` | Focus on right window | Fokusi dekstran fenestron |
| `Former workspace` | Former workspace | Antaŭa laborspaco |
| `Full screen` | Full screen | Tuttplekse |
| `Full width` | Full width | Plena larĝo |
| `Hardware menu` | Hardware menu | Menuo de aparataro |
| `Keyboard backlight cycle` | Keyboard backlight cycle | Cikli klavaran dorslumon |
| `Keyboard brightness down` | Keyboard brightness down | Malbriligi klavaron |
| `Keyboard brightness up` | Keyboard brightness up | Briligi klavaron |
| `Lock system` | Lock system | Ŝlosi sistemon |
| `Make webcam overlay larger` | Make webcam overlay larger | Fari retokameran kovrilon pli granda |
| `Make webcam overlay smaller` | Make webcam overlay smaller | Fari retokameran kovrilon pli malgranda |
| `Minimize window to the dock` | Minimize window to the dock | Minimumigi fenestron al la doko |
| `Monitor scaling down` | Monitor scaling down | Malpliigi monitoran skalon |
| `Monitor scaling up` | Monitor scaling up | Pligrandigi monitoran skalon |
| `Move active window out of group` | Move active window out of group | Elmovi aktivan fenestron el grupo |
| `Move grouped window focus left` | Move grouped window focus left | Movi grupitan fokumon maldekstren |
| `Move grouped window focus right` | Move grouped window focus right | Movi grupitan fokumon dekstren |
| `Move window` | Move window | Movi fenestron |
| `Move window silently to workspace %1` | Move window silently to workspace %1 | Movi fenestron silente al laborspaco %1 |
| `Move window to Quake console` | Move window to Quake console | Movi fenestron al Quake-konzolo |
| `Move window to down monitor` | Move window to down monitor | Movi fenestron al malsupra monitoro |
| `Move window to group on bottom` | Move window to group on bottom | Movi fenestron al grupo malsupre |
| `Move window to group on left` | Move window to group on left | Movi fenestron al grupo maldekstre |
| `Move window to group on right` | Move window to group on right | Movi fenestron al grupo dekstre |
| `Move window to group on top` | Move window to group on top | Movi fenestron al grupo supre |
| `Move window to left monitor` | Move window to left monitor | Movi fenestron al maldekstra monitoro |
| `Move window to right monitor` | Move window to right monitor | Movi fenestron al dekstra monitoro |
| `Move window to scratchpad` | Move window to scratchpad | Movi fenestron al skraptablo |
| `Move window to up monitor` | Move window to up monitor | Movi fenestron al supra monitoro |
| `Move window to workspace %1` | Move window to workspace %1 | Movi fenestron al laborspaco %1 |
| `Move workspace to down monitor` | Move workspace to down monitor | Movi laborspacon al malsupra monitoro |
| `Move workspace to left monitor` | Move workspace to left monitor | Movi laborspacon al maldekstra monitoro |
| `Move workspace to right monitor` | Move workspace to right monitor | Movi laborspacon al dekstra monitoro |
| `Move workspace to up monitor` | Move workspace to up monitor | Movi laborspacon al supra monitoro |
| `Music` | Music | Muziko |
| `Mute` | Mute | Silentigi |
| `Mute microphone` | Mute microphone | Silentigi mikrofonon |
| `Network` | Network | Reto |
| `New email` | New email | Nova retpoŝto |
| `Next track` | Next track | Sekva kanto |
| `Next window in group` | Next window in group | Sekva fenestro en grupo |
| `Next workspace` | Next workspace | Sekva laborspaco |
| `Omarchy menu` | Omarchy menu | Menuo de Omarchy |
| `Open notification history` | Open notification history | Malfermi historian de sciigoj |
| `Pause` | Pause | Paŭzi |
| `Play` | Play | Ludi |
| `Pop window out (float & pin)` | Pop window out (float & pin) | Eligi fenestron (ŝveba kaj fiksita) |
| `Power` | Power | Energio |
| `Power menu` | Power menu | Menuo de energio |
| `Previous track` | Previous track | Antaŭa kanto |
| `Previous window in group` | Previous window in group | Antaŭa fenestro en grupo |
| `Previous workspace` | Previous workspace | Antaŭa laborspaco |
| `Reset zoom` | Reset zoom | Restarigi zomadon |
| `Resize window` | Resize window | Alĵusti grandecon de fenestro |
| `Restore window width` | Restore window width | Restarigi larĝecon de fenestro |
| `Reveal active window on top` | Reveal active window on top | Montri aktivan fenestron supre |
| `Save window width` | Save window width | Konservi larĝecon de fenestro |
| `Screenrecording with no audio` | Screenrecording with no audio | Ekranregistrado sen sono |
| `Scroll active workspace backward` | Scroll active workspace backward | Ruli aktivan laborspacon inverse |
| `Scroll active workspace forward` | Scroll active workspace forward | Ruli aktivan laborspacon antaŭen |
| `Select all` | Select all | Elekti ĉion |
| `Set reminder` | Set reminder | Agordi memorigon |
| `Share` | Share | Kunhavigi |
| `Show battery remaining` | Show battery remaining | Montri restantan baterion |
| `Show reminders` | Show reminders | Montri memorigojn |
| `Show time` | Show time | Montri tempon |
| `Shrink window left` | Shrink window left | Malgrandigi fenestron maldekstren |
| `Shrink window left a little` | Shrink window left a little | Malgrandigi fenestron maldekstren iomete |
| `Shrink window left a lot` | Shrink window left a lot | Malgrandigi fenestron maldekstren multe |
| `Shrink window up` | Shrink window up | Malgrandigi fenestron supren |
| `Shrink window up a little` | Shrink window up a little | Malgrandigi fenestron supren iomete |
| `Shrink window up a lot` | Shrink window up a lot | Malgrandigi fenestron supren multe |
| `Start dictation (push-to-talk)` | Start dictation (push-to-talk) | Komenci dikcion (prem-al-parolo) |
| `Stop dictation (push-to-talk)` | Stop dictation (push-to-talk) | Halti dikcion (prem-al-parolo) |
| `Swap window down` | Swap window down | Interŝanĝi fenestron malsupren |
| `Swap window to the left` | Swap window to the left | Interŝanĝi fenestron maldekstren |
| `Swap window to the right` | Swap window to the right | Interŝanĝi fenestron dekstren |
| `Swap window up` | Swap window up | Interŝanĝi fenestron supre |
| `Switch audio output` | Switch audio output | Ŝalti audian eligon |
| `Switch input language` | Switch input language | Ŝalti enigan lingvon |
| `Switch input language back` | Switch input language back | Ŝalti enigan lingvon inverse |
| `Switch media source` | Switch media source | Ŝalti fonton de amaskonteno |
| `Switch to group window %1` | Switch to group window %1 | Ŝalti al grupita fenestro %1 |
| `Switch to workspace %1` | Switch to workspace %1 | Ŝalti al laborspaco %1 |
| `Sync camera privacy` | Sync camera privacy | Sinkronigi kameraprivatigon |
| `System menu` | System menu | Menuo de sistemo |
| `Terminal` | Terminal | Terminumo |
| `Theme menu` | Theme menu | Menuo de etoso |
| `Tiled full screen` | Tiled full screen | Mosaika tutplekse |
| `Toggle Quake console` | Toggle Quake console | Ŝalteti Quake-konzolon |
| `Toggle agent workspace` | Toggle agent workspace | Ŝalteti agentan laborspacon |
| `Toggle dictation` | Toggle dictation | Ŝalteti dikcion |
| `Toggle full screen desktop` | Toggle full screen desktop | Ŝalteti tutpleksan labortablon |
| `Toggle laptop display` | Toggle laptop display | Ŝalteti ekranon de tekomejo |
| `Toggle laptop display mirroring` | Toggle laptop display mirroring | Ŝalteti speguladon de ekrano |
| `Toggle locking on idle` | Toggle locking on idle | Ŝalteti ŝlosadon dum nezaktivado |
| `Toggle menu` | Toggle menu | Ŝalteti menuon |
| `Toggle scratchpad` | Toggle scratchpad | Ŝalteti skraptablon |
| `Toggle silencing notifications` | Toggle silencing notifications | Ŝalteti silentigadon de sciigoj |
| `Toggle single-window square aspect` | Toggle single-window square aspect | Ŝalteti unufenestran kvadratan rati(on) |
| `Toggle top bar` | Toggle top bar | Ŝalteti supran stripon |
| `Toggle touchpad` | Toggle touchpad | Ŝalteti tuŝpladon |
| `Toggle transparency on a window` | Toggle transparency on a window | Ŝalteti transparentecon de fenestro |
| `Toggle weather` | Toggle weather | Ŝalteti veteron |
| `Toggle window floating/tiling` | Toggle window floating/tiling | Ŝalteti ŝveban/mosaikan reĝimon |
| `Toggle window gaps` | Toggle window gaps | Ŝalteti fenestrajn interspacojn |
| `Toggle window grouping` | Toggle window grouping | Ŝalteti grupadon de fenestroj |
| `Toggle window split` | Toggle window split | Ŝalteti dividon de fenestro |
| `Universal copy` | Universal copy | Universala kopiado |
| `Universal cut` | Universal cut | Universala tranĉo |
| `Universal paste` | Universal paste | Universala algluo |
| `Volume down` | Volume down | Malaltigi volumon |
| `Volume down precise` | Volume down precise | Malaltigi volumon iomete |
| `Volume up` | Volume up | Altigi volumon |
| `Volume up precise` | Volume up precise | Altigi volumon iomete |
| `World clock` | World clock | Mondaj horloĝo |
| `Zoom in` | Zoom in | Zomi enen |
| `Zoom in (JIS + key)` | Zoom in (JIS + key) | Zomi enen (JIS + klavo) |

</details>

<details>
<summary>Left in English (34, for reference)</summary>

- `Agent`: Agent
- `Amap`: Amap
- `Apps`: Apps
- `Audio`: Audio
- `Bilibili`: Bilibili
- `Bluetooth`: Bluetooth
- `Browser`: Browser
- `ChatGPT`: ChatGPT
- `DeepSeek`: DeepSeek
- `Docker`: Docker
- `Emojis`: Emojis
- `Google Maps`: Google Maps
- `Google Messages`: Google Messages
- `Google Photos`: Google Photos
- `Grok`: Grok
- `Herdr`: Herdr
- `Herdr keybindings`: Herdr keybindings
- `Keybindings`: Keybindings
- `Music TUI`: Music TUI
- `Obsidian`: Obsidian
- `Omawrite`: Omawrite
- `Passwords`: Passwords
- `Qwen`: Qwen
- `Screenrecording`: Screenrecording
- `Screenshot`: Screenshot
- `Signal`: Signal
- `Tmux`: Tmux
- `Tmux keybindings`: Tmux keybindings
- `Transcode`: Transcode
- `Weibo`: Weibo
- `WhatsApp`: WhatsApp
- `X`: X
- `X Post`: X Post
- `YouTube`: YouTube

</details>

## Totals

- Translated and needing review: **1727** strings
- Untranslated on purpose: brand names, technical tokens, Qt date patterns,
  and clock-format previews (where only weekday and month words translate,
  so most of those preview strings are effectively unchanged).
