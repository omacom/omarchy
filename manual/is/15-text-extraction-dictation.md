# Textaútdráttur og diktering

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr hverju sem er á skjánum, eða tala hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opinn OCR-hugbúnaður (textagreining), breytir því vali svo fljótt í texta og setur hann á klippiborðið. Þá ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, ásamt hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að grípa heimilisföng úr síðufótum á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Diktering

Haltu `Right Alt` inni og talaðu, og dikteraði textinn birtist í innsláttarreitnum sem er í fókus. Eða ýttu á `Alt + Space` til að byrja að diktera og aftur til að stoppa.

Fjórir dikteringsbakendar (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklar virka með þeim öllum. Veldu einn í gegnum _Uppsetning > Sjálfgefið > Diktering_ í Omarchy-valmyndinni. Þegar þú velur bakenda setur kerfið hann upp ef þörf krefur og gerir hann að sjálfgefnum bakenda fyrir dikteringu.

| Bakendi | Hvernig hann virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn á nýjum uppsetningum á öllum öðrum tungumálum, notar skýjavinnslu án niðurhals á líkönum fyrir notkun án nettengingar | Eiginn stillingagluggi, þar sem þú velur skýjavinnslu eða staðbundna vinnslu. Honum er haldið uppfærðum með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefinn á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og hann greinir sjálfur hvert þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem hann keyrir á NPU. Tekur líka út „um“ og falskar byrjanir | Ekkert þarf að setja upp. Hann skrifar allt í einu þegar þú stoppar, eða um leið og þú talar með `omarchy dictation live on`. Á meðan hann hlustar stöðvast tónlist og myndbönd, hljóðnematákn birtist í efstu stikunni og ljómi fylgir röddinni þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Skiptu um líkan með `voxtype setup model`, og breyttu öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkanið sitt við uppsetningu og keyrir sem notendaþjónustan `hex.service` | Opnaðu gluggann hans af tákninu í bakkanum í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og breyta öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hver er valinn.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka dikteringu þegar hann er notaður ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, líka þegar þú skiptir yfir í slíka uppsetningu, haltu lyklinum inni einum í smástund til að diktera. Ef AltGr er ýttur ásamt öðrum lykli skrifar hann enn stafinn sinn.
- Þegar Superwhisper er valið slökkvar það á eigin halda-flýtilykli og setur eigin rofalykil á `Ctrl + Alt + Space`, þannig að hann helst aðskilinn frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við-flýtilykillinn hans er áfram tiltækur. Engrar stillingar fyrir Superwhisper er þörf í `~/.config/hypr/`.
- Ef þú settir dikteringu upp áður en `Alt + Space` varð sjálfgefið gætirðu enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á dikteringu. Umboðsspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri dikteringsbindingar undir _Uppsetning > Lyklaborð > Lyklabindningar_.

Fyrir þína eigin flýtilykla og skriptur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valdi bakendinn sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Hægt er að samþætta fleiri bakenda án þess að breyta Omarchy:

- Leggðu til keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og lýkur keyrslu strax, með stöðukóða sem er ekki núll ef villa kemur upp. `stop` verður að heppnast þegar þjónustuveitandinn er óvirkur eða ekki tiltækur.
- Leggðu til `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir þjónustuveitandann og kallar á `omarchy-dictation-use <backend>` eftir að uppsetningu lýkur með góðum árangri, sem stoppar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Sjálfgefið-valmyndina í gegnum viðbót við Omarchy-valmyndina til að kalla á það val.
- Valfrjáls samþætting við skjáborðið getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
