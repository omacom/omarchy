# Uchukuaji wa Maandishi na Kuandika kwa Kusema

Njia mbili za kupata maandishi bila kuyachapa: yachukue kutoka kwenye chochote kilicho kwenye skrini, au yaseme.

### Uchukuaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya uchukuaji wa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha uteuzi huo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha bonyeza tu `Super + V` ili kubandika. Pia inapatikana chini ya _Anzisha > Nasa_ kwenye menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yamenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Kusema

Shikilia `Right Alt` na useme, na maandishi unayosema yataonekana kwenye eneo la kuingiza lililolengwa. Au bonyeza `Alt + Space` ili kuanza kusema na tena ili kusitisha.

Backend nne za kuandika kwa kusema (programu zinazofanya unukuzi) zinaungwa mkono, na vifunguo sawa vya mkato hufanya kazi na kila moja. Chagua moja kupitia _Usanidi > Chaguo-msingi > Kuandika kwa Kusema_ kwenye menyu ya Omarchy. Kuchagua backend huisakinisha ikiwa inahitajika na kuifanya kuwa chaguo-msingi cha kuandika kwa kusema.

| Backend | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, inayotumia uchakataji wa wingu bila kupakua miundo ya nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani ya mashine. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na husikia yenyewe ni ipi kati ya hizo unayozungumza. Hufanya kazi kabisa kwenye mashine yako, bila akaunti au huduma ya chinichini. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo hufanya kazi kwenye NPU. Pia huondoa "um" na mwanzo wa uongo | Hakuna cha kuweka. Huchapa kila unapositisha unapozungumza. Inaposikiliza, muziki na video husitisha, aikoni ya maikrofoni huonekana kwenye upau wa juu na mwanga hufuata sauti yako chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Hufanya kazi kwenye mashine yako. Hupakia muundo wa msingi wa Kiingereza unaochukua 150MB | Badilisha muundo kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Hufanya kazi kwenye mashine yako. Hupakua muundo wake wa usemi wakati wa usanidi na hufanya kazi kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha muundo na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vifunguo:

- `Right Alt` pia huanzisha kuandika kwa kusema inapotumiwa pamoja na kirekebishaji kingine, kwa hivyo tumia `Left Alt` kwa vifunguo vya mkato vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni ule unaobadilisha kwenda, ishikilie peke yake kwa muda ili kusema. AltGr ikibonyezwa pamoja na kifunguo kingine bado huchapa herufi yake.
- Kuchagua Superwhisper huzima kifunguo chake chenyewe cha mkato cha kushikilia na kuweka kibadilishaji chake chenyewe kuwa `Ctrl + Alt + Space`, kukitenganisha na vifunguo vya kurekodi vya Omarchy. Superwhisper huhitaji angalau kifunguo kimoja cha mkato cha kurekodi chake chenyewe, na kifunguo chake cha mkato cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa uliweka kuandika kwa kusema kabla `Alt + Space` haijawa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-ili-kuzungumza au `Super + Ctrl + X` ili kubadilisha kuandika kwa kusema. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Ili kuachia vifunguo hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa kuandika kwa kusema chini ya _Usanidi > Kibodi > Ufungaji wa Vifunguo_.

Kwa vifunguo vyako mwenyewe vya mkato na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Backend iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza backend nyingine

Backend za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa programu inayoweza kutekelezwa yenye jina `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoaji hana kazi au haipatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoaji na kuita `omarchy-dictation-use <backend>` baada ya usanidi uliofanikiwa, ambayo husitisha backend iliyotangulia na kuhifadhi uteuzi.
- Majina ya backend hutumia herufi ndogo, tarakimu, na vistari.
- Ongeza ingizo la menyu ya Chaguo-msingi kupitia kiendelezi cha menyu ya Omarchy ili kuita kiteuzi hicho.
- Muunganiko wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
