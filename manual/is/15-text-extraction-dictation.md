# Textaútdráttur og raddinntak

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr því sem er á skjánum eða tala hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, sem er opinn OCR-vél (textagreining) með frjálsan kóða, breytir því valda svæði fljótt í texta og setur á klippiborðið. Síðan ýtir þú bara á `Super + V` til að líma. Það er einnig undir _Trigger > Capture_ í Omarchy-valmyndinni, ásamt öðrum [upptökutólum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að grípa heimilisföng úr fótum á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Raddinntak

Haltu niðri `Right Alt` og talaðu, og innritaður textinn birtist í virku innsláttarsvæði þegar þú sleppir. Eða ýttu á `Alt + Space` til að hefja raddinntak og aftur til að stöðva það.

Fjögur bakhliðarkerfi fyrir raddinntak (forritin sem framkvæma uppritunina) eru studd og sömu flýtilyklar virka með hverju þeirra. Veldu eitt í gegnum _Setup > Defaults > Dictation_ í Omarchy-valmyndinni. Að velja bakhliðarkerfi setur það upp ef þörf krefur og gerir það að sjálfgefnu kerfi fyrir raddinntak.

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið á nýjum uppsetningum, notar skýjavinnslu án þess að hlaða niður gerðum fyrir notkun án tengingar | Eiginn stillingagluggi, þar sem þú velur skýjavinnslu eða staðbundna vinnslu. Það er haldið uppfærðu með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 420MB niðurhal. Fjarlægir líka „um“-hljóð og rangar byrjanir, eingöngu á ensku | Ekkert þarf að setja upp. Hljóðnemamerki birtist á efstu stikunni á meðan það hlustar |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunngerð á ensku sem tekur 150MB | Breyttu gerðinni með `voxtype setup model` og öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Hleður niður talgreiningargerð sinni við uppsetningu og keyrir sem `hex.service` notendaþjónusta | Opnaðu gluggann þess úr bakkamerkinu á efstu stikunni eða með því að keyra `hex` til að breyta gerðinni og öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hvaða kerfi er valið.

Nokkur atriði sem vert er að vita um lyklana:

- `Right Alt` byrjar líka raddinntak þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því inni eitt og sér í smástund til að nota raddinntak. AltGr sem ýtt er á ásamt öðrum lykli slær samt inn stafinn sinn.
- Að velja Superwhisper gerir eigin „haltu inni“-flýtilykil þess óvirkan og setur eigin kveikju/slökkvun þess á `Ctrl + Alt + Space`, þannig að það helst aðskilið frá upptökulyklum Omarchy. Superwhisper krefst þess að hafa að minnsta kosti einn eigin upptökuflýtilykil og hætt-við-flýtilykill þess helst virkur. Engin stilling á Superwhisper er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir upp raddinntak áður en `Alt + Space` varð sjálfgefið gætir þú enn haft `F9` fyrir „ýta til að tala“ eða `Super + Ctrl + X` til að kveikja/slökkva á raddinntaki. Umboðaspjaldið notar einnig `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri raddinntaksbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir þína eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valið bakhliðarkerfi sér um upptökuna og uppritunina.

### Að bæta við öðru bakhliðarkerfi

Hægt er að samþætta viðbótarbakhliðarkerfi án þess að breyta Omarchy:

- Veittu keyrsluskrá með nafnið `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar skjótt, með stöðukóða sem er ekki núll við bilun. `stop` verður að heppnast þegar veitandinn er aðgerðalaus eða óaðgengilegur.
- Veittu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veitandann og kallar á `omarchy-dictation-use <backend>` eftir tekna uppsetningu, sem stöðvar fyrra bakhliðarkerfi og vistar valið.
- Nöfn bakhliðarkerfa nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults-valmyndinni í gegnum viðbót við Omarchy-valmyndina til að kalla á þann veljara.
- Valfrjáls samþætting við skjáborð getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
