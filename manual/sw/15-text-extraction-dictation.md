# Uchukuaji wa Maandishi na Usemi

Njia mbili za kupata maandishi bila kuyaandika: yatoe kutoka kwenye chochote kilicho kwenye skrini, au yazungumze.

### Uchukuaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` kuchagua eneo kwenye skrini kwa uchukuaji wa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha kwa haraka sehemu uliyochagua kuwa maandishi na kuyaweka kwenye clipboard. Kisha bonyeza tu `Super + V` kubandika. Inapatikana pia chini ya _Trigger > Capture_ katika menyu ya Omarchy, pamoja na [zana za kunasa](14-screenshots-recording.md) nyingine.

Hii inasaidia sana kuchukua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye sehemu iliyochaguliwa yamenakiliwa kwenye clipboard](images/text-extraction.webp)

### Usemi

Shikilia `Right Alt` na uongee, na maandishi uliyoyasema yataonekana katika eneo la kuingiza lililolengwa unapoachilia. Au bonyeza `Alt + Space` kuanza kusema na ubonyeze tena kusimamisha.

Backend nne za usemi (programu zinazofanya unukuzi) zinaungwa mkono, na hotkey zile zile hufanya kazi na kila moja. Chagua moja kupitia _Setup > Defaults > Dictation_ katika menyu ya Omarchy. Kuchagua backend huisakinisha ikihitajika na kuifanya kuwa chaguo-msingi la usemi.

| Backend | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya, hutumia uchakataji wa wingu bila kupakua modeli za nje ya mtandao | Dirisha lake la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Hufanya kazi kabisa kwenye mashine yako, bila akaunti au huduma ya mandharinyuma. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo hufanya kazi kwenye NPU. Pia huondoa "um" na mianzo isiyo sahihi | Hakuna cha kusanidi. Inaposikiliza, muziki na video husimama, aikoni ya kipaza sauti huonekana kwenye upau wa juu na mwangaza hufuata sauti yako chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Hufanya kazi kwenye mashine yako. Hupakia modeli ya kimsingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Hufanya kazi kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa usanidi na hufanya kazi kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha usemi inapotumiwa pamoja na kirekebishaji kingine, kwa hiyo tumia `Left Alt` kwa hotkey zinazohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na pale mpangilio kama huo ni mmoja unaobadili kwenda kwake, ishikilie peke yake kwa muda kidogo ili kusema. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima hotkey yake ya kushikilia na kuweka kigeuzi chake kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau hotkey moja ya kurekodi ya kwake, na hotkey yake ya kughairi hubaki inapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Kama ulisanidi usemi kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-kuzungumza au `Super + Ctrl + X` kugeuza usemi. Paneli ya agents pia hutumia `Super + Ctrl + X`. Ili kuachilia vitufe hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa usemi chini ya _Setup > Keyboard > Keybindings_.

Kwa hotkey na hati zako mwenyewe, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Backend iliyochaguliwa hushughulikia kurekodi na kunukuu.

### Kuongeza backend nyingine

Backend za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili linaloweza kutekelezwa linaloitwa `omarchy-dictation-<backend>` kwenye `PATH` linalokubali `start`, `stop`, na `toggle` na kurudi mara moja, likiwa na hali isiyo sifuri linaposhindwa. `stop` lazima ifanikiwe wakati mtoa huduma hana shughuli au haipatikani.
- Toa `omarchy-install-dictation-<backend>` kwa usanidi; `omarchy default dictation <backend>` huizindua. Husanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya usanidi kufanikiwa, ambayo husimamisha backend iliyotangulia na kuhifadhi uteuzi.
- Majina ya backend hutumia herufi ndogo, tarakimu, na vistariungio.
- Ongeza ingizo la menyu ya Defaults kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Ujumuishaji wa hiari wa eneo-kazi unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
