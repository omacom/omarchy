# Ang Bar sa Itaas

Ang strip sa kahabaan ng itaas ng screen mo ay ang top bar. Ipinapakita nito ang mga workspace mo, ang orasan, at ang estado ng tunog, network, battery at ng iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Bahagi ang top bar ng Omarchy shell, ang iisang program na gumuguhit din ng menu, ng mga notification, ng mga popup ng volume at brightness, at ng lock screen. Kaya perpekto itong tumutugma sa tema ng lahat ng iba pa at kaya agad-agad na nagbubukas ang isang panel sa halip na magsimula ng bagong app.

## Ano ang nandito bilang default

May tatlong seksyon ang top bar:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng Omarchy menu) at ang mga workspace indicator.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, ang Elsewhen (isang world clock), ang panahon, at isang Omarchy update badge.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang keyboard layout, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng top bar: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos ay mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ilan sa mga iyon ay lumalabas lamang kapag mayroon silang sasabihin:

- Lumalabas lamang ang keyboard layout kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lamang ang update badge kapag may naghihintay na Omarchy update.
- May camera widget na lumalabas sa kanan habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa larawan nito.
- May Shure MV7+ widget na lumalabas sa kanan habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa left, right, at middle click, at ilan ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: ang right at middle buttons ang pinagtataguan ng marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | Bagong terminal | — |
| Workspaces | Ituon sa workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Clock | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Weather | Popup ng forecast | Buong panahon bilang notification | Gitna: i-refresh |
| Audio | Panel ng Audio | I-mute | Gitna: panel · scroll: volume |
| Microphone | I-mute ang mic | — | Gitna: panel ng audio · scroll: input volume |
| Network | Panel ng Network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng Display | — | Scroll: brightness |
| Power | Panel ng Power | I-toggle ang porsyento ng battery | — |
| Media | I-play/i-pause | Popup ng cover-art | Gitna: susunod · scroll: nakaraan/susunod |
| Agents | Panel ng Agents | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | Mag-hover upang ipakita ang drawer | Mag-right-click sa chevron upang pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat sa table na iyon ay nasa top bar mo agad-agad. Parehong built in ngunit naka-off bilang default ang media widget (kung ano ang tumutugtog ngayon, na may umuusad na track at artist) at ang microphone widget. Idagdag mo sila kung gusto mo sila, gaya ng inilalarawan sa ilalim ng [pag-aayos muli ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click sa isang icon sa top bar ay nagbubukas ng panel, na isang tunay na popup na may mga slider, listahan, at keyboard navigation sa halip na tooltip. Bawat isa ay may hotkey din, kaya hindi mo kailanman kailangang tumudla sa isang glyph na 16-pixel:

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
| `Super + Ctrl + 1-9` | I-toggle ang ika-n na panel sa seksyon sa kanan |

Nasa Omarchy menu din ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Hindi mga readout lamang ang mga panel. Dito mo talaga ginagawa ang bagay:

- May master volume slider, output-device picker, at per-app mixer ang **Audio**, kaya maaari mong hinaan ang iisang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- Nag-scan ang **Network** para sa Wi-Fi, nagpapakita ng signal strength, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- Inililista ng **Bluetooth** ang mga device mo na may connect/disconnect at mga antas ng battery. Sakop ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- Ipinapakita ng **Power** ang charge, laki, at health ng battery mo, at kung gaano karaming battery ang ginamit ng huling sleep. Ini-chart nito ang nakaraang 24 na oras ng antas ng battery at oras sa power (mag-hover sa isang oras upang makita kung ano ang ginamit nito) kasama ng screen-on time mo. Nililimitahan din nito ang pag-charge upang mapangalagaan ang battery (na may isang beses na top-up hanggang 100% para sa pagbibiyahe mo), at nagpapalit ito ng mga power profile (naaalala nito ang magkahiwalay na pinili para sa battery at AC).
- Ipinapakita ng **Display** ang isang display sa isang pagkakataon, kasama ng brightness, text size, scale, resolution, at refresh rate nito. Kung may higit sa isang screen, ipinapakita ng mapa sa ibaba ang lahat ng mga ito sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa upang ayusin sila, i-right-click ang isa upang i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang detalye.
- Nagbubukas ang **Clock** ng month grid na may mga ISO week number at month stepping.
- Nagpapanatili ang **World clock** ng isang hilera bawat lungsod, kasama ng panahon nito at kung kumusta ang takbo ng araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumibiyahe ka. Mag-hover sa isang lungsod at i-click ang person button upang sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle upang isama ang kanilang mga mukha.

Tumatanggap din ang bawat panel ng keyboard pati na rin ng mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, umaakyat ang `Tab` patungo sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa seksyon sa kanan, at nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa top bar kapag na-install mo lamang ang katugmang serbisyo mula sa _Install > Service_, at parehong hindi lamang nag-uulat ng status. Tingnan ang [commercial apps & services](22-commercial-apps-services.md) para sa mismong mga serbisyo.

Kinokonekta at dini-disconnect ng **Tailscale** panel ang tailnet mo (ang pribadong network na ginagawa ng Tailscale mula sa mga machine mo), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dadaanan palabas ng internet traffic mo (parehong lumalabas sa listahang iyon ang sarili mong mga machine at ang mga Mullvad region).

Nagba-browse din ito ng mga machine mo. Kapag may napili, nagpapadala ang `s` ng mga file dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na siyang pinakamabilis na paraan upang ilipat ang isang file papunta sa telepono o iba pang laptop mo. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat hilera ng machine, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang detalye.

Pinangangasiwaan ng **Dropbox** panel ang login, ipinapakita kung gaano karaming storage ang nagamit mo na, at inililista ang mga kamakailang na-sync na file.

Ang pag-aalis sa alinman sa serbisyo ay magtatanggal muli ng widget nito mula sa top bar.

## Tunog at Bluetooth

Sakop ng dalawang panel ang lahat tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: ang Audio sa `Super + Ctrl + A` at ang Bluetooth sa `Super + Ctrl + B`. Parehong nagbubukas din mula sa kanilang mga icon sa top bar.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Karaniwan iyon ay matagal na pagpindot sa power o Bluetooth button nito hanggang sa kumislap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-scan ito pagkapalagay pa lamang na bubuksan ito. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Aakyat ang device patungo sa _CONNECTED_, at mula noon ay kusa itong muling kumokonekta kapag naka-on ito sa malapit. Mananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang mano-mano, _Disconnect_, o _Forget_ upang magsimulang muli.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- Nasa _OUTPUT_ ang volume, at bawat lugar na maaaring puntahan ng tunog: laptop speakers, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. Mag-click ng isa upang ipadala ang lahat doon, kasama na kung ano ang kasalukuyang tumutugtog. Ipinapakita rin dito ng AirPods na may noise cancelling ang kanilang battery at tatlong listening mode: hinaharangan ng _Noiseless_ ang mundo, umaayon ang _Adaptive_ dito, at pinapapasok ito ng _Transparent_.
- Ganoon din ang ginagawa ng _INPUT_ para sa mga mikropono.
- Inililista ng _SOURCES_ ang bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya maaari mong hinaan ang isang browser tab o isang laro nang hindi ginagalaw ang iba pa. Lumalabas lamang ito habang may tumutugtog.

Sa keyboard, ginagawa ng volume at mute keys ang inaasahan mo, at mas pinong hakbang ang galaw ng `Alt` kasama ng volume up o down. Tumatalon ang `Shift + Mute` patungo sa susunod na output, na siyang mabilis na paraan upang magpalipat-lipat sa pagitan ng speakers at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, naaalala sa kabila ng mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | Mag-pair, mag-trust, at kumonekta sa isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Katulad ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa pinong mga hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung tuluyang huminto sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Mga status glyph ito para sa mga mode na in-on mo: do not disturb, night light, isang nakapilang [reminder](13-reminders.md), isang aktibong screen recording, at stay awake, pati na rin ang mga pulang babala habang naka-on ang passwordless sudo o ang [passwordless login](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi man ay hindi sila nakakaabala. Mag-hover nang katabi lamang nila, kung saan uupo sana ang mga hindi aktibo, at lalabas ang mga iyon nang malabo, kaya maaari mong i-click ang isa upang i-on ito nang hindi alam ang hotkey nito. Ang pag-click sa aktibong isa ay nag-o-off muli nito. Isa pa ang para lamang sa status: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Sakop ang mismong mga mode sa [toggles](16-toggles-idle-screensaver.md).

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa [ang config file](#the-config-file). At kung ilan lamang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ang magkakaibang seksyon ng magkakaibang subset.

## Pag-aayos muli ng bar

Hindi mo kailangang magbukas ng config file upang ilipat ang mga bagay. Ginagawa mo ito gamit ang mouse:

- **Ilipat ang bar.** Kumuha ng isang walang lamang bahagi ng bar sa paligid ng gitna at i-drag ito patungo sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaayon ang bawat widget (bumabalik ang mga vertical bar sa compact na icon-only na anyo). Nagsisimula ang parehong drag sa click-and-hold.
- **Baguhin ang background nito.** Mag-double-left-click sa parehong walang lamang espasyo upang paikot na palitan ang background ng bar mula sa clear patungo sa glassy patungo sa opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget upang ayusin muli ito o ihagis ito sa ibang seksyon. Aalis ang iba pang widget upang magbigay ng lugar kung saan ito lalapag.

Isang kahon ang gitna ng bar: anumang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at nakasabit sa mga gilid nito ang mga widget sa alinmang panig nito. Habang nagda-drag ka ng widget, lumalabas ang kahon bilang outline, o bilang isang linya sa kahabaan ng bar kapag wala itong laman, at maaari kang maglaglag papasok dito o sa tabi nito. Kapag ang paglalaglag ay lalapag sa kahon, lalaki ang kahon upang tanggapin ang widget.

Ang widget na gusto mong nasa paligid ngunit hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer upang tanggapin ito. Nakaupo ito doon pagkatapos ng mga app icon, lumalabas ito tuwing lumalabas ang drawer, at nananatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito palabas muli papunta sa bar upang ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang position, at pipili ang _Background_ kung paano iguguhit ang bar: _Opaque_, _Glassy_ (see-through, na blurred ang nasa likod nito), o _Clear_.

May mga command din ang parehong bagay, na siyang gusto mo para sa setup ng [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Upang ganap na magdagdag o mag-alis ng widget, gamitin ang mga plugin command. Inipi-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ng id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Isang taskbar o isang menu bar

Tatlo pang widget ang built in at naka-off bilang default, para sa bar na gumagana tulad ng nasa computer na pinanggalingan mo. Lumalabas sila sa bar sa kahabaan ng itaas o ibaba.

| Widget | Ano ito | Paano ito i-on |
| --- | --- | --- |
| Window list | Ang mga window ng workspace ayon sa icon at title. Mag-click ng isa upang ituon ito, o upang i-minimize ang kasalukuyan mong ginagamit; nagmi-middle-click upang isara ito | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Mga menu para sa app na kasalukuyan mong ginagamit at sa mga window nito, at isa para sa system kapag wala sa bar ang Omarchy menu | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Ang bersyon ng Omarchy at ang memory na libre | `omarchy plugin enable omarchy.screen-title` |

Ibinabalik din ng window list at ng menu bar ang mga minimized window. Kung wala ang alinman, lumalabas ang isang dock na naka-off habang may window na minimized.

Maaaring magdala ang Omarchy menu ng salita sa tabi ng logo nito, tulad ng Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Pagtatago ng bar

Ini-toggle ng `Super + Shift + Space` ang bar upang i-off at ibalik itong naka-on. Patuloy na gumagana ang mga panel at hotkey, nababawi mo lang ang mga pixel. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang config file

Naka-store ang lahat nito sa `~/.config/omarchy/shell.json`, sa ilalim ng `bar` key. Narito ang pinaikling bersyon:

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

Bawat widget ay isang entry sa isa sa limang layout array, at nasa inline sa entry na iyon ang mga setting nito. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinagpapalitan nang paikot ng right-click), at `verticalFormat` ng clock ay naroon mismo lahat sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang kahon sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Nakasabit ang `centerBegin` at `centerEnd` sa alinmang panig ng kahon, na siyang paraan upang manatiling eksaktong nasa gitna ang clock kahit na dumarating at umaalis ang weather at ang update badge. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong walang laman at magkikita ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang patakarang sulit na isaloob: **kapag mayroon ka nang sariling `shell.json`, iyon ang mahalaga**. Hanggang sa wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o ikaw mismo ang mag-edit ng file, pag-aari mo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya hindi awtomatikong lalabas sa bar mo ang mga bagong default widget sa mga susunod na release ng Omarchy. Ibinabalik ng `omarchy bar defaults` ang shipped layout tuwing gusto mo ng malinis na simula.

Nasa parehong file din ang mga idle timing mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
