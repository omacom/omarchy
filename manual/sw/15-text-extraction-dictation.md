# Uchukuaji wa Maandishi na Uandikaji kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika kwa kuchapa: yatoe kutoka kwenye chochote kilicho kwenye skrini, au yazungumze.

### Uchukuaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` kuchagua eneo kwenye skrini kwa ajili ya kuchukua maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), kisha itabadilisha uteuzi huo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha unabonyeza tu `Super + V` kubandika. Pia inapatikana chini ya _Trigger > Capture_ katika menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii inasaidia sana kunasa anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yamenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Uandikaji kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi uliyoyatamka yataonekana katika eneo la kuingiza lililolengwa. Au bonyeza `Alt + Space` kuanza kutamka na tena kusitisha.

Mifumo minne ya nyuma ya uandikaji kwa sauti (programu zinazofanya unukuzi) inatumika, na mikato hiyo hiyo hufanya kazi na kila mmoja. Chagua mmoja kupitia _Setup > Defaults > Dictation_ katika menyu ya Omarchy. Kuchagua mfumo wa nyuma huusakinisha ikiwa unahitajika na kuufanya kuwa chaguo-msingi cha uandikaji kwa sauti.

| Mfumo wa nyuma | Jinsi unavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ndiyo chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, inayotumia uchakataji wa wingu bila upakuaji wa modeli nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani ya kifaa. Huwekwa katika toleo la sasa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ndiyo chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na yenyewe husikia ni ipi kati ya hizo unayoizungumza. Hufanya kazi kabisa kwenye mashine yako, bila akaunti wala huduma ya chinichini. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo hufanya kazi kwenye NPU. Pia huondoa "um" na mwanzo wa uongo | Hakuna cha kuweka. Huandika yote mara moja unapositisha, au unapozungumza ukiwa na `omarchy dictation live on`. Wakati inasikiliza, muziki na video husitisha, aikoni ya maikrofoni huonekana katika upau wa juu na mwangaza hufuata sauti yako kando ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Hufanya kazi kwenye mashine yako. Hupakia modeli ya msingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Hufanya kazi kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa usanidi na hufanya kazi kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei katika upau wa juu au kwa kuendesha `hex` kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha uandikaji kwa sauti inapotumiwa pamoja na kibadilishi kingine, kwa hivyo tumia `Left Alt` kwa mikato inayohitaji Alt.
- Katika mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilishia, ishikilie peke yake kwa muda ili kutamka. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima hotkey yake yenyewe ya kushikilia na kuweka kigeuzi chake kuwa `Ctrl + Alt + Space`, ikiitenganisha na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau hotkey moja ya kurekodi yake yenyewe, na hotkey yake ya kughairi hubaki inapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa uliweka uandikaji kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` ya kubonyeza-ili-kuzungumza au `Super + Ctrl + X` ya kugeuza uandikaji kwa sauti. Paneli ya agents pia hutumia `Super + Ctrl + X`. Ili kuachia vitufe hivyo kwa programu na paneli, ondoa mifungo yoyote ya zamani ya uandikaji kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa mikato na hati zako mwenyewe, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Mfumo wa nyuma uliochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza mfumo mwingine wa nyuma

Mifumo ya ziada ya nyuma inaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili inayoweza kuendeshwa iitwayo `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoa huduma hayuko kazini au haipatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huizindua. Husanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya usanidi kufanikiwa, ambayo husitisha mfumo wa nyuma uliopita na kuhifadhi uteuzi.
- Majina ya mifumo ya nyuma hutumia herufi ndogo, tarakimu, na kistariungio.
- Ongeza kiingilio cha menyu ya Defaults kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Uunganishaji wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
