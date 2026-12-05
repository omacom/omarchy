# Picha za Skrini na Kurekodi

Kila kitu unachoweza kunasa kutoka kwenye skrini hutegemea kitufe cha Print Screen. Kitufe kimoja chenyewe hupiga picha, na vitufe vya kusaidia huchukua rekodi, rangi, au maandishi yaliyo ndani ya eneo. Kama kibodi yako haina kitufe cha Print Screen kabisa, `Super + Ctrl + Alt + C` hupiga picha hiyo hiyo ya skrini, na `Super + Ctrl + C` hufungua seti nzima kama menyu.

| Kitufe cha mkato | Kazi |
| ------ | -------- |
| `Print Screen` | Picha ya skrini |
| `Super + Ctrl + Alt + C` | Picha ya skrini |
| `Alt + Print Screen` | Kurekodi skrini (au kusimamisha ile inayoendelea) |
| `Super + Shift + Ctrl + Alt + C` | Kurekodi skrini bila sauti, bila kupitia menyu (bonyeza tena kuisimamisha) |
| `Super + Print Screen` | Kichagua rangi |
| `Super + Ctrl + Print Screen` | Toa maandishi kutoka kwenye eneo |
| `Super + Ctrl + C` | Menyu ya kunasa |
| `Super + Ctrl + .` | Badilisha umbizo la picha au video |

## Picha za skrini

Bonyeza `Print Screen` (au `Super + Ctrl + Alt + C`) na Omasnap hunasa kionyeshi kilicholengwa kabla ya kiolesura chake chepesi kuonekana, kwa hiyo hakuna kinachosogea chini yako unapolenga. Kokota eneo huru, bofya dirisha kulinasa, au bofya nafasi wazi kunasa kionyeshi kizima. Bonyeza `S` kabla ya kuchora kunasa eneo linalosogezwa. Umabadilisha mawazo? Bonyeza kitufe hicho hicho tena kuondoa Omasnap.

Baada ya kuchagua eneo, Omasnap huhifadhi nasaji, huinakili kwenye ubao wa kunakili, na huonyesha arifa yenye taswira yake ndogo, kama rekodi ya skrini iliyohifadhiwa inavyofanya. Chagua Open kuona picha iliyohifadhiwa kwenye kitazama picha chako, au Edit kuiwekea maelezo.

Kihariri cha maelezo kinaweza kuchora mishale, mistari, maumbo, vivutio, alama zenye namba, maandishi, na mifichio salama; kukata au kuchonga sehemu ya picha; kufanya OCR kwenye maandishi yake; na kuongeza mandharinyuma. Ndani ya kihariri, bonyeza `Enter` kunakili na kuhifadhi PNG iliyokamilika, `Ctrl + C` kuinakili bila kuihifadhi, au `Ctrl + S` kuihifadhi bila kuinakili.

Picha za skrini zilizohifadhiwa hufika kwenye `~/Pictures/Screenshots` kwa chaguo-msingi, zikiwa na jina kama `screenshot-2026-08-13_14-22-05-firefox.png`. Weka `OMASNAP_SCREENSHOT_DIR` kutumia saraka nyingine — angalia [Maswali Yanayoulizwa Mara kwa Mara](46-faq.md) kujua wapi pa kuweka vigezo vya mazingira ya kipindi. Omasnap huunda saraka hiyo inapohifadhi picha ya kwanza. Weka `[output] autosave = false` kwenye `~/.config/omasnap/omasnap.conf` kuzima uhiifadhi wa kiotomatiki; nasaji basi hunakiliwa tu, na huonyeshwa kwenye hakikisho kwa sekunde 7 unaloweza kulibakisha kwenye skrini kwa kitufe chake cha kubandika au `Ctrl + P`.

Kutoka kwenye terminali, `omarchy screenshot` hufungua kiolesura chepesi hicho hicho, na unaweza kuchagua hali yake ya kuanzia: `omarchy capture screenshot region`, `windows`, `fullscreen`, au `scroll`. Hoja ya pili ya `copy` au `save` hutuma picha moja kwa moja kwenye lengo hilo. Kuhariri kabla ya kutoa, tumia `omarchy screenshot --editor=overlay` kwa kihariri cha skrini nzima au `omarchy screenshot --editor=window` kwa dirisha tofauti.

### Kuendesha kichaguzi kwa kibodi

Uchaguzi ukiwa umefunguka, huhitaji kutumia kipanya kabisa:

| Kitufe | Kazi |
| --- | -------- |
| `S` | Washa/zima hali ya eneo linalosogezwa |
| `Super + Arrow keys` | Sogea kati ya madirisha kwenye hali ya Dirisha |
| `Return` | Nasa dirisha lililovutiwa |
| `Ctrl + A` | Nasa kionyeshi kizima kilicholengwa |
| `R` | Rejesha eneo la mwisho lililochorwa kwenye kipindi hiki |
| `Esc` | Ondoa Omasnap |

Vifungo hivi huwepo tu Omasnap ikiwa imefunguka, kwa hiyo haviwezi kugongana na chochote kwenye usanidi wako mwenyewe.

## Kurekodi skrini

`Alt + Print Screen` hufungua _Trigger > Capture > Screenrecord_, inayokuuliza unachotaka kwenye sauti: hakuna sauti, sauti ya eneo-kazi, sauti ya eneo-kazi pamoja na maikrofoni, au sauti ya eneo-kazi pamoja na maikrofoni pamoja na kamera ya wavuti. Chaguo hilo la mwisho huonekana tu kama kweli una kamera iliyochomekwa. Chagua moja na kichagua rekodi cha Omarchy hukuruhusu kukokota eneo au kubofya dirisha au kionyeshi. Kuruka menyu na kurekodi bila sauti mara moja, bonyeza `Super + Shift + Ctrl + Alt + C`.

Kurekodi huendeshwa na gpu-screen-recorder, inayosimba kwenye GPU kwa 60fps na kurudi kwenye CPU ikilazimika. Chochote kikubwa kuliko 4K hurekodiwa kwa 4K, ili faili licheze kila mahali. Kwenye GPU ambazo haiiziungi mkono, kama za Apple Silicon, Omarchy hurekodi kwa wf-recorder badala yake. Matokeo yake ni MP4 kwenye `~/Videos`, yenye jina `screenrecording-2026-08-13_14-22-05.mp4`. Weka `OMARCHY_SCREENRECORD_DIR` kubadilisha hilo — lakini kumbuka kuwa tofauti na saraka ya picha za skrini, hii lazima iwepo tayari, au rekodi itakataa kuanza.

Unaporeko‌di, kiashiria kidogo huonekana kwenye upau. Kibofye kuisimamisha. Unaweza pia kuisimamisha kwa `Alt + Print Screen` tena, au kwa ingizo la _Stop Screenrecording_ lililo chini ya _Trigger > Capture > Screenrecord_, linaloonekana tu wakati kitu kweli kinarekodiwa.

Kusimamisha hufanya usafi kidogo kabla ya kukukabidhi faili: fremu ya kwanza hukatwa, na kama kuna sauti hunormalishwa hadi -14 LUFS huku mlio wa kunasa wa PipeWire ulio mwanzoni kabisa ukinyamazishwa. Kisha arifa huonekana ikiwa na taswira ndogo kutoka kwenye rekodi. Chagua _Open_ kucheza faili kwenye Omaview, au _Cut_ kuikata kwenye Omacut.

### Kidirisha cha kamera ya wavuti kinachoelea

Unaporeko‌di ukiwa na kamera ya wavuti, kamera huonekana kama dirisha la wima lililobandikwa na kukatwa kwenye kona ya chini kulia ya chochote unachorekodi. Kama imekaa juu ya kitu unachohitaji, ibadilishe ukubwa papo hapo:

| Kitufe cha mkato | Kazi |
| ------ | -------- |
| `Super + Alt + [` | Fanya kidirisha cha kamera ya wavuti kiwe kidogo zaidi |
| `Super + Alt + ]` | Fanya kidirisha cha kamera ya wavuti kiwe kikubwa zaidi |

Kuna ukubwa mitatu — mdogo, wa kati, na mkubwa — na vitufe vya mkato husogea kati yake. Wa kati ndio chaguo-msingi. Ukubwa wake huenda sambamba na rekodi, kwa hiyo kamera huchukua sehemu ile ile ya fremu iwe unarekodi kionyeshi cha 1080p au cha 6K. Na kama ulirekodi eneo badala ya onyesho zima, kidirisha kinachoelea hujishikiza kwenye kona ya eneo hilo badala ya ya kionyeshi, ili kibaki ndani ya picha.

Unaweza pia kukiita moja kwa moja kwa `omarchy-capture-webcam-resize small`, au `reset` kurudi kwenye ukubwa wa kati.

## Maandishi, misimbo ya QR, na rangi

`Super + Ctrl + Print Screen` huchagua eneo na kulifanyia OCR hadi kwenye ubao wa kunakili. Hilo limefafanuliwa vizuri kwenye [Uchukuaji wa Maandishi na Kuandikisha kwa Sauti](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ hufanya hila hiyo hiyo kwa misimbo ya QR. Chagua eneo lenye msimbo ndani yake, na thamani iliyofumbuliwa huenda kwenye ubao wa kunakili. Hutafuta misimbo ya QR tu — maudhui mazito ya skrini yana tabia ya kujifanya msimbo pau vinginevyo. Jambo la kujua: thamani iliyofumbuliwa huenda kwenye ubao wa kunakili na hakuna mahali pengine. Haijachapishwa, haiko kwenye arifa, na imewekewa alama ya nyeti ili isibaki kwenye [historia ya ubao wa kunakili](08-unified-clipboard-history.md). Misimbo ya QR hubeba siri kila mara — URI ya `otpauth://` iliyo nyuma ya msimbo wa usanidi wa 2FA, kwa mfano — na hutaki hiyo kwenye kumbukumbu. Kubandika bado hufanya kazi vizuri.

`Super + Print Screen` (au _Trigger > Capture > Color_) hubadilisha kishale kuwa kidondoshi cha macho. Bofya chochote kwenye skrini na rangi hufika kwenye ubao wa kunakili. Bonyeza kitufe cha mkato tena kujiondoa bila kuchagua.

## Kubadilisha umbizo kabla ya kushiriki

Rekodi ya skrini ya 4K au HEIC mbichi kutoka kwenye simu yako mara nyingi huwa kubwa mno kutuma tu. `Super + Ctrl + .` (au _Trigger > Transcode_) hurekebisha hilo. Hukupa kichagua faili kisicho makini juu ya `~/Pictures` na `~/Videos`, kisha huuliza umbizo na ukubwa.

Picha huenda kwenye jpg au png kwa juu, kati, au chini, zinazoweka ukomo wa upana wa pikseli 3160, 2160, na 1080. Video huenda kwenye mp4 au gif inayotembea kwa 4k, 1080p, au 720p. Faili lililobadilishwa huandikwa kando ya la asili likiwa na mwonekano kwenye jina — `demo-1080p.mp4` — na njia hunakiliwa kwenye ubao wa kunakili kama URI ya faili, ili uweze kuibandika moja kwa moja kwenye programu inayokubali udondoshaji wa faili.

Hufanya kazi kutoka kwenye terminali pia, kama tayari unajua unachotaka: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Pia kuna `omarchy transcode ascii`, inayobadilisha picha kuwa sanaa ya ASCII — hiyo ni zaidi kwa ajili ya [utangazaji wa chapa](41-branding.md).

## Kuituma mahali fulani

Ukishapata faili, `Super + Ctrl + S` hufungua menyu ya Shiriki na kuituma kwenye kifaa kingine kilicho kwenye mtandao wako kupitia LocalSend. Angalia [GUIs](22-guis.md) kwa hilo.
