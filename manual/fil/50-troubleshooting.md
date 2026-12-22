# Pag-troubleshoot

Ang kabanatang ito ay para sa oras na may sira ang isang bagay. Hanapin ang sintomas mo sa ibaba. Para sa mga tanong na "paano ko...", tingnan ang [FAQ](51-faq.md).

Kung wala rito ang problema mo, patakbuhin ang `omarchy debug` sa isang terminal. Piliin ang _Upload log_ at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Kung offline ka, piliin ang _Save in current directory_ at ibahagi ang log kapag online ka na ulit.

## Pag-install at pagsisimula

### Hindi nagbu-boot ang USB stick

Patayin ang **Secure Boot** sa mga setting ng UEFI mo (ang screen ng firmware setup, na tinatawag ding BIOS) bago i-boot ang stick, pero iwanang nakabukas ang **TPM 2.0**. Hindi makakapagsimula ang installer habang nakabukas ang Secure Boot. Maaari mong [i-set up muli ang Secure Boot](49-security.md#secure-boot) kapag nai-install na ang Omarchy. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Hindi ko mai-type ang disk password sa pagsisimula

Malamang Bluetooth keyboard ang gamit mo. Hindi maipasok ang disk password mula sa isa nito sa pagsisimula, tulad ng hindi mo magagamit ang isang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Gumamit ng keyboard na may cable o may 2.4GHz dongle. Tingnan ang [Pag-install ng Omarchy](02-getting-started.md).

### Wala na ang Windows sa boot menu

Patakbuhin ang `omarchy boot backend` para makita kung anong bootloader ang mayroon ka. Sa `systemd-boot`, hawakan ang `Space` habang nagsisimula ang computer para ipakita ang menu, at kung hindi nakalista ang Windows, piliin na lang ang Windows Boot Manager mula sa sariling boot menu ng computer mo. Sa `limine`, patakbuhin ang `limine-scan` para idagdag ang Windows. Tingnan ang [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Humihingi ang Windows ng BitLocker recovery key

Nangyayari iyan kapag sinimulan ang Windows na may BitLocker mula sa boot menu ng Omarchy. Simulan ito mula sa sariling boot menu ng computer mo sa halip. Tingnan ang [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nabibigo ang pag-set up ng Secure Boot o nag-uulat ito ng error

Tingnan ang [talahanayan sa pag-troubleshoot ng Secure Boot](49-security.md#troubleshooting).

## Mga update

### Nasira ng isang update ang system ko

I-roll back sa snapshot na kinuha bago ang update: tingnan ang [mga snapshot ng system](48-system-snapshots.md). Kung hindi nito maayos, patakbuhin ang `omarchy debug`, piliin ang _Upload log_, at ibahagi ang link sa #omarchy-help sa [Discord](https://omarchy.org/discord). Bilang huling paraan, ibinabalik ng `omarchy reinstall` ang bawat default na package at config, at pinapatungan nito ang sarili mong mga pagbabago sa config. Tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

## Pag-log in

### Tinatanggihan ang password ko sa login o sudo

Malamang mali ang pagkatype mo rito nang sampung beses at na-lock out ka. Kusang mawawala ang lockout pagkatapos ng dalawang minuto.

Kung mayroon kang isa pang administrator account, pindutin ang `Ctrl + Alt + F2` para mag-sign in dito sa isang text console at patakbuhin ang `sudo faillock --reset --user <your-username>`. Kung wala, hintaying mawala ang lockout bago sumubok ulit.

### Tinatanggap ang password ko, pero bumabalik ako sa login screen

Maaaring pigilan ng isang sirang session environment file ang pagsisimula ng desktop kahit tama ang password mo. Lalo itong sulit tingnan pagkatapos i-edit ang `~/.config/uwsm/env.d/`.

Pindutin ang `Ctrl + Alt + F2`, mag-log in gamit ang normal mong username at password, at tingnan ang user journal ng kasalukuyang boot:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Maghanap ng error na nagpapangalan sa isa sa mga environment file mo at ilipat ang file na iyon palabas ng `env.d` bago subukang mag-log in ulit. Halimbawa, kung pinapangalanan ng error ang `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Maaaring pigilan ng isang fatal error habang tumatakbo ang isang override ang pagsisimula ng desktop. Iniiwan ng isang system snapshot rollback ang mga file na ito sa `/home` kung ano sila.

Kapag makapag-log in ka na, ayusin ang naka-save na kopya bago ito ibalik. Nahuhuli ng `bash -n` ang mga syntax error nang hindi pinapatakbo ang file. Panatilihing bukas ang isang gumaganang terminal habang sinusubukan ang mga pagbabago.

### Hindi nagsisimula ang desktop, o kulang ang memory ng machine para dito

Ang Tiny ay Omarchy na inalis ang lahat maliban sa window manager. Makukuha mo ang Hyprland kasama ang mga hotkey mo at tunay na mga window, isang maliit na status bar na may mga workspace, orasan, at baterya, at isang maliit na launcher sa `Super + Space` na nagbubukas ng mga app at nagre-reboot o nagsa-shut down. Nananatiling nakapatay ang top bar, mga panel, mga notification, at mga animation.

Gugustuhin mo ito sa dalawang kaso: bilang paraan para makapasok ulit kapag hindi bumangon ang buong desktop, o para patakbuhin ang isang machine na napakaliit ang memory (isang 2 GB na laptop, isang Raspberry Pi) o isang machine na dapat ibigay ang lahat ng memory nito sa isang trabaho, tulad ng isang local model.

Para makapasok sa isang boot, kapag sira ang desktop:

1. Ilabas ang boot menu habang nagsisimula ang computer. Sa systemd-boot, hawakan ang `Space`. Sa Limine, pindutin ang anumang key sa sandaling lumabas ito. (Sinabi sa iyo ng `omarchy boot backend` kung alin ang mayroon ka, noong gumagana pa ang mga bagay; kung hindi mo alam, subukan ang dalawa.)
2. Sa systemd-boot, piliin ang _Tiny Omarchy_. Sa Limine, pindutin ang `e` sa entry ng Omarchy at idagdag ang `omarchy.tiny` sa dulo ng kernel command line.
3. Mag-log in, magbukas ng terminal, at ayusin ang sira. Buong desktop na ulit ang susunod na boot.

Para manatili sa Tiny hanggang sabihin mo ang iba:

1. Buksan ang System menu (`Super + Escape`), hawakan ang `Ctrl`, at magiging _Reboot into Tiny_ ang _Reboot_. O patakbuhin ang `omarchy system tiny on`.
2. Para bumalik, patakbuhin ang `omarchy system tiny off`, na magre-reboot papunta sa buong desktop.

Sinasabi sa iyo ng `omarchy system tiny status` kung alin ang kinaroroonan mo at kung alin ang magiging susunod na boot.

Ilang bagay ang naiiba ang paggana sa Tiny, dahil hindi tumatakbo ang mga bahaging karaniwang gumagawa sa mga ito:

- Ina-log out ka papunta sa login screen ng pag-lock gamit ang `Super + Ctrl + L`, pagsasara ng takip, o pag-suspend. Walang nagla-lock kapag nakaupo lang nang walang ginagawa ang machine, pero sa isang laptop namamatay ang screen pagkatapos ng sampung minutong hindi nagta-type o hindi ginagalaw ang pointer (hindi binibilang ang pag-scroll, pag-click o pag-touch nang mag-isa), at binubuksan itong muli ng anumang key. Pinapanatili itong bukas ng mga video at laro.
- Walang mga notification.
- Sineset up ang Wi-Fi at Bluetooth mula sa terminal: `nmtui` para sa Wi-Fi, at `omarchy bluetooth start` para buksan ang Bluetooth bago mo gamitin ang `omarchy bluetooth`.
- Ang anumang bagay na maglalabas sana ng password prompt ay nangangailangan ng `sudo` sa isang terminal sa halip.
- Binabago ang mga theme gamit ang `omarchy theme set`.

## Keyboard at display

### Tumigil sa paggana ang lahat ng Super hotkey ko

Sa ilang ASUS ROG at TUF na laptop, ang `Fn + Super` ay isang chord na madaling makaligtaan na nagto-toggle ng isang firmware Windows-key lock (para sa gaming para hindi ka umalis sa isang laro nang hindi sinasadya). Walang nagsasabi sa iyo sa screen na nangyari ito. Habang nakabukas ang lock, walang inilalabas ang Super, kaya humihinto lang ang bawat hotkey ng Omarchy na gumagamit ng Super, at mukhang nasira ang Hyprland.

Pindutin ang `Fn + Super` nang isang beses bago ka maghalungkat sa `~/.config/hypr/`, at kung hindi nito ibalik ang Super, pindutin itong muli para hindi mo maiwanang nakabukas ang lock. Hindi ito Fn-lock, na binabago lang kung ano ang ginagawa ng hilera ng F-key.

### Sobrang laki ng ilang app sa display ko

Nagsisimula ang mga GTK at X11 app na iginuhit para sa isang 2x display. Kung nasa 1x display ka, piliin ang 1x para dito sa display panel (`Super + Ctrl + D`), pagkatapos ay i-restart ang anumang app na napakalaki. Tingnan ang [mga monitor](34-monitors.md#when-some-apps-come-out-oversized).

Para sa Spotify, maaari mong gamitin ang `Ctrl + Minus` para paliitin ang UI (at ang `Ctrl + Plus` para palakihin ito).

## Hardware

### Gumagana ba ang lahat ng hardware ko?

Patakbuhin ang `omarchy rollcall` sa isang terminal. Sinusuri nito ang mga bagay na madalas nawawala sa bago o hindi pangkaraniwang hardware, at nagsasabi ng pass, fail, o skip para sa bawat isa, kasama ang dahilan:

| Pagsusuri | Pumapasa kapag |
| --- | --- |
| `wifi` | May driver ang Wi-Fi adapter at magagamit ito ng NetworkManager |
| `bluetooth` | May driver ang Bluetooth controller at nakabukas ito |
| `audio-output` | Umaabot ang mga speaker o headphone sa sound system |
| `audio-input` | Ganoon din ang built-in na microphone (mga laptop) |
| `panel` | Nakakonekta ang built-in na screen (mga laptop) |
| `backlight` | Maaaring itakda ang liwanag ng built-in na screen (mga laptop) |
| `touchpad` | Natutukoy ang built-in na touchpad (mga laptop) |
| `graphics` | Iginuguhit ng GPU ang desktop, hindi ng CPU |
| `battery` | Nababasa ang charge at health ng baterya |
| `services` | Walang system service na nabigo |

Linalaktawan ang hardware na wala ang machine mo, at ganoon din ang isang radio na ikaw mismo ang nagpatay. Ang hardware na nariyan nang walang gumaganang driver ay isang kabiguan.

Pangalanan ang mga pagsusuring papatakbuhin para ilan lang, tulad ng `omarchy rollcall wifi bluetooth`. Wala itong binabago at hindi ito nangangailangan ng password.

Iniiwan ng ulat ang anumang personal, tulad ng mga pangalan ng network, mga serial number, at ang username mo, kaya maaari mo itong idikit nang diretso sa isang [GitHub issue](https://github.com/omacom/omarchy/issues) o sa #omarchy-help sa Discord.

### Biglang tumigil sa paggana ang Wi-Fi, Bluetooth, audio, o ang trackpad

Bago ka mag-reboot, subukang i-restart nang mag-isa ang pirasong may sala. Ang _Update > Hardware_ sa menu ng Omarchy (`Super + Space`) ay may Wi-Fi, Bluetooth, Audio, at Trackpad, at nililinaw ng pag-reload ng isa sa mga ito ang karamihan ng mga sitwasyong "gumagana ito limang minuto ang nakalipas": isang Bluetooth headset na ayaw kumonektang muli, isang trackpad na namatay pagkatapos ng isang suspend, tunog na nawala nang mag-unplug ka ng isang monitor.

### Hindi tumutunog ang mga external speaker ko

Malamang dahil hindi sila nakatakda bilang pangunahing output. I-click ang icon ng speaker sa kanang bahagi ng top bar, at bubuksan nito ang volume panel kung saan maaari mong piliin ang output device (at ihalo rin ang mga volume ng bawat app).

### Parang hindi tama ang tunog ng mga speaker ng laptop ko

Sa ilang laptop, awtomatikong naglalapat ang Omarchy ng isang speaker tuning na nagtutuwid sa frequency response ng mga built-in na speaker. Sinasabi sa iyo ng `omarchy audio tuning status` kung may aktibo sa machine mo, at pinapatay ito ng `omarchy audio tuning off` kung mas gusto mong marinig nang hilaw ang mga speaker.

### Hindi maaasahan ang paggana ng suspend o hibernation

Hindi lahat ng hardware ay natutulog nang maayos. Maaari mong itago ang suspend gamit ang `omarchy toggle suspend` at alisin ang hibernation gamit ang `omarchy hibernation remove`. Tingnan ang [power, sleep at hibernation](37-system-sleep.md).

### Hindi lumalabas ang camera sa Intel Mac ko

Dina-download ang firmware nito kapag naging online na ang Mac. Tingnan ang [ang FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera).

## Mga app

### Hindi lumalabas ang mga authorization prompt ng 1Password para sa SSH agent o CLI

May dalawang posibleng dahilan:

1. Nakapatay ang hardware acceleration. Para lumabas ang rich approval prompt, dapat nakabukas ang _Settings > Advanced > Use Hardware Acceleration_ sa 1Password. Nangangailangan ito ng reboot para magsimulang gumana.
2. Hindi mo pa nailulunsad ang 1Password mula nang mag-boot up. Simulan ito, at lilitaw ang mga prompt.

![Mga Advanced na setting ng 1Password na may tsek sa Use Hardware Acceleration](images/troubleshooting-1password.webp)
