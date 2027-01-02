# Picha za Skrini na Kurekodi

Kila kitu unachoweza kuchukua kutoka kwenye skrini kinategemea kitufe cha `Print Screen`. Kitufe hicho peke yake kinapiga picha, na vitufe vinavyobonyezwa pamoja nacho vinachukua rekodi, rangi, au maandishi yaliyo ndani ya eneo. Kama kibodi yako haina kitufe cha `Print Screen` kabisa, `Super + Ctrl + Alt + C` inapiga picha ya skrini hiyo hiyo, na `Super + Ctrl + C` inafungua seti nzima kama menyu.

| Mchanganyiko wa vitufe | Kazi |
| ------ | -------- |
| `Print Screen` | Picha ya skrini |
| `Super + Ctrl + Alt + C` | Picha ya skrini |
| `Alt + Print Screen` | Rekodi ya skrini (au simamisha ile inayoendelea) |
| `Super + Shift + Ctrl + Alt + C` | Rekodi ya skrini bila sauti, bila kupitia menyu (ibonyeze tena kusimamisha) |
| `Super + Print Screen` | Kichagua rangi |
| `Super + Ctrl + Print Screen` | Ondoa maandishi kutoka kwenye eneo |
| `Super + Ctrl + C` | Menyu ya kunasa |
| `Super + Ctrl + .` | Badili umbizo la picha au video |

## Picha za skrini

Bonyeza `Print Screen` (au `Super + Ctrl + Alt + C`) na Omasnap, zana ya Omarchy ya kupiga picha za skrini, inanasa monita iliyolengwa kabla kipachiko chake hakijaonekana, kwa hiyo hakuna kinachosogea chini yako unapolenga. Buruta eneo la umbo lolote, bofya dirisha ili kulinasa, au bofya nafasi wazi ili kunasa monita nzima. Bonyeza `S` kabla ya kuchora ili kunasa eneo linalosogeza. Umeghairi? Bonyeza kitufe hicho hicho tena ili kuiondoa Omasnap.

Baada ya kuchagua eneo, Omasnap inahifadhi picha iliyonaswa, inainakili kwenye ubao wa kunakili, na inaonyesha arifa yenye picha yake ndogo, kama rekodi ya skrini iliyohifadhiwa inavyofanya. Chagua Fungua ili kuona picha iliyohifadhiwa kwenye kitazamaji chako cha picha, au Hariri ili kuifafanua.

Kihariri cha ufafanuzi kinaweza kuchora mishale, mistari, maumbo, vivutio, alama zenye namba, maandishi, na ufichaji salama. Kinaweza pia kupunguza au kukata sehemu ya picha, kuondoa maandishi yake, na kuongeza mandharinyuma. Kwenye kihariri, bonyeza `Return` kunakili na kuhifadhi PNG iliyokamilika, `Ctrl + C` kuinakili bila kuihifadhi, au `Ctrl + S` kuihifadhi bila kuinakili.

Picha za skrini zilizohifadhiwa huenda kwenye `~/Pictures/Screenshots` kwa chaguo-msingi, zikiwa na jina kama `screenshot-2026-08-13_14-22-05-firefox.png`. Weka kigezo cha mazingira `OMASNAP_SCREENSHOT_DIR` ili kutumia saraka nyingine. Tazama [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md) ili kujua mahali pa kuweka vigezo vya mazingira. Omasnap hutengeneza saraka hiyo inapohifadhi picha ya kwanza. Weka `[output] autosave = false` kwenye `~/.config/omasnap/omasnap.conf` ili kuzima uhifadhi wa kiotomatiki; picha zilizonaswa basi hunakiliwa tu, na huonyeshwa kwenye hakikisho kwa sekunde 7 ambalo unaweza kuliacha kwenye skrini kwa kitufe chake cha kubandika au `Ctrl + P`.

Kutoka kwenye terminali, `omarchy screenshot` inafungua kipachiko hicho hicho, na unaweza kuchagua hali yake ya kuanzia: `omarchy capture screenshot region`, `windows`, `fullscreen`, au `scroll`. Hoja ya pili ya `copy` au `save` inatuma picha moja kwa moja kwenye lengo hilo. Ili kuhariri kabla ya kutoa, tumia `omarchy screenshot --editor=overlay` kwa kihariri cha skrini nzima au `omarchy screenshot --editor=window` kwa dirisha tofauti.

### Kuendesha kichaguzi kwa kibodi

Wakati uteuzi unaonekana, si lazima utumie kipanya kabisa:

| Kitufe | Kazi |
| --- | -------- |
| `S` | Washa/zima hali ya eneo linalosogeza |
| `Super + Arrow keys` | Sogeza kati ya madirisha katika hali ya Dirisha |
| `Return` | Nasa dirisha lililoangaziwa |
| `Ctrl + A` | Nasa monita nzima iliyolengwa |
| `R` | Rejesha eneo la mwisho lililochorwa katika kipindi hiki |
| `Esc` | Ondoa Omasnap |

Mifungo hii ipo tu wakati Omasnap iko wazi, kwa hiyo haiwezi kugongana na chochote kwenye usanidi wako mwenyewe.

## Kurekodi skrini

`Alt + Print Screen` inafungua _Trigger > Capture > Screenrecord_, ambayo inauliza unachotaka kwenye wimbo wa sauti: hakuna sauti, sauti ya eneo-kazi, sauti ya eneo-kazi pamoja na maikrofoni, au sauti ya eneo-kazi pamoja na maikrofoni pamoja na webcam. Hiyo ya mwisho inaonekana tu kama kweli una kamera iliyochomekwa. Chagua moja na kichaguzi cha kurekodi cha Omarchy kinakuacha uburute eneo au ubofye dirisha au monita. Ili kuruka menyu na kurekodi bila sauti mara moja, bonyeza `Super + Shift + Ctrl + Alt + C`.

Matokeo ni MP4 kwenye `~/Videos`, yenye jina `screenrecording-2026-08-13_14-22-05.mp4`. Weka `OMARCHY_SCREENRECORD_DIR` ili kubadilisha hilo, lakini tambua kuwa tofauti na saraka ya picha za skrini, hii lazima iwepo tayari, la sivyo kurekodi kutakataa kuanza.

Kurekodi kunatumia gpu-screen-recorder, ambayo inasimba kwenye GPU kwa 60fps na inarudi kwenye CPU kama inalazimika. Chochote kikubwa kuliko 4K kinarekodiwa kwa 4K, kwa hiyo faili huchezwa kila mahali. Kwenye GPU ambazo haiwezi kuzitumia, kama za Apple Silicon, Omarchy inarekodi kwa wf-recorder badala yake.

Wakati unarekodi, kiashiria kidogo kinaonekana kwenye upau wa juu. Kibofye ili kusimamisha. Unaweza pia kusimamisha kwa `Alt + Print Screen` tena, au kwa kipengee cha _Stop Screenrecording_ chini ya _Trigger > Capture > Screenrecord_, ambacho kinaonekana tu wakati kuna kitu kinarekodiwa kweli.

Kusimamisha kunafanya usafi kidogo kabla ya kukukabidhi faili: fremu ya kwanza inakatwa, na kama kuna sauti, ukubwa wake wa sauti unasawazishwa (hadi -14 LUFS) na mpasuko wa mwanzoni kabisa unanyamazishwa. Kisha arifa inaonekana yenye picha ndogo kutoka kwenye rekodi. Chagua _Open_ ili kucheza faili kwenye Omaview, au _Cut_ ili kuikata kwenye Omacut.

### Vitufe vya mkato vinavyoonekana

Unatengeneza video ya kuonyesha skrini? Washa _Trigger > Toggle > Visible Hotkeys On_ (au endesha `omarchy toggle visible-hotkeys`), na kila kitufe cha mkato unachobonyeza kitaonekana kwenye skrini kama safu ya vitufe. Michanganyiko yenye `Super`, `Ctrl` au `Alt` tu ndiyo inayoonyeshwa, kamwe unachokiandika, kwa hiyo nenosiri halitaishia kwenye rekodi. _Visible Hotkeys Off_ kwenye mahali hapo hapo inakizima tena.

### Kipachiko cha webcam

Unaporecodi na webcam, kamera inaonekana kama dirisha lililobandikwa, lililopunguzwa la picha ya wima kwenye kona ya chini ya kulia ya chochote unachorekodi. Kama imekaa juu ya kitu unachokihitaji, ibadili ukubwa mara moja:

| Mchanganyiko wa vitufe | Kazi |
| ------ | -------- |
| `Super + Alt + [` | Fanya kipachiko cha webcam kiwe kidogo zaidi |
| `Super + Alt + ]` | Fanya kipachiko cha webcam kiwe kikubwa zaidi |

Kuna ukubwa tatu (ndogo, ya kati, na kubwa) na vitufe vya mkato vinapita kati yao. Ya kati ndiyo chaguo-msingi. Ukubwa wake unalingana na rekodi, kwa hiyo kamera inachukua sehemu sawa ya fremu iwe unarekodi monita ya 1080p au ya 6K. Na kama ulirekodi eneo badala ya skrini nzima, kipachiko kinajishikilia kwenye kona ya eneo hilo badala ya ya monita, kwa hiyo kinabaki ndani ya picha.

Unaweza pia kukiita moja kwa moja kwa `omarchy capture webcam resize small`, au `reset` ili kurudi kwenye ya kati.

## Kushiriki skrini yako kwenye simu ya video

Unapobofya kitufe cha kushiriki kwenye simu ya video, iwe hiyo ni Google Meet, Zoom, Teams, au Slack kwenye kivinjari au kama programu ya wavuti, Omarchy inafungua kichaguzi chake chenyewe na inauliza upande mwingine uone nini. Inafuata mandhari yako, na inaonyesha hakikisho la kila chaguo.

1. Anza kushiriki kutoka kwenye simu, kwa njia ile ile ambayo ungeifanya kwenye mfumo mwingine wowote.
2. Chagua cha kushiriki: moja ya skrini zako (hiyo ndiyo kichupo ambacho kichaguzi kinafunguka kwacho), dirisha moja, au eneo unaloliburuza.
3. Bofya hakikisho. Mbofyo mmoja unatosha.

Simamisha kushiriki kutoka kwenye simu yenyewe.

Kichaguzi hicho hicho kinajitokeza kwa programu nyingine yoyote inayoomba kunasa skrini yako.

## Maandishi, misimbo ya QR, na rangi

`Super + Ctrl + Print Screen` inachagua eneo na kuweka maandishi yaliyomo kwenye ubao wa kunakili. Hilo limeelezwa kwenye [uondoaji wa maandishi](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ inafanya ujanja huo huo kwa misimbo ya QR. Chagua eneo lenye msimbo ndani yake, na thamani iliyofumbuliwa huenda kwenye ubao wa kunakili. Inatafuta misimbo ya QR tu, si barkodi nyingine.

Thamani iliyofumbuliwa huenda kwenye ubao wa kunakili na hakuna mahali pengine. Haijachapishwa, haipo kwenye arifa, na haibaki kwenye [historia ya ubao wa kunakili](11-unified-clipboard-history.md#clipboard-history). Misimbo ya QR mara nyingi hubeba siri, kama msimbo wa kusanidi uthibitishaji wa hatua mbili, na hutaki hiyo kwenye logi. Kubandika bado kunafanya kazi vizuri.

`Super + Print Screen` (au _Trigger > Capture > Color_) inageuza kiashiria kuwa kinyonyaji cha rangi. Bofya chochote kwenye skrini na rangi inatua kwenye ubao wa kunakili. Bonyeza kitufe cha mkato tena ili kutoka bila kuchagua.

## Kubadilisha umbizo kabla ya kushiriki

Rekodi ya skrini ya 4K au HEIC mbichi kutoka kwenye simu yako mara nyingi ni kubwa mno kutuma tu. `Super + Ctrl + .` (au _Trigger > Transcode_) inarekebisha hilo. Inakupa kichaguzi cha faili cha fuzzy juu ya `~/Pictures` na `~/Videos`, kisha inauliza umbizo na ukubwa.

Picha huenda kwenye jpg au png kwa kiwango cha juu, cha kati, au cha chini, ambacho huweka kikomo cha upana kwa pikseli 3160, 2160, na 1080. Video huenda kwenye mp4 au gif inayotembea kwa 4k, 1080p, au 720p. Faili iliyobadilishwa huandikwa karibu na ya asili ikiwa na azimio kwenye jina (`demo-1080p.mp4`), na njia inanakiliwa kwenye ubao wa kunakili kama URI ya faili, kwa hiyo unaweza kuibandika moja kwa moja kwenye programu inayochukua faili zinazodondoshwa.

Inafanya kazi kutoka kwenye terminali pia, kama tayari unajua unachotaka: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Pia kuna `omarchy transcode ascii`, ambayo inageuza picha kuwa sanaa ya ASCII. Hiyo ni hasa kwa ajili ya [chapa](42-branding.md).

### Kukuza na kunukuu

Amri mbili zaidi zinatumia [modeli za ndani](32-ai.md#local-models), kwa hiyo hakuna kinachoondoka kwenye mashine yako:

- `omarchy media upscale photo.png --5k` inafanya picha kuwa kubwa zaidi, na inaihifadhi karibu na ya asili. Sanidi modeli kwanza kwa `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` inachapisha kinachosemwa kwenye rekodi au video, na `omarchy media transcribe talk.mp4 -o talk.srt` inatengeneza manukuu. Sanidi modeli kwanza kwa `omarchy models use best voice`.

## Kuituma mahali fulani

Ukishapata faili, `Super + Ctrl + S` inafungua menyu ya Kushiriki na inaituma kwenye kifaa kingine kwenye mtandao wako kupitia LocalSend. Tazama [LocalSend](20-guis.md#localsend) kwa ajili ya hilo.
