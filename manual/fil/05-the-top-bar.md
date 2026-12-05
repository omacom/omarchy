# Ang Bar sa Itaas

Ang strip sa kahabaan ng itaas ng screen mo ay ang Omarchy bar. Hindi ito isang ikinabit lang na status bar kundi bahagi ng Omarchy shell, ang iisang matagal na tumatakbong Quickshell process na siya ring gumuguhit ng menu, ng mga notification, ng mga OSD popup, at ng lock screen. Kaya perpekto itong tumutugma sa tema ng lahat ng iba pa at kaya agad-agad na bumubukas ang isang panel sa halip na magbukas ng bagong app.

Ito rin ang nag-iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

## Ano ang nasa ibabaw nito bilang default

Tatlo ang seksyon ng bar. Sa kaliwa nakaupo ang logo ng Omarchy (ang menu launcher) at ang mga workspace indicator. Sa gitna makukuha mo ang mga status indicator, ang orasan, Elsewhen (isang world clock), ang panahon, at isang Omarchy update badge. Sa kanan: ang system tray, ang keyboard layout (kapag higit sa isa ang layout o input method na naka-configure), agents, bluetooth, audio, network, display, at power.

Iilan sa mga iyon ay lumalabas lang kapag may gusto silang sabihin. Lumalabas lang ang keyboard layout kung nag-configure ka ng higit sa isang layout o input method. Lumalabas lang ang update badge kapag may naghihintay na Omarchy update. Dalawa pang widget ang nakaupo sa kanan at lumalabas lang kapag naaangkop ang mga ito: isang camera widget habang ginagamit ang webcam mo, na may gamma, contrast, at saturation para sa larawan nito, at isang Shure MV7+ widget habang nakasaksak ang mikroponong iyon.

## Pag-click kung saan-saan

Halos bawat widget ay may ginagawa sa left, right, at middle click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao — nasa right at middle button nagtatago ang marami sa magagandang bagay.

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
| Media | Play/pause | Cover-art popup | Gitna: susunod · scroll: nakaraan/susunod |
| Agents | Agents panel | Ilunsad ang agent mo | Gitna: i-refresh ang usage |
| Tray | Mag-hover para ipakita ang drawer | Mag-right-click sa chevron para pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa bar mo agad. Ang media widget (MPRIS now-playing, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built in pero naka-off bilang default — idagdag mo ang mga ito kung gusto mo, gaya ng inilalarawan sa ibaba.

## Ang mga panel

Ang pag-click sa isang bar icon ay nagbubukas ng panel, na isang tunay na popup na may mga slider, listahan, at keyboard navigation sa halip na isang tooltip. Bawat isa ay mayroon ding hotkey, kaya hindi mo kailanman kailangang tumudla sa isang 16-pixel na glyph:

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

Hindi mga readout lang ang mga panel. Dito mo talaga ginagawa ang bagay:

- Ang **Audio** ay may master volume slider, isang output-device picker, at isang per-app mixer, kaya mapapahina mo ang nag-iisang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- Ini-scan ng **Network** ang Wi-Fi, ipinapakita ang signal strength, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- Inililista ng **Bluetooth** ang mga device mo na may connect/disconnect at mga antas ng baterya.
- Ipinapakita ng **Power** ang charge, laki, at health ng baterya mo, ini-chart ang huling 24 oras ng antas ng baterya at oras sa power (mag-hover sa isang oras para makita kung ano ang ginamit nito) kasama ng screen-on time mo, ipinapakita kung gaano karaming baterya ang ginamit ng huling sleep, nililimitahan ang pag-charge para hindi masira agad ang baterya (na may isang-beses na top-up hanggang 100% para kapag bumabiyahe ka), at nagpapalit ng power profiles (naaalala nito ang magkahiwalay na pinili para sa baterya at AC).
- Ipinapakita ng **Display** ang isang display sa bawat pagkakataon, kasama ng brightness, text size, scale, resolution, at refresh rate nito. Kapag higit sa isa ang screen, isang mapa sa ibaba ang nagpapakita sa kanilang lahat sa kanilang relatibong laki: i-drag ang isa sa tabi ng isa pa para ayusin ang mga ito, mag-right-click sa isa para i-rotate ito, o palitan ang buong setup sa pagitan ng Extend at Mirror. Tingnan ang [mga monitor](33-monitors.md) para sa mas malalim na kuwento.
- Nagbubukas ang **Clock** ng isang month grid na may mga ISO week number at paghakbang sa buwan.
- Ang **World clock** ay nagpapanatili ng isang row bawat lungsod, kasama ng panahon doon at kung kumusta ang takbo ng araw doon. Nakakahanap ang Search ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinapangalanan ng linyang nasa itaas, i-click ito at sabihin kung nasaan ka; pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag bumabiyahe ka. Mag-hover sa isang lungsod at i-click ang person button para sabihin kung sino ang nakatira roon — mga payak na pangalan, o mga `@` GitHub handle para isama ang kanilang mga mukha.

Tinatanggap ng bawat panel ang keyboard pati na rin ang mouse: gumagalaw ang mga arrow, nag-a-activate ang Return, humahakbang ang Tab patungo sa katabing panel, at nagsasara ang Escape.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa bar kapag na-install mo lang ang katugmang serbisyo mula sa **Install → Service**, at parehong sulit malaman ang dalawa dahil higit pa sa pag-uulat ng status ang ginagawa ng mga ito.

Kumokonekta at dumidiskonekta ang **Tailscale** panel sa tailnet, nagpapalit sa pagitan ng mga account, at pumipili ng exit node (lumalabas sa listahang iyon ang sarili mong mga machine at ang mga rehiyon ng Mullvad). Bina-browse din nito ang mga machine mo — at kapag may napili na, ang `s` ay nagpapadala ng mga file papunta roon gamit ang Taildrop, na pinakamabilis na paraan para maglipat ng file papunta sa phone mo o sa isa pang laptop. Kinokopya ng `c` ang IP ng machine, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. Mayroon ding send button sa bawat machine row, kung mas gusto mong mag-click. Ang kapareho nito mula sa terminal ay `omarchy tailscale send <machine> [file...]`.

Hinahawakan ng **Dropbox** panel ang login, ipinapakita kung gaano karami nang storage ang nagamit mo, at inililista ang mga file na kamakailan lang na-sync.

Ang pag-aalis sa alinman sa serbisyo ay magbabalik sa widget nito palayo sa bar.

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang indicators widget. Mga status glyph ito para sa mga mode na in-on mo: do not disturb, night light, isang nakabinbing [paalala](09-reminders.md), isang aktibong screen recording, at stay awake, pati na rin mga pulang babala habang naka-on ang passwordless sudo o [login na walang password](48-security.md#passwordless-login). Umiilaw ang mga ito kapag aktibo ang mode at kung hindi ay hindi sila nakakaabala — mag-hover lang sa tabi ng mga ito, kung saan uupo ang mga hindi aktibo, para sumilip sa mga iyon. Ang pag-click sa isang indicator ay nagto-toggle sa mode na iyon. Isa pa ang status lang: umiilaw nang pula ang isang remote session habang may nakakonekta sa machine na ito sa pamamagitan ng gliff.

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa widget. At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ng magkakaibang subset ang magkakaibang seksyon.

## Muling pag-aayos ng bar

Kusang nagko-configure ang bar sa sarili nito. Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay.

Kumuha ng isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito patungo sa ibang gilid ng screen, at lilipat doon ang bar — gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (bumabalik ang mga vertical bar sa mga compact na icon-only na anyo). Ang click-and-hold ay nagsisimula ng parehong drag. Mag-double-left-click sa parehong bakanteng espasyo na iyon para i-cycle ang background ng bar mula clear patungong glassy patungong opaque. At i-drag ang anumang widget para muling ayusin ito o ihagis ito papunta sa ibang seksyon; maghihiwalay ang ibang mga widget para magbigay ng espasyo kung saan ito lalapag.

Ang gitna ng bar ay isang box: anuman ang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at ang mga widget sa magkabilang panig nito ay nakasabit sa mga gilid nito. Habang nagda-drag ka ng widget ipinapakita ang box bilang isang outline, o isang linya sa kahabaan ng bar kapag wala itong laman, at maaari kang mag-drop papasok dito o sa tabi nito. Kapag sa box lalapag ang isang drop, lalaki ang box para tanggapin ang widget papasok.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumunta sa drawer ng tray: i-drag ito papunta sa tray, at bubukas ang drawer para tanggapin ito. Nakaupo ito roon pagkatapos ng mga app icon, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito pabalik papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, **Appearance → Menu Bar** ang may position, at ang **Bar Background** ang pumipili kung paano iguguhit ang bar: **Opaque Bar**, **Glassy Bar** (see-through, na naka-blur ang nasa likod nito), o **Clear Bar**.

May mga command din ang mga parehong bagay, na siyang gusto mo para sa isang [dotfiles](31-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para magdagdag o mag-alis ng widget nang buo, gamitin ang mga plugin command. Inipi-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ng id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Pagtatago ng bar

Ino-toggle ng `Super + Shift + Space` ang bar na i-off at ibalik nang hindi pinapatay ang shell — patuloy na gumagana ang mga panel at hotkey, nababawi mo lang ang mga pixel. Nasa menu rin ito sa ilalim ng **Appearance → Menu Bar → Hide Bar**.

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

Bawat widget ay isang entry sa isa sa limang layout array, at ang mga setting nito ay nakaupo nang inline sa entry na iyon — walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung saan umiikot ang right-click), at `verticalFormat` ng orasan ay pawang nabubuhay roon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang box sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Nakasabit ang `centerBegin` at `centerEnd` sa magkabilang panig ng box, na siya kung paano nananatiling eksaktong nasa gitna ang orasan kahit pa dumarating at umaalis ang panahon at ang update badge. Maglagay ng higit sa isang widget sa `center` at magkakasama silang magigitna; iwan itong walang laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang patakarang sulit isaisip: **kapag mayroon ka nang sarili mong `shell.json`, ito na ang canonical**. Hanggang sa wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o ikaw mismo ang mag-edit ng file, sa iyo na ito — walang deep merge, kaya ang mga bagong default widget sa mga susunod na Omarchy release ay hindi kusang lalabas sa bar mo. Ibinabalik ng `omarchy bar defaults` ang inilabas na layout tuwing gusto mo ng malinis na panimula.

Ang parehong file ay naglalaman din ng iyong mga idle timing sa top level, sa labas ng `bar` key: `idle.screensaver` at `idle.lock`, parehong nasa segundo mula nang naging idle ka. Kaya papasok ang default screensaver sa 150 segundo at ang lock sa 300.
