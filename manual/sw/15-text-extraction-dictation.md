# Kutoa Maandishi na Kuandika kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika kwa kibodi: yatoe kutoka kwenye chochote kilicho kwenye skrini, au yaseme.

### Kutoa Maandishi

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya kutoa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha uteuzi huo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha unabonyeza tu `Super + V` ili kubandika. Pia inapatikana chini ya _Trigger > Capture_ kwenye menyu ya Omarchy, pamoja na [zana nyingine za ukamataji](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yamenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi uliyoyasema yataonekana kwenye eneo la kuingiza lililolengwa. Au bonyeza `Alt + Space` ili kuanza kuandika kwa sauti na tena ili kusimamisha.

Mabackend matatu ya kuandika kwa sauti (programu zinazofanya unukuzi) yanatumika, na vitufe vile vile vya haraka hufanya kazi na kila moja. Chagua moja kupitia _Setup > Dictation > Engine_ kwenye menyu ya Omarchy. Kuchagua backend huisakinisha ikiwa inahitajika na kuifanya kuwa chaguo-msingi cha kuandika kwa sauti.

| Backend | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, ambapo kubonyeza `Alt + Space` kwa mara ya kwanza huisakinisha (upakuaji wa 65MB). Hutumia usindikaji wa wingu bila upakuaji wa modeli za nje ya mtandao | Dirisha lake la mipangilio, ambapo unachagua usindikaji wa wingu au wa ndani. Huwekwa kisasa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na yenyewe husikia ni ipi kati ya hizo unayozungumza. Huendeshwa kabisa kwenye mashine yako, bila akaunti au huduma ya usuli. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo huendeshwa kwenye NPU. Pia huondoa "um" na mwanzo wa uongo | Hakuna cha kusanidi. Huandika yote kwa mara moja unaposimama, au unapozungumza ukiwa na _Setup > Dictation > Live_. Majina katika dirisha unaloandikia kwa sauti hutoka sawa, kwani husoma dirisha unapozungumza, bila kuhifadhi au kutuma chochote. Orodhesha majina na istilahi nyingine inayokosea chini ya _Setup > Dictation > Words_, moja kwa kila mstari. Inaposikiliza, muziki na video husimama, ikoni ya maikrofoni huonekana kwenye upau wa juu na mwangaza hufuata sauti yako chini ya dirisha |
| [Hex](https://anoma.ly/hex/) | Huendeshwa kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa usanidi na huendeshwa kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye ikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kufahamu kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumiwa pamoja na kirekebishaji kingine, kwa hivyo tumia `Left Alt` kwa vitufe vya haraka vinavyohitaji Alt.
- Kwenye miundo ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mojawapo unayobadili kwenda kwake, ishikilie yenyewe kwa muda ili kuandika kwa sauti. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima kitufe chake cha haraka cha kushikilia na kuweka kibadilishaji chake kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau kitufe kimoja cha haraka cha kurekodi chake chenyewe, na kitufe chake cha haraka cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandika kwa sauti kabla `Alt + Space` haijawa chaguo-msingi, bado unaweza kuwa na `F9` ya bonyeza-ili-kuzungumza au `Super + Ctrl + X` ya kubadilisha kuandika kwa sauti. Paneli ya agents pia hutumia `Super + Ctrl + X`. Ili kuachilia vitufe hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa kuandika kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa vitufe vyako vya haraka na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Backend iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza backend nyingine

Mabackend ya ziada yanaweza kuunganishwa bila kubadilisha Omarchy:

- Toa programu inayotekelezeka inayoitwa `omarchy-dictation-<backend>` kwenye `PATH` ambayo inakubali `start`, `stop`, na `toggle` na hurudi mara moja, na hali isiyo sifuri ikiwa imeshindwa. `stop` lazima ifaulu wakati mtoa huduma hana kazi au hapati kani.
- Toa `omarchy-install-dictation-<backend>` kwa usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya usanidi kufaulu, ambayo husimamisha backend iliyotangulia na kuhifadhi uteuzi.
- Majina ya backend hutumia herufi ndogo, tarakimu, na vistari.
- Ongeza ingizo la menyu chini ya `setup.dictation.engine` kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Uunganishaji wa hiari wa eneo-kazi unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
