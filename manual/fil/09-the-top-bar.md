# Ang Bar sa Itaas

Ang strip sa kahabaan ng itaas ng iyong screen ay ang bar sa itaas. Ipinapakita nito ang iyong mga workspace, ang orasan, at ang estado ng tunog, network, battery at iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Ang bar sa itaas ay bahagi ng Omarchy shell, ang iisang program na gumuguhit din ng menu, mga notification, mga popup ng volume at brightness, at ng lock screen. Kaya perpekto itong bumabagay sa tema ng lahat ng iba pa at kaya agad nagbubukas ang isang panel sa halip na magsimula ng bagong app.

## Ano ang nandito bilang default

Ang bar sa itaas ay may tatlong section:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng Omarchy menu) at ang mga indicator ng workspace.
- **Gitna:** ang mga [indicator](#indicators) ng estado, ang orasan, Elsewhen (isang world clock), ang panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng bar sa itaas: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng bar sa itaas: mga indicator ng estado, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng bar sa itaas: ang tray, pagkatapos ay mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Iilan lang sa mga iyon ang lumalabas kapag mayroon silang sasabihin:

- Lumalabas lang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lumalabas ang isang camera widget sa kanan habang ginagamit ang iyong webcam, na may gamma, contrast, at saturation para sa larawan nito.
- Lumalabas ang isang Shure MV7+ widget sa kanan habang nakasaksak ang microphone na iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at ilan ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: ang mga right at middle button ang pinagtataguan ng marami sa mga magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | Bagong terminal | — |
| Workspaces | Ituon sa workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Clock | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Weather | Popup ng taya ng panahon | Buong panahon bilang isang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Microphone | I-mute ang mic | — | Gitna: panel ng audio · scroll: input volume |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: brightness |
| Power | Panel ng power | I-toggle ang porsyento ng battery | — |
| Media | I-play/i-pause | Popup ng cover-art | Gitna: susunod · scroll: nakaraan/susunod |
| Agents | Panel ng mga agent | Ilunsad ang iyong agent | Gitna: i-refresh ang usage |
| Tray | I-hover para ipakita ang drawer | I-right-click ang chevron para pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa table na iyon ay nasa iyong bar sa itaas agad-agad. Ang media widget (kung ano ang tumutugtog ngayon, na may scrolling na track at artist) at ang microphone widget ay parehong built-in pero naka-off bilang default. Idagdag mo sila kung gusto mo sila, gaya ng inilalarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click ng isang icon sa bar sa itaas ay nagbubukas ng isang panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation sa halip na isang tooltip. Bawat isa ay mayroon ding hotkey, kaya hindi mo kailanman kailangang tumutok sa isang glyph na 16-pixel:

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
| `Super + Ctrl + 1-9` | I-toggle ang ika-n na panel sa kanang section |

Nasa Omarchy menu rin ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Ang mga panel ay hindi mga readout. Doon mo talaga ginagawa ang bagay:

- **Audio** ay may master volume slider, isang tagapili ng output-device, at isang per-app mixer, kaya maaari mong hinaan ang iisang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- **Network** ay nag-scan para sa Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- **Bluetooth** ay inililista ang iyong mga device na may connect/disconnect at mga antas ng battery. Sakop ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- **Power** ay ipinapakita ang charge, laki, at kalusugan ng iyong battery, at kung gaano karaming battery ang nagamit ng huling sleep. Iginuguhit nito ang nakaraang 24 oras ng antas ng battery at oras sa power (i-hover ang isang oras para makita kung ano ang nagamit nito) kasama ng iyong screen-on time. Nililimitahan din nito ang pag-charge para mapangalagaan ang battery (na may isang beses na top-up hanggang 100% para kapag bumiyahe ka), at nagpapalit ng mga power profile (naaalala nito ang hiwalay na pinili para sa battery at AC).
- **Display** ay ipinapakita ang isang display sa bawat pagkakataon, na may brightness, laki ng text, scale, resolution, at refresh rate nito. Kapag higit sa isang screen, ipinapakita ng isang mapa sa ibaba ang lahat ng mga ito sa kanilang mga relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang impormasyon.
- **Clock** ay nagbubukas ng isang month grid na may mga ISO week number at paghakbang sa buwan.
- **World clock** ay nagpapanatili ng isang row bawat lungsod, kasama ang panahon nito at kung kumusta ang araw nito. Nakakahanap ang paghahanap ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na maginhawa kapag bumibiyahe ka. I-hover ang isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle para dalhin din ang kanilang mga mukha.

Tinatanggap ng bawat panel ang keyboard pati na rin ang mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang section, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa bar sa itaas kapag na-install mo lang ang katugmang serbisyo mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng estado ang ginagawa ng dalawa. Tingnan ang [mga commercial app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Ang **Tailscale** panel ay kinokonekta at dinidiskonekta ang iyong tailnet (ang pribadong network na ginagawa ng Tailscale mula sa iyong mga machine), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dinadaanan palabas ng iyong internet traffic (parehong lumalabas sa listahang iyon ang sarili mong mga machine at mga rehiyon ng Mullvad).

Nagba-browse din ito ng iyong mga machine. Kapag may isa kang napili, nagpapadala ang `s` ng mga file papunta rito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na pinakamabilis na paraan para maglipat ng file papunta sa iyong telepono o ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. Mayroon ding send button sa bawat row ng machine, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang impormasyon.

Ang **Dropbox** panel ay pinangangasiwaan ang pag-login, ipinapakita kung gaano karaming storage ang nagamit mo na, at inililista ang mga kamakailang na-sync na file.

Ang pag-aalis sa alinman sa mga serbisyo ay magtatanggal muli ng widget nito mula sa bar sa itaas.

## Tunog at Bluetooth

Dalawang panel ang sumasakop sa lahat ng tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Parehong nagbubukas din mula sa kanilang mga icon sa bar sa itaas.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Karaniwan iyong long press sa power o Bluetooth button nito hanggang sa kumislap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Aakyat ang device papunta sa _CONNECTED_, at mula noon ay muli itong kumokonekta nang kusa kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang manu-mano, _Disconnect_ ito, o _Forget_ ito para magsimulang muli.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

Ang Audio panel ay may tatlong bahagi:

- _OUTPUT_ ay may volume, at bawat lugar na maaaring puntahan ng tunog: mga speaker ng laptop, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, kasama ang tumutugtog na. Ipinapakita rin dito ng AirPods na may noise cancelling ang kanilang battery at tatlong listening mode: hinaharangan ng _Noiseless_ ang mundo, umaangkop ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- _INPUT_ ay ginagawa ang pareho para sa mga microphone.
- _SOURCES_ ay inililista ang bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya maaari mong hinaan ang isang browser tab o isang laro nang hindi ginagalaw ang iba pa. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng mga volume at mute key ang inaasahan mo, at ang `Alt` kasama ang volume up o down ay gumagalaw sa mas pinong mga hakbang. Ang `Shift + Mute` ay tumatalon papunta sa susunod na output, na mabilis na paraan para magpalit sa pagitan ng mga speaker at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | Ipares, pagkatiwalaan, at ikonekta ang isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Pareho ng mga button ng panel |
| `omarchy audio output switch` | Tumalon papunta sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa mga pinong hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang microphone |

Kung tuluyang tumigil sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na cluster sa gitna ay ang widgets ng mga indicator. Ito ang mga status glyph para sa mga mode na na-on mo: do not disturb, night light, isang nakapilang [reminder](13-reminders.md), isang aktibong screen recording, at stay awake, pati ang mga pulang babala habang naka-on ang passwordless sudo o [passwordless login](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay hindi sila nakaharang. I-hover lang sa tabi nila, kung saan uupo ang mga hindi aktibo, at lalabas ang mga iyon nang dimmed, kaya maaari mong i-click ang isa para i-on ito nang hindi nalalaman ang hotkey nito. Ang pag-click ng isang aktibo ay pinapatay itong muli. Ang isa pa ay status lang: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Sakop ang mga mode mismo sa [toggles](16-toggles-idle-screensaver.md).

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa [ang config file](#the-config-file). At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ng iba't ibang subset ang iba't ibang section.

## Pag-aayos muli ng bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Ginagawa mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (ang mga vertical na bar ay bumabalik sa mga compact na anyong icon-only). Ang click-and-hold ay nagsisimula ng parehong drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo para paikot na palitan ang background ng bar mula clear papuntang glassy papuntang opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para ayusin muli ito o ihagis ito sa ibang section. Uuurong ang ibang mga widget para magbigay ng espasyo kung saan ito lalapag.

Ang gitna ng bar ay isang box: anuman ang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa magkabilang gilid nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget, lumalabas ang box bilang isang outline, o bilang isang linya sa bar kapag wala itong laman, at maaari mong ihulog papasok dito o sa tabi nito. Kapag ang isang drop ay lalapag sa box, lumalaki ang box para tanggapin ang widget.

Ang isang widget na gusto mong nandiyan pero hindi laging nakikita ay maaaring pumasok sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer para tanggapin ito. Nakaupo ito doon pagkatapos ng mga icon ng app, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakataas ang panel nito. I-drag ito palabas pabalik sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang position, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na blurred ang nasa likod nito), o _Clear_.

Ang parehong mga bagay ay may mga command, na siyang gusto mo para sa isang [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para magdagdag o mag-alis ng widget nang buo, gamitin ang mga plugin command. Ini-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ang id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Pagtatago ng bar

Ang `Super + Shift + Space` ay ino-off at ino-on muli ang bar. Patuloy na gumagana ang mga panel at hotkey, makukuha mo lang pabalik ang mga pixel. Nasa menu rin ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang config file

Naka-store ang lahat ng ito sa `~/.config/omarchy/shell.json`, sa ilalim ng `bar` key. Narito ang isang pinaikling bersyon:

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

Bawat widget ay isang entry sa isa sa limang layout array, at ang mga setting nito ay nasa inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinagpapalitan nang paikot ng right-click), at `verticalFormat` ng orasan ay lahat nakatira mismo doon sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Ang `centerBegin` at `centerEnd` ay nakasabit sa magkabilang gilid ng box, na siyang paraan kung paano nananatiling eksaktong nasa gitna ang orasan kahit dumarating at umaalis ang panahon at ang badge ng update. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong bakante at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang panuntunang sulit na isaloob: **kapag mayroon ka nang sarili mong `shell.json`, iyon ang bibilangin**. Hangga't wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ka mismo ng file, iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya ang mga bagong default widget sa mga susunod na release ng Omarchy ay hindi awtomatikong lalabas sa bar mo. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na simula.

Ang parehong file ay naglalaman din ng iyong mga idle timing sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
