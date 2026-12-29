# Útdráttur texta og diktering

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr öllu sem er á skjánum, eða tala hann.

### Útdráttur texta

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir útdrátt texta. Tesseract, opin OCR (textagreiningar) vél, breytir síðan valinu fljótt í texta og setur hann á klemmuspjaldið. Síðan ýtir þú bara á `Super + V` til að líma. Það er líka undir _Trigger > Capture_ í Omarchy valmyndinni, ásamt hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að ná í heimilisföng úr fótum mynda eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klemmuspjaldið](images/text-extraction.webp)

### Diktering

Haltu niðri `Right Alt` og talaðu, og dikteraði textinn birtist í virka innsláttarsvæðinu þegar þú sleppir. Eða ýttu á `Alt + Space` til að byrja að diktera og aftur til að stoppa.

Fjögur dikteringsbakendi (forritin sem sjá um umritunina) eru studd, og sömu flýtilyklar virka með öllum þeim. Veldu eitt í gegnum _Setup > Defaults > Dictation_ í Omarchy valmyndinni. Þegar þú velur bakenda setur það hann upp ef þörf krefur og gerir hann að sjálfgefnum fyrir diktering.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið á nýjum uppsetningum á öllum öðrum tungumálum, notar skýjavinnslu án þess að þurfa að hlaða niður líkönum til notkunar án nettengingar | Eigin stillingagluggi, þar sem þú velur skýja- eða staðbundna vinnslu. Því er haldið uppfærðu með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefið á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og það heyrir sjálft hvaða þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem það keyrir á NPU. Fjarlægir líka „um“ og falskar byrjanir | Ekkert að setja upp. Á meðan það hlustar gera tónlist og myndbönd hlé, hljóðnemismerki sést í efstu stikunni og ljómi fylgir röddinni þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Breyttu líkaninu með `voxtype setup model`, og öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Hleður niður tallíkani sínu við uppsetningu og keyrir sem `hex.service` notandaþjónustan | Opnaðu gluggann þess úr tákninu í kerfisbakkanum í efstu stikunni eða með því að keyra `hex` til að breyta líkaninu og öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hvaða eitt er valið.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka diktering þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar með talið þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því niðri einu og sér í smá stund til að diktera. AltGr ýtt ásamt öðrum lykli slær samt inn stafinn sinn.
- Þegar þú velur Superwhisper verður eigin halda-niðri flýtilykill þess óvirkur og eigin kveikja/slökkva þess stillt á `Ctrl + Alt + Space`, svo það haldist aðskilið frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við flýtilykill þess helst tiltækur. Engin Superwhisper stilling er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir upp diktering áður en `Alt + Space` varð sjálfgefið, gætir þú enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja/slökkva á diktering. Agents spjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri dikteringsbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og forskriftir skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valið bakendi sér um upptökuna og umritunina.

### Að bæta við öðru bakendi

Viðbótarbakendar geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðukóða sem er ekki núll við bilun. `stop` verður að takast þegar veitandinn er aðgerðarlaus eða ótiltækur.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir það. Það stillir veitandann og kallar á `omarchy-dictation-use <backend>` eftir tekna uppsetningu, sem stoppar fyrra bakenda og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults valmyndina í gegnum Omarchy valmyndarviðbót til að kalla á þann veljara.
- Valkvæð samþætting við skjáborð getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
