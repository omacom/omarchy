# Textaútdráttur og talinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr öllu sem er á skjánum, eða tala hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opinn OCR (textagreiningar) hugbúnaður, breytir því vali svo fljótt í texta og setur hann á klippiborðið. Síðan ýtir þú bara á `Super + V` til að líma. Það er líka undir _Kveikill > Taka_ í Omarchy valmyndinni, með hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að grípa heimilisföng úr fótum mynda eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Talinnsláttur

Haltu `Right Alt` inni og talaðu, og inntalaði textinn birtist í virka innsláttarreitnum. Eða ýttu á `Alt + Space` til að byrja að tala inn og aftur til að hætta.

Fjórir bakendar fyrir talinnslátt (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklar virka með þeim öllum. Veldu einn í gegnum _Uppsetning > Sjálfgefið > Talinnsláttur_ í Omarchy valmyndinni. Að velja bakenda setur hann upp ef þörf krefur og gerir hann sjálfgefinn fyrir talinnslátt.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið á nýjum uppsetningum á öllum öðrum tungumálum, notar skýjavinnslu án niðurhals á líkönum fyrir notkun án nettengingar | Eigið stillingarglugga, þar sem þú velur skýja- eða staðbundna vinnslu. Því er haldið uppfærðu með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefið á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og það heyrir sjálft hvaða þeirra þú talar. Keyrir algjörlega á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem það keyrir á NPU. Fjarlægir líka „um“ og falskar byrjanir | Ekkert þarf að setja upp. Það skrifar í hverju hléi á meðan þú talar. Á meðan það hlustar stöðvast tónlist og myndbönd, hljóðnematákn birtist í efstu stikunni og ljómi fylgir rödd þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður grunnensku líkani sem tekur 150MB | Skiptu um líkan með `voxtype setup model`, og aðrar stillingar í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem `hex.service` notandaþjónustan | Opnaðu glugga þess frá bakkatákninu í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og aðrar stillingar |

Keyrðu `omarchy default dictation` til að sjá hvaða bakendi er valinn.

Nokkur atriði um lyklana:

- `Right Alt` byrjar líka talinnslátt þegar það er notað með öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því inni einu sér í smástund til að tala inn. AltGr ýtt með öðrum lykli skrifar samt staf sinn.
- Að velja Superwhisper slekkur á eigin halda-flýtilykli þess og setur eigin rofa þess á `Ctrl + Alt + Space`, og heldur honum aðskildum frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökulyklis, og ógildingarflýtilykill þess er áfram tiltækur. Engrar Superwhisper stillingar er þörf í `~/.config/hypr/`.
- Ef þú settir upp talinnslátt áður en `Alt + Space` varð sjálfgefið, gætir þú enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á talinnslætti. Umboðaspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri bindingar fyrir talinnslátt undir _Uppsetning > Lyklaborð > Lyklabindingar_.

Fyrir eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valinn bakendi sér um upptöku og umritun.

### Að bæta við öðrum bakenda

Hægt er að samþætta viðbótarbakenda án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá sem heitir `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og svarar strax, með stöðu sem er ekki núll við bilun. `stop` verður að heppnast þegar þjónustan er aðgerðarlaus eða ótiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir það. Það stillir þjónustuna og kallar á `omarchy-dictation-use <backend>` eftir tekna uppsetningu, sem stöðvar fyrri bakenda og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Sjálfgefið-valmyndina í gegnum Omarchy valmyndarviðbót til að kalla á þann veljara.
- Valfrjáls skjáborðssamþætting getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
