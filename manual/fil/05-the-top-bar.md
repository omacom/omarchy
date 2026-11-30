# Ang Bar sa Itaas

Ang strip sa tuktok ng iyong screen ay ang Omarchy bar. Hindi ito isang status bar na idinikit lang, kundi bahagi ng Omarchy shell, ang iisang matagal na tumatakbong proseso ng Quickshell na siya ring gumuguhit ng menu, mga notification, mga OSD popup, at lock screen. Kaya perpekto itong tumutugma sa tema ng lahat ng iba pa at kaya agad na bumubukas ang isang panel imbes na magbukas ng bagong app.

Ito rin ang nag-iisang bahagi ng desktop na laging nasa screen, kaya sulit na malaman kung ano ang ginagawa ng lahat ng maliliit na glyph na iyon.

## Ano ang nasa nito bilang default

May tatlong seksyon ang bar. Sa kaliwa nakaupo ang logo ng Omarchy (ang launcher ng menu) at ang mga indicator ng workspace. Sa gitna makukuha mo ang mga status indicator, ang orasan, ang Elsewhen (isang world clock), ang panahon, at isang badge ng update ng Omarchy. Sa kanan: ang system tray, ang keyboard layout (kapag higit sa isang layout o input method ang naka-configure), mga agent, bluetooth, network, audio, display, at power.

Lumalabas lang ang ilan sa mga iyon kapag may sasabihin sila. Lumalabas lang ang keyboard layout kung higit sa isang layout o input method ang na-configure mo. Lumalabas lang ang update badge kapag may update ng Omarchy na naghihintay.

## Pag-click kung saan-saan

Halos lahat ng widget ay may ginagawa sa left, right, at middle click, at marami ang tumutugon sa pag-scroll. Ito ang bahaging hindi napapansin ng mga tao — nasa right at middle button ang marami sa magagandang bagay.

| Widget | Kaliwa | Kanan | Gitna / scroll |
| --- | --- | --- | --- |
| Menu | Menu ng Omarchy | Bagong terminal | — |
| Workspaces | I-focus ang workspace na iyon sa monitor na ito | — | Scroll: susunod/nakaraang workspace |
| Clock | Popup ng kalendaryo | Palitan nang paikot ang format ng label | Gitna: tagapili ng timezone |
| World clock | Panel ng world clock | I-refresh | Gitna: i-refresh |
| Weather | Popup ng forecast | Buong panahon bilang notification | Gitna: i-refresh |
| Audio | Panel ng audio | I-mute | Gitna: panel · scroll: volume |
| Microphone | I-mute ang mic | — | Gitna: panel ng audio · scroll: input volume |
| Network | Panel ng network | — | — |
| Bluetooth | Panel ng bluetooth | I-toggle ang radio | — |
| Display | Panel ng display | — | Scroll: liwanag |
| Power | Panel ng power | I-toggle ang porsyento ng baterya | — |
| Media | I-play/i-pause | Popup ng cover art | Gitna: susunod · scroll: nakaraan/susunod |
| Agents | Panel ng mga agent | Ilunsad ang iyong agent | Gitna: i-refresh ang usage |
| Tray | I-hover para ipakita ang drawer | I-right-click ang chevron para pamahalaan | — |
| Omarchy update | Patakbuhin ang update | — | — |

Hindi lahat ng nasa talahanayang iyon ay nasa bar mo agad. Ang media widget (MPRIS na now-playing, na may nag-i-scroll na track at artist) at ang microphone widget ay parehong built-in pero naka-off bilang default — idagdag mo sila kung gusto mo, gaya ng inilalarawan sa ibaba.

## Ang mga panel

Ang pag-click sa isang icon ng bar ay nagbubukas ng panel, na isang totoong popup na may mga slider, listahan, at keyboard navigation imbes na isang tooltip. May hotkey din ang bawat isa, kaya hindi mo na kailangang tumutok sa isang glyph na 16-pixel:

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

Hindi mga readout lang ang mga panel. Dito mo talagang ginagawa ang bagay:

- May master volume slider, tagapili ng output device, at per-app mixer ang **Audio**, kaya mapapahina mo ang isang browser tab na iyon nang hindi ginagalaw ang lahat ng iba pa.
- Nag-i-scan ang **Network** para sa Wi-Fi, nagpapakita ng lakas ng signal, kumokonekta, at hinahayaan kang pumili ng DNS provider.
- Inililista ng **Bluetooth** ang iyong mga device na may connect/disconnect at mga antas ng baterya.
- Nagpapakita ang **Power** ng mga istatistika ng baterya, gumuguhit ng chart ng antas ng baterya at oras sa power sa nakalipas na 24 na oras (i-hover ang isang oras para makita kung ano ang ginamit nito) kasama ang iyong screen-on time, nililimitahan ang pag-charge para mapangalagaan ang baterya, nagpapalit ng mga power profile (natatandaan nito ang magkahiwalay na pinili para sa baterya at AC), at nagpi-print ng ilang impormasyon ng system.
- May brightness slider, laki ng teksto, mga preset ng monitor scaling ang **Display**, at — kapag higit sa isa ang screen mo — mga kontrol para sa bawat monitor. Tingnan ang [mga monitor](33-monitors.md) para sa mas malalim na kuwento.
- Nagbubukas ang **Clock** ng grid ng buwan na may mga numero ng linggo ng ISO at paghakbang sa buwan.
- Nagpapanatili ang **World clock** ng isang hilera para sa bawat lungsod, kasama ang panahon nito at kung kumusta ang araw nito. Nakakahanap ang paghahanap ng mga bayan pati na rin ng mga time zone, kaya ang Fort Lauderdale ay Fort Lauderdale at hindi New York. Kung maling lungsod ang pinapangalanan ng linya sa tuktok, i-click ito at sabihin kung nasaan ka; pumili ng lugar sa ibang time zone at lilipat din doon ang system clock, na madaling gamitin kapag naglalakbay ka. I-hover ang isang lungsod at i-click ang button ng tao para sabihin kung sino ang nakatira roon — mga simpleng pangalan, o mga `@` GitHub handle para maisama ang kanilang mga mukha.

Tinatanggap din ng bawat panel ang keyboard pati ang mouse: gumagalaw ang mga arrow, nag-a-activate ang Return, humahakbang ang Tab papunta sa katabing panel, at nagsasara ang Escape.

Binibilang ng `Super + Ctrl + 1-9` ang mga panel mula kaliwa pakanan sa kanang seksyon, nilalaktawan ang tray dahil wala itong sariling panel. Kaya tumutugma ang numero sa icon na ituturo mo.

### Tailscale at Dropbox

Dalawa pang widget ang lumalabas sa bar kapag na-install mo lang ang katugmang serbisyo mula sa **Install → Service**, at sulit na malaman ang dalawa dahil higit pa sa pag-uulat ng status ang ginagawa nila.

Kumokonekta at dumidiskonekta ang panel ng **Tailscale** sa tailnet, nagpapalit sa pagitan ng mga account, at pumipili ng exit node (parehong lumalabas sa listahang iyon ang sarili mong mga makina at ang mga rehiyon ng Mullvad). Nagba-browse din ito ng iyong mga makina — at kapag may napili, nagpapadala ang `s` ng mga file papunta rito sa pamamagitan ng Taildrop, na pinakamabilis na paraan para maglipat ng file papunta sa iyong telepono o sa ibang laptop. Kinokopya ng `c` ang IP ng makina, ng `n` ang pangalan nito, at ng `d` ang buong DNS name nito. May send button din sa bawat hilera ng makina, kung mas gusto mong mag-click. Ang parehong bagay mula sa terminal ay `omarchy tailscale send <machine> [file...]`.

Pinangangasiwaan ng panel ng **Dropbox** ang pag-login, ipinapakita kung gaano karaming storage ang nagamit mo na, at inililista ang mga kamakailang na-sync na file.

Ang pag-alis sa alinmang serbisyo ay magbabalik ng widget nito mula sa bar.

## Mga Indicator

Ang maliit na kumpol sa gitna ay ang widgets ng mga indicator. Mga status glyph ito para sa mga mode na in-on mo: do not disturb, night light, isang nakapilang [paalala](09-reminders.md), isang aktibong screen recording, at stay awake, pati mga babala habang naka-on ang passwordless sudo o may nakakonekta sa isang remote session. Umiilaw sila kapag aktibo ang mode at kung hindi ay nananatiling hindi nakahahadlang — i-hover lang sa tabi nila, kung saan uupo ang mga hindi aktibo, para sumilip sa mga iyon. Ang pag-click sa isang indicator ay nagto-toggle ng mode na iyon. Status lang ang isa pa: umiilaw nang pula ang isang remote session habang may nakakonekta sa makinang ito sa pamamagitan ng gliff.

Kung mas gusto mong lagi silang nakikita, itakda ang `alwaysShow` sa `true` sa widget. At kung ilan lang sa kanila ang mahalaga sa iyo, ilista ang mga gusto mo sa `items`: `["Dnd", "Reminder", "NightLight"]`. Maaari kang magkaroon ng higit sa isang indicators widget, kaya maaaring magpakita ng magkakaibang subset ang magkakaibang seksyon.

## Muling pagsasaayos ng bar

Kusang nagko-configure ang bar. Hindi mo kailangang magbukas ng config file para ilipat ang mga bagay.

Kumuha ng isang bakanteng bahagi ng bar sa paligid ng gitna at i-drag ito papunta sa ibang gilid ng screen, at lilipat ang bar doon — gumagana ang kaliwa, kanan, itaas, o ibaba, at umaangkop ang bawat widget (bumabalik ang mga vertical bar sa mga compact na anyong icon lang). Nagsisimula ang parehong pag-drag sa isang click-and-hold. I-double-left-click ang parehong bakanteng espasyo para palitan nang paikot ang background ng bar mula clear patungong glassy patungong opaque. At i-drag ang anumang widget para muling ayusin ito o ihagis ito sa ibang seksyon; maghihiwalay ang ibang mga widget para magbigay ng espasyo kung saan ito lalapag.

Isang kahon ang gitna ng bar: anumang nasa loob nito ay nananatiling nakagitna bilang isang grupo, at nakasabit sa mga gilid nito ang mga widget sa alinman sa dalawang panig nito. Habang nagda-drag ka ng widget, lumilitaw ang kahon bilang outline, o bilang isang linya sa buong bar kapag wala itong laman, at maaari mong ihulog sa loob nito o sa tabi nito. Kapag sa kahon lalapag ang isang paghulog, lumalaki ang kahon para tanggapin ang widget.

Ang isang widget na gusto mong nasa paligid pero hindi laging nakikita ay maaaring pumasok sa drawer ng tray: i-drag ito papunta sa tray, at bubukas ang drawer para tanggapin ito. Nakaupo ito roon pagkatapos ng mga icon ng app, lumalabas tuwing lumalabas ang drawer, at pinananatiling bukas ang drawer nito habang nakabukas ang panel nito. I-drag ito pabalik palabas papunta sa bar para ibalik ito.

Kung mas gusto mong pumili mula sa isang menu, nasa **Appearance → Menu Bar** ang posisyon, at pinipili ng **Bar Background** kung paano iguguhit ang bar: **Opaque Bar**, **Glassy Bar** (see-through, na malabo ang nasa likod nito), o **Clear Bar**.

May mga command din ang parehong mga bagay, na siyang gusto mo para sa isang setup ng [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para magdagdag o mag-alis ng widget nang buo, gamitin ang mga plugin command. Inipi-print ng `omarchy plugin list` ang bawat widget na alam ng shell kasama ang id nito, at pagkatapos:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Pagtatago ng bar

Tinotoggle ng `Super + Shift + Space` ang bar na i-off at ibalik nang hindi pinapatay ang shell — patuloy na gumagana ang mga panel at hotkey, maibabalik mo lang ang mga pixel. Nasa menu din ito sa ilalim ng **Appearance → Menu Bar → Hide Bar**.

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

Ang bawat widget ay isang entry sa isa sa limang layout array, at nakaupo ang mga setting nito nang inline sa entry na iyon — walang hiwalay na settings file at walang `config` sub-object. Ang `format`, `formatAlt` (kung ano ang pinapalitan nang paikot ng right-click), at `verticalFormat` ng orasan ay pawang nandoon mismo sa `{ "id": "omarchy.clock" }`.

Ang `center` ay ang kahon sa gitna ng bar: lahat ng nasa loob nito ay nakagitna sa screen bilang isang grupo. Nakasabit ang `centerBegin` at `centerEnd` sa alinman sa dalawang panig ng kahon, na kung paano nananatiling nasa pinakagitna ang orasan kahit pa dumarating at umaalis ang panahon at ang update badge. Maglagay ng higit sa isang widget sa `center` at magkakasama silang nakagitna; iwan itong walang laman at magtatagpo ang `centerBegin` at `centerEnd` sa gitna ng bar.

Isang patakarang sulit na isaloob: **kapag may sarili ka nang `shell.json`, ito ang canonical**. Hanggang wala ka pang kino-customize, binabasa ng shell ang default file ng Omarchy. Sa sandaling mag-drag ka ng widget, magpatakbo ng `omarchy bar`, o mag-edit ka mismo ng file, sa iyo na ito — walang deep merge, kaya hindi kusang lalabas sa bar mo ang mga bagong default widget sa mga susunod na release ng Omarchy. Ibinabalik ng `omarchy bar defaults` ang ipinadalang layout tuwing gusto mo ng malinis na panimula.

Hinahawakan din ng parehong file ang iyong mga idle timing sa top level, sa labas ng `bar` key: `idle.screensaver` at `idle.lock`, parehong nasa segundo mula nang naging idle ka. Kaya nagsisimula ang default screensaver sa 150 segundo at ang lock sa 300.
