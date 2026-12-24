# Ang Bar sa Itaas

Ang strip sa tuktok ng screen mo ay ang top bar. Ipinapakita nito ang mga workspace mo, ang orasan, at ang estado ng tunog, network, baterya at iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang isang piraso ng desktop na laging nasa screen, kaya sulit na alamin kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Bahagi ang top bar ng Omarchy shell, ang iisang program na gumuguhit din ng menu, mga notification, mga popup ng volume at brightness, at ng lock screen. Kaya perpekto itong tumutugma sa tema ng lahat ng iba pa at kaya agad nagbubukas ang isang panel imbes na magsimula ng bagong app.

## Ano ang nasa nito bilang default

May tatlong seksyon ang top bar:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng menu ng Omarchy) at mga indicator ng workspace.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, Elsewhen (isang world clock), ang panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng top bar: ang logo ng Omarchy at mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ilan sa mga iyon ay lumalabas lang kapag may sasabihin sila:

- Lumalabas lang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o paraan ng input.
- Lumalabas lang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lumalabas ang isang widget ng camera sa kanan habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa larawan nito.
- Lumalabas ang isang widget ng Shure MV7+ sa kanan habang nakasaksak ang mikroponong iyon.

## Pag-click kung saan-saan

Halos bawat widget ay may ginagawa sa left, right, at middle click, at ilan ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: nasa right at middle na button ang marami sa magagandang bagay na nakatago.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Menu ng Omarchy | Bagong terminal | — |
| Workspaces | I-focus ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Clock | Popup ng kalendaryo | I-cycle ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Weather | Popup ng forecast | Buong panahon bilang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Microphone | I-mute ang mic | — | Gitna: panel ng audio · scroll: volume ng input |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: brightness |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover-art | Gitna: susunod · scroll: nakaraan/susunod |
| Agents | Panel ng agents | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | I-hover para ipakita ang drawer | I-right-click ang chevron para pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa top bar mo agad. Ang widget ng media (kung ano ang tumutugtog ngayon, na may nag-i-scroll na track at artist) at ang widget ng microphone ay parehong built in pero naka-off bilang default. Idagdag mo sila kung gusto mo sila, gaya ng inilalarawan sa ilalim ng [muling pagsasaayos ng bar](#rearranging-the-bar).

## Ang mga panel

Ang pag-click sa isang icon sa top bar ay nagbubukas ng panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation imbes na isang tooltip. Bawat isa ay may hotkey din, kaya hindi mo kailangang tumudla sa isang 16-pixel na glyph:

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

- **Audio** ay may master volume slider, tagapili ng output-device, at per-app mixer, kaya maaari mong hinaan ang isang tab ng browser na iyon nang hindi ginagalaw ang lahat ng iba pa.
- **Network** ay nag-i-scan ng Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- **Bluetooth** ay naglilista ng mga device mo na may connect/disconnect at mga antas ng baterya. Ang pagpapares ng bago ay saklaw sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- **Power** ay nagpapakita ng charge, laki, at kalusugan ng baterya mo, at kung gaano karaming baterya ang ginamit ng huling sleep. Ipinapakita nito sa chart ang huling 24 na oras ng antas ng baterya at oras sa power (i-hover ang isang oras para makita kung ano ang ginamit nito) kasama ng screen-on time mo. Nililimitahan din nito ang pag-charge para mapangalagaan ang baterya (na may isang beses na top-up hanggang 100% para kapag bumabiyahe ka), at nagpapalit ito ng mga power profile (naaalala nito ang hiwalay na pinili para sa baterya at AC).
- **Display** ay nagpapakita ng isang display sa isang pagkakataon, na may brightness, laki ng text, scale, resolution, at refresh rate nito. Kapag may higit sa isang screen, ipinapakita ng isang mapa sa ibaba ang lahat ng mga ito sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa karagdagang detalye.
- **Clock** ay nagbubukas ng grid ng buwan na may mga numero ng ISO week at paghakbang ng buwan.
- **World clock** ay nagpapanatili ng isang row bawat lungsod, na may panahon nito at kung kumusta ang araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinapangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili ka sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumabiyahe ka. I-hover ang isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira doon: mga simpleng pangalan, o mga `@` GitHub handle para isama ang kanilang mga mukha.

Tumatanggap din ang bawat panel ng keyboard pati na rin ng mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa top bar kapag na-install mo lang ang katugmang serbisyo mula sa _Install > Service_, at pareho silang higit pa sa pag-uulat ng status. Tingnan ang [mga komersyal na app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Ang panel ng **Tailscale** ay kumokonekta at nagdi-disconnect ng tailnet mo (ang pribadong network na ginagawa ng Tailscale mula sa mga machine mo), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang machine na dinadaanan palabas ng internet traffic mo (parehong lumalabas sa listahang iyon ang sarili mong mga machine at mga rehiyon ng Mullvad).

Nagba-browse din ito ng mga machine mo. Kapag may napili na isa, nagpapadala ang `s` ng mga file dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na siyang pinakamabilis na paraan para maglipat ng file papunta sa telepono mo o ibang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat row ng machine, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa karagdagang detalye.

Ang panel ng **Dropbox** ay humahawak ng login, nagpapakita kung gaano karaming storage ang nagamit mo na, at naglilista ng mga kamakailang na-sync na file.

Ang pag-alis sa alinmang serbisyo ay nagtatanggal muli ng widget nito mula sa top bar.

## Tunog at Bluetooth

Dalawang panel ang sumasaklaw sa lahat tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Pareho ring nagbubukas mula sa kanilang mga icon sa top bar.

### Pagkonekta ng Bluetooth headphones, speakers, mice, at keyboards

1. Ilagay ang device sa pairing mode. Karaniwan iyon ay matagal na pagpindot sa power o Bluetooth button nito hanggang sa kumislap ang isang ilaw.
2. Buksan ang panel ng Bluetooth gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas nito. Kung naka-off ang Bluetooth, buksan muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Aakyat ang device sa _CONNECTED_, at mula noon ay kusang kumokonekta ulit ito kapag naka-on ito sa malapit. Nananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang manu-mano, _Disconnect_ ito, o _Forget_ ito para magsimula ulit.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin sila bilang output sa panel ng Audio.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang panel ng Audio:

- _OUTPUT_ ay may volume, at bawat lugar na maaaring puntahan ng tunog: mga speaker ng laptop, headphones, isang monitor sa pamamagitan ng HDMI, isang Bluetooth speaker. I-click ang isa para ipadala ang lahat doon, kasama ang tumutugtog na.
- _INPUT_ ay gumagawa ng pareho para sa mga microphone.
- _SOURCES_ ay naglilista ng bawat app na gumagawa ng tunog ngayon na may sarili nitong volume, kaya maaari mong hinaan ang isang tab ng browser o isang laro nang hindi ginagalaw ang iba. Lumalabas lang ito habang may tumutugtog.

Sa keyboard, ginagawa ng mga volume at mute key ang inaasahan mo, at ang `Alt` kasama ng volume up o down ay gumagalaw sa mas pinong mga hakbang. Ang `Shift + Mute` ay tumatalon sa susunod na output, na siyang mabilis na paraan para magpalit sa pagitan ng speakers at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang Bluetooth radio, naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | I-pair, i-trust, at i-connect ang isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Pareho ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa pinong mga hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang microphone |

Kung tuluyang huminto sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang widget ng mga indicator. Ito ay mga status glyph para sa mga mode na binuksan mo: do not disturb, night light, isang nakabinbing [paalala](13-reminders.md), isang aktibong screen recording, at stay awake, pati mga pulang babala habang naka-on ang passwordless sudo o [login na walang password](49-security.md#passwordless-login). Umiilaw sila kapag aktibo ang mode at kung hindi ay hindi sila nakakaabala. I-hover lang sa tabi nila, kung saan uupo ang mga hindi aktibo, at lalabas ang mga iyon nang kupas, kaya maaari mong i-click ang isa para buksan ito nang hindi alam ang hotkey nito. Ang pag-click sa isang aktibo ay nag-o-off muli nito. Isa pa ay status lang: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff. Ang mga mode mismo ay saklaw sa [mga toggle](16-toggles-idle-screensaver.md).

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa entry ng `omarchy.indicators` sa [ang config file](#the-config-file). At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang widget ng mga indicator, kaya maaaring magpakita ang iba't ibang seksyon ng iba't ibang subset.

## Muling Pagsasaayos ng Bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Gagawin mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (bumabalik ang mga vertical bar sa mga compact na anyong icon lang). Ang click-and-hold ay nagsisimula ng parehong drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo para i-cycle ang background ng bar mula clear papuntang glassy papuntang opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para muling ayusin ito o ihagis ito sa ibang seksyon. Dumudulas papalayo ang ibang mga widget para magbigay ng espasyo kung saan ito lalapag.

Ang gitna ng bar ay isang box: anumang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa alinmang panig nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget ay lumalabas ang box bilang outline, o bilang linya sa bar kapag wala itong laman, at maaari kang maglaglag sa loob nito o sa tabi nito. Kapag ang isang paglaglag ay lalapag sa box, lumalaki ang box para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at magbubukas ang drawer para tanggapin ito. Nakaupo ito doon pagkatapos ng mga icon ng app, lumalabas tuwing lumalabas ang drawer, at pinapanatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito pabalik palabas papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, ang _Appearance > Menu Bar_ ay may posisyon, at ang _Bar Background_ ang pumipili kung paano iginuguhit ang bar: _Opaque Bar_, _Glassy Bar_ (see-through, na naka-blur ang nasa likod nito), o _Clear Bar_.

Ang parehong mga bagay ay may mga command, na siyang gusto mo para sa setup ng [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para magdagdag o mag-alis ng widget nang buo, gamitin ang mga plugin command. Ang `omarchy plugin list` ay nagpi-print ng bawat widget na alam ng shell kasama ng id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Pagtatago ng Bar

Ang `Super + Shift + Space` ay nagto-toggle ng bar na naka-off at pabalik na naka-on. Patuloy na gumagana ang mga panel at hotkey, makukuha mo lang pabalik ang mga pixel. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide Bar_.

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

Bawat widget ay isang entry sa isa sa limang layout array, at ang mga setting nito ay nakaupo nang inline sa entry na iyon. Walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang sini-cycle ng right-click), at `verticalFormat` ng orasan ay lahat nakatira mismo doon sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: ang lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Ang `centerBegin` at `centerEnd` ay nakasabit sa alinmang panig ng box, na siyang paraan kung paano nananatiling eksaktong nakagitna ang orasan kahit pa dumarating at umaalis ang panahon at badge ng update. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong walang laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang panuntunang sulit na isaloob: **kapag mayroon ka nang sariling `shell.json`, iyon ang mahalaga**. Hanggang sa wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ka mismo ng file, sa iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya ang mga bagong default widget sa mga susunod na release ng Omarchy ay hindi kusang lalabas sa bar mo. Ibinabalik ng `omarchy bar defaults` ang ipinadalang layout tuwing gusto mo ng malinis na panimula.

Ang parehong file ay naglalaman din ng mga idle timing mo sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
