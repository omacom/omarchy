# Pag-troubleshoot

Ang kabanatang ito ay para sa mga panahong may nasira. Hanapin ang sintomas mo sa ibaba. Para sa mga tanong na "paano ko...", tingnan ang [FAQ](51-faq.md).

Kung wala rito ang problema mo, patakbuhin ang `omarchy debug` sa isang terminal. Piliin ang _Upload log_ at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Kung offline ka, piliin ang _Save in current directory_ at ibahagi ang log kapag online ka na ulit.

## Pag-install at pagsisimula

### Hindi nagbo-boot ang USB stick

I-off ang **Secure Boot** sa mga setting ng UEFI mo (ang firmware setup screen, na tinatawag ding BIOS) bago i-boot ang stick, pero iwanang naka-on ang **TPM 2.0**. Hindi makakapagsimula ang installer habang naka-on ang Secure Boot. [Ise-set up mo ulit ang Secure Boot](49-security.md#secure-boot) kapag na-install na ang Omarchy. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Hindi ko mai-type ang password sa disk sa pagsisimula

Malamang ay Bluetooth keyboard ang gamit mo. Hindi maipapasok mula sa isa nito ang password sa disk sa pagsisimula, tulad ng hindi mo magagamit ang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Gumamit ng keyboard na may cable o may 2.4GHz dongle. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Nawala ang Windows sa boot menu

Patakbuhin ang `omarchy boot backend` para makita kung aling bootloader ang mayroon ka. Sa `systemd-boot`, pindutin nang matagal ang `Space` habang nagsisimula ang computer para ipakita ang menu, at kung hindi nakalista ang Windows, piliin na lang ang Windows Boot Manager mula sa sariling boot menu ng computer mo. Sa `limine`, patakbuhin ang `limine-scan` para idagdag ang Windows. Tingnan ang [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Humihingi ang Windows ng BitLocker recovery key

Nangyayari iyon kapag sinimulan ang Windows na may BitLocker mula sa boot menu ng Omarchy. Simulan na lang ito mula sa sariling boot menu ng computer mo. Tingnan ang [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nabibigo o nag-uulat ng error ang pag-setup ng Secure Boot

Tingnan ang [talahanayan sa pag-troubleshoot ng Secure Boot](49-security.md#troubleshooting).

## Mga Update

### Nasira ng isang update ang system ko

Mag-roll back sa snapshot na kinuha bago ang update: tingnan ang [mga system snapshot](48-system-snapshots.md). Kung hindi nito maayos, patakbuhin ang `omarchy debug`, piliin ang _Upload log_, at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Bilang huling paraan, ibabalik ng `omarchy reinstall` ang bawat default na package at config, at papalitan nito ang sarili mong mga pagbabago sa config. Tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

## Pag-log in

### Tinatanggihan ang password ko sa login o sudo

Malamang ay sampung beses mo itong nai-type nang mali at na-lock out ka. Kusang mawawala ang lockout pagkalipas ng dalawang minuto.

Kung mayroon kang ibang administrator account, pindutin ang `Ctrl + Alt + F2` para mag-sign in dito sa isang text console at patakbuhin ang `sudo faillock --reset --user <your-username>`. Kung wala, hintayin munang mawala ang lockout bago subukan ulit.

### Tinatanggap ang password ko, pero bumabalik ako sa login screen

Maaaring pigilan ng nasirang session environment file ang pagsisimula ng desktop kahit tama ang password mo. Lalo itong sulit tingnan pagkatapos i-edit ang `~/.config/uwsm/env.d/`.

Pindutin ang `Ctrl + Alt + F2`, mag-log in gamit ang normal mong username at password, at suriin ang user journal ng kasalukuyang boot:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Maghanap ng error na pinapangalanan ang isa sa mga environment file mo at ilipat ang file na iyon palabas ng `env.d` bago subukang mag-log in ulit. Halimbawa, kung pinapangalanan ng error ang `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Maaaring pigilan ng isang fatal error habang tumatakbo ang isang override ang pagsisimula ng desktop. Iniiwan ng pag-roll back sa system snapshot ang mga file na ito sa `/home` kung ano sila.

Kapag nakapag-log in ka na, ayusin ang naka-save na kopya bago ito ibalik. Nahuhuli ng `bash -n` ang mga syntax error nang hindi pinapatakbo ang file. Panatilihing bukas ang isang gumaganang terminal habang sinusubukan ang mga pagbabago.

### Hindi nagsisimula ang desktop, o kulang ang memory ng machine para rito

Ang Tiny ay Omarchy na tinanggalan ng lahat maliban sa window manager. Makukuha mo ang Hyprland kasama ang mga hotkey mo at mga tunay na window, isang maliit na status bar na may mga workspace, orasan, at baterya, at isang maliit na launcher sa `Super + Space` na nagbubukas ng mga app at nagre-reboot o nagsha-shut down. Mananatiling naka-off ang top bar, mga panel, mga notification, at mga animation.

Gugustuhin mo ito sa dalawang kaso: bilang paraan para makapasok ulit kapag ayaw bumukas ng buong desktop, o para patakbuhin ang isang machine na napakaliit ng memory (isang 2 GB na laptop, isang Raspberry Pi) o isang machine na dapat ibigay ang lahat ng memory nito sa iisang trabaho, tulad ng isang local model.

Para makapasok sa isang boot lang, kapag sira ang desktop:

1. Ilabas ang boot menu habang nagsisimula ang computer. Sa systemd-boot, pindutin nang matagal ang `Space`. Sa Limine, pindutin ang anumang key sa sandaling lumabas ito. (Sinabi sa iyo ng `omarchy boot backend` kung alin ang mayroon ka, noong gumagana pa ang lahat; kung hindi mo alam, subukan ang dalawa.)
2. Sa systemd-boot, piliin ang _Tiny Omarchy_. Sa Limine, pindutin ang `e` sa entry ng Omarchy at idagdag ang `omarchy.tiny` sa dulo ng kernel command line.
3. Mag-log in, magbukas ng terminal, at ayusin kung ano ang sira. Buong desktop na ulit ang susunod na boot.

Para manatili sa Tiny hanggang sabihin mong hindi na:

1. Buksan ang System menu (`Super + Escape`), pindutin nang matagal ang `Ctrl`, at magiging _Reboot into Tiny_ ang _Reboot_. O patakbuhin ang `omarchy system tiny on`.
2. Para bumalik, patakbuhin ang `omarchy system tiny off`, na magre-reboot papunta sa buong desktop.

Sinasabi sa iyo ng `omarchy system tiny status` kung alin ang kinaroroonan mo at kung alin ang magiging susunod na boot.

Ilang bagay ang naiiba ang paggana sa Tiny, dahil hindi tumatakbo ang mga bahaging karaniwang gumagawa ng mga iyon:

- Ang pag-lock gamit ang `Super + Ctrl + L`, pagsasara ng takip, o pag-suspend ay magsa-sign out sa iyo papunta sa login screen. Walang nagla-lock kapag naka-idle lang ang machine, pero sa isang laptop ay mamamatay ang screen pagkalipas ng sampung minutong walang pagta-type o paggalaw ng pointer (hindi sapat ang pag-scroll, pag-click o pag-touch nang mag-isa), at bubuksan ito ulit ng anumang key. Pinapanatili itong bukas ng mga video at game.
- Walang mga notification.
- Sinese-set up ang Wi-Fi at Bluetooth mula sa terminal: `nmtui` para sa Wi-Fi, at `omarchy bluetooth start` para i-on ang Bluetooth bago mo gamitin ang `omarchy bluetooth`.
- Ang anumang karaniwang maglalabas ng password prompt ay nangangailangan na lang ng `sudo` sa isang terminal.
- Binabago ang mga theme gamit ang `omarchy theme set`.

## Keyboard at display

### Tumigil sa paggana ang lahat ng Super hotkey ko

Sa ilang ASUS ROG at TUF na laptop, ang `Fn + Super` ay isang chord na madaling makaligtaan at nagpapalit ng firmware Windows-key lock (ginawa para sa paglalaro para hindi ka aksidenteng makalabas sa isang game). Walang nagsasabi sa iyo sa screen na nangyari ito. Habang naka-on ang lock, walang nilalabas ang Super, kaya tumitigil lang ang bawat hotkey ng Omarchy na gumagamit ng Super, at mukhang nasira ang Hyprland.

Pindutin ang `Fn + Super` nang isang beses bago ka maghalungkat sa `~/.config/hypr/`, at kung hindi nito ibalik ang Super, pindutin ito ulit para hindi mo maiwanang naka-on ang lock. Hindi ito Fn-lock, na binabago lang kung ano ang ginagawa ng hanay ng F-key.

### Masyadong malaki o masyadong maliit ang ilang app sa display ko

Nagbabahagi ang mga GTK at X11 app ng iisang scale sa lahat ng display. Kapag maraming screen ang nakakonekta, maaaring magmukhang maliit ang mga app sa mas siksik na isa. Kung masyadong malaki ang mga app, tingnan kung may `GDK_SCALE` override sa `~/.config/hypr/monitors.lua`. Pumili ng scale para sa display mo sa display panel (`Super + Ctrl + D`) at i-restart ang mga apektadong app. Tingnan ang [mga monitor](34-monitors.md#when-some-apps-come-out-oversized).

Para sa Spotify, maaari mong gamitin ang `Ctrl + Minus` para paliitin ang UI (at ang `Ctrl + Plus` para palakihin ito).

## Hardware

### Gumagana ba ang lahat ng hardware ko?

Patakbuhin ang `omarchy rollcall` sa isang terminal. Sinusuri nito ang mga bagay na madalas nawawala sa bago o hindi pangkaraniwang hardware, at nagsasabi ng pass, fail, o skip para sa bawat isa, kasama ang dahilan:

| Check | Pumapasa kapag |
| --- | --- |
| `wifi` | May driver ang Wi-Fi adapter at magagamit ito ng NetworkManager |
| `bluetooth` | May driver ang Bluetooth controller at naka-power ito |
| `audio-output` | Naaabot ng mga speaker o headphone ang sound system |
| `audio-input` | Naaabot din ito ng built-in na microphone (mga laptop) |
| `panel` | Nakakonekta ang built-in na screen (mga laptop) |
| `backlight` | Mai-set ang brightness ng built-in na screen (mga laptop) |
| `touchpad` | Natukoy ang built-in na touchpad (mga laptop) |
| `graphics` | GPU ang gumuguhit sa desktop, hindi CPU |
| `battery` | Mababasa ang charge at health ng baterya |
| `services` | Walang system service na nabigo |

Nilalaktawan ang hardware na wala ang machine mo, pati ang radyo na ikaw mismo ang nag-off. Ang hardware na naroon pero walang gumaganang driver ay isang kabiguan.

Pangalanan ang mga check para patakbuhin lang ang ilan, tulad ng `omarchy rollcall wifi bluetooth`. Wala itong binabago at hindi ito nangangailangan ng password.

Iniiwan ng ulat ang anumang personal, tulad ng mga pangalan ng network, mga serial number, at username mo, kaya maaari mo itong idikit nang diretso sa isang [GitHub issue](https://github.com/omacom/omarchy/issues) o sa #omarchy-help sa Discord.

### Tumigil lang sa paggana ang Wi-Fi, Bluetooth, audio, o trackpad

Bago ka mag-reboot, subukang i-restart nang mag-isa ang nasirang bahagi. Ang _Update > Hardware_ sa menu ng Omarchy (`Super + Space`) ay may Wi-Fi, Bluetooth, Audio, at Trackpad, at nililinaw ng pag-reload ng isa sa mga iyon ang karamihan ng mga sitwasyong "gumagana ito limang minuto lang ang nakalipas": isang Bluetooth headset na ayaw kumonekta ulit, isang trackpad na namatay pagkatapos ng suspend, tunog na nawala noong tinanggal mo ang isang monitor.

### Hindi tumutugtog ang mga external speaker ko

Malamang ay dahil hindi sila naka-set bilang pangunahing output. I-click ang icon ng speaker sa kanang bahagi ng top bar, at bubuksan nito ang volume panel kung saan maaari mong piliin ang output device (at ihalo rin ang volume ng bawat app).

### Kakaiba ang tunog ng mga laptop speaker ko

Sa ilang laptop, kusang naglalapat ang Omarchy ng speaker tuning na nagwawasto sa frequency response ng mga built-in na speaker. Sinasabi sa iyo ng `omarchy audio tuning status` kung may aktibo sa machine mo, at inio-off ito ng `omarchy audio tuning off` kung mas gusto mong marinig ang mga speaker nang hilaw.

### Hindi maaasahan ang paggana ng suspend o hibernation

Hindi lahat ng hardware ay mahusay matulog. Maaari mong itago ang suspend gamit ang `omarchy toggle suspend` at alisin ang hibernation gamit ang `omarchy hibernation remove`. Tingnan ang [power, sleep at hibernation](37-system-sleep.md).

### Hindi lumalabas ang camera ng Intel Mac ko

Dina-download ang firmware nito kapag online na ang Mac. Tingnan ang [ang FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera).

## Mga App

### Hindi lumalabas ang mga authorization prompt ng 1Password para sa SSH agent o CLI

May dalawang posibleng dahilan:

1. Naka-off ang hardware acceleration. Para lumabas ang rich approval prompt, kailangang naka-on ang _Settings > Advanced > Use Hardware Acceleration_ sa 1Password. Nangangailangan ito ng reboot para magsimulang gumana.
2. Hindi mo pa nailulunsad ang 1Password mula nang mag-boot. Simulan ito, at lalabas ang mga prompt.

![Mga Advanced setting ng 1Password na naka-tick ang Use Hardware Acceleration](images/troubleshooting-1password.webp)
