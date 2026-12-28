# Utoaji wa Maandishi na Uandikishaji kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika kwa kibodi: kuyatoa kutoka kwenye chochote kilicho kwenye skrini, au kuyazungumza.

### Utoaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` kuchagua eneo kwenye skrini kwa ajili ya kutoa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), kisha itabadilisha haraka sehemu hiyo uliyochagua kuwa maandishi na kuyoweka kwenye clipboard. Kisha bonyeza tu `Super + V` kubandika. Inapatikana pia chini ya _Trigger > Capture_ katika menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii inasaidia sana kuchukua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kuwa maandishi kutoka kwenye sehemu iliyochaguliwa yamenakiliwa kwenye clipboard](images/text-extraction.webp)

### Uandikishaji kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi uliyoyazungumza yataonekana katika eneo la kuingiza lililolengwa unapoachilia. Au bonyeza `Alt + Space` kuanza kuandikisha na tena kuacha.

Mifumo minne ya nyuma ya uandikishaji kwa sauti (programu zinazofanya unukuzi) inatumika, na hotkeys zile zile hufanya kazi na kila moja. Chagua moja kupitia _Setup > Defaults > Dictation_ katika menyu ya Omarchy. Kuchagua mfumo wa nyuma huusakinisha ikiwa inahitajika na kuufanya kuwa chaguo-msingi la uandikishaji kwa sauti.

| Mfumo wa nyuma | Jinsi unavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya, hutumia uchakataji wa wingu bila upakuaji wa miundo ya nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani ya kifaa. Huendelea kusasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Huendeshwa kabisa kwenye mashine yako, bila akaunti wala huduma ya usuli. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo huendeshwa kwenye NPU. Pia huondoa "um" na vianzio visivyo sahihi | Hakuna cha kuweka. Inaposikiliza, aikoni ya maikrofoni huonekana kwenye upau wa juu na mwangaza hufuata sauti yako chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Huendeshwa kwenye mashine yako. Hupakia modeli ya msingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Huendeshwa kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa kuweka na huendeshwa kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha uandikishaji kwa sauti inapotumika pamoja na kirekebishaji kingine, kwa hiyo tumia `Left Alt` kwa hotkeys zinazohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mojawapo unayobadilisha kwenda kwake, ishikilie yenyewe kwa muda kuandikisha. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima hotkey yake yenyewe ya kushikilia na kuweka kigeuzi chake kuwa `Ctrl + Alt + Space`, ikiitenganisha na vitufe vya kurekodia vya Omarchy. Superwhisper inahitaji angalau hotkey moja ya kurekodia ya kwake yenyewe, na hotkey yake ya kughairi hubaki inapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa uliweka uandikishaji kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-kuzungumza au `Super + Ctrl + X` kugeuza uandikishaji kwa sauti. Paneli ya agents pia hutumia `Super + Ctrl + X`. Kuachilia vitufe hivyo kwa ajili ya programu na paneli, ondoa vifungashio vyovyote vya zamani vya uandikishaji kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa hotkeys na hati zako mwenyewe, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Mfumo wa nyuma uliochaguliwa hushughulikia kurekodia na unukuzi.

### Kuongeza mfumo mwingine wa nyuma

Mifumo ya ziada ya nyuma inaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili inayoweza kuendeshwa iitwayo `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi haraka, na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoa huduma hayuko kazini au hapapatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya kuweka; `omarchy default dictation <backend>` huianzisha. Inasanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya kuweka kwa mafanikio, ambayo husimamisha mfumo wa nyuma wa awali na kuhifadhi uchaguzi.
- Majina ya mifumo ya nyuma hutumia herufi ndogo, tarakimu, na vistari.
- Ongeza ingizo la menyu ya Defaults kupitia kiendelezi cha menyu ya Omarchy kuita kichaguzi hicho.
- Uunganishaji wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
