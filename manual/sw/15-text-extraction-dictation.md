# Kutoa Matini na Kuandika kwa Sauti

Njia mbili za kupata matini bila kuichapa: kuitoa kutoka kwenye chochote kilicho kwenye skrini, au kuisema.

### Kutoa Matini

Bonyeza `Super + Ctrl + Print Screen` ili kuchagua eneo kwenye skrini kwa ajili ya kutoa matini. Tesseract, injini huria ya OCR (utambuzi wa matini), kisha itageuza haraka uteuzi huo kuwa matini na kuiweka kwenye ubao wa kunakili. Kisha unabonyeza tu `Super + V` ili kubandika. Pia ipo chini ya _Kianzishi > Kunasa_ katika menyu ya Omarchy, pamoja na [zana nyingine za kunasa](14-screenshots-recording.md).

Hii ni muhimu sana kwa kuchukua anwani kutoka kwenye vijachini vya picha au nambari za simu zilizopachikwa kwenye vichwa vya tovuti.

![Arifa inayothibitisha kuwa matini kutoka kwenye uteuzi imenakiliwa kwenye ubao wa kunakili](images/text-extraction.webp)

### Kuandika kwa Sauti

Shikilia `Right Alt` na uzungumze, na matini iliyosemwa huonekana katika eneo la kuingiza lililolengwa. Au bonyeza `Alt + Space` ili kuanza kuandika kwa sauti na tena ili kuacha.

Backend nne za kuandika kwa sauti (programu zinazofanya unukuzi) zinaungwa mkono, na vitufe vifupi vile vile hufanya kazi na kila moja. Chagua moja kupitia _Usanidi > Chaguo-msingi > Kuandika kwa Sauti_ katika menyu ya Omarchy. Kuchagua backend huisakinisha ikiwa inahitajika na kuifanya kuwa chaguo-msingi kwa kuandika kwa sauti.

| Backend | Jinsi inavyofanya kazi | Mipangilio |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Chaguo-msingi kwenye usakinishaji mpya katika kila lugha nyingine, kwa kutumia uchakataji wa wingu bila upakuaji wa miundo ya nje ya mtandao | Dirisha lake la mipangilio, ambapo unachagua uchakataji wa wingu au wa ndani ya kifaa. Huwekwa kisasa na `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chaguo-msingi kwenye usakinishaji mpya katika Kiarabu, Kichina, Kiholanzi, Kiingereza, Kifaransa, Kijerumani, Kigiriki, Kiitaliano, Kijapani, Kikorea, Kipolandi, Kireno, Kihispania na Kivietinamu, na husikia yenyewe ni ipi kati ya hizo unayozungumza. Hufanya kazi kabisa kwenye mashine yako, bila akaunti au huduma ya usuli. Upakuaji wa 430MB, pamoja na takriban 440MB kwenye Intel Panther Lake, ambapo hufanya kazi kwenye NPU. Pia huondoa "um" na mwanzo usio sahihi wa kusema | Hakuna cha kusanidi. Huandika unapoongea, au yote mara moja unapoacha na `omarchy dictation live off`. Inaposikiliza, muziki na video husimama, aikoni ya maikrofoni huonekana kwenye upau wa juu na mwangaza hufuata sauti yako kando ya chini ya dirisha |
| [Voxtype](https://voxtype.io/) | Hufanya kazi kwenye mashine yako. Hupakia muundo wa msingi wa Kiingereza unaochukua 150MB | Badilisha muundo na `voxtype setup model`, na mipangilio mingine katika `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Hufanya kazi kwenye mashine yako. Hupakua muundo wake wa usemi wakati wa usanidi na hufanya kazi kama huduma ya mtumiaji ya `hex.service` | Fungua dirisha lake kutoka kwenye aikoni ya trei kwenye upau wa juu au kwa kuendesha `hex` ili kubadilisha muundo na mipangilio mingine |

Endesha `omarchy default dictation` ili kuona ni ipi iliyochaguliwa.

Mambo machache ya kujua kuhusu vitufe:

- `Right Alt` pia huanzisha kuandika kwa sauti inapotumiwa pamoja na kibadilishi kingine, kwa hivyo tumia `Left Alt` kwa vitufe vifupi vinavyohitaji Alt.
- Kwenye mipangilio ya kibodi ambapo `Right Alt` ni AltGr, ikiwa ni pamoja na wakati mpangilio kama huo ni mojawapo unayobadilisha kwenda, ishikilie peke yake kwa muda ili kuandika kwa sauti. AltGr ikibonyezwa pamoja na kitufe kingine bado huchapa herufi yake.
- Kuchagua Superwhisper huzima kitufe chake kifupi cha kushikilia na kuweka kigeuzi chake kuwa `Ctrl + Alt + Space`, na kuiweka tofauti na vitufe vya kurekodi vya Omarchy. Superwhisper inahitaji angalau kitufe kimoja kifupi cha kurekodi chake chenyewe, na kitufe chake kifupi cha kughairi hubaki kinapatikana. Hakuna usanidi wa Superwhisper unaohitajika katika `~/.config/hypr/`.
- Ikiwa ulisanidi kuandika kwa sauti kabla ya `Alt + Space` kuwa chaguo-msingi, bado unaweza kuwa na `F9` kwa bonyeza-ili-kuzungumza au `Super + Ctrl + X` ili kugeuza kuandika kwa sauti. Paneli ya mawakala pia hutumia `Super + Ctrl + X`. Ili kuachia vitufe hivyo kwa programu na paneli, ondoa ufungaji wowote wa zamani wa kuandika kwa sauti chini ya _Usanidi > Kibodi > Ufungaji wa Vitufe_.

Kwa vitufe vyako vifupi na hati, tumia `omarchy dictation start`, `omarchy dictation stop`, na `omarchy dictation toggle`. Backend iliyochaguliwa hushughulikia kurekodi na unukuzi.

### Kuongeza backend nyingine

Backend za ziada zinaweza kuunganishwa bila kubadilisha Omarchy:

- Toa faili linaloweza kuendeshwa lenye jina `omarchy-dictation-<backend>` kwenye `PATH` linalokubali `start`, `stop`, na `toggle` na kurudi mara moja, na hali isiyo sifuri linaposhindwa. `stop` lazima lifanikiwe wakati mtoa huduma hayuko kazini au hapati kani.
- Toa `omarchy-install-dictation-<backend>` kwa usanidi; `omarchy default dictation <backend>` huianzisha. Husanidi mtoa huduma na kupiga simu `omarchy-dictation-use <backend>` baada ya usanidi wenye mafanikio, ambayo husimamisha backend iliyopita na kuhifadhi uteuzi.
- Majina ya backend hutumia herufi ndogo, tarakimu, na kistariungio.
- Ongeza ingizo la menyu ya Chaguo-msingi kupitia kiendelezi cha menyu ya Omarchy ili kuita kichaguzi hicho.
- Ujumuishaji wa hiari wa eneo-kazi unaweza kuishi katika `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
