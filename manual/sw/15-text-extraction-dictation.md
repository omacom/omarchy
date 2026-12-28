# Kuchopoa Maandishi na Kuandika kwa Sauti

Njia mbili za kupata maandishi bila kuyaandika: yachopoe kutoka kwenye chochote kilicho kwenye skrini, au yaongee.

### Kuchopoa Maandishi

Bonyeza `Super + Ctrl + Print Screen` kuchagua eneo kwenye skrini kwa ajili ya kuchopoa maandishi. Tesseract, injini ya OCR (utambuzi wa maandishi) ya chanzo huria, itabadilisha uteuzi huo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha bonyeza tu `Super + V` kubandika. Pia inapatikana chini ya _Trigger > Capture_ kwenye menyu ya Omarchy, pamoja na [zana za kunasa](14-screenshots-recording.md) nyingine.

Hii inasaidia sana kuchukua anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yalinakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na uongee, na maandishi yaliyoandikwa kwa sauti yataonekana kwenye eneo la kuingiza lililolengwa unapoachilia. Au bonyeza `Alt + Space` kuanza kuandika kwa sauti na bonyeza tena kusimamisha.

Mifumo minne ya nyuma ya kuandika kwa sauti (programu zinazofanya unukuzi) inaungwa mkono, na mikato hiyo hiyo hufanya kazi na kila mmoja. Chagua mmoja kupitia _Setup > Defaults > Dictation_ kwenye menyu ya Omarchy. Kuchagua mfumo wa nyuma huusakinisha ikiwa inahitajika na kuufanya kuwa chaguo-msingi cha kuandika kwa sauti.

| Mfumo wa nyuma | Jinsi unavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, hutumia uchakataji wa wingu bila upakuaji wa miundo ya nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani. Husasishwa kupitia `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na husikia yenyewe ni ipi kati ya hizo unayoizungumza. Hufanya kazi kabisa kwenye mashine yako, bila akaunti au huduma ya usuli. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo hufanya kazi kwenye NPU. Pia huondoa "um" na mwanzo wa kusitasita | Hakuna cha kusanidi. Inaposikiliza, muziki na video husitisha, aikoni ya kipaza sauti huonekana kwenye upau wa juu na mwanga hufuata sauti yako kando ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Hufanya kazi kwenye mashine yako. Hupakia muundo wa msingi wa Kiingereza unaochukua 150MB | Badilisha muundo kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Hufanya kazi kwenye mashine yako. Hupakua muundo wake wa usemi wakati wa usanidi na hufanya kazi kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha muundo na mipangilio mingine |

Endesha `omarchy default dictation` kuona ni upi uliochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumiwa pamoja na kibadilishi kingine, kwa hivyo tumia `Left Alt` kwa mikato inayohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilisha kwenda kwake, ishikilie peke yake kwa muda ili kuandika kwa sauti. AltGr inapobonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima mkato wake wenyewe wa kushikilia na kuweka kigeuzi chake mwenyewe kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper huhitaji angalau mkato mmoja wa kurekodi wa kwake mwenyewe, na mkato wake wa kughairi hubaki unapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandika kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` ya bonyeza-ili-kuongea au `Super + Ctrl + X` ya kugeuza kuandika kwa sauti. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Ili kuachilia vitufe hivyo kwa programu na paneli, ondoa miunganisho yoyote ya zamani ya kuandika kwa sauti chini ya _Setup > Keyboard > Keybindings_.

Kwa mikato yako mwenyewe na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Mfumo wa nyuma uliochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza mfumo mwingine wa nyuma

Mifumo ya ziada ya nyuma inaweza kuunganishwa bila kubadilisha Omarchy:

- Toa programu inayotekelezeka inayoitwa `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoaji hana kazi au hapapatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoaji na kuita `omarchy-dictation-use <backend>` baada ya usanidi uliofanikiwa, ambayo husimamisha mfumo wa nyuma uliopita na kuhifadhi uteuzi.
- Majina ya mifumo ya nyuma hutumia herufi ndogo, tarakimu, na vistari.
- Ongeza kiingilio cha menyu ya Defaults kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Ujumuishaji wa hiari wa eneo-kazi unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
