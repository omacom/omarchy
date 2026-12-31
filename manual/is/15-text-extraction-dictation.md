# Textaútdráttur og raddinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: dragðu hann út úr hverju sem er á skjánum, eða talaðu hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opinn OCR-hugbúnaður (textagreining), breytir því vali svo fljótt í texta og setur hann á klippiborðið. Þá ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Kveikja > Taka_ í Omarchy-valmyndinni, með hinum [tökuverkfærunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að ná í heimilisföng úr neðanmálstexta á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Raddinnsláttur

Haltu `Right Alt` inni og talaðu, og ritaði textinn birtist í virka innsláttarsvæðinu. Eða ýttu á `Alt + Space` til að byrja að tala inn og aftur til að hætta.

Fjögur bakendi fyrir raddinnslátt (forritin sem sjá um umritunina) eru studd, og sömu flýtilyklar virka með þeim öllum. Veldu eitt í gegnum _Uppsetning > Raddinnsláttur > Vél_ í Omarchy-valmyndinni. Þegar þú velur bakenda er það sett upp ef þörf krefur og gert að sjálfgefnu fyrir raddinnslátt.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið á nýjum uppsetningum á öllum öðrum tungumálum, þar sem það að ýta á `Alt + Space` í fyrsta skipti setur það upp (65MB niðurhal). Notar skýjavinnslu án niðurhals á líkönum til notkunar án nettengingar | Eiginn stillingagluggi, þar sem þú velur vinnslu í skýinu eða staðbundna vinnslu. `omarchy update` heldur því uppfærðu |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefið á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og það heyrir sjálft á hvaða tungumáli þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem það keyrir á NPU. Fjarlægir líka „um“-hljóð og falskar byrjanir | Ekkert þarf að setja upp. Það skrifar allt í einu þegar þú hættir, eða um leið og þú talar með _Uppsetning > Raddinnsláttur > Í beinni_. Nöfn í glugganum sem þú talar inn í koma rétt út, þar sem það les gluggann á meðan þú talar, án þess að geyma eða senda neitt. Skráðu önnur nöfn og hugtök sem það fær rangt undir _Uppsetning > Raddinnsláttur > Orð_, eitt í hverri línu. Á meðan það hlustar fer tónlist og myndbönd í hlé, hljóðnemamerki birtist í efstu stikunni og ljómi fylgir rödd þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnensku líkani sem tekur 150MB | Breyttu líkaninu með `voxtype setup model`, og öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkanið sitt við uppsetningu og keyrir sem `hex.service` notendaþjónustan | Opnaðu gluggann þess af bakkatákninu í efstu stikunni eða með því að keyra `hex` til að breyta líkaninu og öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hvaða bakendi er valinn.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka raddinnslátt þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein af þeim sem þú skiptir yfir í, haltu því inni eitt og sér í smástund til að tala inn. AltGr ýtt samtímis öðrum lykli skrifar samt stafinn sinn.
- Þegar Superwhisper er valið gerir það eigin flýtilykil til að halda inni óvirkan og setur eigin rofalykil á `Ctrl + Alt + Space`, og heldur honum þannig aðskildum frá upptökulyklum Omarchy. Superwhisper þarf að minnsta kosti einn eigin upptökuflýtilykil, og flýtilykill þess til að hætta við er áfram tiltækur. Engrar stillingar fyrir Superwhisper er þörf í `~/.config/hypr/`.
- Ef þú settir upp raddinnslátt áður en `Alt + Space` varð sjálfgefið gætir þú enn verið með `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á raddinnslætti. Umboðsspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri bindingar fyrir raddinnslátt undir _Uppsetning > Lyklaborð > Lyklabindingar_.

Fyrir þína eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valda bakendið sér um upptökuna og umritunina.

### Að bæta við öðru bakendi

Viðbótarbakendi geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll við bilun. `stop` verður að heppnast þegar veitan er óvirk eða ekki tiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veituna og kallar á `omarchy-dictation-use <backend>` eftir tekna uppsetningu, sem stöðvar fyrra bakendið og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu valmyndarfærslu við undir `setup.dictation.engine` í gegnum viðbót við Omarchy-valmyndina til að kalla á þann veljara.
- Valfrjáls samþætting við skjáborðið getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
