# Mga Toggle, Idle at ang Screensaver

Marami sa binabago mo araw-araw ay hindi talaga setting. Isa itong mode na ino-on mo nang isang oras at ino-off ulit: night light habang nagtatrabaho ka nang gabi na, do not disturb habang nagpe-present ka, stay awake habang may pinapanood ka. Tinatawag iyon ng Omarchy na mga toggle, at pare-pareho ang paggana ng lahat ng iyon — isang hotkey, isang entry sa menu, at isang command, lahat tumatama sa iisang switch.

### Ang menu ng toggle

Binubuksan ng `Super + Ctrl + O` ang _Trigger > Toggle_ nang direkta, o puwede kang pumunta roon mula sa menu ng Omarchy (`Super + Space`). Lahat ng nasa listahang iyon ay switch na puwede mong i-flip nang hindi iniisip kung saan nakatira ang state. Katabi nito ang mga switch para sa hitsura ng desktop, sa ilalim ng _Appearance_.

Mula sa terminal, ang parehong mga switch ay `omarchy toggle <thing>`. Patakbuhin ang `omarchy toggle` nang mag-isa para makita ang buong grupo.

| Toggle | Hotkey | Utos |
| ------ | ------ | ------- |
| Night light | — | `omarchy toggle nightlight` |
| Patahimikin ang mga notification | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manatiling gising (walang idle lock) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Pag-capture ng crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Pag-sync ng tema ng [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar ng menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen na desktop (walang bar, walang gaps) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, blur at shadows | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Ang mga switch ng touchpad, touchscreen, at hybrid GPU ay nasa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`) sa halip na sa ilalim ng Toggle, dahil lumalabas lang ang mga iyon kapag talagang mayroon kang ganoong hardware. Nabubuhay ang mga switch ng touchpad at touchscreen sa isang reload ng Hyprland — sine-save ang pangalan ng naka-disable na device sa isang maliit na state file na binabasa ng Hyprland sa startup para i-disable ulit ito.

Hawak ng _Appearance_ ang bar ng menu at animations, pati ilang bagay na hindi mga command na `omarchy toggle` pero pareho ang kilos: porsiyento ng baterya sa bar, ang default na layout ng workspace, at sa ilalim ng _Windows_, ang mga gap ng window (`Super + Shift + Backspace`) at ang 1-window na square aspect (`Super + Ctrl + Backspace`).

Kapag walang GPU ang Hyprland na magagamit sa pagguhit at sa CPU ito nagre-render sa halip (llvmpipe), tulad sa mga Mac na hindi pa suportado ang GPU, sa karamihan ng mga virtual machine, o kapag nabigong mag-load ang isang graphics driver, ino-off ng Omarchy ang animations, blur at shadows para sa session na iyon at sinasabi sa iyo nang isang beses sa pamamagitan ng isang notification. Ibinabalik sila ng _Appearance > Animations On_, at naaalala rin iyon ng Omarchy para sa mga susunod na session.

Karamihan sa mga ito ay flag file lang sa ilalim ng `~/.local/state/omarchy/toggles/`. Kung gusto mong mag-branch sa isa sa isang script, binibigyan ka ng `omarchy-toggle-enabled` ng exit code sa halip na paghanapin ka:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Pinangalanan ang mga flag para sa off state — `screensaver-off`, `suspend-off`, `bar-off` — kaya ang presensya nila ay nangangahulugang naka-disable ang feature.

### Mga indicator sa bar

Kapag naka-on ang isang mode, makakakuha ka ng maliit na glyph sa gitna ng top bar sa tabi ng orasan. Iyon ang indicators widget, at dala nito ang screen recording, mga pending na paalala, night light, do not disturb, at stay awake, pati mga babala habang naka-on ang passwordless sudo o passwordless login, o may nakakonekta sa isang remote session.

Nakatago ang mga inactive na indicator. Mag-hover ka lang sa tabi ng mga active, kung saan uupo sana ang mga nakatago, at magfe-fade in sila nang dimmed, kaya puwede mong i-click ang isa para i-on ito nang hindi alam ang hotkey nito. Ang pag-click sa isang active ay mag-o-off ulit dito. Kung mas gusto mong makita silang lahat sa lahat ng oras, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa `~/.config/omarchy/shell.json` — tingnan ang [ang top bar](05-the-top-bar.md) para sa kung paano kino-configure ang mga widget ng bar.

### Night light

Pinapainit ng night light ang screen sa 4000K, at ang pag-toggle ulit dito ay ibinabalik ito sa 6500K. I-flip ito mula sa menu ng toggle (`Super + Ctrl + O`) o gamit ang `omarchy toggle nightlight`. Pinapatakbo ito ng hyprsunset, na sinisimulan ng toggle para sa iyo kung hindi pa ito tumatakbo.

Bilang default, wala talagang ginagawa ang hyprsunset sa screen mo. Kasama sa `~/.config/hypr/hyprsunset.conf` ang isang identity profile nang eksakto para manatiling hindi nagagalaw ang display hanggang humingi ka ng init. Kung mas gusto mong magpalit ito ayon sa orasan, palitan iyon ng isang time profile:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pagkatapos ay simulan ang hyprsunset sa login sa pamamagitan ng pagdagdag ng `o.launch_on_start("hyprsunset")` sa `~/.config/hypr/autostart.lua`. Fixed ang pares na 4000K/6500K na ginagamit ng toggle, kaya ang config file ang pupuntahan mo kung gusto mo ng ibang temperature.

### Do not disturb

Pinapatahimik ng `Super + Ctrl + Alt + ,` ang mga notification. Walang mga toast na lalabas habang naka-on ito, at nakaupo sa bar ang indicator ng kampanang may ekis para ipaalala sa iyo kung bakit tumahimik ang desktop.

Pero walang mawawala. Hinohold back ang mga pinatahimik na notification: ibalik ang huling ilan sa screen gamit ang `Super + Shift + Alt + ,`. Tingnan ang [mga abiso](10-notices.md) para sa iba pa.

Tatlong uri ng mensahe ang nakakalusot pa rin: sariling confirmation toasts ng Omarchy para sa isang bagay na kakagawa mo lang ("Theme changed", "Screenshot saved"), mga critical alert na ipinadala mula sa command line, at mga verification code. Hindi kwalipikado ang mga chat app na minamarkahan ang lahat bilang critical para puwersahin ang sarili nila sa harap mo.

### Idle

Pagmamay-ari ng shell ng Omarchy ang idle behavior, at ang mga timing ay isang top-level na `idle` block sa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Parehong numero ay mga segundo na binibilang mula sa sandaling naging idle ka — hindi mula sa isa't isa. Kaya sa mga default, lalabas ang screensaver pagkalipas ng dalawa at kalahating minuto at aagaw ang lock screen sa limang minuto, tumakbo man o hindi ang screensaver. I-save ang file at kukunin agad ng shell ang mga bagong timing.

Kung i-dismiss mo ang screensaver bago ang deadline ng lock, binibilang iyon bilang activity at makakansela ang pending na lock. Hindi ka mala-lock out dahil lang sumilip ka sa machine mo.

Para tuluyang ihinto ang pag-lock sa idle, ino-on ng `Super + Ctrl + I` — o `omarchy toggle idle` — ang stay awake, at lalabas sa bar ang indicator ng tasa ng kape. Iyon ang pipindutin bago ang isang mahabang presentation o isang build na gusto mong panoorin. Pindutin ulit para bumalik sa normal. Ini-print ng `omarchy toggle idle status` ang kasalukuyang state bilang JSON kung kailangan mo ito mula sa isang script.

Tungkol ito sa pag-lock at sa screensaver, hindi sa power. May sariling setup ang suspend at hibernation sa [pagtulog ng sistema](36-system-sleep.md).

### Ang screensaver

Ang screensaver ng Omarchy ay ASCII art na tumatakbo sa mga random na text effect, isang instance bawat monitor. Anumang key o galaw ng mouse ay lalabas dito.

Puwede mo itong simulan on demand mula sa _System > Screensaver_ (`Super + Esc`), na puwersahang magpapalabas dito kahit pa in-off mo ang idle screensaver. Walang hotkey na naka-bind dito bilang default.

Ang `omarchy toggle screensaver` ang nag-o-off sa idle na screensaver, kung mas gusto mong dumiretso mula sa pagtatrabaho papuntang naka-lock. Anumang key, click, scroll o galaw ng mouse ay magsasara dito.

Ang logo na iginuguhit nito ay sa iyo para baguhin, sa ilalim ng _Appearance > Branding > Screensaver_. Mag-upload ng png o svg at iko-convert ito ng Omarchy sa ASCII. Tingnan ang [branding](41-branding.md).

### Ang lock screen

Nilolock ng `Super + Ctrl + L` ang machine. Pinapatakbo niyon ang lock screen mula sa shell ng Omarchy, bina-blank ang display, nire-reset ang keyboard layout mo sa una para hindi mo mai-type ang password mo sa maling alphabet, at — kung pinapatakbo mo ito — nilolock ang 1Password paglabas.

Tumatanggap ang lock screen ng password, at tatanggap din ito ng fingerprint kapag nakapag-set up ka na ng isa. Iyon, at ang iba pang paraan para mag-authenticate, ay sakop sa [pagpapatunay sa hardware](37-hardware-authentication.md).
