# Ang Bar sa Itaas

Ang guhit sa tuktok ng screen mo ay ang bar sa itaas. Ipinapakita nito ang mga workspace mo, ang orasan, at ang estado ng tunog, network, baterya, at iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo mababago ang mga iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Bahagi ang bar sa itaas ng Omarchy shell, ang iisang program na gumuguhit din ng menu, mga notification, mga popup ng volume at liwanag, at ng lock screen. Kaya perpekto itong tumutugma sa tema ng lahat ng iba pa at kaya agad nagbubukas ang isang panel imbes na magsimula ng bagong app.

## Ano ang nandito bilang default

May tatlong seksyon ang bar sa itaas:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng menu ng Omarchy) at mga indicator ng workspace.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, Elsewhen (isang world clock), ang lagay ng panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng bar sa itaas: ang logo ng Omarchy at mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng bar sa itaas: mga status indicator, ang orasan, ang world clock, at ang lagay ng panahon](images/top-bar-center.webp)

![Ang kanan ng bar sa itaas: ang tray, pagkatapos ay mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Lumalabas lang ang ilan sa mga iyon kapag may sasabihin sila:

- Lumalabas lang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lumalabas ang isang camera widget sa kanan habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa larawan nito.
- Lumalabas ang isang Shure MV7+ widget sa kanan habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: nasa right at middle button ang marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / pag-scroll |
| --- | --- | --- | --- |
| Menu | Menu ng Omarchy | Bagong terminal | — |
| Workspaces | Pagtuunan ang workspace na iyon sa monitor na ito | — | Pag-scroll: susunod/nakaraang workspace |
| Clock | Popup ng kalendaryo | Paikutin ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Weather | Popup ng forecast | Buong lagay ng panahon bilang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · pag-scroll: volume |
| Microphone | I-mute ang mic | — | Gitna: panel ng audio · pag-scroll: volume ng input |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Pag-scroll: liwanag |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover art | Gitna: susunod · pag-scroll: nakaraan/susunod |
| Agents | Panel ng mga agent | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | I-hover upang ipakita ang drawer | Mag-right-click sa chevron upang pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa bar sa itaas mo agad. Ang media widget (kung ano ang tumutugtog ngayon, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built-in pero naka-off bilang default. Idagdag mo sila kung gusto mo, gaya ng inilalarawan sa ilalim ng [muling pagsasaayos ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click sa isang icon sa bar sa itaas ay nagbubukas ng panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation imbes na tooltip. May hotkey din ang bawat isa, kaya hindi mo kailangang tumutok sa isang 16-pixel na glyph:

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
| `Super + Ctrl + 1-9` | I-toggle ang ika-n na panel sa kanang seksyon |

Hindi mga readout lang ang mga panel. Doon mo talaga ginagawa ang bagay:

- May master volume slider ang **Audio**, isang tagapili ng output device, at isang per-app mixer, kaya maaari mong hinaan ang isang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- Nag-i-scan ang **Network** ng Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- Inililista ng **Bluetooth** ang mga device mo na may connect/disconnect at mga antas ng baterya. Saklaw ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- Ipinapakita ng **Power** ang charge, laki, at kalusugan ng baterya mo, at kung gaano karaming baterya ang nagamit ng huling sleep. Ini-chart nito ang huling 24 na oras ng antas ng baterya at oras sa power (i-hover ang isang oras upang makita kung ano ang nagamit nito) kasama ng screen-on time mo. Nililimitahan din nito ang pag-charge upang mapangalagaan ang baterya (na may isang beses na top-up hanggang 100% para sa pagbiyahe mo), at nagpapalit ng mga power profile (naaalala nito ang hiwalay na pinili para sa baterya at AC).
- Ipinapakita ng **Display** ang isang display sa isang pagkakataon, kasama ang liwanag, laki ng text, scale, resolution, at refresh rate nito. Kapag may higit sa isang screen, ipinapakita ng isang mapa sa ibaba ang lahat ng mga ito sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa upang ayusin sila, mag-right-click sa isa upang paikutin ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang detalye.
- Nagbubukas ang **Clock** ng isang month grid na may mga ISO week number at paghakbang sa buwan.
- Nagpapanatili ang **World clock** ng isang row bawat lungsod, kasama ang lagay ng panahon nito at kung kumusta ang araw nito. Nakakahanap ang paghahanap ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumibiyahe ka. I-hover ang isang lungsod at i-click ang button ng tao upang sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle upang isama ang kanilang mga mukha.

Tinatanggap ng bawat panel ang keyboard pati na rin ang mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa bar sa itaas kapag na-install mo lang ang katugmang serbisyo mula sa _Install > Service_, at parehong may ginagawang higit pa sa pag-uulat ng status. Tingnan ang [mga commercial app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Kinokonekta at dinidiskonekta ng **Tailscale** panel ang tailnet mo (ang pribadong network na ginagawa ng Tailscale mula sa mga machine mo), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dinadaanan ng internet traffic mo palabas (parehong lumalabas sa listahang iyon ang sarili mong mga machine at mga rehiyon ng Mullvad).

Nagba-browse din ito ng mga machine mo. Kapag may napili, nagpapadala ang `s` ng mga file dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na pinakamabilis na paraan upang ilipat ang isang file sa telepono mo o sa ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat row ng machine, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang detalye.

Hinahawakan ng **Dropbox** panel ang pag-login, ipinapakita kung gaano karaming storage ang nagamit mo, at inililista ang mga file na kamakailang na-sync.

Ang pag-aalis sa alinmang serbisyo ay nagtatanggal muli ng widget nito mula sa bar sa itaas.

## Tunog at Bluetooth

Dalawang panel ang sumasaklaw sa lahat ng tungkol sa naririnig mo at sa nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Nagbubukas din ang dalawa mula sa kanilang mga icon sa bar sa itaas.

### Pagkonekta ng mga Bluetooth headphone, speaker, mouse, at keyboard

1. Ilagay ang device sa pairing mode. Karaniwan iyon ay mahabang pagpindot sa power o Bluetooth button nito hanggang kumurap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Aakyat ang device sa _CONNECTED_, at mula noon ay kusang kumokonekta muli ito kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang manu-mano, _Disconnect_, o _Forget_ upang magsimula muli.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- May volume ang _OUTPUT_, at bawat lugar na maaaring puntahan ng tunog: mga speaker ng laptop, headphones, isang monitor sa HDMI, isang Bluetooth speaker. I-click ang isa upang ipadala ang lahat doon, kasama ang tumutugtog na.
- Ginagawa ng _INPUT_ ang pareho para sa mga mikropono.
- Inililista ng _SOURCES_ ang bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya maaari mong hinaan ang isang browser tab o isang laro nang hindi ginagalaw ang iba. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng mga volume at mute key ang inaasahan mo, at ang `Alt` kasama ng volume up o down ay gumagalaw sa mas pinong mga hakbang. Tumatalon ang `Shift + Mute` sa susunod na output, na mabilis na paraan upang magpalit sa pagitan ng mga speaker at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, na naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | Ipares, pagkatiwalaan, at ikonekta ang isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Kapareho ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa mas pinong mga hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung ganap na tumigil sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Ito ay mga status glyph para sa mga mode na binuksan mo: do not disturb, night light, isang nakabinbing [reminder](13-reminders.md), isang aktibong screen recording, at stay awake, pati na rin mga pulang babala habang naka-on ang passwordless sudo o [passwordless login](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay nananatiling hindi nakakaabala. I-hover lang sa tabi nila, kung saan uupo ang mga hindi aktibo, at lalabas ang mga iyon nang dimmed, kaya maaari mong i-click ang isa upang buksan ito nang hindi nalalaman ang hotkey nito. Ang pag-click sa aktibo ay nag-o-off muli dito. Isa pa ang status lang: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Saklaw ang mga mode mismo sa [mga toggle](16-toggles-idle-screensaver.md).

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa `omarchy.indicators` entry sa [config file](#the-config-file). At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ng iba't ibang subset ang iba't ibang seksyon.

## Muling Pagsasaayos ng Bar

Hindi mo kailangang magbukas ng config file upang ilipat ang mga bagay. Ginagawa mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat ang bar doon. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (bumabalik ang mga vertical bar sa mga compact na icon-only na anyo). Nagsisimula ang isang click-and-hold ng parehong drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo upang paikutin ang background ng bar mula clear hanggang glassy hanggang opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget upang muling ayusin ito o ihagis ito sa ibang seksyon. Dumudulas ang ibang mga widget upang magbigay ng espasyo kung saan ito lalapag.

Ang gitna ng bar ay isang kahon: anumang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa magkabilang panig nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget, lumalabas ang kahon bilang isang outline, o isang linya sa bar kapag walang laman ito, at maaari kang maglaglag dito o sa tabi nito. Kapag ang isang paglaglag ay lalapag sa kahon, lumalaki ang kahon upang tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer upang tanggapin ito. Nakaupo ito doon pagkatapos ng mga icon ng app, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito pabalik palabas papunta sa bar upang ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang posisyon, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na blurred ang nasa likod nito), o _Clear_.

May mga command din ang parehong mga bagay, na siyang gusto mo para sa isang [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Upang magdagdag o mag-alis ng widget nang buo, gamitin ang mga plugin command. Ini-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ang id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Pagtatago sa Bar

Ini-toggle ng `Super + Shift + Space` ang bar off at pabalik on. Patuloy na gumagana ang mga panel at hotkey, mababawi mo lang ang mga pixel. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang Config File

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

Ang bawat widget ay isang entry sa isa sa limang layout array, at ang mga setting nito ay nakaupo nang inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinapaikot ng right-click), at `verticalFormat` ng orasan ay pawang naroon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang kahon sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Nakasabit ang `centerBegin` at `centerEnd` sa magkabilang panig ng kahon, na siyang dahilan kung paano nananatiling nasa pinakagitna ang orasan kahit dumarating at umaalis ang lagay ng panahon at badge ng update. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong walang laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang panuntunang sulit tandaan: **kapag may sarili ka nang `shell.json`, iyon ang bibilangin**. Hangga't wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ng file mismo, sa iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya hindi kusang lalabas sa bar mo ang mga bagong default widget sa mga susunod na release ng Omarchy. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na simula.

Taglay din ng parehong file ang mga idle timing mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
