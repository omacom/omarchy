# Uchimbaji wa Maandishi na Utamkaji

Njia mbili za kupata maandishi bila kuyaandika: yatoe kutoka kwenye chochote kilicho kwenye skrini, au yaseme.

### Uchimbaji wa Maandishi

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya uchimbaji wa maandishi. Tesseract, injini huria ya OCR (utambuzi wa maandishi), kisha itageuza haraka uteuzi huo kuwa maandishi na kuyaweka kwenye ubao wa kunakili. Kisha unabonyeza tu `Super + V` ili kubandika. Pia inapatikana chini ya _Kianzishi > Kunasa_ kwenye menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya habari vya tovuti.

![Arifa inayothibitisha kwamba maandishi kutoka kwenye uteuzi yalininakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Utamkaji

Shikilia `Right Alt` na uongee, na maandishi yaliyotamkwa yataonekana katika eneo la kuingiza lililolengwa unapoachilia. Au bonyeza `Alt + Space` ili kuanza kutamka na tena ili kusimamisha.

Backend nne za utamkaji (programu zinazofanya unukuzi) zinatumika, na vitufe vifupi vile vile hufanya kazi na kila moja. Chagua moja kupitia _Usanidi > Chaguo-msingi > Utamkaji_ kwenye menyu ya Omarchy. Kuchagua backend huiweka ikiwa inahitajika na kuifanya kuwa chaguo-msingi kwa utamkaji.

| Backend | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya, hutumia uchakataji wa wingu bila upakuaji wa modeli za nje ya mtandao | Dirisha lake lenyewe la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani. Husasishwa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Hufanya kazi kabisa kwenye mashine yako, bila akaunti au huduma ya chinichini. Upakuaji wa 420MB. Pia huondoa "um" na mwanzo wa uongo, kwa Kiingereza pekee | Hakuna cha kusanidi. Aikoni ya maikrofoni huonekana kwenye upau wa juu inapokuwa inasikiliza |
| [Voxtype](https://voxtype.io/) | Hufanya kazi kwenye mashine yako. Hupakia modeli ya msingi ya Kiingereza inayochukua 150MB | Badilisha modeli kwa `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Hufanya kazi kwenye mashine yako. Hupakua modeli yake ya usemi wakati wa usanidi na hufanya kazi kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei iliyo kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha modeli na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha utamkaji inapotumiwa pamoja na kibadilishi kingine, kwa hiyo tumia `Left Alt` kwa vitufe vifupi vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mmoja unaobadilisha kwenda kwake, ishikilie peke yake kwa muda ili kutamka. AltGr inapobonyezwa pamoja na kitufe kingine bado huandika herufi yake.
- Kuchagua Superwhisper huzima kitufe chake chenyewe kifupi cha kushikilia na kuweka kibadilishi chake kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau kitufe kimoja kifupi cha kurekodi chake chenyewe, na kitufe chake kifupi cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi utamkaji kabla `Alt + Space` haijawa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-na-ongea au `Super + Ctrl + X` ili kubadilisha utamkaji. Paneli ya agents pia hutumia `Super + Ctrl + X`. Ili kuachia vitufe hivyo kwa programu na paneli, ondoa vifungo vyovyote vya zamani vya utamkaji chini ya _Usanidi > Kibodi > Vifungo vya Vitufe_.

Kwa vitufe vyako vifupi na hati zako, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Backend iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza backend nyingine

Backend za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili inayoweza kuendeshwa iitwayo `omarchy-dictation-<backend>` kwenye `PATH` inayokubali `start`, `stop`, na `toggle` na kurudi mara moja, ikiwa na hali isiyo sifuri inaposhindwa. `stop` lazima ifanikiwe wakati mtoaji hana kazi au hapapatikana.
- Toa `omarchy-install-dictation-<backend>` kwa usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoaji na kuita `omarchy-dictation-use <backend>` baada ya usanidi kufanikiwa, ambayo husimamisha backend iliyotangulia na kuhifadhi uteuzi.
- Majina ya backend hutumia herufi ndogo, tarakimu, na kistariungio.
- Ongeza ingizo la menyu ya Chaguo-msingi kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Muunganiko wa hiari wa eneo-kazi unaweza kuwa katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
