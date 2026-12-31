# Textaútdráttur og raddinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr hverju sem er á skjánum, eða tala hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opinn OCR (textagreiningar) hugbúnaður, breytir því vali svo fljótt í texta og setur hann á klippiborðið. Þá ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Trigger > Capture_ í Omarchy valmyndinni, með restinni af [tökuverkfærunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að grípa heimilisföng úr fótum á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Raddinnsláttur

Haltu `Right Alt` niðri og talaðu, og inntalaði textinn birtist í innsláttarsvæðinu sem er í fókus. Eða ýttu á `Alt + Space` til að byrja að tala inn og aftur til að stoppa.

Þrír bakendar fyrir raddinnslátt (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklarnir virka með þeim öllum. Veldu einn í gegnum _Setup > Dictation > Engine_ í Omarchy valmyndinni. Þegar þú velur bakenda setur það hann upp ef þörf krefur og gerir hann að sjálfgefnum fyrir raddinnslátt.

| Bakendi | Hvernig hann virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn á nýjum uppsetningum á öllum öðrum tungumálum, þar sem það að ýta á `Alt + Space` í fyrsta skipti setur hann upp (65MB niðurhal). Notar vinnslu í skýinu án þess að sækja líkön fyrir notkun án nettengingar | Sinn eigin stillingagluggi, þar sem þú velur vinnslu í skýinu eða staðværa vinnslu. `omarchy update` heldur honum uppfærðum |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefinn á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og hann heyrir sjálfur hverju þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem hann keyrir á NPU. Tekur líka út „um“ og falskar byrjanir | Ekkert þarf að setja upp. Hann skrifar allt í einu þegar þú stoppar, eða um leið og þú talar með _Setup > Dictation > Live_. Nöfn í glugganum sem þú talar inn í koma rétt út, því hann les gluggann á meðan þú talar, án þess að geyma eða senda neitt. Skráðu önnur nöfn og hugtök sem hann fer rangt með undir _Setup > Dictation > Words_, eitt í hverri línu. Á meðan hann hlustar þagnar tónlist og myndbönd, hljóðnematákn birtist í efstu stikunni og ljómi fylgir röddinni þinni eftir neðri brún gluggans |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem `hex.service` notandaþjónustan | Opnaðu gluggann hans af bakkatákninu í efstu stikunni eða með því að keyra `hex` til að breyta líkaninu og öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hvor er valinn.

Nokkur atriði um lyklana:

- `Right Alt` byrjar líka raddinnslátt þegar það er notað með öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, líka þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því einu sér niðri andartak til að tala inn. AltGr ýtt með öðrum lykli slær samt inn stafinn sinn.
- Það að velja Superwhisper slekkur á eigin halda-flýtilykli þess og setur eigin víxlalykil þess á `Ctrl + Alt + Space`, og heldur því aðskildu frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins upptökuflýtilykils fyrir sig, og aflýsingarflýtilykill þess helst tiltækur. Engin Superwhisper stilling er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir raddinnslátt upp áður en `Alt + Space` varð sjálfgefið, gætir þú enn verið með `F9` fyrir þrýsta-og-tala eða `Super + Ctrl + X` til að víxla raddinnslætti. Agentaspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri bindingar fyrir raddinnslátt undir _Setup > Keyboard > Keybindings_.

Fyrir þína eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valdi bakendinn sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Viðbótarbakendar geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá sem heitir `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar fljótt, með stöðu sem er ekki núll við bilun. `stop` verður að takast þegar veitan er aðgerðarlaus eða ekki tiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veituna og kallar á `omarchy-dictation-use <backend>` eftir tekna uppsetningu, sem stoppar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við valmyndarfærslu undir `setup.dictation.engine` í gegnum Omarchy valmyndarviðbót til að kalla á þann veljara.
- Valfrjáls skjáborðssamþætting getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
