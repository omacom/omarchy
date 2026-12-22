# Mga Toggle, Idle at ang Screensaver

Marami sa binabago mo araw-araw ay hindi talaga isang setting. Isa itong mode na binubuksan mo nang isang oras at pinapatay ulit: night light habang nagtatrabaho ka nang gabi na, do not disturb habang nagpi-present ka, manatiling gising habang may pinapanood ka. Toggle ang tawag ng Omarchy sa mga iyon, at iisa ang galaw nilang lahat: isang hotkey, isang entry sa menu, at isang command, na lahat ay tumatama sa iisang switch.

Saklaw rin ng kabanatang ito kung ano ang mangyayari kapag umalis ka: ang screensaver, ang idle lock, at ang lock screen.

### Ang menu ng toggle

Direktang binubuksan ng `Super + Ctrl + O` ang _Trigger > Toggle_, o maaari kang pumunta roon mula sa menu ng Omarchy (`Super + Space`). Katabi nito ang mga switch para sa hitsura ng desktop, sa ilalim ng _Appearance_.

Mula sa terminal, ang parehong mga switch ay `omarchy toggle <thing>`. Patakbuhin ang `omarchy toggle` nang mag-isa para makita ang buong grupo.

| Toggle | Hotkey | Command |
| ------ | ------ | ------- |
| Night light | — | `omarchy toggle nightlight` |
| Patahimikin ang mga notification | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manatiling gising (walang idle lock) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Crash capture | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Pag-sync ng tema ng [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Top bar | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen na desktop (walang bar, walang mga gap) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Mga animation, blur at shadow | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` na key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Ang mga switch ng touchpad, touchscreen, at hybrid GPU ay nasa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`) sa halip na sa ilalim ng Toggle, dahil lumalabas lang ang mga ito kapag mayroon ka talagang ganoong hardware. Ang touchpad o touchscreen na pinatay mo ay mananatiling nakapatay pagkatapos mag-restart.

Hawak ng _Appearance_ ang top bar (sa ilalim ng _Menu Bar_) at mga animation, pati ilang bagay na hindi mga command na `omarchy toggle` pero pareho ang kilos: porsyento ng baterya sa top bar, ang default na layout ng workspace, at sa ilalim ng _Windows_, mga gap ng window (`Super + Shift + Backspace`) at ang 1-window square aspect (`Super + Ctrl + Backspace`).

Kapag walang GPU ang desktop na magagamit sa pagguhit at kailangan nitong gumuhit gamit ang CPU sa halip, tulad sa mga Mac na hindi pa suportado ang GPU, sa karamihan ng mga virtual machine, o kapag nabigong mag-load ang isang graphics driver, pinapatay ng Omarchy ang mga animation, blur at shadow para sa session na iyon at sinasabihan ka nito nang isang beses sa pamamagitan ng isang notification. Ibinabalik ang mga ito ng _Appearance > Animations On_, at naaalala rin iyon ng Omarchy para sa mga susunod na session.

Para tingnan ang isang toggle mula sa isang script, gamitin ang `omarchy toggle enabled`, na sumasagot gamit ang exit code nito:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Karamihan sa mga toggle ay isang flag file sa ilalim ng `~/.local/state/omarchy/toggles/`. Pinangalanan ang mga flag para sa off na estado (`screensaver-off`, `suspend-off`, `bar-off`), kaya ang presensya ng mga ito ay nangangahulugang naka-disable ang feature.

### Mga indicator sa top bar

Kapag naka-on ang isang mode, makakakuha ka ng isang maliit na glyph sa gitna ng top bar katabi ng orasan. I-click ito para patayin ulit ang mode. Tingnan ang [mga indicator](09-the-top-bar.md#indicators) para sa kahulugan ng bawat isa at kung paano panatilihin ang mga itong laging nakikita.

### Night light

Pinapainit ng night light ang screen sa 4000K, at ibabalik ito ng muling pag-toggle sa 6500K. I-flip ito mula sa menu ng toggle (`Super + Ctrl + O`) o gamit ang `omarchy toggle nightlight`. Pinapagana ito ng isang programang tinatawag na hyprsunset, na sinisimulan ng toggle para sa iyo kung hindi pa ito tumatakbo.

Bilang default, mananatiling hindi nagagalaw ang screen hanggang hilingin mo ang init. Kung mas gusto mong lumipat ito ayon sa orasan, buksan ang _Setup > Config > Hyprsunset_ at palitan ang profile ng isang time profile:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pagkatapos ay simulan ang hyprsunset sa pag-login sa pamamagitan ng pagdagdag ng `o.launch_on_start("hyprsunset")` sa `~/.config/hypr/autostart.lua`. Nakapirmi ang pares na 4000K/6500K na ginagamit ng toggle, kaya ang _Setup > Config > Hyprsunset_ rin ang pupuntahan mo kung gusto mo ng ibang temperatura.

### Huwag gambalain

Pinapatahimik ng `Super + Ctrl + Alt + ,` ang mga notification, at nakaupo sa top bar ang indicator ng kampanang may ekis habang naka-on ito. Walang mawawala: hinahawakan muna ang mga pinatahimik na notification, at ibinabalik ng `Super + Shift + Alt + ,` ang huling ilan sa screen. Tingnan ang [pagpapatahimik ng mga notification](12-notices.md#silencing-notifications) para sa kung ano ang nakakalusot pa rin.

### Idle

Kapag tumigil ka sa paggamit ng machine, magsisimula ang screensaver pagkalipas ng dalawa at kalahating minuto at magla-lock ang screen pagkalipas ng limang minuto. Ang mga timing ay isang top-level na `idle` block sa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Parehong segundo ang dalawang numero na binibilang mula sa sandaling naging idle ka, hindi mula sa isa't isa. Kaya sa mga default, aagaw ang lock screen sa loob ng limang minuto, tumakbo man o hindi ang screensaver. I-save ang file at agad na kukunin ng shell ang mga bagong timing.

Kung i-dismiss mo ang screensaver bago ang deadline ng lock, mabibilang iyon bilang activity at makakansela ang nakabinbing lock. Hindi ka mala-lock out dahil lang sumilip ka sa machine mo.

Para tuluyang ihinto ang pag-lock kapag idle, ino-on ng `Super + Ctrl + I` (o `omarchy toggle idle`) ang stay awake, at lalabas sa top bar ang indicator ng tasa ng kape. Iyon ang pipindutin bago ang isang mahabang presentation o isang build na gusto mong panoorin. Pindutin ito ulit para bumalik sa normal. Ini-print ng `omarchy toggle idle status` ang kasalukuyang estado bilang JSON kung kailangan mo ito mula sa isang script.

Tungkol ito sa pag-lock at sa screensaver, hindi sa power. May sarili nilang setup ang suspend at hibernation sa [system sleep](37-system-sleep.md).

### Ang screensaver

Ang screensaver ng Omarchy ay ASCII art na dumadaan sa mga random na text effect, isang instance bawat monitor. Isinasara ito ng anumang key, click, scroll o paggalaw ng mouse.

Maaari mo itong simulan kapag kailangan mula sa _System > Screensaver_ (binubuksan ng `Super + Esc` ang System menu), na pipilitin itong lumabas kahit pinatay mo ang idle screensaver. Wala itong sariling hotkey bilang default.

Ang `omarchy toggle screensaver` ang nagpapatay sa idle na screensaver, kung mas gusto mong dumiretso mula sa pagtatrabaho patungo sa naka-lock.

Ang logo na iginuguhit nito ay sa iyo para baguhin, sa ilalim ng _Appearance > Branding > Screensaver_. Mag-upload ng isang png o svg at iko-convert ito ng Omarchy sa ASCII. Tingnan ang [branding](42-branding.md).

### Ang lock screen

Inila-lock ng `Super + Ctrl + L` ang machine. Pinapatakbo nito ang lock screen mula sa shell ng Omarchy, bina-blank ang display, nire-reset ang layout ng keyboard mo sa una para hindi mo mai-type ang password mo sa maling alpabeto, at, kung pinapatakbo mo ito, inila-lock ang 1Password paglabas.

Tumatanggap ang lock screen ng isang password, at tatanggap din ito ng isang fingerprint kapag nakapag-set up ka na ng isa. Saklaw iyon, at ang iba pang paraan para mag-authenticate, sa [hardware authentication](38-hardware-authentication.md).
