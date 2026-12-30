# Textaútdráttur og talritun

Tvær leiðir til að fá texta án þess að slá hann inn: dragðu hann út úr hverju sem er á skjánum, eða talaðu hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opinn OCR-búnaður (textagreining), breytir því vali svo fljótt í texta og setur hann á klippiborðið. Þá ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Ræsa > Fanga_ í Omarchy-valmyndinni, ásamt hinum [fangatólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að ná heimilisföngum úr fótum á myndum eða símanúmerum sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Talritun

Haltu `Right Alt` inni og talaðu, og þá birtist talritaði textinn í innsláttarsvæðinu sem er í fókus. Eða ýttu á `Alt + Space` til að byrja að talrita og aftur til að hætta.

Fjórir talritunarbakendar (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklar virka með þeim öllum. Veldu einn í gegnum _Uppsetning > Talritun > Vél_ í Omarchy-valmyndinni. Að velja bakenda setur hann upp ef þörf krefur og gerir hann að sjálfgefnum fyrir talritun.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið á nýjum uppsetningum á öllum öðrum tungumálum, notar skýjavinnslu án þess að sækja líkön til notkunar án nettengingar | Eiginn stillingagluggi þess, þar sem þú velur skýja- eða staðbundna vinnslu. Því er haldið uppfærðu með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefið á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og það heyrir sjálft hver þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem það keyrir á NPU. Fjarlægir líka „um“ og falskar byrjanir | Ekkert þarf að setja upp. Það skrifar allt í einu þegar þú hættir, eða jafnóðum og þú talar með _Uppsetning > Talritun > Í beinni_. Nöfn í glugganum sem þú talritar í koma rétt út, því það les gluggann á meðan þú talar, án þess að geyma eða senda neitt. Skráðu önnur nöfn og hugtök sem það fer rangt með undir _Uppsetning > Talritun > Orð_, eitt á línu. Á meðan það hlustar stöðvast tónlist og myndbönd, hljóðnematákn birtist í efstu stikunni og ljómi fylgir rödd þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Skiptu um líkan með `voxtype setup model` og breyttu öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem notendaþjónustan `hex.service` | Opnaðu glugga þess frá tákninu í kerfisbakkanum í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og breyta öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hver er valinn.

Nokkur atriði sem vert er að vita um lyklana:

- `Right Alt` ræsir líka talritun þegar hann er notaður ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein þeirra sem þú skiptir yfir í, haltu honum inni einum og sér í smástund til að talrita. AltGr ýttur ásamt öðrum lykli skrifar samt staf sinn.
- Að velja Superwhisper slekkur á eigin halda-flýtilykli þess og setur eigin kveikju- og slökkvilykil þess á `Ctrl + Alt + Space`, svo hann haldist aðskilinn frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við-flýtilykill þess er áfram tiltækur. Engin stilling á Superwhisper er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir talritun upp áður en `Alt + Space` varð sjálfgefið gætirðu enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á talritun. Umboðsspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri talritunarbindingar undir _Uppsetning > Lyklaborð > Lyklabindingar_.

Notaðu `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle` fyrir eigin flýtilykla og skriftur. Valdi bakendinn sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Hægt er að samþætta fleiri bakenda án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll ef villa kemur upp. `stop` verður að heppnast þegar veitan er aðgerðarlaus eða ekki tiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veituna og kallar á `omarchy-dictation-use <backend>` eftir að uppsetningu lýkur með góðum árangri, sem stöðvar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við valmyndarfærslu undir `setup.dictation.engine` í gegnum viðbót við Omarchy-valmyndina til að kalla á þann veljara.
- Valfrjáls samþætting við skjáborðið getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
