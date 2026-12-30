# Mga Toggle, Idle at ang Screensaver

Marami sa binabago mo araw-araw ay hindi talaga setting. Isa itong mode na binubuksan mo sa loob ng isang oras at pinapatay mo ulit: night light habang nagtatrabaho ka nang gabi, huwag istorbohin habang nagpe-present ka, manatiling gising habang may pinapanood ka. Tinatawag iyon ng Omarchy na mga toggle, at pare-pareho ang paggana ng lahat ng ito: isang hotkey, isang entry sa menu, at isang command, na lahat ay tumatama sa iisang switch.

Sinasaklaw din ng kabanatang ito kung ano ang mangyayari kapag lumayo ka: ang screensaver, ang idle lock, at ang lock screen.

### Ang toggle menu

Direktang binubuksan ng `Super + Ctrl + O` ang _Trigger > Toggle_, o maaari kang maglakad papunta roon mula sa menu ng Omarchy (`Super + Space`). Katabi nito ang mga switch para sa hitsura ng desktop, sa ilalim ng _Appearance_.

Mula sa terminal, ang parehong mga switch ay `omarchy toggle <thing>`. Patakbuhin ang `omarchy toggle` nang mag-isa para makita ang buong grupo.

| Toggle | Hotkey | Command |
| ------ | ------ | ------- |
| Ilaw panggabi | — | `omarchy toggle nightlight` |
| Patahimikin ang mga notification | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manatiling gising (walang idle lock) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Pagkuha ng crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) pag-sync ng tema | — | `omarchy toggle theme sync` |
| Bar sa itaas | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen na desktop (walang bar, walang puwang) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Mga animation, blur at anino | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` na key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Nasa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`) ang mga switch ng touchpad, touchscreen, at hybrid GPU sa halip na sa ilalim ng Toggle, dahil lumalabas lang ang mga ito kapag talagang mayroon kang ganoong hardware. Mananatiling naka-off pagkatapos ng restart ang touchpad o touchscreen na pinatay mo.

Nasa _Appearance_ ang bar sa itaas (sa ilalim ng _Menu Bar_) at mga animation, pati ang ilang bagay na hindi mga command na `omarchy toggle` pero pareho ang ikinikilos: porsiyento ng baterya sa bar sa itaas, ang default na layout ng workspace, at sa ilalim ng _Windows_, mga puwang sa window (`Super + Shift + Backspace`) at ang square na aspect ng 1 window (`Super + Ctrl + Backspace`).

Kapag walang GPU ang desktop na magagamit sa pagguhit at kailangan nitong gumuhit gamit ang CPU sa halip, tulad sa mga Mac na hindi pa suportado ang GPU, sa karamihan ng mga virtual machine, o kapag nabigong mag-load ang isang graphics driver, pinapatay ng Omarchy ang mga animation, blur at anino para sa session na iyon at sinasabi sa iyo iyon nang isang beses gamit ang isang notification. Ibabalik sila ng _Appearance > Animations On_, at maaalala rin iyon ng Omarchy para sa mga susunod na session.

Para suriin ang isang toggle mula sa isang script, gamitin ang `omarchy toggle enabled`, na sumasagot gamit ang exit code nito:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Karamihan sa mga toggle ay isang flag file sa ilalim ng `~/.local/state/omarchy/toggles/`. Pinapangalanan ang mga flag ayon sa off na estado (`screensaver-off`, `suspend-off`, `bar-off`), kaya ang presensya ng mga ito ay nangangahulugang naka-disable ang feature.

### Mga indicator sa bar sa itaas

Kapag naka-on ang isang mode, makakakuha ka ng maliit na glyph sa gitna ng bar sa itaas sa tabi ng orasan. I-click ito para patayin ulit ang mode. Tingnan ang [mga indicator](09-the-top-bar.md#indicators) para sa kahulugan ng bawat isa at kung paano panatilihing laging nakikita ang mga ito.

### Ilaw panggabi

Pinapainit ng ilaw panggabi ang screen sa 4000K, at ibabalik ito ng pag-toggle ulit sa 6500K. I-flip ito mula sa toggle menu (`Super + Ctrl + O`) o gamit ang `omarchy toggle nightlight`. Pinapatakbo ito ng isang program na tinatawag na hyprsunset, na sinisimulan ng toggle para sa iyo kung hindi pa ito tumatakbo.

Sa default, mananatiling hindi nagagalaw ang screen hanggang hilingin mo ang init. Kung mas gusto mong magpalit ito ayon sa orasan, buksan ang _Setup > Config > Hyprsunset_ at palitan ang profile ng isang time profile:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pagkatapos ay simulan ang hyprsunset sa pag-login sa pamamagitan ng pagdaragdag ng `o.launch_on_start("hyprsunset")` sa `~/.config/hypr/autostart.lua`. Fixed ang pares na 4000K/6500K na ginagamit ng toggle, kaya ang _Setup > Config > Hyprsunset_ din ang pupuntahan mo kung gusto mo ng ibang temperature.

### Huwag istorbohin

Pinapatahimik ng `Super + Ctrl + Alt + ,` ang mga notification, at nasa bar sa itaas ang indicator ng kampanang may ekis habang naka-on ito. Walang mawawala: pinipigilan muna ang mga pinatahimik na notification, at ibinabalik ng `Super + Shift + Alt + ,` ang huling ilan sa screen. Tingnan ang [pagpapatahimik ng mga notification](12-notices.md#silencing-notifications) para sa kung ano ang nakakalusot pa rin.

### Idle

Kapag huminto ka sa paggamit ng machine, magsisimula ang screensaver pagkatapos ng dalawa at kalahating minuto at magla-lock ang screen pagkatapos ng lima. Ang mga timing ay isang top-level na `idle` block sa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Parehong numero ay mga segundo na binibilang mula sa sandaling naging idle ka, hindi mula sa isa't isa. Kaya sa mga default, aagaw ang lock screen sa loob ng limang minuto, tumakbo man ang screensaver o hindi. I-save ang file at agad na kukunin ng shell ang mga bagong timing.

Kung aalisin mo ang screensaver bago ang deadline ng lock, mabibilang iyon bilang activity at makakansela ang nakabinbing lock. Hindi ka mala-lock out dahil lang sumulyap ka sa machine mo.

Para tuluyang ihinto ang pag-lock kapag idle, binubuksan ng `Super + Ctrl + I` (o `omarchy toggle idle`) ang stay awake, at lilitaw ang indicator ng tasa ng kape sa bar sa itaas. Iyon ang pipindutin mo bago ang isang mahabang presentation o isang build na gusto mong panoorin. Pindutin ito ulit para bumalik sa normal. Inililimbag ng `omarchy toggle idle status` ang kasalukuyang estado bilang JSON kung kailangan mo ito mula sa isang script.

Tungkol ito sa pag-lock at sa screensaver, hindi sa power. May sarili nilang setup ang suspend at hibernation sa [pagtulog ng system](37-system-sleep.md).

### Ang screensaver

Ang screensaver ng Omarchy ay ASCII art na tumatakbo sa mga random na text effect, isang instance bawat monitor. Isinasara ito ng anumang key, click, scroll o paggalaw ng mouse.

Maaari mo itong simulan kapag gusto mo mula sa _System > Screensaver_ (`Super + Esc` ang nagbubukas sa System menu), na pipilitin itong lumabas kahit pinatay mo ang idle na screensaver. Wala itong sariling hotkey sa default.

Ang `omarchy toggle screensaver` ang nagpapatay sa idle na isa, kung mas gusto mong dumiretso mula sa pagtatrabaho papunta sa naka-lock.

Sa iyo ang logo na iginuguhit nito at maaari mo itong baguhin, sa ilalim ng _Appearance > Branding > Screensaver_. Mag-upload ng png o svg at iko-convert ito ng Omarchy sa ASCII. Tingnan ang [branding](42-branding.md).

Terminal Effects ang tawag sa isang iyon, at iyon ang default, pero hindi iyon ang nag-iisa. Piliin ang _Medusa_ sa ilalim ng _Appearance > Screensaver_ para sa mga translucent na dikya na lumalangoy papunta sa liwanag, sa mga kulay ng tema mo. Agad itong ipapakita kapag pumili ka ng isa.

Ang _Install_ sa ibaba ng listahan ay nagdaragdag ng isa mula sa isang git repository (`omarchy screensaver install <url>`), at lilitaw ang _Update_ at _Remove_ kapag mayroon ka nang sarili. O ipagawa mo sa agent mo ang isa mula sa simula: humingi ng mga flying toaster, isang starfield, o anumang maganda mong naaalala, at ang omarchy-make-screensaver skill na ang bahala mula doon. Ang screensaver na ginawa ng iba ay code na tumatakbo sa machine mo, tulad ng isang [plugin](46-shell-plugins.md), kaya mag-install mula sa mga taong pinagkakatiwalaan mo. Sa isang machine na walang GPU na magagamit sa pagguhit, tulad ng karamihan ng mga virtual machine, ipinapakita ng Omarchy ang Terminal Effects anuman ang pinili mo.

### Ang lock screen

Ang `Super + Ctrl + L` ang nagla-lock sa machine. Pinapatakbo niyon ang lock screen mula sa Omarchy shell, pinapadilim ang display, nire-reset ang layout ng keyboard mo sa una para hindi mo mai-type ang password mo sa maling alpabeto, at, kung pinapatakbo mo ito, nila-lock ang 1Password palabas.

Tumatanggap ang lock screen ng password, at tatanggap din ito ng fingerprint kapag nakapag-set up ka na ng isa. Saklaw iyon, at ang iba pang paraan ng pag-authenticate, sa [pag-authenticate gamit ang hardware](38-hardware-authentication.md).

Pinipili ng `omarchy lock screen layout` kung ano ang magiging hitsura nito: `field` para sa field ng password lang, `clock` para sa malaking orasan sa ibabaw nito, `corner` para sa maliit na orasan sa sulok, o `splash` para sa parehong screen na nag-a-unlock sa drive mo. Iniiwan ng `omarchy lock screen blur off` na matalas ang wallpaper, at ipinapakita ng `omarchy-shell lock preview` ang resulta nang hindi nagla-lock. May dalang lock screen ang ilang tema na sarili nila, at babalik ang sa iyo kapag lumipat ka sa susunod na tema. Kung pumili ka ng ibang hitsura sa ibabaw nito, ibabalik ng `omarchy lock screen layout theme` ang sa tema.
