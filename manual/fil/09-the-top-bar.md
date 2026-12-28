# Ang Bar sa Itaas

Ang strip sa itaas ng screen mo ay ang top bar. Ipinapakita nito ang mga workspace mo, ang orasan, at ang estado ng tunog, network, baterya at iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Ang top bar ay bahagi ng Omarchy shell, ang iisang program na gumuguhit din ng menu, ng mga notification, ng mga popup para sa volume at brightness, at ng lock screen. Kaya perpekto ang tema nito kasama ng lahat ng iba pa at kaya agad nagbubukas ang isang panel sa halip na magsimula ng bagong app.

## Ano ang nandito bilang default

May tatlong seksyon ang top bar:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng Omarchy menu) at ang mga indicator ng workspace.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, Elsewhen (isang world clock), ang panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng top bar: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos ay mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ililan lang sa mga iyon ang lumalabas kapag may sasabihin sila:

- Lalabas lang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o input method.
- Lalabas lang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lalabas ang isang camera widget sa kanan habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa larawan nito.
- Lalabas ang isang Shure MV7+ widget sa kanan habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng marami: nasa right at middle button ang marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | Bagong terminal | — |
| Mga Workspace | I-focus ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Orasan | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Panahon | Popup ng forecast | Buong panahon bilang isang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Mikropono | I-mute ang mic | — | Gitna: panel ng audio · scroll: input volume |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: brightness |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover-art | Gitna: susunod · scroll: nakaraan/susunod |
| Mga Agent | Panel ng mga Agent | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | I-hover para ipakita ang drawer | Mag-right-click sa chevron para pamahalaan | — |
| Update ng Omarchy | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa top bar mo agad. Ang media widget (kung ano ang tumutugtog ngayon, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built in pero naka-off bilang default. Idagdag mo sila kung gusto mo sila, gaya ng inilalarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click ng isang icon sa top bar ay nagbubukas ng isang panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation sa halip na isang tooltip. May hotkey din ang bawat isa, kaya hindi mo na kailangang tumudla sa isang 16-pixel na glyph:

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

Nasa Omarchy menu din ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Hindi lang basta readout ang mga panel. Dito mo talaga ginagawa ang bagay:

- **Audio** ay may master volume slider, isang tagapili ng output-device, at isang per-app mixer, kaya mapapahina mo ang isang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- **Network** ay nag-i-scan ng Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- **Bluetooth** ay inililista ang mga device mo na may connect/disconnect at mga antas ng baterya. Saklaw ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- **Power** ay ipinapakita ang charge, laki, at health ng baterya mo, at kung gaano karaming baterya ang nagamit ng huling sleep. Ipinapakita nito sa chart ang huling 24 oras ng antas ng baterya at oras sa power (i-hover ang isang oras para makita kung ano ang ginamit nito) kasama ng screen-on time mo. Nililimitahan din nito ang pag-charge para mapangalagaan ang baterya (na may isang beses na top-up hanggang 100% para kapag bumiyahe ka), at nagpapalit ito ng mga power profile (naaalala nito ang magkahiwalay na pinili para sa baterya at AC).
- **Display** ay nagpapakita ng isang display sa isang pagkakataon, na may brightness, laki ng text, scale, resolution, at refresh rate nito. Kapag may higit sa isang screen, ipinapakita ng isang mapa sa ibaba ang lahat ng iyon sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang impormasyon.
- **Clock** ay nagbubukas ng grid ng buwan na may mga ISO week number at paghakbang ng buwan.
- **World clock** ay may isang row bawat lungsod, na may panahon nito at kung kumusta ang araw nito. Hinahanap ng search ang mga bayan pati mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinapangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumibiyahe ka. I-hover ang isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle para maisama ang mga mukha nila.

Tumatanggap din ang bawat panel ng keyboard pati ng mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, at nilalaktawan nito ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na tutudlain mo.

### Tailscale at Dropbox

Dalawa pang widget ang lalabas sa top bar kapag na-install mo na ang katugmang serbisyo mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng status ang ginagawa ng mga ito. Tingnan ang [mga komersyal na app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Ang **Tailscale** panel ay kumokonekta at dumidiskonekta sa tailnet mo (ang pribadong network na ginagawa ng Tailscale mula sa mga machine mo), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dinadaanan palabas ng internet traffic mo (parehong lumalabas sa listahang iyon ang sarili mong mga machine at ang mga Mullvad region).

Nagba-browse din ito ng mga machine mo. Kapag may napili na isa, ipinapadala ng `s` ang mga file dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na pinakamabilis na paraan para maglipat ng file papunta sa phone mo o sa ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat row ng machine, kung mas gusto mong mag-click. Ang katumbas nito mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang impormasyon.

Ang **Dropbox** panel ay humahawak ng login, ipinapakita kung gaano karaming storage ang nagamit mo na, at inililista ang mga file na kamakailan lang na-sync.

Ang pag-aalis ng alinmang serbisyo ay nagtatanggal muli ng widget nito mula sa top bar.

## Tunog at Bluetooth

Dalawang panel ang sumasaklaw sa lahat tungkol sa naririnig mo at sa nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Pareho ring nagbubukas mula sa mga icon nila sa top bar.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Karaniwan iyon ay isang mahabang pagpindot sa power o Bluetooth button nito hanggang sa kumislap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on mo muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Aakyat ang device sa _CONNECTED_, at mula noon ay kusa na itong kumokonekta muli kapag naka-on ito sa malapit. Mananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang mano-mano, _Disconnect_, o _Forget_ para magsimula muli.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- Ang _OUTPUT_ ay may volume, at bawat lugar na maaaring puntahan ng tunog: laptop speakers, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, pati kung ano ang tumutugtog na. Ipinapakita rin dito ng AirPods na may noise cancelling ang baterya nila at tatlong listening mode: hinaharangan ng _Noiseless_ ang mundo, umaangkop ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- Ganito rin ang ginagawa ng _INPUT_ para sa mga mikropono.
- Inililista ng _SOURCES_ ang bawat app na tumutunog ngayon na may sarili nitong volume, kaya mapapahina mo ang isang browser tab o isang laro nang hindi ginagalaw ang iba pa. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng volume at mute keys ang inaasahan mo, at ang `Alt` kasama ng volume up o down ay gumagalaw sa mas maliliit na hakbang. Tumatalon ang `Shift + Mute` papunta sa susunod na output, na mabilis na paraan para magpalit-palit sa pagitan ng speakers at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang konektado |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, na naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | Ipares, pagkatiwalaan, at ikonekta ang isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Katulad ng mga button ng panel |
| `omarchy audio output switch` | Tumalon papunta sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa maliliit na hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung tuluyang tumigil sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Mga status glyph ito para sa mga mode na in-on mo: huwag gambalain, night light, isang nakapilang [paalala](13-reminders.md), isang aktibong screen recording, at manatiling gising, pati mga babala, na pula sa karamihan ng tema, habang naka-on ang passwordless sudo o [login na walang password](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay hindi sila nakahahadlang. I-hover lang sa tabi nila, kung saan uupo ang mga hindi aktibo, at lalabas ang mga iyon nang malabo, kaya maaari mong i-click ang isa para i-on ito nang hindi nalalaman ang hotkey nito. Ang pag-click ng aktibo ay nag-o-off muli nito. Isa pa ang status lang: umiilaw nang pula ang isang remote session habang may konektado sa machine na ito sa pamamagitan ng gliff. Saklaw ang mga mode mismo sa [mga toggle](16-toggles-idle-screensaver.md).

Habang nakikinig ang [Omarchy Dictation](15-text-extraction-dictation.md), lalabas ang isang mikropono sa bar. I-click ito para ihinto ang recording at i-paste ang text.

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa [ang config file](#the-config-file). At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ng iba't ibang subset ang iba't ibang seksyon.

## Pag-aayos muli ng bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Gagawin mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (bumabalik ang mga vertical bar sa mga compact na anyong icon lang). Nagsisimula ng parehong drag ang isang click-and-hold.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo para palitan nang paikot ang background ng bar mula clear papuntang glassy papuntang opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para ayusin muli ito o ihagis ito sa ibang seksyon. Maghihiwalay ang ibang widget para magbigay ng lugar kung saan ito lalapag.

Ang gitna ng bar ay isang kahon: mananatiling nakagitna bilang isang grupo ang anumang nasa loob nito, at nakasabit sa mga gilid nito ang mga widget sa magkabilang panig nito. Habang nagda-drag ka ng widget ay nagpapakita ang kahon bilang isang outline, o bilang isang linya sa kabuuan ng bar kapag wala itong laman, at maaari kang maghulog sa loob nito o sa tabi nito. Kapag sa kahon lalapag ang isang hulog, lalaki ang kahon para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer para tanggapin ito. Uupo ito doon pagkatapos ng mga icon ng app, lalabas ito tuwing lalabas ang drawer, at pinananatili nitong bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito pabalik palabas papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang posisyon, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na naka-blur ang nasa likod nito), o _Clear_.

May mga utos din ang parehong mga bagay, na siyang gusto mo para sa isang [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para tuluyang magdagdag o mag-alis ng widget, gamitin ang mga plugin command. Ini-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ng id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Isang taskbar o isang menu bar

May tatlo pang widget na built in at naka-off bilang default, para sa isang bar na gumagana tulad ng nasa computer na pinanggalingan mo. Lumalabas sila sa isang bar sa itaas o ibaba.

| Widget | Ano ito | Paano ito i-on |
| --- | --- | --- |
| Listahan ng window | Ang mga window ng workspace ayon sa icon at pamagat. I-click ang isa para i-focus ito, o para i-minimize ang kinaroroonan mo; isinasara ito ng middle-click | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Mga menu para sa app na kinaroroonan mo at sa mga window nito, at isa para sa system kapag wala sa bar ang Omarchy menu | `omarchy plugin enable omarchy.menu-bar` |
| Pamagat ng screen | Ang bersyon ng Omarchy at ang memory na libre | `omarchy plugin enable omarchy.screen-title` |

Ibinabalik din ng listahan ng window at ng menu bar ang mga naka-minimize na window. Kung wala ang alinman sa mga ito, lalabas ang isang dock na naka-off habang may isang window na naka-minimize.

Maaaring magdala ang Omarchy menu ng isang salita sa tabi ng logo nito, tulad ng Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Pagtatago ng bar

Ini-toggle ng `Super + Shift + Space` ang bar na i-off at i-on muli. Patuloy na gumagana ang mga panel at hotkey, mababawi mo lang ang mga pixel. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide_.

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

Bawat widget ay isang entry sa isa sa limang layout array, at nasa inline sa entry na iyon ang mga setting nito. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinapalitan nang paikot ng right-click), at `verticalFormat` ng orasan ay pawang naroon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang kahon sa gitna ng bar: nakagitna sa screen bilang isang grupo ang lahat ng nasa loob nito. Nakasabit ang `centerBegin` at `centerEnd` sa magkabilang panig ng kahon, na siyang dahilan kung paano nananatiling nasa pinakagitna ang orasan kahit dumarating at umaalis ang panahon at ang badge ng update. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong walang laman at magkikita ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang patakarang sulit na isaloob: **kapag mayroon ka nang sariling `shell.json`, iyon ang mahalaga**. Hanggang sa wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ka ng `omarchy bar`, o ikaw mismo ang mag-edit ng file, sa iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya hindi awtomatikong lalabas sa bar mo ang mga bagong default widget sa mga susunod na release ng Omarchy. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na panimula.

Nasa parehong file din ang mga idle timing mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
