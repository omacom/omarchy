# Pag-troubleshoot

Para ito kapag may sira. Hanapin ang sintomas mo sa ibaba. Para sa mga tanong na "paano ko...", tingnan ang [FAQ](51-faq.md).

Kung wala rito ang problema mo, patakbuhin ang `omarchy debug` sa terminal. Piliin ang _I-upload ang log_ at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Kung offline ka, piliin ang _I-save sa kasalukuyang directory_ at ibahagi ang log kapag online ka na ulit.

## Pag-install at pagsisimula

### Ayaw mag-boot ng USB stick

I-off ang **Secure Boot** sa mga setting ng UEFI mo (ang screen ng firmware setup, na tinatawag ding BIOS) bago i-boot ang stick, pero iwanang naka-on ang **TPM 2.0**. Hindi makakapagsimula ang installer habang naka-on ang Secure Boot. [I-se-set up mo ulit ang Secure Boot](49-security.md#secure-boot) kapag na-install na ang Omarchy. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Hindi ko mai-type ang password ng disk sa pagsisimula

Malamang Bluetooth keyboard ang gamit mo. Hindi maipasok ang password ng disk mula sa isa nito sa pagsisimula, tulad ng hindi mo magagamit ang Bluetooth keyboard para pasukin ang BIOS sa isang PC. Gumamit ng keyboard na may cable o may 2.4GHz dongle. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Nawala ang Windows sa boot menu

Patakbuhin ang `omarchy boot backend` para makita kung anong bootloader ang mayroon ka. Sa `systemd-boot`, pindutin nang matagal ang `Space` habang nagsisimula ang computer para ipakita ang menu, at kung hindi nakalista ang Windows, piliin na lang ang Windows Boot Manager mula sa sariling boot menu ng computer mo. Sa `limine`, patakbuhin ang `limine-scan` para idagdag ang Windows. Tingnan ang [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Humihingi ang Windows ng BitLocker recovery key

Nangyayari iyan kapag sinimulan ang Windows na may BitLocker mula sa boot menu ng Omarchy. Simulan ito mula sa sariling boot menu ng computer mo. Tingnan ang [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nabigo o may error ang pag-setup ng Secure Boot

Tingnan ang [talahanayan ng pag-troubleshoot ng Secure Boot](49-security.md#troubleshooting).

## Mga update

### Sinira ng isang update ang system ko

Bumalik sa snapshot na kinuha bago ang update: tingnan ang [mga snapshot ng system](48-system-snapshots.md). Kung hindi nito maayos, patakbuhin ang `omarchy debug`, piliin ang _I-upload ang log_, at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Bilang huling paraan, ibabalik ng `omarchy reinstall` ang bawat default na package at config, at papalitan nito ang sarili mong mga pagbabago sa config. Tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

## Pag-log in

### Tinatanggihan ang password ko sa pag-login o sa sudo

Malamang sampung beses mo itong nailagay nang mali at na-lock out ka. Kusang mawawala ang lockout pagkatapos ng dalawang minuto.

Kung may isa ka pang administrator account, pindutin ang `Ctrl + Alt + F2` para mag-sign in dito sa isang text console at patakbuhin ang `sudo faillock --reset --user <your-username>`. Kung wala, hintayin munang mawala ang lockout bago sumubok ulit.

### Tinatanggap ang password ko, pero bumabalik ako sa login screen

Maaaring pigilan ng isang sirang session environment file ang pagsisimula ng desktop kahit tama ang password mo. Lalo itong dapat tingnan pagkatapos mong i-edit ang `~/.config/uwsm/env.d/`.

Pindutin ang `Ctrl + Alt + F2`, mag-log in gamit ang normal mong username at password, at tingnan ang user journal ng kasalukuyang boot:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Maghanap ng error na nagpapangalan sa isa sa mga environment file mo, tulad ng `bad substitution`, bago ang mensaheng hindi nakita ang env output mark. Ilipat ang file na iyon palabas ng `env.d` bago subukang mag-log in ulit. Halimbawa, kung pinapangalanan ng error ang `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Lalaktawan ng UWSM, ang session manager na nagsisimula ng desktop, ang file na may syntax error, pero maaari pa ring pigilan ng isang fatal error na lumalabas lang habang tumatakbo ang file, tulad ng `bad substitution`, ang pagsisimula ng desktop. Hindi inaayos ng pag-rollback ng system snapshot ang mga file na ito, dahil hindi niro-rollback ang `/home`.

Kapag nakapag-log in ka na, ayusin ang na-save na kopya bago ito ibalik. Nahuhuli ng `sh -n` ang mga syntax error nang hindi pinapatakbo ang file, pero hindi nito nahuhuli ang bawat error na nangyayari kapag na-source ito. Panatilihing bukas ang isang gumaganang terminal habang sinusubukan ang mga pagbabago.

### Ayaw magsimula ng desktop, o kulang ang memory ng machine para dito

Ang Tiny ay Omarchy na inalis ang lahat maliban sa window manager. Makukuha mo ang Hyprland kasama ang mga hotkey mo at totoong mga window, isang maliit na status bar na may mga workspace, orasan, at baterya, at isang maliit na launcher sa `Super + Space` na nagbubukas ng mga app at nagre-reboot o nagsha-shutdown. Mananatiling naka-off ang top bar, mga panel, mga notification, at mga animation.

Gugustuhin mo ito sa dalawang sitwasyon: bilang paraan para makapasok ulit kapag ayaw bumukas ng buong desktop, o para patakbuhin ang isang machine na napakaliit ng memory (isang 2 GB na laptop, isang Raspberry Pi) o isang machine na dapat ibigay ang lahat ng memory nito sa iisang trabaho, tulad ng isang local model.

Para makapasok sa isang boot, kapag sira ang desktop:

1. Ilabas ang boot menu habang nagsisimula ang computer. Sa systemd-boot, pindutin nang matagal ang `Space`. Sa Limine, pindutin ang anumang key sa sandaling lumabas ito. (Sinabi sa iyo ng `omarchy boot backend` kung alin ang mayroon ka, noong gumagana pa ang lahat; kung hindi mo alam, subukan ang dalawa.)
2. Sa systemd-boot, piliin ang _Tiny Omarchy_. Sa Limine, pindutin ang `e` sa entry ng Omarchy at idagdag ang `omarchy.tiny` sa dulo ng kernel command line.
3. Mag-log in, magbukas ng terminal, at ayusin ang sira. Buong desktop na ulit ang susunod na boot.

Para manatili sa Tiny hanggang sabihin mong hindi na:

1. Buksan ang System menu (`Super + Escape`), pindutin nang matagal ang `Ctrl`, at magiging _I-reboot sa Tiny_ ang _I-reboot_. O patakbuhin ang `omarchy system tiny on`.
2. Para bumalik, patakbuhin ang `omarchy system tiny off`, na magre-reboot sa buong desktop.

Sinasabi sa iyo ng `omarchy system tiny status` kung alin ang kinaroroonan mo at kung alin ang magiging susunod na boot.

Ilang bagay ang naiiba ang paggana sa Tiny, dahil hindi tumatakbo ang mga bahaging karaniwang gumagawa nito:

- Ang pag-lock gamit ang `Super + Ctrl + L`, pagsara ng takip, o pag-suspend ay magsa-sign out sa iyo papunta sa login screen. Walang nagla-lock kapag naka-idle lang ang machine.
- Walang mga notification.
- Sineset up ang Wi-Fi at Bluetooth mula sa terminal: `nmtui` para sa Wi-Fi, at `omarchy bluetooth start` para i-on ang Bluetooth bago mo gamitin ang `omarchy bluetooth`.
- Ang anumang maglalabas sana ng password prompt ay nangangailangan na lang ng `sudo` sa terminal.
- Binabago ang mga theme gamit ang `omarchy theme set`.

## Keyboard at display

### Tumigil ang lahat ng Super hotkey ko

Sa ilang ASUS ROG at TUF laptop, ang `Fn + Super` ay isang chord na madaling makaligtaan na nagto-toggle ng firmware Windows-key lock (para sa gaming para hindi ka aksidenteng makaalis sa isang laro). Walang anumang nasa screen ang magsasabi sa iyong nangyari ito. Habang naka-on ang lock, walang anumang inilalabas ang Super, kaya tumitigil lang ang bawat hotkey ng Omarchy na gumagamit ng Super, at magmumukhang nasira ang Hyprland.

Pindutin ang `Fn + Super` nang isang beses bago ka maghalungkat sa `~/.config/hypr/`, at kung hindi nito maibalik ang Super, pindutin itong muli para hindi mo maiwanang naka-on ang lock. Hindi ito Fn-lock, na binabago lang kung ano ang ginagawa ng hanay ng F-key.

### Malalaki ang ilang app sa display ko

Nagsisimula ang mga GTK at X11 app na iginuhit para sa isang 2x display. Kung nasa 1x display ka, piliin ang 1x para dito sa display panel (`Super + Ctrl + D`), pagkatapos ay i-restart ang anumang app na napakalaki. Tingnan ang [mga monitor](34-monitors.md#when-some-apps-come-out-oversized).

Para sa Spotify, magagamit mo ang `Ctrl + Minus` para paliitin ang UI (at `Ctrl + Plus` para palakihin ito).

## Hardware

### Gumagana ba ang lahat ng hardware ko?

Patakbuhin ang `omarchy rollcall` sa terminal. Sinusuri nito ang mga bagay na madalas nawawala sa bago o hindi pangkaraniwang hardware, at sinasabi para sa bawat isa kung pass, fail, o skip, kasama ang dahilan:

| Pagsusuri | Pumapasa kapag |
| --- | --- |
| `wifi` | May driver ang Wi-Fi adapter at magagamit ito ng NetworkManager |
| `bluetooth` | May driver ang Bluetooth controller at naka-power ito |
| `audio-output` | Umaabot ang mga speaker o headphone sa sound system |
| `audio-input` | Ganoon din ang built-in na mikropono (mga laptop) |
| `panel` | Nakakonekta ang built-in na screen (mga laptop) |
| `backlight` | Maseset ang liwanag ng built-in na screen (mga laptop) |
| `touchpad` | Natutukoy ang built-in na touchpad (mga laptop) |
| `graphics` | Iginuguhit ang desktop ng GPU, hindi ng CPU |
| `battery` | Nababasa ang charge at kalusugan ng baterya |
| `services` | Walang nabigong system service |

Nilalaktawan ang hardware na wala ang machine mo, ganoon din ang isang radyo na ikaw mismo ang nag-off. Ang hardware na naroon pero walang gumaganang driver ay isang kabiguan.

Pangalanan ang mga pagsusuring patatakbuhin para ilan lang ang gawin, tulad ng `omarchy rollcall wifi bluetooth`. Wala itong binabago at hindi ito nangangailangan ng password.

Iniiwan ng ulat ang anumang personal, tulad ng mga pangalan ng network, mga serial number, at username mo, kaya maaari mo itong idikit nang diretso sa isang [isyu sa GitHub](https://github.com/omacom/omarchy/issues) o sa #omarchy-help sa Discord.

### Biglang tumigil ang Wi-Fi, Bluetooth, audio, o trackpad

Bago ka mag-reboot, subukang i-restart nang mag-isa ang bahaging may problema. Ang _Update > Hardware_ sa menu ng Omarchy (`Super + Space`) ay may Wi-Fi, Bluetooth, Audio, at Trackpad, at naaayos ng pag-reload ng isa sa mga ito ang karamihan ng mga sitwasyong "gumagana limang minuto pa lang ang nakalipas": isang Bluetooth headset na ayaw kumonektang muli, isang trackpad na namatay pagkatapos ng isang suspend, tunog na nawala noong nag-unplug ka ng isang monitor.

### Hindi tumutugtog ang mga external speaker ko

Malamang dahil hindi sila nakaset bilang pangunahing output. I-click ang icon ng speaker sa kanang bahagi ng top bar, at bubuksan nito ang volume panel kung saan maaari mong piliin ang output device (at ihalo rin ang volume ng bawat app).

### Kakaiba ang tunog ng mga speaker ng laptop ko

Sa ilang laptop, awtomatikong naglalapat ang Omarchy ng isang speaker tuning na nagwawasto sa frequency response ng mga built-in na speaker. Sinasabi sa iyo ng `omarchy audio tuning status` kung may aktibo sa machine mo, at ino-off ito ng `omarchy audio tuning off` kung mas gusto mong marinig ang mga speaker nang hilaw.

### Hindi maaasahan ang paggana ng suspend o hibernation

Hindi lahat ng hardware ay mahusay matulog. Maaari mong itago ang suspend gamit ang `omarchy toggle suspend` at alisin ang hibernation gamit ang `omarchy hibernation remove`. Tingnan ang [power, pagtulog at hibernation](37-system-sleep.md).

### Hindi lumalabas ang camera sa Intel Mac ko

Dina-download ang firmware nito kapag online na ang Mac. Tingnan ang [ang FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera).

## Mga app

### Hindi lumalabas ang mga authorization prompt ng 1Password para sa SSH agent o CLI

May dalawang posibleng dahilan:

1. Naka-off ang hardware acceleration. Para lumabas ang rich approval prompt, kailangang naka-on ang _Settings > Advanced > Use Hardware Acceleration_ sa 1Password. Nangangailangan ito ng reboot para magsimulang gumana.
2. Hindi mo pa nailulunsad ang 1Password mula nang mag-boot. Simulan ito, at lalabas ang mga prompt.

![Mga Advanced setting ng 1Password na may naka-tick na Use Hardware Acceleration](images/troubleshooting-1password.webp)
