# Utoaji wa Maandishi & Kuandika kwa Sauti

Njia mbili za kupata maandishi bila kuyachapa: kuyatoa kutoka kwenye chochote kilicho kwenye skrini, au kuyasema.

### Utoaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya kutoa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), itabadilisha chaguo hilo haraka kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha unachotakiwa kufanya ni kubonyeza `Super + V` ili kubandika. Inapatikana pia chini ya _Anzisha > Nasa_ katika menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijitini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye chaguo yamenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na uzungumze, na maandishi yaliyotamkwa yataonekana katika eneo lililolengwa la kuingiza maandishi. Au bonyeza `Alt + Space` ili kuanza kuandika kwa sauti na tena ili kusitisha.

Mifumo minne ya nyuma ya kuandika kwa sauti (programu zinazofanya unukuzi) inatumika, na vitufe vifupi hivyo hivyo hufanya kazi na kila mmoja. Chagua mmoja kupitia _Usanidi > Kuandika kwa Sauti > Injini_ katika menyu ya Omarchy. Kuchagua mfumo wa nyuma huusakinisha ikiwa inahitajika na kuufanya kuwa chaguo-msingi cha kuandika kwa sauti.

| Mfumo wa Nyuma | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, inayotumia uchakataji wa wingu bila kupakua modeli za nje ya mtandao | Dirisha lake la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani. Inasasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na inasikia yenyewe ni ipi kati ya hizo unayozungumza. Inaendeshwa kabisa kwenye mashine yako, bila akaunti wala huduma ya nyuma. Pakua ya 430MB, pamoja na takriban 440MB ya ziada kwenye Intel Panther Lake, ambapo inaendeshwa kwenye NPU. Pia huondoa "um" na mwanzo wa uongo | Hakuna cha kuandaa. Inaandika yote kwa mara moja unapositisha, au unapozungumza ukiwa na _Usanidi > Kuandika kwa Sauti > Moja kwa Moja_. Orodhesha majina na maneno inayokosea chini ya _Usanidi > Kuandika kwa Sauti > Maneno_, moja kwa kila mstari. Inaposikiliza, muziki na video husitishwa, ikoni ya maikrofoni huonekana kwenye upau wa juu na mwanga hufuata sauti yako kando ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Inaendeshwa kwenye mashine yako. Inapakia modeli ya msingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Inaendeshwa kwenye mashine yako. Inapakua modeli yake ya usemi wakati wa usanidi na inaendeshwa kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye ikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumiwa pamoja na kibadilishi kingine, kwa hiyo tumia `Left Alt` kwa vitufe vifupi vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilisha kwenda kwake, ishikilie peke yake kwa muda ili kuandika kwa sauti. AltGr ikibonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima kitufe chake kifupi cha kushikilia na kuweka kigeuzi chake kuwa `Ctrl + Alt + Space`, na kukitenganisha na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau kitufe kimoja kifupi chake cha kurekodi, na kitufe chake kifupi cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa uliandaa kuandika kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-ili-kuzungumza au `Super + Ctrl + X` ili kugeuza kuandika kwa sauti. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Ili kuachia vitufe hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa kuandika kwa sauti chini ya _Usanidi > Kibodi > Ufungaji wa Vitufe_.

Kwa vitufe vyako vifupi na hati zako, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Mfumo wa nyuma uliochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza mfumo mwingine wa nyuma

Mifumo ya ziada ya nyuma inaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili linaloweza kuendeshwa linaloitwa `omarchy-dictation-<backend>` kwenye `PATH` linalokubali `start`, `stop`, na `toggle` na kurudi haraka, na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoa huduma hayuko kazini au haipatikani.
- Toa `omarchy-install-dictation-<backend>` kwa ajili ya usanidi; `omarchy default dictation <backend>` huizindua. Inasanidi mtoa huduma na kuita `omarchy-dictation-use <backend>` baada ya usanidi kufanikiwa, ambayo husitisha mfumo wa nyuma uliopita na kuhifadhi chaguo.
- Majina ya mifumo ya nyuma hutumia herufi ndogo, tarakimu, na kistariungio.
- Ongeza kiingilio cha menyu chini ya `setup.dictation.engine` kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Uunganishaji wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
