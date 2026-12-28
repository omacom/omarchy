# Textaútdráttur og dikterun

Tveir leiðir til að fá texta án þess að slá hann inn: draga hann út úr hverju sem er á skjánum, eða tala hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opin OCR-vél (textagreining), mun þá fljótt breyta því vali í texta og setja hann á klippiborðið. Svo ýtir þú bara á `Super + V` til að líma. Það er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, ásamt hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að ná heimilisföngum úr fótum á myndum eða símanúmerum sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Dikterun

Haltu `Right Alt` inni og talaðu, og dikteraði textinn birtist í virka innsláttarsvæðinu þegar þú sleppir. Eða ýttu á `Alt + Space` til að byrja að diktera og aftur til að stoppa.

Fjórir dikterunarbakendar (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklar virka með þeim öllum. Veldu einn í gegnum _Setup > Defaults > Dictation_ í Omarchy-valmyndinni. Þegar þú velur bakenda er hann settur upp ef þörf krefur og gerður að sjálfgefnum fyrir dikterun.

| Bakendi | Hvernig hann virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn á nýjum uppsetningum, notar skýjavinnslu án niðurhals á líkönum fyrir notkun án nettengingar | Eiginn stillingagluggi þar sem þú velur skýja- eða staðbundna vinnslu. Honum er haldið uppfærðum með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem hann keyrir á NPU. Fjarlægir líka „um“ og falskar byrjanir | Ekkert þarf að setja upp. Á meðan hann hlustar stöðvast tónlist og myndbönd, hljóðnematákn birtist í efstu stikunni og ljómi fylgir röddinni þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Breyttu líkaninu með `voxtype setup model`, og öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem `hex.service` notendaþjónustan | Opnaðu gluggann hans frá bakkatákninu í efstu stikunni eða með því að keyra `hex` til að breyta líkaninu og öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hver er valinn.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka dikterun þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar með talið þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því inni einu sér í smástund til að diktera. AltGr ýtt ásamt öðrum lykli slær samt inn stafinn sinn.
- Þegar Superwhisper er valið er eiginn halda-flýtilykill þess gerður óvirkur og eiginn rofi þess stilltur á `Ctrl + Alt + Space`, svo það haldist aðskilið frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigins upptökuflýtilykils, og hætta við-flýtilykill þess er áfram tiltækur. Engin Superwhisper-stilling er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir upp dikterun áður en `Alt + Space` varð sjálfgefið gætir þú enn verið með `F9` fyrir ýta-og-tala eða `Super + Ctrl + X` til að skipta dikterun á og af. Spjaldið fyrir umboðsmenn notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri dikterunarbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valinn bakendi sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Hægt er að samþætta fleiri bakenda án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og snýr aftur þegar í stað, með stöðukóða sem er ekki núll ef það mistekst. `stop` verður að heppnast þegar veitan er aðgerðarlaus eða ekki tiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veituna og kallar á `omarchy-dictation-use <backend>` eftir að uppsetningu lýkur með góðum árangri, sem stoppar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults-valmyndina í gegnum Omarchy-valmyndarviðbót til að kalla á þann veljara.
- Valfrjáls skjáborðssamþætting getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
