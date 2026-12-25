# Ang Top Bar

Ang strip sa tuktok ng iyong screen ay ang top bar. Ipinapakita nito ang iyong mga workspace, ang orasan, at ang estado ng tunog, network, baterya at ng iba pa, at bawat icon dito ay nagbubukas ng panel kung saan mo binabago ang mga bagay na iyon. Ito ang tanging bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

Bahagi ang top bar ng Omarchy shell, ang iisang program na gumuguhit din ng menu, ng mga notification, ng mga popup para sa volume at brightness, at ng lock screen. Iyon ang dahilan kung bakit perpekto itong tumutugma sa tema ng lahat ng iba pa at kung bakit agad nagbubukas ang isang panel sa halip na magsimula ng bagong app.

## Ano ang naririto bilang default

May tatlong seksyon ang top bar:

- **Kaliwa:** ang logo ng Omarchy (na nagbubukas ng menu ng Omarchy) at ang mga indicator ng workspace.
- **Gitna:** ang mga status [indicator](#indicators), ang orasan, ang Elsewhen (isang world clock), ang panahon, at isang badge ng update ng Omarchy.
- **Kanan:** ang system tray (mga icon mula sa mga tumatakbong app), ang layout ng keyboard, mga agent, bluetooth, audio, network, display, at power.

![Ang kaliwa ng top bar: ang logo ng Omarchy at ang mga numero ng workspace](images/top-bar-left.webp)
![Ang gitna ng top bar: mga status indicator, ang orasan, ang world clock, at ang panahon](images/top-bar-center.webp)

![Ang kanan ng top bar: ang tray, pagkatapos ay mga agent, bluetooth, audio, display, network, at power](images/top-bar-right.webp)

Ilan sa mga iyon ay lumalabas lamang kapag mayroon silang sasabihin:

- Lumalabas lamang ang layout ng keyboard kung nag-configure ka ng higit sa isang layout o input method.
- Lumalabas lamang ang badge ng update kapag may naghihintay na update ng Omarchy.
- Lumalabas sa kanan ang isang camera widget habang ginagamit ang iyong webcam, kasama ang gamma, contrast, at saturation para sa larawan nito.
- Lumalabas sa kanan ang isang Shure MV7+ widget habang nakasaksak ang mikroponong iyon.

## Pag-click sa paligid

Halos bawat widget ay may ginagawa sa kaliwa, kanan, at gitnang pag-click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao: nasa kanan at gitnang button ang marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Menu ng Omarchy | Bagong terminal | — |
| Mga Workspace | Ituon ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Orasan | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Panahon | Popup ng forecast | Buong panahon bilang isang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Mikropono | I-mute ang mic | — | Gitna: panel ng audio · scroll: volume ng input |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng Bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: brightness |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover art | Gitna: susunod · scroll: nakaraan/susunod |
| Mga Agent | Panel ng mga agent | Ilunsad ang iyong agent | Gitna: i-refresh ang usage |
| Tray | I-hover para buksan ang drawer | I-right-click ang chevron para pamahalaan | — |
| Update ng Omarchy | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa top bar mo agad. Ang media widget (kung ano ang tumutugtog ngayon, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built-in pero naka-off bilang default. Idagdag mo ang mga ito kung gusto mo, gaya ng inilalarawan sa ilalim ng [muling pagsasaayos ng bar](#rearranging-the-bar).

## Ang mga panel

Kapag nag-click ka ng icon sa top bar, bubukas ang isang panel, na isang tamang popup na may mga slider, listahan, at keyboard navigation sa halip na isang tooltip. May hotkey din ang bawat isa, kaya hindi mo kailanman kailangang tumutok sa isang glyph na 16-pixel:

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

Nasa menu din ng Omarchy ang Bluetooth, Audio, Display, at Power sa ilalim ng _Setup > Hardware_, at ang Wi-Fi sa ilalim ng _Setup > Network_, bawat isa hangga't nasa bar ang icon nito.

Hindi lang basta mga read-out ang mga panel. Doon mo talaga ginagawa ang bagay:

- **Audio** ay may master volume slider, tagapili ng output device, at mixer para sa bawat app, kaya maaari mong hinaan ang isang tab ng browser na iyon nang hindi ginagalaw ang lahat ng iba pa.
- **Network** ay nag-i-scan ng Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- **Bluetooth** ay naglilista ng iyong mga device na may connect/disconnect at mga antas ng baterya. Saklaw ang pagpapares ng bago sa ilalim ng [tunog at Bluetooth](#sound-and-bluetooth).
- **Power** ay nagpapakita ng charge, laki, at kalusugan ng iyong baterya, at kung gaano karaming baterya ang nagamit ng huling sleep. Iginuguhit nito ang huling 24 oras ng antas ng baterya at oras sa power (i-hover ang isang oras para makita kung ano ang nagamit nito) kasabay ng iyong screen-on time. Nililimitahan din nito ang pag-charge para mapangalagaan ang baterya (na may isang beses na pag-top-up hanggang 100% para kapag bumiyahe ka), at nagpapalit ng mga power profile (naaalala nito ang magkahiwalay na pinili para sa baterya at AC).
- **Display** ay nagpapakita ng isang display sa isang pagkakataon, kasama ang brightness, laki ng teksto, scale, resolution, at refresh rate nito. Kapag may higit sa isang screen, ipinapakita ng mapa sa ibaba ang lahat ng ito sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin sila, i-right-click ang isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](34-monitors.md) para sa higit pa.
- **Clock** ay nagbubukas ng grid ng buwan na may mga numero ng linggo na ISO at paghakbang sa buwan.
- **World clock** ay nagpapanatili ng isang row bawat lungsod, kasama ang panahon nito at kung kumusta ang araw nito. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinangalanan ng linya sa itaas, i-click ito at sabihin kung nasaan ka. Pumili sa ibang time zone at lilipat din doon ang orasan ng system, na madaling gamitin kapag bumiyahe ka. I-hover ang isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira roon: mga simpleng pangalan, o mga `@` GitHub handle para maisama ang kanilang mga mukha.

Tinatanggap ng bawat panel ang keyboard pati ang mouse: gumagalaw ang mga arrow, nag-a-activate ang `Return`, humahakbang ang `Tab` papunta sa katabing panel, at nagsasara ang `Esc`.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa top bar kapag na-install mo lamang ang katugmang serbisyo mula sa _Install > Service_, at parehong higit pa sa pag-uulat ng status ang ginagawa. Tingnan ang [mga commercial app at serbisyo](22-commercial-apps-services.md) para sa mga serbisyo mismo.

Ang **Tailscale** panel ay kumokonekta at nagdi-disconnect ng iyong tailnet (ang pribadong network na ginagawa ng Tailscale mula sa iyong mga makina), nagpapalit sa pagitan ng mga account, at pumipili ng exit node, isang makina kung saan lumalabas ang trapiko mo sa internet (parehong lumalabas sa listahang iyon ang sarili mong mga makina at mga rehiyon ng Mullvad).

Nagba-browse din ito ng iyong mga makina. Kapag may napili, nagpapadala ang `s` ng mga file dito sa pamamagitan ng Taildrop, ang file transfer ng Tailscale, na pinakamabilis na paraan para maglipat ng file papunta sa iyong telepono o ibang laptop. Kinokopya ng `c` ang IP ng makina, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat row ng makina, kung mas gusto mong mag-click. Ang katumbas nito mula sa terminal ay `omarchy tailscale send <machine> [file...]`. Tingnan ang [networking](36-networking.md) para sa higit pa.

Ang **Dropbox** panel ang humahawak sa login, nagpapakita kung gaano karaming storage ang nagamit mo, at naglilista ng mga kamakailang na-sync na file.

Kapag inalis mo ang alinmang serbisyo, mawawala ulit ang widget nito sa top bar.

## Tunog at Bluetooth

Saklaw ng dalawang panel ang lahat tungkol sa kung ano ang naririnig mo at kung ano ang nakakarinig sa iyo: Audio sa `Super + Ctrl + A` at Bluetooth sa `Super + Ctrl + B`. Parehong nagbubukas din mula sa kanilang mga icon sa top bar.

### Pagkonekta ng Bluetooth headphones, speaker, mouse, at keyboard

1. Ilagay ang device sa pairing mode. Karaniwan iyong mahabang pagpindot sa power o Bluetooth button nito hanggang sa kumislap ang isang ilaw.
2. Buksan ang Bluetooth panel gamit ang `Super + Ctrl + B`. Nag-i-scan ito agad pagbukas. Kung naka-off ang Bluetooth, i-on muna ito sa panel.
3. Hanapin ang device sa ilalim ng _AVAILABLE_ at pindutin ang _Pair_.

Iyon lang. Aakyat ang device sa _CONNECTED_, at mula noon ay kusa itong muling kumokonekta kapag naka-on ito sa malapit. Mananatili ito sa panel sa ilalim ng _PAIRED_ habang wala ito, kung saan maaari mo itong _Connect_ nang manu-mano, _Disconnect_, o _Forget_ para magsimula ulit.

Kung patuloy na lumalabas ang tunog sa laptop pagkatapos kumonekta ng headphones, piliin ang mga ito bilang output sa Audio panel.

### Pagpili kung saan lumalabas at pumapasok ang tunog

May tatlong bahagi ang Audio panel:

- Ang _OUTPUT_ ay may volume, at bawat lugar kung saan maaaring pumunta ang tunog: speaker ng laptop, headphones, monitor sa pamamagitan ng HDMI, Bluetooth speaker. I-click ang isa para doon ipadala ang lahat, kasama ang tumutugtog na.
- Ganito rin ang ginagawa ng _INPUT_ para sa mga mikropono.
- Inililista ng _SOURCES_ ang bawat app na tumutunog ngayon na may sariling volume, kaya maaari mong hinaan ang isang tab ng browser o isang laro nang hindi ginagalaw ang iba. Lumalabas lamang ito habang may tumutugtog.

Sa keyboard, ginagawa ng mga volume at mute key ang inaasahan mo, at ang `Alt` kasama ang volume up o down ay gumagalaw sa mas maliliit na hakbang. Ang `Shift + Mute` ay tumatalon sa susunod na output, na mabilis na paraan para magpalit sa pagitan ng speaker at headphones. Ini-mute ng microphone mute key ang mic.

### Mula sa terminal

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy bluetooth status` | Kung naka-on ang Bluetooth, at kung ano ang nakakonekta |
| `omarchy bluetooth on`, `off`, `toggle` | Ang radio ng Bluetooth, na naaalala sa mga reboot |
| `omarchy bluetooth scan` | Maghanap ng mga kalapit na device |
| `omarchy bluetooth pair "AirPods Pro"` | I-pair, i-trust, at ikonekta ang isang device, ayon sa pangalan o address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Katulad ng mga button ng panel |
| `omarchy audio output switch` | Tumalon sa susunod na output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` at `-1` para sa maliliit na hakbang |
| `omarchy audio input mute` | I-mute o i-unmute ang mikropono |

Kung tuluyang tumigil sa paggana ang tunog o Bluetooth, tingnan ang [pag-troubleshoot](50-troubleshooting.md).

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Mga status glyph ito para sa mga mode na in-on mo: do not disturb, night light, isang nakapilang [paalala](13-reminders.md), isang aktibong screen recording, at stay awake, pati mga pulang babala habang naka-on ang passwordless sudo o [passwordless login](49-security.md#passwordless-login). Umiilaw ang mga ito kapag aktibo ang mode at kung hindi ay hindi nakahahadlang. I-hover lang sa tabi ng mga ito, kung saan uupo ang mga hindi aktibo, at lalabas ang mga iyon nang dim, kaya maaari kang mag-click ng isa para i-on ito nang hindi alam ang hotkey nito. Kapag nag-click ka ng aktibo, mamamatay ulit ito. Status lang ang isa pa: umiilaw nang pula ang isang remote session habang may nakakonekta sa makinang ito sa pamamagitan ng gliff. Saklaw ang mga mode mismo sa [mga toggle](16-toggles-idle-screensaver.md).

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa entry na `omarchy.indicators` sa [config file](#the-config-file). At kung ilan lang ang mahalaga sa iyo, ilista ang gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ang iba't ibang seksyon ng iba't ibang subset.

## Muling pagsasaayos ng bar

Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay. Gagawin mo ito gamit ang mouse:

- **Ilipat ang bar.** Hawakan ang isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat doon ang bar. Kaliwa, kanan, itaas, o ibaba ay gumagana lahat, at umaangkop ang bawat widget (ang mga vertical bar ay bumabalik sa mga compact na anyong icon lamang). Nagsisimula rin ang isang click-and-hold ng parehong pag-drag.
- **Baguhin ang background nito.** I-double-left-click ang parehong bakanteng espasyo para palitan nang paikot ang background ng bar mula clear patungong glassy patungong opaque.
- **Ilipat ang isang widget.** I-drag ang anumang widget para muling ayusin ito o ihagis ito sa ibang seksyon. Maghihiwalay ang iba pang widget para magbigay ng espasyo kung saan ito lalapag.

Ang gitna ng bar ay isang box: anuman ang nasa loob nito ay mananatiling nakagitna bilang isang grupo, at ang mga widget sa magkabilang panig nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget ay lumalabas ang box bilang outline, o isang linya sa bar kapag wala itong laman, at maaari kang mag-drop sa loob nito o sa tabi nito. Kapag sa box lalapag ang isang drop, lalaki ang box para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at bubukas ang drawer para tanggapin ito. Uupo ito roon pagkatapos ng mga icon ng app, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito palabas ulit papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa _Appearance > Menu Bar_ ang posisyon, at pinipili ng _Background_ kung paano iginuguhit ang bar: _Opaque_, _Glassy_ (see-through, na naka-blur ang nasa likod nito), o _Clear_.

May mga command din ang parehong bagay, na siyang gusto mo para sa setup ng [dotfiles](44-dotfiles.md):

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

Ini-toggle ng `Super + Shift + Space` ang bar na i-off at i-on ulit. Patuloy na gumagana ang mga panel at hotkey, makukuha mo lang ulit ang mga pixel. Nasa menu din ito sa ilalim ng _Appearance > Menu Bar > Hide_.

## Ang config file

Nakaimbak ang lahat nito sa `~/.config/omarchy/shell.json`, sa ilalim ng `bar` key. Narito ang isang pinaikling bersyon:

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

Bawat widget ay isang entry sa isa sa limang layout array, at ang mga setting nito ay nakaupo nang inline sa entry na iyon. Walang hiwalay na settings file at walang sub-object na `config`. Ang `format`, `formatAlt` (kung ano ang iniikot ng right-click), at `verticalFormat` ng orasan ay naroon lahat mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Nakasabit ang `centerBegin` at `centerEnd` sa magkabilang panig ng box, na siyang paraan kung paano mananatiling eksaktong nasa gitna ang orasan kahit dumarating at umaalis ang panahon at badge ng update. Maglagay ng higit sa isang widget sa `center` at magigitna silang magkasama; iwan itong walang laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang panuntunang sulit tandaan: **kapag mayroon ka nang sariling `shell.json`, iyon ang mahalaga**. Hanggang sa wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o ikaw mismo ang mag-edit ng file, sa iyo na ito. Hindi pinagsasama ng Omarchy ang mga default nito sa file mo, kaya ang mga bagong default widget sa mga susunod na release ng Omarchy ay hindi awtomatikong lilitaw sa bar mo. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na simula.

Nasa parehong file din ang iyong mga idle timing sa top level, sa labas ng `bar` key. Tingnan ang [idle](16-toggles-idle-screensaver.md#idle).
