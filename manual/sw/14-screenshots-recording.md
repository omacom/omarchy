# Picha za Skrini na Kurekodi

Kila kitu unachoweza kuchukua kutoka kwenye skrini hutegemea kitufe cha `Print Screen`. Kitufe kimoja chenyewe hupiga picha, na vibadilishaji huchukua rekodi, rangi, au maandishi yaliyo ndani ya eneo. Kama kibodi yako haina kitufe cha `Print Screen` kabisa, `Super + Ctrl + Alt + C` hupiga picha hiyo hiyo ya skrini, na `Super + Ctrl + C` hufungua seti nzima kama menyu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Picha ya skrini |
| `Super + Ctrl + Alt + C` | Picha ya skrini |
| `Alt + Print Screen` | Rekodi ya skrini (au simamisha inayoendelea) |
| `Super + Shift + Ctrl + Alt + C` | Rekodi ya skrini bila sauti, ukiruka menyu (bonyeza tena kuisimamisha) |
| `Super + Print Screen` | Kichagua rangi |
| `Super + Ctrl + Print Screen` | Toa maandishi kutoka kwenye eneo |
| `Super + Ctrl + C` | Menyu ya kunasa |
| `Super + Ctrl + .` | Badilisha umbizo la picha au video |

## Picha za Skrini

Bonyeza `Print Screen` (au `Super + Ctrl + Alt + C`) na Omasnap, zana ya Omarchy ya picha za skrini, hunasa monita iliyolengwa kabla ya kiwekeleo chake kuonekana, hivyo hakuna kinachosogea chini yako unapolenga. Buruta eneo la umbo huru, bofya dirisha kulinasa, au bofya nafasi wazi kunasa monita nzima. Bonyeza `S` kabla ya kuchora ili kunasa eneo linalosogeza. Umebadili mawazo? Bonyeza kitufe hicho hicho tena kuondoa Omasnap.

Baada ya kuchagua eneo, Omasnap huhifadhi nasaji, huinakili kwenye ubao wa kunakili, na huonyesha arifa yenye kijipicha chake, kama rekodi ya skrini iliyohifadhiwa inavyofanya. Chagua Open ili kuona picha iliyohifadhiwa katika kitazamaji chako cha picha, au Edit ili kuiwekea maelezo.

Kihariri cha maelezo kinaweza kuchora mishale, mistari, maumbo, vivutio, alama zenye nambari, maandishi, na ufichaji salama. Kinaweza pia kupunguza au kukata sehemu ya picha, kutoa maandishi yake, na kuongeza mandharinyuma. Katika kihariri, bonyeza `Return` kunakili na kuhifadhi PNG iliyokamilika, `Ctrl + C` kuinakili bila kuhifadhi, au `Ctrl + S` kuihifadhi bila kunakili.

Picha za skrini zilizohifadhiwa huishia katika `~/Pictures/Screenshots` kwa chaguo-msingi, zikiwa na jina kama `screenshot-2026-08-13_14-22-05-firefox.png`. Weka kigezo cha mazingira cha `OMASNAP_SCREENSHOT_DIR` kutumia saraka nyingine. Tazama [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md) kwa mahali pa kuweka vigezo vya mazingira. Omasnap huunda saraka inapohifadhi picha ya kwanza. Weka `[output] autosave = false` katika `~/.config/omasnap/omasnap.conf` ili kuzima uhifadhi wa kiotomatiki; nasaji basi hunakiliwa tu, na huonyeshwa katika hakikisho kwa sekunde 7 ambalo unaweza kuliweka kwenye skrini kwa kitufe chake cha kubandika au `Ctrl + P`.

Kutoka kwenye terminali, `omarchy screenshot` hufungua kiwekeleo hicho hicho, na unaweza kuchagua hali yake ya kuanza: `omarchy capture screenshot region`, `windows`, `fullscreen`, au `scroll`. Hoja ya pili ya `copy` au `save` hupeleka picha moja kwa moja kwenye lengo hilo. Ili kuhariri kabla ya kutoa, tumia `omarchy screenshot --editor=overlay` kwa kihariri cha skrini nzima au `omarchy screenshot --editor=window` kwa dirisha tofauti.

### Kuendesha kichaguzi kwa kibodi

Wakati uteuzi unaonekana, si lazima utumie kipanya kabisa:

| Key | Function |
| --- | -------- |
| `S` | Washa/zima hali ya eneo linalosogeza |
| `Super + Arrow keys` | Sogea kati ya madirisha katika hali ya Dirisha |
| `Return` | Nasa dirisha lililoangaziwa |
| `Ctrl + A` | Nasa monita nzima iliyolengwa |
| `R` | Rejesha eneo la mwisho lililochorwa katika kipindi hiki |
| `Esc` | Ondoa Omasnap |

Miunganiko hii ipo tu wakati Omasnap iko wazi, hivyo haiwezi kugongana na chochote katika usanidi wako mwenyewe.

## Kurekodi Skrini

`Alt + Print Screen` hufungua _Trigger > Capture > Screenrecord_, ambayo huuliza unachotaka kwenye wimbo wa sauti: hakuna sauti, sauti ya eneo-kazi, sauti ya eneo-kazi pamoja na maikrofoni, au sauti ya eneo-kazi pamoja na maikrofoni pamoja na kamera ya wavuti. Hiyo ya mwisho huonekana tu kama kweli una kamera iliyochomekwa. Chagua moja na kichaguzi cha kurekodi cha Omarchy hukuwezesha kuburuta eneo au kubofya dirisha au monita. Ili kuruka menyu na kurekodi bila sauti mara moja, bonyeza `Super + Shift + Ctrl + Alt + C`.

Matokeo ni MP4 katika `~/Videos`, yenye jina `screenrecording-2026-08-13_14-22-05.mp4`. Weka `OMARCHY_SCREENRECORD_DIR` ili kubadilisha hilo, lakini kumbuka kuwa tofauti na saraka ya picha za skrini, hii lazima iwepo tayari, la sivyo rekodi hukataa kuanza.

Kurekodi huendeshwa kwa gpu-screen-recorder, ambayo husimba kwenye GPU kwa 60fps na hurudi kwenye CPU ikilazimika. Chochote kikubwa kuliko 4K hurekodiwa kwa 4K, hivyo faili huchezwa kila mahali. Kwenye GPU ambazo haiwezi kuziunga mkono, kama za Apple Silicon, Omarchy hurekodi kwa wf-recorder badala yake.

Unapore kodi, kiashiria kidogo huonekana katika upau wa juu. Kibofye kuisimamisha. Unaweza pia kuisimamisha kwa `Alt + Print Screen` tena, au kwa ingizo la _Stop Screenrecording_ chini ya _Trigger > Capture > Screenrecord_, ambalo huonekana tu wakati kitu kweli kinarekodiwa.

Kusimamisha hufanya usafi kidogo kabla ya kukukabidhi faili: fremu ya kwanza hupunguzwa, na kama kuna sauti, ukubwa wake wa sauti husawazishwa (hadi -14 LUFS) na mlio wa mwanzoni kabisa hunyamazishwa. Kisha arifa huonekana yenye kijipicha kutoka kwenye rekodi. Chagua _Open_ kucheza faili katika Omaview, au _Cut_ kuipunguza katika Omacut.

### Vitufe vya mkato vinavyoonekana

Unatengeneza video ya skrini? Washa _Trigger > Toggle > Visible Hotkeys On_ (au endesha `omarchy toggle visible-hotkeys`), na kila kitufe cha mkato unachobonyeza huonekana kwenye skrini kama safu ya vitufe. Michanganyiko yenye `Super`, `Ctrl` au `Alt` pekee ndiyo huonyeshwa, kamwe unachoandika, hivyo nenosiri halitaishia kwenye rekodi. _Visible Hotkeys Off_ katika mahali hapo hapo huizima tena.

### Kiwekeleo cha kamera ya wavuti

Unapore kodi na kamera ya wavuti, kamera huonekana kama dirisha la wima lililobandikwa na kupunguzwa katika kona ya chini kulia ya chochote unachorekodi. Ikiwa imekaa juu ya kitu unachohitaji, ibadilishe ukubwa papo hapo:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Fanya kiwekeleo cha kamera ya wavuti kiwe kidogo zaidi |
| `Super + Alt + ]` | Fanya kiwekeleo cha kamera ya wavuti kiwe kikubwa zaidi |

Kuna ukubwa tatu (ndogo, ya kati, na kubwa) na vitufe vya mkato husogea kati yake. Ya kati ndiyo chaguo-msingi. Ni sawia na rekodi, hivyo kamera huchukua sehemu ile ile ya fremu iwe unarekodi monita ya 1080p au ya 6K. Na kama ulirekodi eneo badala ya onyesho zima, kiwekeleo hujishikiza kwenye kona ya eneo hilo badala ya ya monita, hivyo hubaki ndani ya picha.

Unaweza pia kukiita moja kwa moja kwa `omarchy capture webcam resize small`, au `reset` kurudi kwenye ya kati.

## Kushiriki skrini yako katika simu

Unapobonyeza kitufe cha kushiriki katika simu ya video, iwe hiyo ni katika Google Meet, Zoom, Teams, au Slack katika kivinjari au kama programu ya wavuti, Omarchy hufungua kichaguzi chake chenyewe na huuliza upande wa pili unapaswa kuona nini. Hufuata mandhari yako, na huonyesha hakikisho la kila chaguo.

1. Anza kushiriki kutoka kwenye simu, kwa njia ile ile ambayo ungefanya kwenye mfumo mwingine wowote.
2. Chagua cha kushiriki: moja ya skrini zako (hiyo ndiyo kichupo ambacho kichaguzi hufungua), dirisha moja, au eneo unaloburuta.
3. Bofya hakikisho. Kubofya mara moja kunatosha.

Simamisha kushiriki kutoka kwenye simu yenyewe.

Kichaguzi hicho hicho huja kwa programu nyingine yoyote inayoomba kunasa skrini yako.

## Maandishi, Misimbo ya QR, na Rangi

`Super + Ctrl + Print Screen` huchagua eneo na huweka maandishi yaliyomo kwenye ubao wa kunakili. Hilo limefafanuliwa katika [utoaji wa maandishi](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ hufanya ujanja huo huo kwa misimbo ya QR. Chagua eneo lenye msimbo ndani yake, na thamani iliyofasiriwa huenda kwenye ubao wa kunakili. Hutafuta misimbo ya QR tu, si misimbopau mingine.

Thamani iliyofasiriwa huenda kwenye ubao wa kunakili na si mahali pengine popote. Haichapishwi, haipo katika arifa, na haibaki katika [historia ya ubao wa kunakili](11-unified-clipboard-history.md#clipboard-history). Misimbo ya QR kwa kawaida hubeba siri, kama msimbo wa usanidi kwa uthibitishaji wa hatua mbili, na hutaki hiyo katika kumbukumbu. Kubandika bado hufanya kazi vizuri.

`Super + Print Screen` (au _Trigger > Capture > Color_) hugeuza kasa kuwa kidondoshi cha macho. Bofya chochote kwenye skrini na rangi huishia kwenye ubao wa kunakili. Bonyeza kitufe cha mkato tena kurudi nyuma bila kuchagua.

## Kubadilisha Umbizo Kabla ya Kushiriki

Rekodi ya skrini ya 4K au HEIC mbichi kutoka kwenye simu yako mara nyingi ni kubwa sana kuweza kuituma tu. `Super + Ctrl + .` (au _Trigger > Transcode_) hurekebisha hilo. Hukupa kichaguzi cha faili chenye utafutaji usio mkali juu ya `~/Pictures` na `~/Videos`, kisha huuliza umbizo na ukubwa.

Picha huenda kuwa jpg au png kwa kiwango cha juu, cha kati, au cha chini, ambacho huweka kikomo cha upana kwa pikseli 3160, 2160, na 1080. Video huenda kuwa mp4 au gif yenye uhuishaji kwa 4k, 1080p, au 720p. Faili iliyobadilishwa huandikwa kando ya asili ikiwa na azimio katika jina (`demo-1080p.mp4`), na njia hunakiliwa kwenye ubao wa kunakili kama URI ya faili, hivyo unaweza kuibandika moja kwa moja kwenye programu inayokubali kudondosha faili.

Hufanya kazi kutoka kwenye terminali pia, kama tayari unajua unachotaka: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Pia kuna `omarchy transcode ascii`, ambayo hugeuza picha kuwa sanaa ya ASCII. Hiyo ni hasa kwa [utambulisho wa chapa](42-branding.md).

## Kuituma Mahali

Mara tu unapokuwa na faili, `Super + Ctrl + S` hufungua menyu ya Kushiriki na huituma kwenye kifaa kingine kwenye mtandao wako kupitia LocalSend. Tazama [LocalSend](20-guis.md#localsend) kwa hilo.
