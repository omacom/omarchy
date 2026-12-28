# Útdráttur texta og talinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: dragðu hann út úr hverju sem er á skjánum, eða talaðu hann.

### Útdráttur texta

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir útdrátt texta. Tesseract, opin OCR-vél (textagreining), breytir því vali svo fljótt í texta og setur hann á klippiborðið. Síðan ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, ásamt hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að ná heimilisföngum úr fótum á myndum eða símanúmerum sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Talinnsláttur

Haltu `Right Alt` inni og talaðu, og innlesni textinn birtist í virka innsláttarsvæðinu þegar þú sleppir. Eða ýttu á `Alt + Space` til að byrja að lesa inn og aftur til að stoppa.

Fjögur talinnsláttarbakendi (forritin sem sjá um umritunina) eru studd, og sömu flýtilyklar virka með þeim öllum. Veldu eitt í gegnum _Setup > Defaults > Dictation_ í Omarchy-valmyndinni. Þegar bakendi er valið er það sett upp ef þörf krefur og gert að sjálfgefnu fyrir talinnslátt.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið í nýjum uppsetningum, notar vinnslu í skýi án þess að hlaða niður líkönum til notkunar án nettengingar | Eiginn stillingagluggi, þar sem þú velur vinnslu í skýi eða á tölvunni. Því er haldið uppfærðu með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Keyrir alfarið á tölvunni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem það keyrir á NPU. Fjarlægir líka "um" og falskar byrjanir | Ekkert þarf að setja upp. Á meðan það hlustar birtist hljóðnematákn í efstu stikunni og ljómi fylgir rödd þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á tölvunni þinni. Hleður grunnlíkani fyrir ensku sem tekur 150MB | Skiptu um líkan með `voxtype setup model`, og aðrar stillingar í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á tölvunni þinni. Hleður niður tallíkaninu sínu við uppsetningu og keyrir sem `hex.service` notendaþjónustan | Opnaðu gluggann þess af bakkatákninu í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og aðrar stillingar |

Keyrðu `omarchy default dictation` til að sjá hvaða eitt er valið.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka talinnslátt þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein þeirra sem þú skiptir yfir í, haltu því einu og sér inni í smá stund til að lesa inn. AltGr ýtt ásamt öðrum lykli slær samt inn stafinn sinn.
- Þegar Superwhisper er valið er slökkt á eigin halda-flýtilykli þess og eigin rofi þess settur á `Ctrl + Alt + Space`, sem heldur honum aðskildum frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við-flýtilykill þess er áfram tiltækur. Engin stilling á Superwhisper er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir upp talinnslátt áður en `Alt + Space` varð sjálfgefið gætir þú enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á talinnslætti. Agentaborðið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og borðið skaltu fjarlægja allar eldri talinnsláttarbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir þína eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valið bakendi sér um upptökuna og umritunina.

### Að bæta við öðru bakendi

Viðbótarbakendi geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll ef villa kemur upp. `stop` verður að heppnast þegar veitan er aðgerðarlaus eða ekki tiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veituna og kallar á `omarchy-dictation-use <backend>` eftir að uppsetningu lýkur með góðum árangri, sem stoppar fyrra bakendið og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults-valmyndinni í gegnum Omarchy-valmyndarviðbót til að kalla á það val.
- Valfrjáls skjáborðssamþætting getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
