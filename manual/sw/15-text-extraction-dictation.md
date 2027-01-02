# Kutoa Maandishi & Kuandikia kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika: yatoe kutoka kwenye chochote kilicho kwenye skrini, au yazungumze.

### Kutoa Maandishi

Bofya `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya kutoa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha uteuzi huo kwa haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha bofya tu `Super + V` ili kubandika. Inapatikana pia chini ya _Trigger > Capture_ kwenye menyu ya Omarchy, pamoja na [zana za kunasa](14-screenshots-recording.md) zilizobaki.

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kuwa maandishi kutoka kwenye uteuzi yalinakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandikia kwa Sauti

Shikilia `Right Alt` na uongee, na maandishi uliyoyaandikia yataonekana katika eneo la kuingiza lililolengwa. Au bofya `Alt + Space` ili kuanza kuandikia na tena ili kuacha.

Programu mbili za nyuma za kuandikia kwa sauti (programu zinazofanya unukuzi) zinatumika, na vitufe vilevile vya mkato hufanya kazi na zote mbili. Chagua moja kupitia _Setup > Dictation > Engine_ kwenye menyu ya Omarchy. Kuchagua programu ya nyuma huisanikisha ikiwa inahitajika na kuifanya kuwa chaguo-msingi cha kuandikia kwa sauti.

| Backend | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, ambapo kubofya `Alt + Space` kwa mara ya kwanza huisanikisha (upakuaji wa 65MB). Hutumia uchakataji wa wingu bila upakuaji wa modeli za nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani ya kifaa. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na husikia yenyewe ni ipi kati ya hizo unayoizungumza. Hufanya kazi kabisa kwenye mashine yako, bila akaunti wala huduma ya usuli. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo hufanya kazi kwenye NPU. Pia huondoa "um" na mianzo ya makosa | Hakuna cha kusanidi. Huandika yote mara moja unapoacha, au unapoongea ukiwa na _Setup > Dictation > Live_. Majina yaliyo katika dirisha unaloandikia hutoka sawa, kwa kuwa husoma dirisha unapoongea, bila kuhifadhi wala kutuma chochote. Orodhesha majina na istilahi nyingine inazokosea chini ya _Setup > Dictation > Words_, moja kwa kila mstari. Inaposikiliza, muziki na video husitishwa, ikoni ya maikrofoni huonekana kwenye upau wa juu na mwangaza huifuata sauti yako chini ya dirisha |

Tekeleza `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandikia kwa sauti inapotumika pamoja na kirekebishi kingine, kwa hiyo tumia `Left Alt` kwa vitufe vya mkato vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na pale mpangilio kama huo ni ule unaobadilishia, ishikilie peke yake kwa muda ili kuandikia. AltGr inapobofywa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima kitufe chake chenyewe cha mkato cha kushikilia na kuweka kibadilishaji chake kuwa `Ctrl + Alt + Space`, na kukitenganisha na vitufe vya kurekodi vya Omarchy. Superwhisper huhitaji angalau kitufe kimoja chake chenyewe cha mkato cha kurekodi, na kitufe chake cha mkato cha kughairi hubaki kupatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandikia kwa sauti kabla `Alt + Space` haijawa chaguo-msingi, bado unaweza kuwa na `F9` kwa ajili ya kushinikiza-ili-kuongea au `Super + Ctrl + X` ili kuwasha au kuzima kuandikia kwa sauti. Paneli ya agents pia hutumia `Super + Ctrl + X`. Ili kuachia vitufe hivyo kwa ajili ya programu na paneli, ondoa miunganisho yoyote ya zamani ya kuandikia kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa vitufe vyako mwenyewe vya mkato na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Backend iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza backend nyingine

Backend nyingine za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili inayoweza kutekelezwa iitwayo `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoaji amepumzika au haipatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoaji na kupiga simu kwa `omarchy-dictation-use <backend>` baada ya usanidi kufanikiwa, ambayo husimamisha backend ya awali na kuhifadhi uteuzi.
- Majina ya backend hutumia herufi ndogo, tarakimu, na vistari.
- Ongeza kipengee cha menyu chini ya `setup.dictation.engine` kupitia kiendelezi cha menyu ya Omarchy ili kupiga simu kwa kichaguzi hicho.
- Ujumuishaji wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
