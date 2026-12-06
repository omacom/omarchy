# Pag-troubleshoot

Ang kabanatang ito ay para kapag may sira. Hanapin ang sintomas mo sa ibaba. Para sa mga tanong na "paano ko...", tingnan [ang FAQ](51-faq.md).

Kung wala rito ang problema mo, patakbuhin ang `omarchy debug` sa isang terminal. Piliin ang _I-upload ang log_ at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Kung offline ka, piliin ang _I-save sa kasalukuyang direktoryo_ at ibahagi ang log kapag online ka na ulit.

## Pag-install at pagsisimula

### Hindi nag-bo-boot ang USB stick

I-off ang **Secure Boot** sa mga setting ng UEFI mo (ang screen ng firmware setup, na tinatawag ding BIOS) bago i-boot ang stick, pero iwanang naka-on ang **TPM 2.0**. Hindi makakapagsimula ang installer nang naka-on ang Secure Boot. Muli mong [ise-set up ang Secure Boot](49-security.md#secure-boot) kapag na-install na ang Omarchy. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Hindi ako makapag-type ng password ng disk sa pagsisimula

Malamang nasa Bluetooth na keyboard ka. Hindi maipasok ang password ng disk mula sa isa nito sa pagsisimula, tulad ng hindi mo magagamit ang Bluetooth na keyboard para pumasok sa BIOS sa isang PC. Gumamit ng keyboard na may cable o 2.4GHz na dongle. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Wala na ang Windows sa boot menu

Patakbuhin ang `omarchy boot backend` para makita kung aling bootloader ang mayroon ka. Sa `systemd-boot`, hawakan ang `Space` habang nagsisimula ang computer para ipakita ang menu, at kung hindi nakalista ang Windows, piliin na lang ang Windows Boot Manager mula sa sariling boot menu ng computer mo. Sa `limine`, patakbuhin ang `limine-scan` para idagdag ang Windows. Tingnan ang [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Humihingi ang Windows ng BitLocker recovery key

Nangyayari iyon kapag sinimulan ang Windows na may BitLocker mula sa boot menu ng Omarchy. Simulan ito mula sa sariling boot menu ng computer mo sa halip. Tingnan ang [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nabigo ang setup ng Secure Boot o nag-uulat ito ng error

Tingnan ang [talahanayan sa pag-troubleshoot ng Secure Boot](49-security.md#troubleshooting).

## Mga update

### Sinira ng isang update ang sistema ko

Mag-roll back sa snapshot na kinuha bago ang update: tingnan ang [mga snapshot ng sistema](48-system-snapshots.md). Kung hindi nito maayos, patakbuhin ang `omarchy debug`, piliin ang _I-upload ang log_, at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Bilang huling paraan, ibabalik ng `omarchy reinstall` ang bawat default na package at config, at papalitan nito ang sarili mong mga pagbabago sa config. Tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

## Pag-log in

### Tinatanggihan ang password ko sa pag-login o sudo

Malamang sampung beses mo itong na-type nang mali at na-lock out ka. Kusang mawawala ang lockout pagkatapos ng dalawang minuto.

Kung may isa ka pang administrator account, pindutin ang `Ctrl + Alt + F2` para mag-sign in dito sa isang text console at patakbuhin ang `sudo faillock --reset --user <your-username>`. Kung wala, hintayin munang mawala ang lockout bago subukan ulit.

### Tinatanggap ang password ko, pero bumabalik ako sa login screen

Maaaring pigilan ng isang sirang session environment file ang pagsisimula ng desktop kahit tama ang password mo. Lalo itong dapat tingnan pagkatapos i-edit ang `~/.config/uwsm/env.d/`.

Pindutin ang `Ctrl + Alt + F2`, mag-log in gamit ang normal mong username at password, at suriin ang user journal ng kasalukuyang boot:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Maghanap ng error na pinapangalanan ang isa sa mga environment file mo, tulad ng `bad substitution`, bago ang isang mensaheng hindi natagpuan ang env output mark. Ilipat ang file na iyon palabas ng `env.d` bago subukang mag-log in ulit. Halimbawa, kung pinapangalanan ng error ang `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Nilalaktawan ng UWSM, ang session manager na nagsisimula ng desktop, ang isang file na may syntax error, pero maaari pa ring pigilan ng isang fatal na error na lumalabas lang habang tumatakbo ang file, tulad ng `bad substitution`, ang pagsisimula ng desktop. Hindi inaayos ng pag-roll back ng snapshot ng sistema ang mga file na ito, dahil hindi niro-roll back ang `/home`.

Kapag makapag-log in ka na, ayusin ang naka-save na kopya bago ito ibalik. Hinuhuli ng `sh -n` ang mga syntax error nang hindi pinapatakbo ang file, pero hindi nito mahuhuli ang bawat error na nangyayari kapag na-source ito. Panatilihing bukas ang isang gumaganang terminal habang sinusubukan ang mga pagbabago.

### Hindi nagsisimula ang desktop, o masyadong kaunti ang memorya ng makina para rito

Ang Tiny ay Omarchy na tinanggal ang lahat maliban sa window manager. Makukuha mo ang Hyprland kasama ang mga hotkey mo at tunay na mga window, isang maliit na status bar na may mga workspace, orasan, at baterya, at isang maliit na launcher sa `Super + Space` na nagbubukas ng mga app at nagre-reboot o nagsa-shut down. Nananatiling naka-off ang top bar, mga panel, mga notification, at mga animation.

Gugustuhin mo ito sa dalawang kaso: bilang paraan para makabalik kapag ayaw bumukas ng buong desktop, o para patakbuhin ang isang makina na napakakaunti ang memorya (isang 2 GB na laptop, isang Raspberry Pi) o isang makinang dapat ibigay ang lahat ng memorya nito sa iisang trabaho, tulad ng isang lokal na modelo.

Para makapasok sa isang boot, kapag sira ang desktop:

1. Ilabas ang boot menu habang nagsisimula ang computer. Sa systemd-boot, hawakan ang `Space`. Sa Limine, pindutin ang anumang key sa sandaling lumabas ito. (Sinabi sa iyo ng `omarchy boot backend` kung alin ang mayroon ka, noong gumagana pa ang lahat; kung hindi mo alam, subukan ang dalawa.)
2. Sa systemd-boot, piliin ang _Tiny Omarchy_. Sa Limine, pindutin ang `e` sa entry ng Omarchy at idagdag ang `omarchy.tiny` sa dulo ng kernel command line.
3. Mag-log in, magbukas ng terminal, at ayusin ang sira. Buong desktop na ulit ang susunod na boot.

Para manatili sa Tiny hanggang sabihin mong hindi na:

1. Buksan ang System menu (`Super + Escape`), hawakan ang `Ctrl`, at ang _Reboot_ ay magiging _Mag-reboot sa Tiny_. O patakbuhin ang `omarchy system tiny on`.
2. Para bumalik, patakbuhin ang `omarchy system tiny off`, na magre-reboot papasok sa buong desktop.

Sinasabi sa iyo ng `omarchy system tiny status` kung alin ang kinaroroonan mo at kung alin ang magiging susunod na boot.

Ilang bagay ang naiiba ang paggana sa Tiny, dahil hindi tumatakbo ang mga bahaging karaniwang gumagawa nito:

- Ang pag-lock gamit ang `Super + Ctrl + L`, pagsasara ng takip, o pag-suspend ay nagsa-sign out sa iyo papunta sa login screen. Walang nagla-lock kapag naka-idle ang makina, pero sa isang laptop namamatay ang screen pagkatapos ng sampung minutong hindi nagta-type o hindi ginagalaw ang pointer (hindi binibilang ang pag-scroll, pag-click o pag-touch nang mag-isa), at binubuksan ito ulit ng anumang key. Pinapanatili itong bukas ng mga video at laro.
- Walang mga notification.
- Isine-set up ang Wi-Fi at Bluetooth mula sa terminal: `nmtui` para sa Wi-Fi, at `omarchy bluetooth start` para i-on ang Bluetooth bago mo gamitin ang `omarchy bluetooth`.
- Anumang bagay na maglalabas sana ng password prompt ay nangangailangan na lang ng `sudo` sa isang terminal.
- Binabago ang mga tema gamit ang `omarchy theme set`.

## Keyboard at display

### Huminto ang lahat ng Super hotkey ko

Sa ilang ASUS ROG at TUF na laptop, ang `Fn + Super` ay isang madaling makaligtaang chord na nagto-toggle ng firmware na Windows-key lock (para sa gaming para hindi ka umalis sa isang laro nang hindi sinasadya). Walang nagsasabi sa iyo sa screen na nangyari ito. Habang naka-on ang lock, wala talagang inilalabas ang Super, kaya humihinto lang ang bawat hotkey ng Omarchy na gumagamit ng Super, at mukhang nasira ang Hyprland.

Pindutin ang `Fn + Super` nang isang beses bago ka maghukay sa `~/.config/hypr/`, at kung hindi nito maibalik ang Super, pindutin ito ulit para hindi mo maiwanang naka-on ang lock. Hindi ito Fn-lock, na binabago lang kung ano ang ginagawa ng hanay ng F-key.

### Napakalaki ng ilang app sa display ko

Ang mga GTK at X11 na app ay nagsisimulang iginuhit para sa isang 2x na display. Kung nasa 1x na display ka, piliin ang 1x para rito sa display panel (`Super + Ctrl + D`), pagkatapos ay i-restart ang anumang app na napakalaki. Tingnan ang [mga monitor](34-monitors.md#when-some-apps-come-out-oversized).

Para sa Spotify, maaari mong gamitin ang `Ctrl + Minus` para paliitin ang UI (at `Ctrl + Plus` para palakihin ito).

## Hardware

### Gumagana ba ang lahat ng hardware ko?

Patakbuhin ang `omarchy rollcall` sa isang terminal. Sinusuri nito ang mga bagay na madalas nawawala sa bago o hindi pangkaraniwang hardware, at sinasabi para sa bawat isa kung pumasa, bumagsak, o nilaktawan, kasama ang dahilan:

| Pagsusuri | Pumapasa kapag |
| --- | --- |
| `wifi` | May driver ang Wi-Fi adapter at magagamit ito ng NetworkManager |
| `bluetooth` | May driver ang Bluetooth controller at naka-power ito |
| `audio-output` | Umaabot ang mga speaker o headphone sa sound system |
| `audio-input` | Umaabot din ang built-in na microphone (mga laptop) |
| `panel` | Nakakonekta ang built-in na screen (mga laptop) |
| `backlight` | Mase-set ang liwanag ng built-in na screen (mga laptop) |
| `touchpad` | Natutukoy ang built-in na touchpad (mga laptop) |
| `graphics` | Iginuguhit ng GPU ang desktop, hindi ng CPU |
| `battery` | Mababasa ang charge at kalusugan ng baterya |
| `services` | Walang nabigong serbisyo ng sistema |

Nilalaktawan ang hardware na wala ang makina mo, at ganoon din ang isang radio na ikaw mismo ang nag-off. Ang hardware na naroon nang walang gumaganang driver ay isang kabiguan.

Pangalanan ang mga pagsusuring patatakbuhin para ilan lang, tulad ng `omarchy rollcall wifi bluetooth`. Wala itong binabago at hindi ito nangangailangan ng password.

Iniiwan ng ulat ang anumang personal, tulad ng mga pangalan ng network, mga serial number, at username mo, kaya maaari mo itong idikit nang diretso sa isang [isyu sa GitHub](https://github.com/omacom/omarchy/issues) o sa #omarchy-help sa Discord.

### Biglang huminto ang Wi-Fi, Bluetooth, audio, o ang trackpad

Bago ka mag-reboot, subukang i-restart nang mag-isa ang pirasong may sala. Ang _Update > Hardware_ sa menu ng Omarchy (`Super + Space`) ay may Wi-Fi, Bluetooth, Audio, at Trackpad, at nililinaw ng pag-reload ng isa sa mga iyon ang karamihan ng mga sitwasyong "gumana ito limang minuto ang nakalipas": isang Bluetooth na headset na ayaw muling kumonekta, isang trackpad na namatay pagkatapos ng isang suspend, tunog na nawala kapag tinanggal mo ang isang monitor.

### Hindi tumutunog ang mga external speaker ko

Malamang dahil hindi sila naka-set bilang pangunahing output. I-click ang icon ng speaker sa kanang bahagi ng top bar, at bubuksan nito ang volume panel kung saan maaari mong piliin ang output device (at paghaluin din ang mga volume bawat app).

### Kakaiba ang tunog ng mga speaker ng laptop ko

Sa ilang laptop, awtomatikong naglalapat ang Omarchy ng isang speaker tuning na nagtutuwid sa frequency response ng mga built-in na speaker. Sinasabi sa iyo ng `omarchy audio tuning status` kung may aktibo sa makina mo, at ino-off ito ng `omarchy audio tuning off` kung mas gusto mong marinig ang mga speaker sa raw na tunog nila.

### Hindi maaasahan ang paggana ng suspend o hibernation

Hindi lahat ng hardware ay natutulog nang maayos. Maaari mong itago ang suspend gamit ang `omarchy toggle suspend` at alisin ang hibernation gamit ang `omarchy hibernation remove`. Tingnan ang [kapangyarihan, pagtulog, at hibernation](37-system-sleep.md).

### Hindi lumalabas ang camera sa Intel Mac ko

Dina-download ang firmware nito kapag online na ang Mac. Tingnan ang [ang FaceTime HD na camera](05-mac-support.md#the-facetime-hd-camera).

## Mga app

### Hindi lumalabas ang mga authorization prompt ng 1Password para sa SSH agent o CLI

May dalawang posibleng dahilan:

1. Naka-off ang hardware acceleration. Para lumabas ang rich na approval prompt, kailangang naka-on ang _Settings > Advanced > Use Hardware Acceleration_ sa 1Password. Nangangailangan ito ng reboot para magsimulang gumana.
2. Hindi mo pa nilulunsad ang 1Password mula nang mag-boot. Simulan ito, at lalabas ang mga prompt.

![Mga Advanced na setting ng 1Password na may naka-tick na Use Hardware Acceleration](images/troubleshooting-1password.webp)
