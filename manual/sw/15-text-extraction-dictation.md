# Utoaji wa Maandishi na Kuamuru kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika: yachomoe kutoka kwa chochote kilicho kwenye skrini, au yataje kwa sauti.

### Utoaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` kuchagua eneo kwenye skrini kwa ajili ya utoaji wa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha chaguo hilo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha bonyeza tu `Super + V` kubandika. Pia ipo chini ya _Trigger > Capture_ kwenye menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kunyakua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye chaguo yamenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuamuru kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi uliyoyaamuru yataonekana katika eneo la kuingiza lililolengwa. Au bonyeza `Alt + Space` kuanza kuamuru na tena kusitisha.

Injini nne za nyuma za kuamuru kwa sauti (programu zinazofanya unukuzi) zinaungwa mkono, na vitufe vya haraka sawa hufanya kazi na kila moja. Chagua moja kupitia _Setup > Dictation > Engine_ kwenye menyu ya Omarchy. Kuchagua injini ya nyuma huisakinisha ikiwa inahitajika na kuifanya kuwa chaguo-msingi la kuamuru kwa sauti.

| Injini ya Nyuma | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, ambapo kubonyeza `Alt + Space` kwa mara ya kwanza huisakinisha (upakuaji wa 65MB). Hutumia uchakataji wa wingu bila upakuaji wa modeli za nje ya mtandao | Dirisha lake la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na husikia yenyewe ni ipi kati ya hizo unayozungumza. Huendeshwa kabisa kwenye mashine yako, bila akaunti au huduma ya nyuma. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo huendeshwa kwenye NPU. Pia huondoa "um" na mianzo yenye makosa | Hakuna cha kusanidi. Huandika yote kwa mara moja unapositisha, au unapozungumza ukiwa na _Setup > Dictation > Live_. Majina katika dirisha unaloamuru ndani yake hutoka sahihi, kwani husoma dirisha unapozungumza, bila kuhifadhi au kutuma chochote. Orodhesha majina mengine na maneno inayokosea chini ya _Setup > Dictation > Words_, moja kwa kila mstari. Inaposikiliza, muziki na video husitisha, ikoni ya kipaza sauti huonekana kwenye upau wa juu na mwanga hufuata sauti yako kando ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Huendeshwa kwenye mashine yako. Hupakia modeli ya msingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Huendeshwa kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa usanidi na huendeshwa kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye ikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanza kuamuru kwa sauti inapotumiwa pamoja na kibadilishi kingine, kwa hiyo tumia `Left Alt` kwa vitufe vya haraka vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilisha kwenda kwake, ishikilie peke yake kwa muda kuamuru. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima kitufe chake cha haraka cha kushikilia na kuweka kibadilisha chake kuwa `Ctrl + Alt + Space`, kukiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau kitufe kimoja cha haraka cha kurekodi chake, na kitufe chake cha haraka cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuamuru kwa sauti kabla `Alt + Space` haijawa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-kuzungumza au `Super + Ctrl + X` kubadilisha kuamuru kwa sauti. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Kuachia vitufe hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa kuamuru kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa vitufe vyako vya haraka na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Injini ya nyuma iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza injini nyingine ya nyuma

Injini za nyuma za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili linaloweza kuendeshwa lenye jina `omarchy-dictation-<backend>` kwenye `PATH` linalokubali `start`, `stop`, na `toggle` na kurudi mara moja, na hali isiyo sifuri ikiwa imeshindwa. `stop` lazima ifanikiwe wakati mtoaji hana kazi au hapati kani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huizindua. Husanidi mtoaji na kupiga `omarchy-dictation-use <backend>` baada ya usanidi uliofanikiwa, ambayo husitisha injini ya nyuma iliyopita na kuhifadhi chaguo.
- Majina ya injini za nyuma hutumia herufi ndogo, tarakimu, na kistari.
- Ongeza ingizo la menyu chini ya `setup.dictation.engine` kupitia kiendelezi cha menyu ya Omarchy kupiga kichaguzi hicho.
- Uunganishaji wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
