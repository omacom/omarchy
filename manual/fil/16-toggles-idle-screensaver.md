# Mga Toggle, Idle at ang Screensaver

Marami sa binabago mo araw-araw ay hindi talaga setting. Isa itong mode na ino-on mo sa loob ng isang oras at ino-off mo ulit: night light habang nagtatrabaho ka nang gabing-gabi na, do not disturb habang nagpe-present ka, manatiling gising habang may pinapanood ka. Tinatawag iyon ng Omarchy na mga toggle, at pare-pareho ang paggana nilang lahat: isang hotkey, isang entry sa menu, at isang command, lahat tumatama sa iisang switch.

Saklaw din ng kabanatang ito kung ano ang nangyayari kapag umalis ka: ang screensaver, ang idle lock, at ang lock screen.

### Ang menu ng toggle

Binubuksan ng `Super + Ctrl + O` ang _Trigger > Toggle_ nang diretso, o puwede kang maglakad papunta roon mula sa menu ng Omarchy (`Super + Space`). Katabi nito ang mga switch para sa hitsura ng desktop, sa ilalim ng _Appearance_.

Mula sa terminal, ang parehong mga switch ay `omarchy toggle <thing>`. Patakbuhin ang `omarchy toggle` nang mag-isa para makita ang buong grupo.

| Toggle | Hotkey | Command |
| ------ | ------ | ------- |
| Ilaw pang-gabi | — | `omarchy toggle nightlight` |
| Patahimikin ang mga notification | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manatiling gising (walang idle lock) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Pagkuha ng crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Pag-sync ng tema ng [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar sa itaas | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen na desktop (walang bar, walang gap) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Mga animation, blur at anino | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Ang mga switch ng touchpad, touchscreen, at hybrid GPU ay nasa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`) sa halip na sa ilalim ng Toggle, dahil lumalabas lang ang mga ito kapag mayroon ka talagang ganoong hardware. Ang touchpad o touchscreen na in-off mo ay mananatiling naka-off pagkatapos ng restart.

Hawak ng _Appearance_ ang bar sa itaas (sa ilalim ng _Menu Bar_) at ang mga animation, pati ang ilang bagay na hindi mga command na `omarchy toggle` pero pareho ang ikinikilos: ang porsyento ng baterya sa bar sa itaas, ang default na layout ng workspace, at sa ilalim ng _Windows_, ang mga gap ng window (`Super + Shift + Backspace`) at ang square na aspect para sa 1 window (`Super + Ctrl + Backspace`).

Kapag walang GPU ang desktop na magagamit sa pagguhit at kinailangan nitong gumuhit gamit ang CPU sa halip, tulad sa mga Mac na hindi pa suportado ang GPU, sa karamihan ng mga virtual machine, o kapag nabigong mag-load ang isang graphics driver, ino-off ng Omarchy ang mga animation, blur at anino para sa session na iyon at sinasabi sa iyo iyon nang isang beses sa pamamagitan ng isang notification. Ibabalik ang mga ito ng _Appearance > Animations On_, at naaalala rin iyon ng Omarchy para sa mga susunod na session.

Para suriin ang isang toggle mula sa isang script, gamitin ang `omarchy toggle enabled`, na sumasagot sa pamamagitan ng exit code nito:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Karamihan sa mga toggle ay isang flag file sa ilalim ng `~/.local/state/omarchy/toggles/`. Pinangalanan ang mga flag para sa naka-off na estado (`screensaver-off`, `suspend-off`, `bar-off`), kaya ang presensya nila ay nangangahulugang naka-disable ang feature.

### Mga indicator sa bar sa itaas

Kapag naka-on ang isang mode, makakakuha ka ng isang maliit na glyph sa gitna ng bar sa itaas katabi ng orasan. I-click ito para i-off ulit ang mode. Tingnan ang [mga indicator](09-the-top-bar.md#indicators) para sa kahulugan ng bawat isa at kung paano panatilihin ang mga ito na laging nakikita.

### Ilaw pang-gabi

Pinapainit ng ilaw pang-gabi ang screen sa 4000K, at ibabalik ito ng pag-toggle ulit sa 6500K. I-flip ito mula sa menu ng toggle (`Super + Ctrl + O`) o gamit ang `omarchy toggle nightlight`. Pinapatakbo ito ng isang program na tinatawag na hyprsunset, na sisimulan ng toggle para sa iyo kung hindi pa ito tumatakbo.

Bilang default, mananatiling hindi ginagalaw ang screen hanggang hilingin mo ang init. Kung mas gusto mong lumipat ito ayon sa orasan, buksan ang _Setup > Config > Hyprsunset_ at palitan ang profile ng isang time profile:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pagkatapos ay simulan ang hyprsunset sa pag-login sa pamamagitan ng pagdaragdag ng `o.launch_on_start("hyprsunset")` sa `~/.config/hypr/autostart.lua`. Nakapirmi ang pares na 4000K/6500K na ginagamit ng toggle, kaya ang _Setup > Config > Hyprsunset_ din ang pupuntahan mo kung gusto mo ng ibang temperatura.

### Do not disturb

Pinapatahimik ng `Super + Ctrl + Alt + ,` ang mga notification, at nakaupo ang indicator ng kampanang may ekis sa bar sa itaas habang naka-on ito. Walang mawawala: hinahawakan muna ang mga pinatahimik na notification, at ibabalik ng `Super + Shift + Alt + ,` ang huling ilan sa screen. Tingnan ang [pagpapatahimik sa mga notification](12-notices.md#silencing-notifications) para sa kung ano ang nakakalusot pa rin.

### Idle

Kapag tumigil ka sa paggamit ng machine, magsisimula ang screensaver pagkatapos ng dalawa at kalahating minuto at magla-lock ang screen pagkatapos ng lima. Ang mga timing ay isang top-level na `idle` block sa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Parehong segundo ang dalawang numero na binibilang mula sa sandaling naging idle ka, hindi mula sa isa't isa. Kaya sa mga default, aagaw ang lock screen sa loob ng limang minuto, tumakbo man o hindi ang screensaver. I-save ang file at kukunin agad ng shell ang mga bagong timing.

Kung aalisin mo ang screensaver bago ang deadline ng lock, mabibilang iyon bilang activity at makakansela ang nakabinbing lock. Hindi ka mala-lock out dahil lang sumulyap ka sa machine mo.

Para tuluyang ihinto ang pag-lock kapag idle, ino-on ng `Super + Ctrl + I` (o `omarchy toggle idle`) ang manatiling gising, at lalabas ang indicator ng tasa ng kape sa bar sa itaas. Iyon ang pipindutin mo bago ang isang mahabang presentation o isang build na gusto mong panoorin. Pindutin itong muli para bumalik sa normal. Ini-print ng `omarchy toggle idle status` ang kasalukuyang estado bilang JSON kung kailangan mo ito mula sa isang script.

Tungkol ito sa pag-lock at sa screensaver, hindi sa power. May sariling setup ang suspend at hibernation sa [pagtulog ng system](37-system-sleep.md).

### Ang screensaver

Ang screensaver ng Omarchy ay ASCII art na tumatakbo sa pamamagitan ng mga random na text effect, isang instance bawat monitor. Isasara ito ng anumang key, click, scroll o paggalaw ng mouse.

Maaari mo itong simulan kapag gusto mo mula sa _System > Screensaver_ (binubuksan ng `Super + Esc` ang menu ng System), na pipilitin itong lumabas kahit in-off mo pa ang idle na screensaver. Wala itong sariling hotkey bilang default.

Ang `omarchy toggle screensaver` ang nag-o-off sa idle na isa, kung mas gusto mong dumiretso mula sa pagtatrabaho patungo sa naka-lock.

Ang logo na ginuguhit nito ay sa iyo para baguhin, sa ilalim ng _Appearance > Branding > Screensaver_. Mag-upload ng png o svg at iko-convert ito ng Omarchy sa ASCII. Tingnan ang [branding](42-branding.md).

Terminal Effects ang tawag sa isang iyon, at ito ang default, pero hindi lang ito ang nag-iisa. Piliin ang _Medusa_ sa ilalim ng _Appearance > Screensaver_ para sa mga translucent na dikya na lumalangoy patungo sa liwanag, sa mga kulay ng tema mo. Ipapakita agad ang pagpili ng isa.

Nagdaragdag ang _Install_ sa ibaba ng listahan ng isa mula sa isang git repository (`omarchy screensaver install <url>`), at lalabas ang _Update_ at _Remove_ kapag mayroon ka nang ilan na sarili mo. O pagawain ang agent mo ng isa mula sa simula: humingi ng mga lumilipad na toaster, isang starfield, o anumang maalala mong may pagmamahal, at ang omarchy-make-screensaver skill na ang bahala mula roon. Ang isang screensaver na ginawa ng ibang tao ay code na tumatakbo sa machine mo, tulad ng isang [plugin](46-shell-plugins.md), kaya mag-install mula sa mga taong pinagkakatiwalaan mo. Sa isang machine na walang GPU na magagamit sa pagguhit, tulad ng karamihan sa mga virtual machine, ipapakita ng Omarchy ang Terminal Effects kahit ano pa ang pinili mo.

### Ang lock screen

Ina-lock ng `Super + Ctrl + L` ang machine. Pinapatakbo niyon ang lock screen mula sa shell ng Omarchy, pinapadilim ang display, nire-reset ang layout ng keyboard mo sa una para hindi mo mai-type ang password mo sa maling alpabeto, at, kung pinapatakbo mo ito, ina-lock ang 1Password palabas.

Tumatanggap ang lock screen ng password, at tatanggap din ito ng fingerprint kapag nakapag-set up ka na ng isa. Saklaw iyon, at ang iba pang paraan ng pagpapatunay, sa [pagpapatunay sa hardware](38-hardware-authentication.md).
