# Ang Bar sa Itaas

Ang strip sa itaas ng screen mo ang top bar. Ipinapakita nito ang workspaces mo, ang orasan, at ang estado ng tunog, network, baterya at iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit alamin kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Ang top bar ay bahagi ng Omarchy shell, ang iisang program na gumuguhit din ng menu, ng notifications, ng volume at brightness popups, at ng lock screen. Kaya perpekto itong tumutugma sa tema ng lahat ng iba pa at kaya agad nagbubukas ang panel sa halip na magsimula ng bagong app.

## Ano ang nasa ibabaw nito bilang default

Ang top bar ay may tatlong seksyon:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng Omarchy menu) at ang workspace indicators.
- **Gitna:** ang status [indicators](#indicators), ang orasan, Elsewhen (isang world clock), ang panahon, at isang Omarchy update badge.
- **Kanan:** ang system tray (mga icon mula sa tumatakbong apps), ang keyboard layout, agents, bluetooth, audio, network, display, at power. Kapag maraming tao ang [nagbabahagi ng computer](49-security.md#sharing-a-computer), may icon sa dulo para lumipat sa pagitan nila.

![Ang kaliwa ng top bar: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos ay agents, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ilan sa mga iyon ay lumalabas lang kapag may sasabihin sila:

- Lumalabas lang ang keyboard layout kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lang ang update badge kapag may naghihintay na Omarchy update.
- Lumalabas ang camera widget sa kanan habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa litrato nito.
- Lumalabas ang Shure MV7+ widget sa kanan habang nakasaksak ang microphone na iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at ilan ay tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: nasa right at middle buttons ang maraming magagandang bagay na nakatago.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | Bagong terminal | — |
| Workspaces | I-focus ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Clock | Calendar popup | I-cycle ang format ng label | Gitna: timezone picker |
| World clock | World clock panel | I-refresh | Gitna: i-refresh |
| Weather | Forecast popup | Buong panahon bilang notification | Gitna: i-refresh |
| Audio | Audio panel | I-mute | Gitna: panel · scroll: volume |
| Microphone | I-mute ang mic | — | Gitna: audio panel · scroll: input volume |
| Network | Network panel | — | — |
| Bluetooth | Bluetooth panel | I-toggle ang radio | — |
| Display | Display panel | — | Scroll: brightness |
| Power | Power panel | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Cover-art popup | Gitna: susunod · scroll: nakaraan/susunod |
| Agents | Agents panel | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | Mag-hover para ipakita ang drawer | Mag-right-click sa chevron para pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa table na iyan ay nasa top bar mo agad. Ang media widget (kung ano ang tumutugtog ngayon, na may scrolling na track at artist) at ang microphone widget ay parehong built in pero naka-off bilang default. Idagdag mo sila kung gusto mo sila, gaya ng inilarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click ng icon sa top bar ay nagbubukas ng panel, na isang tamang popup na may sliders, lists, at keyboard navigation sa halip na tooltip. Bawat isa ay may hotkey din, kaya hindi mo kailangang tumama sa 16-pixel na glyph:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | I-toggle ang ika-n panel sa kanang seksyon |

Ang Bluetooth, Audio, Display, at Power ay nasa Omarchy menu din sa ilalim ng _Setup > Hardware_, at Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Hindi read-outs ang mga panel. Dito mo talaga ginagawa ang bagay:

- **Audio** ay may master volume slider, output-device picker, at per-app mixer, kaya maaari mong hinaan ang isang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- **Network** ay nag-i-scan para sa Wi-Fi, nagpapakita ng signal strength, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- **Bluetooth** ay inililista ang devices mo na may connect/disconnect at battery levels. Ang pagpapares ng bago ay sakop sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- **Power** ay ipinapakita ang charge, laki, at health ng baterya mo, at kung gaano karaming baterya ang ginamit ng huling sleep. Ini-chart nito ang huling 24 oras ng battery level at oras sa power (mag-hover sa isang oras para makita kung ano ang ginamit nito) kasama ng screen-on time mo. Nililimitahan din nito ang charging para maingatan ang baterya (na may one-time na top-up hanggang 100% para kapag bumibiyahe ka), at nagpapalit ng power profiles (naaalala nito ang hiwalay na pinili para sa baterya at AC).
- **Display** ay nagpapakita ng isang display sa isang pagkakataon, kasama ng brightness, text size, scale, resolution, at refresh rate nito. Kapag higit sa isang screen, ang map sa ibaba ay nagpapakita ng lahat ng ito sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [monitors](34-monitors.md) para sa karagdagang detalye.
- **Clock** ay nagbubukas ng month grid na may ISO week numbers at month stepping.
- **World clock** ay nagpapanatili ng isang row bawat lungsod, kasama ng panahon nito at kung kumusta ang araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng time zones, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumibiyahe ka. Mag-hover sa isang lungsod at i-click ang person button para sabihin kung sino ang nakatira doon: mga simpleng pangalan, o `@` GitHub handles para dalhin ang kanilang mga mukha.

Bawat panel ay tumatanggap ng keyboard pati na rin ng mouse: gumagalaw ang arrows, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Ang `Super + Ctrl + 1-9` ay binibilang ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawang karagdagang widget ang lumalabas sa top bar lang kapag na-install mo ang katugmang service mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng status ang ginagawa. Tingnan ang [commercial apps & services](22-commercial-apps-services.md) para sa mismong services.

Ang **Tailscale** panel ay kumokonekta at nagdi-disconnect ng tailnet mo (ang private network na ginagawa ng Tailscale mula sa machines mo), nagpapalit sa pagitan ng accounts, at pumipili ng exit node, isang machine na dinadaanan palabas ng internet traffic mo (parehong lumalabas sa listahang iyon ang sarili mong machines at Mullvad regions).

Nagba-browse din ito ng machines mo. Kapag may napili ang isa, ipinapadala ng `s` ang files papunta dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na pinakamabilis na paraan para ilipat ang file papunta sa phone mo o ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat machine row, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang detalye.

Ang **Dropbox** panel ay humahawak ng login, nagpapakita kung gaano karaming storage ang nagamit mo na, at inililista ang kamakailang na-sync na files.

Ang pagtanggal ng alinmang service ay nag-aalis muli ng widget nito mula sa top bar.

## Tunog at Bluetooth

Dalawang panel ang sumasakop sa lahat ng tungkol sa naririnig mo at kung ano ang nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Pareho ring nagbubukas mula sa kanilang mga icon sa top bar.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Karaniwan iyon ay matagal na pagpindot sa power o Bluetooth button nito hanggang kumislap ang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Lilipat ang device pataas sa _CONNECTED_, at mula noon ay kusang kumokonekta muli ito kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang manu-mano, _Disconnect_, o _Forget_ para magsimulang muli.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ang headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

Ang Audio panel ay may tatlong bahagi:

- Ang _OUTPUT_ ay may volume, at bawat lugar na maaaring puntahan ng tunog: laptop speakers, headphones, monitor sa pamamagitan ng HDMI, Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, pati na ang tumutugtog na. Ang AirPods na may noise cancelling ay nagpapakita rin ng kanilang baterya at tatlong listening modes dito: hinaharangan ng _Noiseless_ ang mundo, nag-a-adjust ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- Ginagawa ng _INPUT_ ang parehong bagay para sa microphones.
- Inililista ng _SOURCES_ ang bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya maaari mong hinaan ang isang browser tab o isang game nang hindi ginagalaw ang iba. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng volume at mute keys ang inaasahan mo, at ang `Alt` kasama ng volume up o down ay gumagalaw sa mas pinong hakbang. Ang `Shift + Mute` ay tumatalon sa susunod na output, na mabilis na paraan para magpalit sa pagitan ng speakers at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, na naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng kalapit na devices |
| `omarchy bluetooth pair "AirPods Pro"` | I-pair, i-trust, at i-connect ang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Kapareho ng buttons ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa pinong hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang microphone |

Kung tuluyang tumigil sa paggana ang tunog o Bluetooth, tingnan ang [troubleshooting](50-troubleshooting.md).

## Mga Indicator

Ang maliit na cluster sa gitna ay ang indicators widget. Ito ay mga status glyph para sa modes na in-on mo: do not disturb, night light, isang nakabinbing [reminder](13-reminders.md), isang aktibong screen recording, at stay awake, pati na mga babala, pula sa karamihan ng themes, habang naka-on ang passwordless sudo o [passwordless login](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay hindi nakahahadlang. Mag-hover lang sa tabi nila, kung saan uupo ang inactive na mga ito, at ang mga iyon ay magfe-fade in na madilim, kaya maaari mong i-click ang isa para i-on ito nang hindi alam ang hotkey nito. Ang pag-click ng aktibo ay nag-o-off muli nito. Isa pa ay status lang: umiilaw nang pula ang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Ang mismong modes ay sakop sa [toggles](16-toggles-idle-screensaver.md).

Habang nakikinig ang [Omarchy Dictation](15-text-extraction-dictation.md), lumalabas ang microphone sa bar. I-click ito para ihinto ang recording at i-paste ang text.

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa `omarchy.indicators` entry sa [ang config file](#the-config-file). At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya iba't ibang seksyon ang maaaring magpakita ng iba't ibang subset.

## Pag-aayos muli ng bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Ginagawa mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop bawat widget (ang vertical bars ay bumabalik sa compact na icon-only na anyo). Ang click-and-hold ay nagsisimula ng parehong drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo para i-cycle ang background ng bar mula clear hanggang glassy hanggang opaque.
- **Ilipat ang widget.** I-drag ang anumang widget para ayusin muli ito o ihagis ito sa ibang seksyon. Dumudulas na magkakahiwalay ang iba pang widgets para magbigay ng puwang kung saan ito lalapag.

Ang gitna ng bar ay isang box: anuman ang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang widgets sa magkabilang panig nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget, lumalabas ang box bilang outline, o bilang linya sa bar kapag wala itong laman, at maaari kang mag-drop sa loob nito o sa tabi nito. Kapag ang drop ay lalapag sa box, lumalaki ang box para tanggapin ang widget.

Ang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer para tanggapin ito. Nakaupo ito doon pagkatapos ng app icons, lumalabas tuwing lumalabas ang drawer, at pinapanatiling bukas ang drawer nito habang nakataas ang panel nito. I-drag ito palabas pabalik sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa menu, nasa _Appearance > Menu Bar_ ang position, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na blurred ang nasa likod nito), o _Clear_.

Ang parehong mga bagay ay may commands, na siyang gusto mo para sa [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para idagdag o tanggalin nang tuluyan ang widget, gamitin ang plugin commands. Ini-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ng id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Isang taskbar o isang menu bar

Tatlong karagdagang widgets ang built in at naka-off bilang default, para sa bar na gumagana tulad ng nasa computer na pinanggalingan mo. Lumalabas sila sa bar sa itaas o ibaba.

| Widget | Ano ito | I-on ito |
| --- | --- | --- |
| Window list | Ang windows ng workspace ayon sa icon at title. I-click ang isa para i-focus ito, o para i-minimize ang kinaroroonan mo; ang middle-click ang nagsasara nito | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menus para sa app na kinaroroonan mo at sa windows nito, at isa para sa system kapag wala sa bar ang Omarchy menu | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Ang bersyon ng Omarchy at ang libreng memory | `omarchy plugin enable omarchy.screen-title` |

Ibinabalik din ng window list at menu bar ang minimized windows. Kung wala ang alinman, lumalabas ang dock na naka-off habang naka-minimize ang window.

Maaaring magdala ang Omarchy menu ng salita sa tabi ng logo nito, tulad ng Start:

```bash
omarchy bar set omarchy.menu label Start
```

Nagbubukas ang menu sa gitna ng screen. Para buksan ito laban sa button nito sa halip, tulad ng ginagawa ng start menu:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Pagtatago ng bar

Ang `Super + Shift + Space` ay ini-to-toggle ang bar na i-off at i-on muli. Patuloy na gumagana ang panels at hotkeys, nababawi mo lang ang pixels. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang config file

Lahat ito ay nakaimbak sa `~/.config/omarchy/shell.json`, sa ilalim ng `bar` key. Narito ang pinaikling bersyon:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Bawat widget ay isang entry sa isa sa limang layout arrays, at ang settings nito ay nakaupo nang inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang ini-cycle ng right-click), at `verticalFormat` ng clock ay pawang naroon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Ang `centerBegin` at `centerEnd` ay nakasabit sa magkabilang panig ng box, na siyang paraan kung paano nananatiling dead center ang clock kahit dumarating at umaalis ang weather at update badge. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwanang walang laman ito at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang patakarang sulit isaloob: **kapag may sarili ka nang `shell.json`, iyon ang mahalaga**. Hanggang wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ng file mismo, iyo na ito. Hindi pinagsasama ng Omarchy ang defaults nito sa file mo, kaya ang bagong default widgets sa hinaharap na Omarchy releases ay hindi kusang lalabas sa bar mo. Ibinabalik ng `omarchy bar defaults` ang shipped layout tuwing gusto mo ng malinis na panimula.

Ang parehong file ay naglalaman din ng idle timings mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
