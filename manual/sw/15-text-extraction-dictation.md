# Kuchukua Maandishi na Kuandika kwa Sauti

Njia mbili za kupata maandishi bila kuyachapa: yatoe kutoka kwa chochote kilicho kwenye skrini, au yazungumze.

### Kuchukua Maandishi

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya kuchukua maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha chaguo hilo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha unabonyeza tu `Super + V` ili kubandika. Pia inapatikana chini ya _Anzisha > Nasa_ katika menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kuwa maandishi kutoka kwenye chaguo yamenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi uliyozungumza yataonekana katika eneo la kuingiza lililolengwa unapoachilia. Au bonyeza `Alt + Space` ili kuanza kuandika kwa sauti na tena ili kusitisha.

Programu tatu za nyuma za kuandika kwa sauti (programu zinazofanya unukuzi) zinaweza kutumika, na hotkey hizo hizo hufanya kazi na kila moja. Chagua moja kupitia _Usanidi > Chaguomsingi > Kuandika kwa Sauti_ katika menyu ya Omarchy. Kuchagua programu ya nyuma huisakinisha ikiwa inahitajika na kuifanya kuwa chaguomsingi ya kuandika kwa sauti.

| Programu ya nyuma | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguomsingi kwenye usakinishaji mpya, inayotumia uchakataji wa wingu bila upakuaji wa modeli za nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani. Husasishwa na `omarchy update` |
| [Voxtype](https://voxtype.io/) | Huendeshwa kwenye mashine yako. Hupakia modeli ya msingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Huendeshwa kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa usanidi na huendeshwa kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye ikoni ya trei iliyo kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumiwa pamoja na kirekebishaji kingine, kwa hivyo tumia `Left Alt` kwa hotkey zinazohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mojawapo unayobadilisha kwenda kwake, ishikilie yenyewe kwa muda ili kuandika kwa sauti. AltGr iliyobonyezwa pamoja na kitufe kingine bado huchapa herufi yake.
- Kuchagua Superwhisper huzima hotkey yake yenyewe ya kushikilia na kuweka kibadilishaji chake chenyewe kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper huhitaji angalau hotkey moja ya kurekodi yake yenyewe, na hotkey yake ya kughairi hubaki inapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandika kwa sauti kabla ya `Alt + Space` kuwa chaguomsingi, bado unaweza kuwa na `F9` kwa bonyeza-ili-kuzungumza au `Super + Ctrl + X` ili kubadilisha kuandika kwa sauti. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Ili kuachilia vitufe hivyo kwa ajili ya programu na paneli, ondoa ufungaji wowote wa zamani wa kuandika kwa sauti chini ya _Usanidi > Kibodi > Ufungaji wa Vitufe_.

Kwa hotkey na hati zako mwenyewe, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Programu ya nyuma iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza programu nyingine ya nyuma

Programu za nyuma za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa programu inayotekelezeka iitwayo `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi haraka, na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoa huduma hana shughuli au haipatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya usanidi uliofanikiwa, ambayo husitisha programu ya nyuma iliyotangulia na kuhifadhi chaguo.
- Majina ya programu za nyuma hutumia herufi ndogo, tarakimu, na kistari.
- Ongeza ingizo la menyu ya Chaguomsingi kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Muunganiko wa hiari wa eneo-kazi unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
