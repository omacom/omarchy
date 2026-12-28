# Mga Toggle, Idle at ang Screensaver

Marami sa binabago mo araw-araw ay hindi talaga isang setting. Isa itong mode na binubuksan mo sa loob ng isang oras at pinapatay ulit: ilaw panggabi habang nagtatrabaho ka nang gabi na, huwag istorbohin habang nagpe-present ka, manatiling gising habang may pinapanood ka. Tinatawag iyon ng Omarchy na mga toggle, at pare-pareho ang kilos ng lahat: isang hotkey, isang entry sa menu, at isang utos, lahat tumatama sa iisang switch.

Saklaw din ng kabanatang ito kung ano ang mangyayari kapag lumayo ka: ang screensaver, ang idle lock, at ang lock screen.

### Ang menu ng mga toggle

Binubuksan ng `Super + Ctrl + O` ang _Trigger > Toggle_ nang direkta, o maaari kang pumunta roon mula sa menu ng Omarchy (`Super + Space`). Ang mga switch para sa hitsura ng desktop ay katabi nito, sa ilalim ng _Appearance_.

Mula sa terminal, ang parehong mga switch ay `omarchy toggle <thing>`. Patakbuhin ang `omarchy toggle` nang mag-isa para makita ang buong grupo.

| Toggle | Hotkey | Utos |
| ------ | ------ | ------- |
| Ilaw panggabi | — | `omarchy toggle nightlight` |
| Patahimikin ang mga notification | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manatiling gising (walang idle lock) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Pagkuha ng crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Pag-sync ng tema ng [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Top bar | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen na desktop (walang bar, walang puwang) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Mga animation, blur at anino | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Ang mga switch ng touchpad, touchscreen, at hybrid GPU ay nasa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`) sa halip na sa ilalim ng Toggle, dahil lumalabas lang ang mga ito kapag talagang mayroon kang ganoong hardware. Ang touchpad o touchscreen na pinatay mo ay mananatiling patay pagkatapos ng restart.

Nasa _Appearance_ ang top bar (sa ilalim ng _Menu Bar_) at ang mga animation, pati ilang bagay na hindi mga utos na `omarchy toggle` pero pareho ang kilos: porsyento ng baterya sa top bar, ang default na layout ng workspace, at sa ilalim ng _Windows_, mga puwang ng window (`Super + Shift + Backspace`) at ang 1-window square aspect (`Super + Ctrl + Backspace`).

Kapag walang GPU ang desktop na magagamit sa pagguhit at kailangan nitong gumuhit gamit ang CPU sa halip, tulad ng sa mga Mac na hindi pa suportado ang GPU, sa karamihan ng mga virtual machine, o kapag nabigong mag-load ang isang graphics driver, pinapatay ng Omarchy ang mga animation, blur at anino para sa session na iyon at sinasabi sa iyo nang isang beses sa pamamagitan ng notification. Ibinabalik sila ng _Appearance > Animations On_, at naaalala rin iyon ng Omarchy para sa mga susunod na session.

Para tingnan ang isang toggle mula sa isang script, gamitin ang `omarchy toggle enabled`, na sumasagot gamit ang exit code nito:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Karamihan sa mga toggle ay isang flag file sa ilalim ng `~/.local/state/omarchy/toggles/`. Pinapangalanan ang mga flag para sa off state (`screensaver-off`, `suspend-off`, `bar-off`), kaya ang presensya nila ay nangangahulugang naka-disable ang feature.

### Mga indicator sa top bar

Kapag naka-on ang isang mode, makakakuha ka ng maliit na glyph sa gitna ng top bar sa tabi ng orasan. I-click ito para patayin ulit ang mode. Tingnan ang [mga indicator](09-the-top-bar.md#indicators) para sa kahulugan ng bawat isa at kung paano panatilihin silang laging nakikita.

### Ilaw panggabi

Pinapainit ng ilaw panggabi ang screen sa 4000K, at ibabalik ito ng pag-toggle ulit sa 6500K. I-flip ito mula sa menu ng mga toggle (`Super + Ctrl + O`) o gamit ang `omarchy toggle nightlight`. Pinapatakbo ito ng isang program na tinatawag na hyprsunset, na sinisimulan ng toggle para sa iyo kung hindi pa ito tumatakbo.

Bilang default, mananatiling hindi nagagalaw ang screen hanggang humingi ka ng init. Kung mas gusto mong lumipat ito ayon sa orasan, buksan ang _Setup > Config > Hyprsunset_ at palitan ang profile ng isang time profile:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pagkatapos ay simulan ang hyprsunset sa pag-login sa pamamagitan ng pagdagdag ng `o.launch_on_start("hyprsunset")` sa `~/.config/hypr/autostart.lua`. Naka-fix ang pares na 4000K/6500K na ginagamit ng toggle, kaya ang _Setup > Config > Hyprsunset_ din ang pupuntahan mo kung gusto mo ng ibang temperatura.

### Huwag istorbohin

Pinapatahimik ng `Super + Ctrl + Alt + ,` ang mga notification, at nakaupo ang indicator ng kampanang naka-cross out sa top bar habang naka-on ito. Walang mawawala: pinipigilan ang mga pinatahimik na notification, at ibinabalik ng `Super + Shift + Alt + ,` ang huling ilan sa screen. Tingnan ang [pagpapatahimik ng mga notification](12-notices.md#silencing-notifications) para sa kung ano ang nakakalusot pa rin.

### Idle

Kapag tumigil ka sa paggamit ng machine, magsisimula ang screensaver pagkatapos ng dalawa at kalahating minuto at magla-lock ang screen pagkatapos ng limang minuto. Ang mga timing ay isang top-level na `idle` block sa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Parehong numero ay mga segundo na binibilang mula sa sandaling naging idle ka, hindi mula sa isa't isa. Kaya sa mga default, aagawin ng lock screen sa loob ng limang minuto, tumakbo man ang screensaver o hindi. I-save ang file at kukunin agad ng shell ang mga bagong timing.

Kung i-dismiss mo ang screensaver bago ang deadline ng lock, mabibilang iyon bilang activity at makakansela ang nakabinbing lock. Hindi ka mala-lock out dahil lang sumilip ka sa machine mo.

Para ihinto nang buo ang pag-lock kapag idle, i-flip ng `Super + Ctrl + I` (o `omarchy toggle idle`) ang stay awake, at lilitaw ang indicator ng tasa ng kape sa top bar. Iyon ang pipindutin bago ang isang mahabang presentation o isang build na gusto mong panoorin. Pindutin ulit para bumalik sa normal. Nagpi-print ang `omarchy toggle idle status` ng kasalukuyang estado bilang JSON kung kailangan mo ito mula sa isang script.

Tungkol ito sa pag-lock at sa screensaver, hindi sa power. May sariling setup ang suspend at hibernation sa [pagtulog ng system](37-system-sleep.md).

### Ang screensaver

Ang screensaver ng Omarchy ay ASCII art na tumatakbo sa mga random na text effect, isang instance bawat monitor. Isinasara ito ng anumang key, click, scroll o paggalaw ng mouse.

Maaari mo itong simulan on demand mula sa _System > Screensaver_ (`Super + Esc` ang nagbubukas ng System menu), na pipilitin itong lumabas kahit pinatay mo ang idle screensaver. Wala itong sariling hotkey bilang default.

Ang `omarchy toggle screensaver` ang nagpapatay ng idle one, kung mas gusto mong dumiretso mula sa pagtatrabaho papunta sa naka-lock.

Sa iyo ang logo na iginuguhit nito, at mababago mo ito sa ilalim ng _Appearance > Branding > Screensaver_. Mag-upload ng png o svg at iko-convert ito ng Omarchy sa ASCII. Tingnan ang [branding](42-branding.md).

Ang isang iyon ay tinatawag na Terminal Effects, at iyon ang default, pero hindi iyon ang nag-iisa. Piliin ang _Medusa_ sa ilalim ng _Appearance > Screensaver_ para sa mga translucent na jellyfish na lumalangoy papunta sa liwanag, sa mga kulay ng tema mo. Ang pagpili ng isa ay ipapakita ito agad.

Nagdadagdag ang _Install_ sa ibaba ng listahan ng isa mula sa isang git repository (`omarchy screensaver install <url>`), at lilitaw ang _Update_ at _Remove_ kapag mayroon ka nang sarili. O ipagawa sa agent mo ang isa mula sa simula: humingi ng flying toasters, isang starfield, o anumang naaalala mo nang buong puso, at ang omarchy-make-screensaver skill ang bahala mula roon. Ang screensaver na ginawa ng iba ay code na tumatakbo sa machine mo, tulad ng isang [plugin](46-shell-plugins.md), kaya mag-install mula sa mga taong pinagkakatiwalaan mo. Sa machine na walang GPU na magagamit sa pagguhit, tulad ng karamihan sa mga virtual machine, ipinapakita ng Omarchy ang Terminal Effects anuman ang pinili mo.

### Ang lock screen

Ina-lock ng `Super + Ctrl + L` ang machine. Pinapatakbo nito ang lock screen mula sa Omarchy shell, bina-blank ang display, nire-reset ang layout ng keyboard mo sa una para hindi mo tina-type ang password mo sa maling alphabet, at, kung pinapatakbo mo ito, ina-lock ang 1Password palabas.

Tumatanggap ang lock screen ng password, at tatanggap din ito ng fingerprint kapag nakapag-set up ka na ng isa. Saklaw iyon, at ang iba pang paraan ng pag-authenticate, sa [pag-authenticate ng hardware](38-hardware-authentication.md).

Pinipili ng `omarchy lock screen layout` kung ano ang hitsura nito: `field` para sa field ng password lamang, `clock` para sa malaking orasan sa ibabaw nito, `corner` para sa maliit na orasan sa sulok, o `splash` para sa parehong screen na nag-a-unlock ng drive mo. Iniiwan ng `omarchy lock screen blur off` na matalas ang wallpaper, at ipinapakita ng `omarchy-shell lock preview` ang resulta nang hindi nagla-lock. May dalang sariling lock screen ang ilang tema, at babalik ang sa iyo kapag lumipat ka sa susunod na tema.
