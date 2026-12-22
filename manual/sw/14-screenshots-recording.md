# Picha za Skrini & Kurekodi

Kila kitu unachoweza kuchukua kutoka kwenye skrini hutegemea kitufe cha `Print Screen`. Kitufe kimoja peke yake hupiga picha, na vibadilishi huchukua rekodi, rangi, au maandishi yaliyo ndani ya eneo. Kama kibodi yako haina kitufe cha `Print Screen` kabisa, `Super + Ctrl + Alt + C` hupiga picha ya skrini hiyo hiyo, na `Super + Ctrl + C` hufungua seti nzima kama menyu.

| Kitufe cha mkato | Kazi |
| ------ | -------- |
| `Print Screen` | Picha ya skrini |
| `Super + Ctrl + Alt + C` | Picha ya skrini |
| `Alt + Print Screen` | Rekodi ya skrini (au simamisha ile inayoendelea) |
| `Super + Shift + Ctrl + Alt + C` | Rekodi ya skrini bila sauti, ukiruka menyu (bonyeza tena kusimamisha) |
| `Super + Print Screen` | Kichagua rangi |
| `Super + Ctrl + Print Screen` | Toa maandishi kutoka kwenye eneo |
| `Super + Ctrl + C` | Menyu ya kunasa |
| `Super + Ctrl + .` | Badilisha umbizo la picha au video |

## Picha za Skrini

Bonyeza `Print Screen` (au `Super + Ctrl + Alt + C`) na Omasnap, zana ya picha za skrini ya Omarchy, hunasa kichunguzi kilicholengwa kabla ya kiwekeleo chake kuonekana, hivyo hakuna kinachosogea chini yako unapolenga. Buruta eneo huru, bofya dirisha ili kulinasa, au bofya nafasi wazi ili kunasa kichunguzi kizima. Bonyeza `S` kabla ya kuchora ili kunasa eneo linalosogeza. Umebadilisha mawazo? Bonyeza kitufe hicho hicho tena ili kuondoa Omasnap.

Baada ya kuchagua eneo, Omasnap huhifadhi nasaji, huinakili kwenye ubao wa kunakili, na huonyesha arifa yenye kijipicha chake, kama rekodi ya skrini iliyohifadhiwa inavyofanya. Chagua Fungua ili kuona picha iliyohifadhiwa katika kitazamaji chako cha picha, au Hariri ili kuifafanua.

Kihariri cha ufafanuzi kinaweza kuchora mishale, mistari, maumbo, vivutio, alama zenye nambari, maandishi, na ufichaji salama. Kinaweza pia kupunguza au kukata sehemu ya picha, kutoa maandishi yake, na kuongeza mandharinyuma. Katika kihariri, bonyeza `Return` ili kunakili na kuhifadhi PNG iliyokamilika, `Ctrl + C` ili kuikopi bila kuhifadhi, au `Ctrl + S` ili kuihifadhi bila kunakili.

Picha za skrini zilizohifadhiwa huenda katika `~/Pictures/Screenshots` kwa chaguomsingi, zikiwa na jina kama `screenshot-2026-08-13_14-22-05-firefox.png`. Weka kigezo cha mazingira cha `OMASNAP_SCREENSHOT_DIR` ili kutumia saraka nyingine. Tazama [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md) kwa mahali pa kuweka vigezo vya mazingira. Omasnap huunda saraka inapohifadhi picha ya kwanza. Weka `[output] autosave = false` katika `~/.config/omasnap/omasnap.conf` ili kuzima uhifadhi wa kiotomatiki; nasaji basi hunakiliwa tu, na huonyeshwa katika hakiki kwa sekunde 7 ambayo unaweza kuiacha kwenye skrini kwa kitufe chake cha kubandika au `Ctrl + P`.

Kutoka kwenye terminal, `omarchy screenshot` hufungua kiwekeleo hicho hicho, na unaweza kuchagua hali yake ya kuanza: `omarchy capture screenshot region`, `windows`, `fullscreen`, au `scroll`. Hoja ya pili ya `copy` au `save` hutuma picha moja kwa moja kwenye lengo hilo. Ili kuhariri kabla ya kutoa, tumia `omarchy screenshot --editor=overlay` kwa kihariri cha skrini nzima au `omarchy screenshot --editor=window` kwa dirisha tofauti.

### Kuendesha kichaguzi kwa kibodi

Wakati uteuzi upo, si lazima utumie kipanya kabisa:

| Kitufe | Kazi |
| --- | -------- |
| `S` | Washa/zima hali ya eneo linalosogeza |
| `Super + Arrow keys` | Sogea kati ya madirisha katika hali ya Dirisha |
| `Return` | Nasa dirisha lililovutiwa |
| `Ctrl + A` | Nasa kichunguzi kizima kilicholengwa |
| `R` | Rejesha eneo la mwisho lililochorwa katika kipindi hiki |
| `Esc` | Ondoa Omasnap |

Vifungo hivi huwepo tu Omasnap ikiwa wazi, hivyo haviwezi kugongana na chochote katika usanidi wako mwenyewe.

## Kurekodi Skrini

`Alt + Print Screen` hufungua _Trigger > Capture > Screenrecord_, ambayo huuliza unachotaka kwenye wimbo wa sauti: hakuna sauti, sauti ya eneo-kazi, eneo-kazi pamoja na maikrofoni, au eneo-kazi pamoja na maikrofoni pamoja na webcam. Hiyo ya mwisho huonekana tu kama kweli una kamera iliyochomekwa. Chagua moja na kichaguzi cha kurekodi cha Omarchy hukuruhusu kuburuta eneo au kubofya dirisha au kichunguzi. Ili kuruka menyu na kurekodi bila sauti mara moja, bonyeza `Super + Shift + Ctrl + Alt + C`.

Matokeo ni MP4 katika `~/Videos`, inayoitwa `screenrecording-2026-08-13_14-22-05.mp4`. Weka `OMARCHY_SCREENRECORD_DIR` ili kubadilisha hilo, lakini tambua kuwa tofauti na saraka ya picha za skrini, hii lazima iwepo tayari, la sivyo rekodi itakataa kuanza.

Kurekodi huendeshwa kwa gpu-screen-recorder, ambayo husimba kwenye GPU kwa 60fps na hurudi kwenye CPU ikilazimika. Chochote kikubwa kuliko 4K hurekodiwa kwa 4K, hivyo faili hucheza kila mahali. Kwenye GPU ambazo haiungi mkono, kama za Apple Silicon, Omarchy hurekodi kwa wf-recorder badala yake.

Unapore kodi, kiashiria kidogo huonekana kwenye upau wa juu. Kibofye ili kusimamisha. Unaweza pia kusimamisha kwa `Alt + Print Screen` tena, au kwa ingizo la _Stop Screenrecording_ chini ya _Trigger > Capture > Screenrecord_, ambalo huonekana tu wakati kitu kinarekodiwa kweli.

Kusimamisha hufanya usafi kidogo kabla ya kukukabidhi faili: fremu ya kwanza hupunguzwa, na kama kuna sauti, ukubwa wake wa sauti husawazishwa (hadi -14 LUFS) na mlio wa mwanzo kabisa hunyamazishwa. Kisha arifa huonekana yenye kijipicha kutoka kwenye rekodi. Chagua _Open_ ili kucheza faili katika Omaview, au _Cut_ ili kuipunguza katika Omacut.

### Kiwekeleo cha webcam

Unapore kodi ukiwa na webcam, kamera huonekana kama dirisha la wima lililobandikwa, lililopunguzwa katika kona ya chini kulia ya chochote unachorekodi. Kama imekaa juu ya kitu unachohitaji, irekebishe ukubwa papo hapo:

| Kitufe cha mkato | Kazi |
| ------ | -------- |
| `Super + Alt + [` | Fanya kiwekeleo cha webcam kuwa kidogo zaidi |
| `Super + Alt + ]` | Fanya kiwekeleo cha webcam kuwa kikubwa zaidi |

Kuna ukubwa tatu (ndogo, ya kati, na kubwa) na vitufe vya mkato hupita kati yao. Ya kati ndiyo chaguomsingi. Ni sawia na rekodi, hivyo kamera huchukua sehemu ile ile ya fremu iwe unarekodi kichunguzi cha 1080p au cha 6K. Na kama ulirekodi eneo badala ya onyesho zima, kiwekeleo hujikita kwenye kona ya eneo hilo badala ya ya kichunguzi, hivyo hubaki ndani ya picha.

Unaweza pia kuiita moja kwa moja kwa `omarchy capture webcam resize small`, au `reset` ili kurudi kwenye ya kati.

## Kushiriki skrini yako katika simu

Unapobonyeza kitufe cha kushiriki katika simu ya video, iwe hiyo ni katika Google Meet, Zoom, Teams, au Slack katika kivinjari au kama programu ya wavuti, Omarchy hufungua kichaguzi chake mwenyewe na huuliza upande mwingine uone nini. Hufuata mandhari yako, na huonyesha hakiki ya kila chaguo.

1. Anza kushiriki kutoka kwenye simu, kwa njia ile ile ambayo ungefanya kwenye mfumo mwingine wowote.
2. Chagua cha kushiriki: moja ya skrini zako (hiyo ndiyo kichupo ambacho kichaguzi hufunguka juu yake), dirisha moja, au eneo unaloburuta.
3. Bofya hakiki. Kubofya mara moja kunatosha.

Simamisha kushiriki kutoka kwenye simu yenyewe.

Kichaguzi hicho hicho huja kwa programu nyingine yoyote inayomba kunasa skrini yako.

## Maandishi, misimbo ya QR, na rangi

`Super + Ctrl + Print Screen` huchagua eneo na kuweka maandishi yaliyomo kwenye ubao wa kunakili. Hilo limeelezwa katika [utoaji wa maandishi](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ hufanya ujanja ule ule kwa misimbo ya QR. Chagua eneo lenye msimbo ndani yake, na thamani iliyofasiriwa huenda kwenye ubao wa kunakili. Hutafuta misimbo ya QR tu, si misimbopau mingine.

Thamani iliyofasiriwa huenda kwenye ubao wa kunakili na hakuna mahali pengine. Haichapishwi, haipo katika arifa, na haibaki katika [historia ya ubao wa kunakili](11-unified-clipboard-history.md#clipboard-history). Misimbo ya QR kawaida hubeba siri, kama msimbo wa usanidi wa uthibitishaji wa hatua mbili, na hutaki hiyo katika kumbukumbu. Kubandika bado hufanya kazi vizuri.

`Super + Print Screen` (au _Trigger > Capture > Color_) hugeuza kasa kuwa kidondoshi cha macho. Bofya chochote kwenye skrini na rangi huenda kwenye ubao wa kunakili. Bonyeza kitufe cha mkato tena ili kurudi bila kuchagua.

## Kubadilisha umbizo kabla ya kushiriki

Rekodi ya skrini ya 4K au HEIC mbichi kutoka kwenye simu yako mara nyingi ni kubwa mno kutuma tu. `Super + Ctrl + .` (au _Trigger > Transcode_) hurekebisha hilo. Hukupa kichagua faili kisicho kali juu ya `~/Pictures` na `~/Videos`, kisha huuliza umbizo na ukubwa.

Picha huenda kwa jpg au png kwa kiwango cha juu, cha kati, au cha chini, ambacho huweka kikomo cha upana kwa pikseli 3160, 2160, na 1080. Video huenda kwa mp4 au gif iliyohuishwa kwa 4k, 1080p, au 720p. Faili lililobadilishwa huandikwa karibu na la asili likiwa na azimio katika jina (`demo-1080p.mp4`), na njia hunakiliwa kwenye ubao wa kunakili kama URI ya faili, hivyo unaweza kuibandika moja kwa moja kwenye programu inayopokea udondoshaji wa faili.

Hufanya kazi kutoka kwenye terminal pia, kama tayari unajua unachotaka: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Pia kuna `omarchy transcode ascii`, ambayo hugeuza picha kuwa sanaa ya ASCII. Hiyo ni hasa kwa [utangazaji wa chapa](42-branding.md).

## Kuituma mahali fulani

Ukishapata faili, `Super + Ctrl + S` hufungua menyu ya Shiriki na kuituma kwa kifaa kingine kwenye mtandao wako kupitia LocalSend. Tazama [LocalSend](20-guis.md#localsend) kwa hilo.
