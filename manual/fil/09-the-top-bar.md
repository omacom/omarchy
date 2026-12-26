# Ang Top Bar

Ang strip sa itaas ng iyong screen ay ang top bar. Ipinapakita nito ang iyong mga workspace, ang orasan, at ang estado ng tunog, network, baterya at iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang tanging bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Ang top bar ay bahagi ng Omarchy shell, ang iisang program na gumuguhit din ng menu, mga notification, mga popup ng volume at brightness, at ng lock screen. Kaya perpekto itong bumabagay sa tema ng lahat ng iba pa at kaya agad nagbubukas ang isang panel sa halip na magsimula ng bagong app.

## Ano ang nasa ibabaw nito bilang default

May tatlong seksyon ang top bar:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng menu ng Omarchy) at ang mga indicator ng workspace.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, ang Elsewhen (isang world clock), ang lagay ng panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng top bar: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang lagay ng panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos ang mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ilang sa mga iyon ay lumalabas lamang kapag may sasabihin sila:

- Lumalabas lamang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lamang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lumalabas ang isang camera widget sa kanan habang ginagamit ang iyong webcam, na may gamma, contrast, at saturation para sa larawan nito.
- Lumalabas ang isang Shure MV7+ widget sa kanan habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at ilan ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: ang right at middle button ang pinagtataguan ng marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Menu ng Omarchy | Bagong terminal | — |
| Mga Workspace | I-focus ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Orasan | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Panahon | Popup ng forecast | Buong lagay ng panahon bilang isang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Mikropono | I-mute ang mic | — | Gitna: panel ng audio · scroll: volume ng input |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: brightness |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover-art | Gitna: susunod · scroll: nakaraan/susunod |
| Mga Agent | Panel ng mga agent | Ilunsad ang iyong agent | Gitna: i-refresh ang usage |
| Tray | Mag-hover para ipakita ang drawer | Mag-right-click sa chevron para pamahalaan | — |
| Update ng Omarchy | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyan ay nasa iyong top bar agad. Ang media widget (kung ano ang tumutugtog ngayon, na may nag-scroll na track at artist) at ang microphone widget ay parehong built-in pero naka-off bilang default. Idagdag mo sila kung gusto mo sila, gaya ng inilalarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click sa isang icon sa top bar ay nagbubukas ng panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation sa halip na isang tooltip. Bawat isa ay mayroon ding hotkey, kaya hindi mo na kailangang tumutok sa isang 16-pixel na glyph:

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

Nasa menu rin ng Omarchy ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Hindi mga readout lamang ang mga panel. Doon mo talaga ginagawa ang bagay:

- May master volume slider ang **Audio**, isang tagapili ng output-device, at isang mixer bawat app, kaya mapapahina mo ang isang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- Nag-i-scan ang **Network** ng Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- Inililista ng **Bluetooth** ang iyong mga device na may connect/disconnect at mga antas ng baterya. Saklaw ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- Ipinapakita ng **Power** ang charge, laki, at kalusugan ng iyong baterya, at kung gaano karaming baterya ang nagamit ng huling sleep. Ini-chart nito ang huling 24 oras ng antas ng baterya at oras sa power (mag-hover sa isang oras para makita kung ano ang ginamit nito) kasama ang iyong oras na naka-on ang screen. Nililimitahan din nito ang pag-charge para mapangalagaan ang baterya (na may isang beses na top-up hanggang 100% para sa kung kailan ka magbibiyahe), at nagpapalit ng mga power profile (natatandaan nito ang magkahiwalay na pinili para sa baterya at AC).
- Ipinapakita ng **Display** ang isang display sa isang pagkakataon, kasama ang brightness, laki ng text, scale, resolution, at refresh rate nito. Kapag higit sa isang screen, ipinapakita ng isang mapa sa ibaba ang lahat ng mga ito sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para paikutin ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa higit pa.
- Nagbubukas ang **Orasan** ng isang month grid na may mga ISO week number at paghakbang sa buwan.
- Nagpapanatili ang **World clock** ng isang hilera bawat lungsod, kasama ang panahon nito at kung kumusta ang takbo ng araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag nagbibiyahe ka. Mag-hover sa isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle para isama ang kanilang mga mukha.

Bawat panel ay tumatanggap ng keyboard pati ng mouse: ang mga arrow ay gumagalaw, ang `Return` ay nag-a-activate, ang `Tab` ay humahakbang sa kalapit na panel, at ang `Esc` ay nagsasara.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa top bar lamang kapag na-install mo ang katugmang serbisyo mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng status ang ginagawa. Tingnan ang [mga commercial app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Ikinokonekta at idinidiskonekta ng **Tailscale** panel ang iyong tailnet (ang pribadong network na ginagawa ng Tailscale mula sa iyong mga machine), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dinadaanan palabas ng iyong internet traffic (parehong lumalabas sa listahang iyon ang iyong sariling mga machine at ang mga rehiyon ng Mullvad).

Nagba-browse din ito ng iyong mga machine. Kapag may napili, ang `s` ay nagpapadala ng mga file dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na siyang pinakamabilis na paraan para maglipat ng file sa iyong telepono o sa ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat hilera ng machine, kung mas gusto mong mag-click. Ang katumbas nito mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa higit pa.

Ang **Dropbox** panel ang humahawak ng login, nagpapakita kung gaano karami ng storage ang nagamit mo, at naglilista ng mga file na kamakailang na-sync.

Ang pag-alis sa alinmang serbisyo ay mag-aalis din ng widget nito mula sa top bar.

## Tunog at Bluetooth

Dalawang panel ang sumasaklaw sa lahat tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: ang Audio sa `Super + Ctrl + A` at ang Bluetooth sa `Super + Ctrl + B`. Parehong nagbubukas din mula sa kanilang mga icon sa top bar.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Kadalasan iyon ay isang mahabang pagpindot sa power o Bluetooth button nito hanggang kumurap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Lilipat ang device paitaas sa _CONNECTED_, at mula noon ay kumokonekta ito ulit nang kusa kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang mano-mano, _Disconnect_ ito, o _Forget_ ito para magsimula ulit.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- Nasa _OUTPUT_ ang volume, at bawat lugar na maaaring puntahan ng tunog: mga speaker ng laptop, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, kasama ang tumutugtog na. Ipinapakita rin ng mga AirPods na may noise cancelling dito ang kanilang baterya at tatlong listening mode: hinaharangan ng _Noiseless_ ang mundo, nag-a-adjust ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- Ginagawa ng _INPUT_ ang pareho para sa mga mikropono.
- Inililista ng _SOURCES_ ang bawat app na gumagawa ng tunog ngayon na may sariling volume, kaya mapapahina mo ang isang browser tab o isang laro nang hindi ginagalaw ang iba pa. Lumalabas lamang ito habang may tumutugtog.

Sa keyboard, ginagawa ng mga volume at mute key ang inaasahan mo, at ang `Alt` kasama ang volume up o down ay gumagalaw nang mas pinong mga hakbang. Ang `Shift + Mute` ay tumatalon sa susunod na output, na siyang mabilis na paraan para magpalipat-lipat sa pagitan ng mga speaker at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, natatandaan sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | Mag-pair, mag-trust, at kumonekta sa isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Kapareho ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa mga pinong hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung tuluyang huminto sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang widgets ng mga indicator. Ito ay mga status glyph para sa mga mode na na-on mo: do not disturb, night light, isang nakapilang [paalala](13-reminders.md), isang aktibong screen recording, at stay awake, pati ang mga pulang babala habang naka-on ang passwordless sudo o [passwordless login](49-security.md#passwordless-login). Nagliliwanag sila kapag aktibo ang mode at kung hindi ay hindi sila nakakaabala. Mag-hover sa tabi mismo nila, kung saan uupo sana ang mga hindi aktibo, at ang mga iyon ay unti-unting lilitaw na dimmed, kaya maaari mong i-click ang isa para i-on ito nang hindi nalalaman ang hotkey nito. Ang pag-click sa isang aktibo ay nag-o-off ulit dito. Isa pa ay status lamang: isang remote session ang nagliliwanag na pula habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Saklaw ang mga mode mismo sa [mga toggle](16-toggles-idle-screensaver.md).

Kung mas gusto mong laging nakikita sila, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa [config file](#the-config-file). At kung ilan lamang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ang iba't ibang seksyon ng iba't ibang subset.

## Pag-aayos muli ng bar

Hindi mo kailangang buksan ang isang config file para maglipat ng mga bagay. Gagawin mo ito gamit ang mouse:

- **Ilipat ang bar.** Kunin ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito patungo sa ibang gilid ng screen, at lilipat ang bar doon. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (ang mga vertical bar ay bumabalik sa mga compact na icon-only na anyo). Ang isang click-and-hold ay nagsisimula ng parehong drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng puwang para palitan nang paikot ang background ng bar mula clear patungong glassy patungong opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para ayusin muli ito o ihagis ito sa ibang seksyon. Ang ibang mga widget ay dumudulas palayo para magbigay puwang kung saan ito lalapag.

Ang gitna ng bar ay isang box: anuman ang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa magkabilang panig nito ay nakabitin sa mga gilid nito. Habang nagda-drag ka ng widget, nagpapakita ang box bilang isang outline, o isang linya sa bar kapag wala itong laman, at maaari kang mag-drop dito o sa tabi nito. Kapag ang isang drop ay lalapag sa box, lumalaki ang box para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumasok sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer para tanggapin ito. Nakaupo ito doon pagkatapos ng mga icon ng app, lumalabas kapag lumalabas ang drawer, at pinapanatiling bukas ang drawer nito habang nakataas ang panel nito. I-drag ito palabas ulit papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang posisyon, at pinipili ng _Background_ kung paano iguguhit ang bar: _Opaque_, _Glassy_ (see-through, na blurred ang nasa likod nito), o _Clear_.

Ang parehong mga bagay ay may mga utos, na siyang gusto mo para sa isang [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para magdagdag o mag-alis ng widget nang buo, gamitin ang mga plugin command. Ang `omarchy plugin list` ay nagpi-print ng bawat widget na alam ng shell kasama ang id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Isang taskbar o isang menu bar

Tatlo pang widget ang built-in at naka-off bilang default, para sa isang bar na gumagana gaya ng isa sa computer na pinanggalingan mo. Ipinapakita sila sa isang bar sa itaas o ibaba.

| Widget | Ano ito | Paano ito i-on |
| --- | --- | --- |
| Window list | Ang mga window ng workspace ayon sa icon at pamagat. I-click ang isa para i-focus ito, o para i-minimize ang kinauupuan mo; ang middle-click ay nagsasara nito | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Mga menu para sa app na ginagamit mo at mga window nito, at isa para sa system kapag wala sa bar ang menu ng Omarchy | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Ang bersyon ng Omarchy at ang memory na libre | `omarchy plugin enable omarchy.screen-title` |

Ibinabalik din ng window list at ng menu bar ang mga naka-minimize na window, kaya kapag naka-on ang alinman sa mga ito ay maaari mong i-off ang dock at makapag-minimize pa rin.

Maaaring magdala ang menu ng Omarchy ng isang salita sa tabi ng logo nito, gaya ng Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Pagtatago ng bar

Ini-toggle ng `Super + Shift + Space` ang bar na i-off at ibalik. Patuloy na gumagana ang mga panel at hotkey, maibabalik mo lang ang mga pixel. Nasa menu rin ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang config file

Lahat ng ito ay nakaimbak sa `~/.config/omarchy/shell.json`, sa ilalim ng `bar` key. Narito ang isang pinaikling bersyon:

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

Bawat widget ay isang entry sa isa sa limang layout array, at ang mga setting nito ay nasa inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinapalitan nang paikot ng right-click), at `verticalFormat` ng orasan ay naroon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Ang `centerBegin` at `centerEnd` ay nakabitin sa magkabilang panig ng box, na siya kung paano nananatiling nasa gitnang-gitna ang orasan kahit dumarating at umaalis ang panahon at ang badge ng update. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwanang wala itong laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang tuntuning sulit isaisip: **kapag mayroon ka nang sariling `shell.json`, iyon ang masusunod**. Hanggang wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o ikaw mismo ang mag-edit ng file, pagmamay-ari mo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa iyong file, kaya ang mga bagong default widget sa mga susunod na release ng Omarchy ay hindi awtomatikong lalabas sa iyong bar. Ibinabalik ng `omarchy bar defaults` ang ipinadalang layout tuwing gusto mo ng malinis na panimula.

Hawak din ng parehong file ang iyong mga idle timing sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
