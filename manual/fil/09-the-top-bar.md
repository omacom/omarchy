# Ang Bar sa Itaas

Ang strip sa tuktok ng screen mo ay ang top bar. Ipinapakita nito ang mga workspace mo, ang orasan, at ang estado ng tunog, network, baterya at ng iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Bahagi ang top bar ng Omarchy shell, ang iisang program na gumuguhit din ng menu, ng mga notification, ng mga popup para sa volume at brightness, at ng lock screen. Kaya perpektong tumutugma ang tema nito sa lahat ng iba pa at kaya agad nagbubukas ang isang panel imbes na magsimula ng bagong app.

## Ano ang nasa ibabaw nito bilang default

May tatlong seksyon ang top bar:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng Omarchy menu) at ang mga workspace indicator.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, ang Elsewhen (isang world clock), ang panahon, at isang Omarchy update badge.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang keyboard layout, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng top bar: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Lumalabas lang ang ilan sa mga iyon kapag may sasabihin sila:

- Lumalabas lang ang keyboard layout kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lang ang update badge kapag may naghihintay na Omarchy update.
- Lumalabas ang isang camera widget sa kanan habang ginagamit ang webcam mo, kasama ang gamma, contrast, at saturation para sa larawan nito.
- Lumalabas ang isang Shure MV7+ widget sa kanan habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: nasa right at middle button nagtatago ang marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / pag-scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | Bagong terminal | — |
| Mga Workspace | I-focus ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Orasan | Calendar popup | Paikutin ang format ng label | Gitna: tagapili ng timezone |
| World clock | World clock panel | I-refresh | Gitna: i-refresh |
| Panahon | Forecast popup | Buong panahon bilang notification | Gitna: i-refresh |
| Audio | Audio panel | I-mute | Gitna: panel · scroll: volume |
| Mikropono | I-mute ang mic | — | Gitna: audio panel · scroll: input volume |
| Network | Network panel | — | — |
| Bluetooth | Bluetooth panel | I-toggle ang radio | — |
| Display | Display panel | — | Scroll: brightness |
| Power | Power panel | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Cover-art popup | Gitna: susunod · scroll: nakaraan/susunod |
| Mga Agent | Agents panel | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | I-hover para ipakita ang drawer | I-right-click ang chevron para pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa table na iyon ay nasa top bar mo agad. Ang media widget (kung ano ang tumutugtog ngayon, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built in pero naka-off bilang default. Idagdag mo sila kung gusto mo sila, gaya ng inilarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click ng icon sa top bar ay nagbubukas ng panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation imbes na tooltip. May hotkey din ang bawat isa, kaya hindi mo kailanman kailangang tumutok sa isang 16-pixel na glyph:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Mga Agent |
| `Super + Ctrl + 1-9` | I-toggle ang ika-n na panel sa kanang seksyon |

Nasa Omarchy menu din ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa habang nasa bar ang icon nito.

Hindi mga readout lang ang mga panel. Dito mo talaga ginagawa ang bagay:

- **Audio** ay may master volume slider, isang output-device picker, at isang per-app mixer, kaya mapapahina mo ang isang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- **Network** ay nag-i-scan para sa Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- **Bluetooth** ay naglilista ng mga device mo na may connect/disconnect at mga antas ng baterya. Saklaw ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- **Power** ay nagpapakita ng charge, laki, at health ng baterya mo, at kung gaano karaming baterya ang nagamit ng huling sleep. Ipinapakita nito sa chart ang huling 24 oras ng antas ng baterya at oras sa power (i-hover ang isang oras para makita kung ano ang nagamit nito) kasama ang screen-on time mo. Nililimitahan din nito ang pag-charge para mapangalagaan ang baterya (na may one-time na top-up hanggang 100% para sa pagbiyahe mo), at nagpapalit ito ng mga power profile (natatandaan nito ang magkahiwalay na pinili para sa baterya at AC).
- **Display** ay nagpapakita ng isang display sa isang pagkakataon, kasama ang brightness, laki ng text, scale, resolution, at refresh rate nito. Kapag higit sa isang screen, ipinapakita ng isang mapa sa ibaba ang lahat ng iyon sa kanilang mga relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para paikutin ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang detalye.
- **Orasan** ay nagbubukas ng month grid na may mga ISO week number at paghakbang sa buwan.
- **World clock** ay nagpapanatili ng isang row bawat lungsod, kasama ang panahon nito at kung kumusta ang araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ka sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumabiyahe ka. I-hover ang isang lungsod at i-click ang person button para sabihin kung sino ang nakatira roon: mga simpleng pangalan, o mga `@` GitHub handle para isama ang mga mukha nila.

Tumatanggap din ang bawat panel ng keyboard pati ng mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa top bar kapag na-install mo lang ang tugmang serbisyo mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng status ang ginagawa ng dalawa. Tingnan ang [mga komersyal na app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Kumokonekta at dumidiskonekta ang **Tailscale** panel sa tailnet mo (ang pribadong network na ginagawa ng Tailscale mula sa mga machine mo), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dinadaanan palabas ng internet traffic mo (parehong lumalabas sa listahang iyon ang sarili mong mga machine at mga Mullvad region).

Nagba-browse din ito ng mga machine mo. Kapag may napili na isa, nagpapadala ang `s` ng mga file papunta rito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na siyang pinakamabilis na paraan para maglipat ng file papunta sa phone mo o sa ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat machine row, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang detalye.

Hinahawakan ng **Dropbox** panel ang pag-login, ipinapakita kung gaano karaming storage ang nagamit mo na, at inililista ang mga file na kamakailang na-sync.

Ang pag-alis sa alinmang serbisyo ay nagbabalik ng widget nito mula sa top bar.

## Tunog at Bluetooth

Dalawang panel ang sumasaklaw sa lahat tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Pareho ring nagbubukas mula sa kanilang mga icon sa top bar.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Karaniwan iyong long press sa power o Bluetooth button nito hanggang kumurap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Umaakyat ang device papunta sa _CONNECTED_, at mula noon ay kusa itong kumokonekta ulit kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang manu-mano, _Disconnect_ ito, o _Forget_ ito para magsimula ulit.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ang headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- _OUTPUT_ ay may volume, at bawat lugar na maaaring puntahan ng tunog: laptop speakers, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, pati na ang tumutugtog na. Ipinapakita rin dito ng AirPods na may noise cancelling ang baterya nila at tatlong listening mode: hinaharangan ng _Noiseless_ ang mundo, umaangkop ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- _INPUT_ ay gumagawa ng pareho para sa mga mikropono.
- _SOURCES_ ay naglilista ng bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya mapapahina mo ang isang browser tab o isang laro nang hindi ginagalaw ang iba pa. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng volume at mute keys ang inaasahan mo, at ang `Alt` na may volume up o down ay gumagalaw nang mas pinong hakbang. Ang `Shift + Mute` ay tumatalon sa susunod na output, na siyang mabilis na paraan para magpalipat-lipat sa pagitan ng speakers at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, natatandaan sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng kalapit na mga device |
| `omarchy bluetooth pair "AirPods Pro"` | Ipares, pagkatiwalaan, at ikonekta ang isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Pareho ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa pinong hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung tumigil nang tuluyan sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Mga status glyph ito para sa mga mode na in-on mo: do not disturb, night light, isang nakapilang [paalala](13-reminders.md), isang aktibong screen recording, at stay awake, pati mga pulang babala habang naka-on ang passwordless sudo o [pag-login na walang password](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay nananatiling hindi nakahahadlang. I-hover lang sa tabi nila, kung saan uupo sana ang mga hindi aktibo, at ang mga iyon ay dahan-dahang lilitaw na dimmed, kaya maaari mong i-click ang isa para i-on ito nang hindi nalalaman ang hotkey nito. Ang pag-click ng aktibong isa ay nag-o-off ulit dito. Isa pa ay status lang: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Saklaw ang mga mode mismo sa [mga toggle](16-toggles-idle-screensaver.md).

Habang nakikinig ang [Omarchy Dictation](15-text-extraction-dictation.md), lumalabas ang isang mikropono sa bar. I-click ito para ihinto ang recording at i-paste ang text.

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa `omarchy.indicators` entry sa [ang config file](#the-config-file). At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ang magkakaibang seksyon ng magkakaibang subset.

## Pag-aayos muli ng bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Ginagawa mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (bumabalik ang mga vertical bar sa mga compact na icon-only na anyo). Nagsisimula ang isang click-and-hold ng parehong drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo na iyon para paikutin ang background ng bar mula clear papuntang glassy papuntang opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para muling ayusin ito o ihagis ito papunta sa ibang seksyon. Dumudulas pahiwa ang ibang mga widget para magbigay ng lugar kung saan ito lalapag.

Ang gitna ng bar ay isang box: anumang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa alinmang panig nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget ay ipinapakita ang box bilang outline, o isang linya sa bar kapag bakante ito, at maaari kang maghulog sa loob nito o sa tabi nito. Kapag ang isang hulog ay lalapag sa box, lumalaki ang box para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer para tanggapin ito. Nakaupo ito roon pagkatapos ng mga app icon, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito pabalik palabas papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang position, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na blurred ang nasa likod nito), o _Clear_.

May mga command din ang parehong mga bagay, na siyang gusto mo para sa isang [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para magdagdag o mag-alis ng widget nang tuluyan, gamitin ang mga plugin command. Inipi-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ang id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Isang taskbar o isang menu bar

Tatlo pang widget ang built in at naka-off bilang default, para sa isang bar na gumagana gaya ng nasa computer na pinanggalingan mo. Lumalabas sila sa isang bar sa itaas o ibaba.

| Widget | Ano ito | Paano ito i-on |
| --- | --- | --- |
| Window list | Ang mga window ng workspace ayon sa icon at title. I-click ang isa para i-focus ito, o para i-minimize ang kinaroroonan mo; isinasara ito ng middle-click | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Mga menu para sa app na kinaroroonan mo at sa mga window nito, at isa para sa system kapag wala sa bar ang Omarchy menu | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Ang bersyon ng Omarchy at ang memory na libre | `omarchy plugin enable omarchy.screen-title` |

Ibinabalik din ng window list at ng menu bar ang mga naka-minimize na window. Kung wala ang alinman, lalabas ang isang dock na naka-off habang may naka-minimize na window.

Maaaring magdala ang Omarchy menu ng isang salita sa tabi ng logo nito, gaya ng Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Pagtatago ng bar

Ini-toggle ng `Super + Shift + Space` ang bar na naka-off at pabalik na naka-on. Patuloy na gumagana ang mga panel at hotkey, nababawi mo lang ang mga pixel. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide_.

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

Ang bawat widget ay isang entry sa isa sa limang layout array, at nakaupo ang mga setting nito nang inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinapaikot ng right-click), at `verticalFormat` ng orasan ay pawang naroon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: anumang nasa loob nito ay nakagitna sa screen bilang isang grupo. Ang `centerBegin` at `centerEnd` ay nakasabit sa alinmang panig ng box, na siyang paraan kung paano nananatiling eksaktong nasa gitna ang orasan kahit pa dumarating at umaalis ang panahon at update badge. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong bakante at magkikita ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang tuntuning sulit na isaloob: **kapag may sarili ka nang `shell.json`, iyon ang mahalaga**. Hanggang wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ka mismo ng file, sa iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya ang mga bagong default widget sa mga susunod na Omarchy release ay hindi awtomatikong lilitaw sa bar mo. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na panimula.

Ang parehong file ay naglalaman din ng mga idle timing mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
