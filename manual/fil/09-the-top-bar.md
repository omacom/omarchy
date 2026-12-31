# Ang Bar sa Itaas

Ang strip sa may itaas ng screen mo ang bar sa itaas. Ipinapakita nito ang mga workspace mo, ang orasan, at ang estado ng tunog, network, baterya at ng iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Bahagi ang bar sa itaas ng Omarchy shell, ang iisang program na gumuguhit din ng menu, ng mga notification, ng mga popup para sa volume at brightness, at ng lock screen. Kaya perpekto ang tema nito kasama ng lahat ng iba pa at kaya agad-agad nagbubukas ang isang panel imbes na magsimula ng bagong app.

## Ano ang narito ayon sa default

May tatlong seksyon ang bar sa itaas:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng menu ng Omarchy) at ang mga indicator ng workspace.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, ang Elsewhen (isang world clock), ang panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng bar sa itaas: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng bar sa itaas: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng bar sa itaas: ang tray, pagkatapos ay mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ilan sa mga iyon ay lumalabas lang kapag mayroon silang sasabihin:

- Lumalabas lang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lumalabas sa kanan ang isang camera widget habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa larawan nito.
- Lumalabas sa kanan ang isang Shure MV7+ widget habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: nasa right at middle button nagtatago ang marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Menu ng Omarchy | Bagong terminal | — |
| Mga Workspace | Ituon ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Orasan | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Panahon | Popup ng forecast | Buong panahon bilang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Mikropono | I-mute ang mic | — | Gitna: panel ng audio · scroll: volume ng input |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: brightness |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover-art | Gitna: susunod · scroll: nakaraan/susunod |
| Mga Agent | Panel ng mga agent | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | I-hover para ipakita ang drawer | I-right-click ang chevron para pamahalaan | — |
| Update ng Omarchy | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa bar sa itaas mo agad-agad. Ang media widget (kung ano ang tumutugtog ngayon, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built-in pero naka-off ayon sa default. Idagdag mo sila kung gusto mo sila, gaya ng inilalarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click sa isang icon sa bar sa itaas ay nagbubukas ng panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation imbes na isang tooltip. Bawat isa ay mayroon ding hotkey, kaya hindi mo na kailangang tumutok sa isang 16-pixel na glyph:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Kalendaryo |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Mga Agent |
| `Super + Ctrl + 1-9` | I-toggle ang ika-n na panel sa kanang seksyon |

Nasa menu rin ng Omarchy ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Hindi mga readout lang ang mga panel. Dito mo talaga ginagawa ang bagay:

- May master volume slider, tagapili ng output-device, at per-app mixer ang **Audio**, kaya maaari mong hinaan ang iisang tab ng browser na iyon nang hindi ginagalaw ang lahat ng iba pa.
- Nag-i-scan ang **Network** para sa Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- Inililista ng **Bluetooth** ang mga device mo na may connect/disconnect at mga antas ng baterya. Saklaw ang pag-pair ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- Ipinapakita ng **Power** ang charge, laki, at kalusugan ng baterya mo, at kung gaano karaming baterya ang nagamit ng huling sleep. Ini-chart nito ang huling 24 oras ng antas ng baterya at oras sa power (i-hover ang isang oras para makita kung ano ang nagamit nito) kasabay ng screen-on time mo. Nililimitahan din nito ang pag-charge para maingatan ang baterya (na may isang-beses na top-up hanggang 100% para kapag bumabiyahe ka), at nagpapalit ito ng mga power profile (naaalala nito ang hiwalay na pinili para sa baterya at AC).
- Ipinapakita ng **Display** ang isang display sa bawat pagkakataon, na may brightness, laki ng teksto, scale, resolution, at refresh rate nito. Kapag may higit sa isang screen, ipinapakita ng mapa sa ibaba ang lahat ng iyon sa relatibong laki ng mga iyon: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang impormasyon.
- Nagbubukas ang **Orasan** ng grid ng buwan na may mga ISO week number at pagpapalit ng buwan.
- Nagpapanatili ang **World clock** ng isang row bawat lungsod, na may panahon nito at kung kumusta ang araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ka sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumabiyahe ka. I-hover ang isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle para isama ang mga mukha nila.

Tumatanggap din ang bawat panel ng keyboard pati na rin ng mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, lumilipat ang `Tab` sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa bar sa itaas lang kapag na-install mo na ang tumutugmang serbisyo mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng status ang ginagawa ng mga iyon. Tingnan ang [mga komersyal na app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Kinokonekta at dinidiskonekta ng **Tailscale** panel ang tailnet mo (ang pribadong network na ginagawa ng Tailscale mula sa mga machine mo), nagpapalit ito sa pagitan ng mga account, at pumipili ito ng exit node, isang machine na dinadaanan palabas ng internet traffic mo (parehong lumalabas sa listahang iyon ang sarili mong mga machine at ang mga Mullvad region).

Nagba-browse din ito ng mga machine mo. Kapag may napili na isa, nagpapadala ang `s` ng mga file papunta roon sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na siyang pinakamabilis na paraan para maglipat ng file papunta sa telepono mo o sa ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat row ng machine, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang impormasyon.

Pinangangasiwaan ng **Dropbox** panel ang pag-login, ipinapakita kung gaano karaming storage ang nagamit mo na, at inililista ang mga kamakailang na-sync na file.

Ang pag-aalis sa alinman sa mga serbisyo ay nagtatanggal muli ng widget nito mula sa bar sa itaas.

## Tunog at Bluetooth

Sinasaklaw ng dalawang panel ang lahat tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Pareho ring nagbubukas mula sa mga icon ng mga iyon sa bar sa itaas.

### Pagkonekta ng mga Bluetooth headphone, speaker, mouse, at keyboard

1. Ilagay ang device sa pairing mode. Karaniwan iyon ay matagal na pagpindot sa power o Bluetooth button nito hanggang sa kumislap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Umaakyat ang device papunta sa _CONNECTED_, at mula noon ay kusang kumokonekta ulit ito kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang mano-mano, _Disconnect_ ito, o _Forget_ ito para magsimula ulit.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- Nasa _OUTPUT_ ang volume, at bawat lugar na maaaring puntahan ng tunog: mga speaker ng laptop, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, pati na ang tumutugtog na. Ipinapakita rin dito ng mga AirPods na may noise cancelling ang baterya ng mga iyon at tatlong listening mode: hinaharangan ng _Noiseless_ ang mundo, umaayon ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- Ginagawa ng _INPUT_ ang pareho para sa mga mikropono.
- Inililista ng _SOURCES_ ang bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya maaari mong hinaan ang isang tab ng browser o isang laro nang hindi ginagalaw ang iba pa. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng mga volume at mute key ang inaasahan mo, at ang `Alt` kasama ng volume up o down ay gumagalaw sa mas maliliit na hakbang. Ang `Shift + Mute` ay tumatalon sa susunod na output, na siyang mabilis na paraan para magpalipat-lipat sa pagitan ng mga speaker at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, na naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | Mag-pair, mag-trust, at magkonekta ng device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Pareho ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa maliliit na hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung tuluyang tumigil sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Mga status glyph ito para sa mga mode na in-on mo: do not disturb, night light, isang nakabinbing [paalala](13-reminders.md), isang aktibong screen recording, at stay awake, pati na mga babala, pula sa karamihan ng tema, habang naka-on ang passwordless sudo o ang [pag-login nang walang password](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay hindi sila nakahahadlang. I-hover lang sa tabi ng mga iyon, kung saan uupo sana ang mga hindi aktibo, at unti-unting lilitaw ang mga iyon nang malabo, kaya maaari mong i-click ang isa para i-on ito nang hindi nalalaman ang hotkey nito. Ang pag-click sa aktibong isa ay nag-o-off ulit dito. Isa pa ang para lang sa status: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Saklaw mismo ang mga mode sa [mga toggle](16-toggles-idle-screensaver.md).

Habang nakikinig ang [Omarchy Dictation](15-text-extraction-dictation.md), lumalabas ang isang mikropono sa bar. I-click ito para ihinto ang recording at i-paste ang teksto.

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa [ang config file](#the-config-file). At kung ilan lang sa mga iyon ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ng iba't ibang subset ang iba't ibang seksyon.

## Pag-aayos muli ng bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Ginagawa mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaayon ang bawat widget (bumabalik ang mga vertical bar sa mga compact na form na icon lang). Sinisimulan ng click-and-hold ang parehong pag-drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo para palitan nang paikot ang background ng bar mula clear papuntang glassy papuntang opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para ayusin muli ito o ihagis ito sa ibang seksyon. Dumudulas na naghihiwalay ang ibang mga widget para magbigay ng lugar kung saan ito lalapag.

Isang box ang gitna ng bar: anuman ang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa alinmang gilid nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget ay lumalabas ang box bilang outline, o bilang linya sa buong bar kapag wala itong laman, at maaari kang maglaglag papasok dito o sa tabi nito. Kapag papasok sa box lalapag ang isang paglaglag, lumalaki ang box para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at bubukas ang drawer para tanggapin ito. Umuupo ito roon pagkatapos ng mga icon ng app, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakataas ang panel nito. I-drag ito palabas ulit papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang posisyon, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na naka-blur ang nasa likod nito), o _Clear_.

May mga command din ang parehong mga bagay, na siyang gusto mo para sa isang [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para ganap na magdagdag o mag-alis ng widget, gamitin ang mga plugin command. Ini-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ng id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Isang taskbar o isang menu bar

Tatlo pang widget ang built-in at naka-off ayon sa default, para sa isang bar na gumagana tulad ng nasa computer na pinanggalingan mo. Lumalabas sila sa isang bar sa may itaas o ibaba.

| Widget | Ano ito | I-on ito |
| --- | --- | --- |
| Window list | Ang mga window ng workspace ayon sa icon at pamagat. I-click ang isa para ituon ito, o para i-minimize ang kinaroroonan mo; nag-i-middle-click para isara ito | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Mga menu para sa app na kinaroroonan mo at sa mga window nito, at isa para sa system kapag wala sa bar ang menu ng Omarchy | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Ang bersyon ng Omarchy at ang memory na libre | `omarchy plugin enable omarchy.screen-title` |

Ibinabalik din ng window list at ng menu bar ang mga naka-minimize na window. Kung wala ang alinman sa mga iyon, lumalabas ang isang dock na naka-off habang may naka-minimize na window.

Maaaring magdala ang menu ng Omarchy ng isang salita sa tabi ng logo nito, tulad ng Start:

```bash
omarchy bar set omarchy.menu label Start
```

Nagbubukas ang menu sa gitna ng screen. Para buksan ito laban sa button nito sa halip, gaya ng ginagawa ng isang start menu:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Pagtatago ng bar

Ini-toggle ng `Super + Shift + Space` ang bar na i-off at ibalik na i-on. Patuloy na gumagana ang mga panel at hotkey, nababawi mo lang ang mga pixel. Nasa menu rin ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang config file

Nakaimbak ang lahat ng ito sa `~/.config/omarchy/shell.json`, sa ilalim ng `bar` key. Narito ang isang pinaikling bersyon:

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

Bawat widget ay isang entry sa isa sa limang layout array, at nakaupo ang mga setting nito nang inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinagpapalitan nang paikot ng right-click), at `verticalFormat` ng orasan ay pawang naroon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Nakasabit ang `centerBegin` at `centerEnd` sa alinmang gilid ng box, na siyang paraan kung paano nananatiling eksaktong nasa gitna ang orasan kahit pa dumarating at umaalis ang panahon at ang badge ng update. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong walang laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang patakarang sulit tandaan: **kapag mayroon ka nang sarili mong `shell.json`, iyon ang mahalaga**. Hanggang sa wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ka mismo ng file, sa iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya hindi kusang lilitaw sa bar mo ang mga bagong default widget sa mga susunod na release ng Omarchy. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na simula.

Naglalaman din ang parehong file ng mga idle timing mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
