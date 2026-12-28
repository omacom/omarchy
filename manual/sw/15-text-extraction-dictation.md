# Kuchukua Maandishi na Kuandika kwa Sauti

Kuna njia mbili za kupata maandishi bila kuyaandika kwa kuchapa: kuyatoa kutoka kwenye chochote kilicho kwenye skrini, au kuyazungumza.

### Kuchukua Maandishi

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya kuchukua maandishi. Tesseract, injini ya OCR (utambuzi wa maandishi) ya chanzo huria, kisha itabadilisha uteuzi huo haraka kuwa maandishi na kuyaweka kwenye clipboard. Kisha unabonyeza tu `Super + V` ili kubandika. Inapatikana pia chini ya _Trigger > Capture_ katika menyu ya Omarchy, pamoja na [zana zingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yamenakiliwa kwenye clipboard](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi uliyoyatamka yataonekana katika eneo lililolengwa la kuingiza maandishi unapoachilia. Au bonyeza `Alt + Space` ili kuanza kutamka na ubonyeze tena ili kusitisha.

Mifumo minne ya nyuma ya kuandika kwa sauti (programu zinazofanya unukuzi) inatumika, na hotkeys zile zile hufanya kazi na kila mmoja. Chagua mmoja kupitia _Setup > Defaults > Dictation_ katika menyu ya Omarchy. Kuchagua mfumo wa nyuma huusakinisha ikiwa inahitajika na kuufanya kuwa chaguo-msingi la kuandika kwa sauti.

| Mfumo wa Nyuma | Jinsi unavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya, hutumia usindikaji wa wingu bila kupakua miundo ya nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua usindikaji wa wingu au wa ndani ya kifaa. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Huendeshwa kabisa kwenye mashine yako, bila akaunti wala huduma ya chinichini. Upakuaji wa 420MB. Pia huondoa "um" na uanzaji wa uongo, kwa Kiingereza pekee | Hakuna cha kusanidi. Inaposikiliza, aikoni ya kipaza sauti huonekana kwenye upau wa juu na mwangaza hufuata sauti yako kando ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Huendeshwa kwenye mashine yako. Hupakia muundo wa msingi wa Kiingereza unaochukua 150MB | Badilisha muundo kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Huendeshwa kwenye mashine yako. Hupakua muundo wake wa usemi wakati wa kusanidi na huendeshwa kama huduma ya mtumiaji `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha muundo na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni upi uliochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumiwa pamoja na kibadilishi kingine, kwa hivyo tumia `Left Alt` kwa hotkeys zinazohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilishia kwake, ishikilie peke yake kwa muda ili kutamka. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima hotkey yake yenyewe ya kushikilia na kuweka kibadilishi chake chenyewe kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau hotkey moja yake yenyewe ya kurekodi, na hotkey yake ya kughairi hubaki inapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandika kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` kwa kubonyeza-na-kuzungumza au `Super + Ctrl + X` ili kugeuza kuandika kwa sauti. Paneli ya agents pia hutumia `Super + Ctrl + X`. Ili kuachilia vitufe hivyo kwa programu na paneli hiyo, ondoa ufungaji wowote wa zamani wa kuandika kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa hotkeys na scripts zako mwenyewe, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Mfumo wa nyuma uliochaguliwa hushughulikia kurekodi na kunukuu.

### Kuongeza mfumo mwingine wa nyuma

Mifumo ya ziada ya nyuma inaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili inayoweza kuendeshwa inayoitwa `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoaji hana shughuli au haupatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya kusanidi; `omarchy default dictation <backend>` huizindua. Husanidi mtoaji na kuita `omarchy-dictation-use <backend>` baada ya kusanidi kwa mafanikio, ambayo husitisha mfumo wa nyuma uliopita na kuhifadhi uteuzi.
- Majina ya mifumo ya nyuma hutumia herufi ndogo, tarakimu, na alama za kuunganisha.
- Ongeza ingizo la menyu ya Defaults kupitia kiendelezi cha menyu ya Omarchy ili kuita kiteuzi hicho.
- Ujumuishaji wa hiari wa desktop unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
