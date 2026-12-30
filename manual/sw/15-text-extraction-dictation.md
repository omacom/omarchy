# Uchukuaji wa Maandishi & Kuandika kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika: yatoe kutoka kwenye chochote kilicho kwenye skrini, au yaseme.

### Uchukuaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` kuchagua eneo kwenye skrini kwa ajili ya uchukuaji wa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), kisha itageuza haraka uteuzi huo kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha unabonyeza tu `Super + V` kubandika. Pia inapatikana chini ya _Trigger > Capture_ katika menyu ya Omarchy, pamoja na [zana za kunasa](14-screenshots-recording.md) nyingine.

Hii inasaidia sana kuchukua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yalinakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na ongea, na maandishi unayoyasema yataonekana katika eneo la kuingiza lililolengwa. Au bonyeza `Alt + Space` kuanza kuandika kwa sauti na tena kusimamisha.

Mifumo minne ya nyuma ya kuandika kwa sauti (programu zinazofanya unukuzi) inatumika, na vitufe vifupi hivyo hivyo vinafanya kazi na kila moja. Chagua moja kupitia _Setup > Dictation > Engine_ katika menyu ya Omarchy. Kuchagua mfumo wa nyuma huusakinisha ikiwa unahitajika na kuufanya kuwa chaguo-msingi kwa kuandika kwa sauti.

| Mfumo wa nyuma | Jinsi unavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, ukitumia uchakataji wa wingu bila upakuaji wa miundo ya nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani ya kifaa. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na husikia yenyewe ni ipi kati ya hizo unayozungumza. Huendeshwa kabisa kwenye mashine yako, bila akaunti wala huduma ya mandharinyuma. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo huendeshwa kwenye NPU. Pia huondoa "um" na mwanzo wa uongo | Hakuna cha kusanidi. Huandika yote mara moja unaposimama, au unapoongea ukiwa na _Setup > Dictation > Live_. Majina yaliyo katika dirisha unaloandikia kwa sauti hutoka sawa, kwa kuwa husoma dirisha unapoongea, bila kuhifadhi au kutuma chochote. Orodhesha majina na istilahi nyingine inazokosea chini ya _Setup > Dictation > Words_, moja kwa kila mstari. Inaposikiliza, muziki na video husimama, aikoni ya maikrofoni huonekana katika upau wa juu na mwangaza hufuata sauti yako kwenye sehemu ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Huendeshwa kwenye mashine yako. Hupakia muundo wa msingi wa Kiingereza unaochukua 150MB | Badilisha muundo kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Huendeshwa kwenye mashine yako. Hupakua muundo wake wa usemi wakati wa usanidi na huendeshwa kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei katika upau wa juu au kwa kuendesha `hex` ili kubadilisha muundo na mipangilio mingine |

Endesha `omarchy default dictation` kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumika pamoja na kibadilishi kingine, kwa hiyo tumia `Left Alt` kwa vitufe vifupi vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilisha kwenda kwake, ishikilie peke yake kwa muda ili kuandika kwa sauti. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima kitufe chake kifupi cha kushikilia na kuweka kigeuzi chake kuwa `Ctrl + Alt + Space`, kikiitenganisha na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau kitufe kifupi kimoja cha kurekodi cha kwake, na kitufe chake kifupi cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandika kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-ili-kuongea au `Super + Ctrl + X` kugeuza kuandika kwa sauti. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Ili kuachia vitufe hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa kuandika kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa vitufe vyako vifupi na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Mfumo wa nyuma uliochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza mfumo mwingine wa nyuma

Mifumo ya ziada ya nyuma inaweza kuunganishwa bila kubadilisha Omarchy:

- Toa programu inayotekelezeka iitwayo `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali siyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoa huduma hayuko kazini au hapapatikani.
- Toa `omarchy-install-dictation-<backend>` kwa usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya usanidi uliofanikiwa, jambo ambalo husimamisha mfumo wa nyuma uliopita na kuhifadhi uteuzi.
- Majina ya mifumo ya nyuma hutumia herufi ndogo, tarakimu, na kistariungio.
- Ongeza kiingilio cha menyu chini ya `setup.dictation.engine` kupitia kiendelezi cha menyu ya Omarchy ili kuita kiteuzi hicho.
- Ujumuishaji wa hiari wa eneo-kazi unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
