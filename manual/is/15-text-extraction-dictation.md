# Textaútdráttur og raddinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: dragðu hann út úr hverju sem er á skjánum eða talaðu hann fram.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opin OCR-vél (textagreiningarvél), breytir því næst valinu fljótt í texta og setur hann á klippiborðið. Síðan ýtirðu bara á `Super + V` til að líma hann inn. Þetta er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, með hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að grípa heimilisföng úr myndfótum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Raddinnsláttur

Haltu `Right Alt` inni og talaðu, og raddaði textinn birtist í virka innsláttarsvæðinu. Eða ýttu á `Alt + Space` til að byrja að diktera og aftur til að stoppa.

Fjórir raddinnsláttarbakendar (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklarnir virka með þeim öllum. Veldu einn í gegnum _Setup > Defaults > Dictation_ í Omarchy-valmyndinni. Þegar þú velur bakenda setur það hann upp ef þörf krefur og gerir hann að sjálfgefnum bakenda fyrir raddinnslátt.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn á nýjum uppsetningum á öllum öðrum tungumálum, notar skýjavinnslu án niðurhals á líkönum til notkunar án nettengingar | Sinn eigin stillingaglugga, þar sem þú velur skýjavinnslu eða staðbundna vinnslu. Honum er haldið uppfærðum með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefinn á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og hann heyrir sjálfur á hvaða tungumáli þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem hann keyrir á NPU. Tekur líka burt „um“ og falskar byrjanir | Ekkert að setja upp. Hann skrifar um leið og þú talar, eða allt í einu þegar þú stoppar með `omarchy dictation live off`. Á meðan hann hlustar fer tónlist og myndbönd á hlé, hljóðnematákn birtist í efstu stikunni og ljómi fylgir rödd þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Skiptu um líkan með `voxtype setup model`, og aðrar stillingar í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkanið sitt við uppsetningu og keyrir sem `hex.service` notandaþjónustan | Opnaðu gluggann hans úr bakkatákninu í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og aðrar stillingar |

Keyrðu `omarchy default dictation` til að sjá hvaða bakendi er valinn.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka raddinnslátt þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar með talið þegar slík uppsetning er ein sem þú skiptir yfir í, skaltu halda því inni einu sér í smástund til að diktera. AltGr ýtt ásamt öðrum lykli slær samt inn stafinn sinn.
- Þegar Superwhisper er valið gerir það sinn eigin halda-flýtilykil óvirkan og setur sinn eigin kveikja/slökkva-lykil á `Ctrl + Alt + Space`, svo hann helst aðskilinn frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins upptökuflýtilykils fyrir sig, og flýtilykillinn til að hætta við er áfram tiltækur. Engin stilling á Superwhisper er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir upp raddinnslátt áður en `Alt + Space` varð sjálfgefið gætir þú enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á raddinnslætti. Umboðsspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri raddinnsláttarbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og forskriftir skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valdi bakendinn sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Aðrir bakendar geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll ef það mistekst. `stop` verður að heppnast þegar veitandinn er aðgerðarlaus eða ekki tiltækur.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veitandann og kallar á `omarchy-dictation-use <backend>` eftir að uppsetningu lýkur með góðum árangri, sem stoppar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults-valmyndina í gegnum Omarchy-valmyndarviðbót til að kalla á þann veljara.
- Valfrjáls samþætting við skjáborð getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
