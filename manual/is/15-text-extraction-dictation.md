# Textaútdráttur og talinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr hverju sem er á skjánum, eða tala hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir textaútdrátt. Tesseract, opinn OCR (textagreiningar) hugbúnaður, breytir síðan valinu fljótt í texta og setur hann á klemmuspjaldið. Síðan ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Trigger > Capture_ í Omarchy valmyndinni, með restinni af [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að ná í heimilisföng úr myndfótum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klemmuspjaldið](images/text-extraction.webp)

### Talinnsláttur

Haltu `Right Alt` inni og talaðu, og inntalaði textinn birtist í virka innsláttarsvæðinu. Eða ýttu á `Alt + Space` til að byrja að tala inn og aftur til að hætta.

Fjögur talinnsláttarbakendi (forritin sem sjá um umritunina) eru studd, og sömu flýtilyklarnir virka með þeim öllum. Veldu eitt í gegnum _Setup > Dictation > Engine_ í Omarchy valmyndinni. Þegar bakendi er valið er það sett upp ef þörf krefur og gert að sjálfgefnu fyrir talinnslátt.

| Bakendi | Hvernig það virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefið á nýjum uppsetningum á öllum öðrum tungumálum, notar skýjavinnslu án niðurhals á líkönum fyrir notkun án nettengingar | Eiginn stillingagluggi þess, þar sem þú velur skýja- eða staðbundna vinnslu. Því er haldið uppfærðu með `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefið á nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og það heyrir sjálft hver þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem það keyrir á NPU. Fjarlægir líka „um“ og falskar byrjanir | Ekkert að setja upp. Það slær allt inn í einu þegar þú hættir, eða um leið og þú talar með _Setup > Dictation > Live_. Listaðu nöfn og hugtök sem það fær rangt undir _Setup > Dictation > Words_, eitt á línu. Á meðan það hlustar stöðvast tónlist og myndbönd, hljóðnematákn birtist í efstu stikunni og ljómi fylgir röddinni þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður grunnensku líkani sem tekur 150MB | Breyttu líkaninu með `voxtype setup model`, og öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem `hex.service` notendaþjónustan | Opnaðu glugga þess úr bakkatákninu í efstu stikunni eða með því að keyra `hex` til að breyta líkaninu og öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hvaða eitt er valið.

Nokkur atriði sem gott er að vita um lyklana:

- `Right Alt` byrjar líka talinnslátt þegar það er notað með öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því inni eitt og sér í smástund til að tala inn. AltGr ýtt með öðrum lykli slær samt inn stafinn sinn.
- Að velja Superwhisper slekkur á eigin halda-inni flýtilykli þess og setur eigin víxillykil þess á `Ctrl + Alt + Space`, og heldur honum aðskildum frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við flýtilykill þess er áfram tiltækur. Engin Superwhisper stilling er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir upp talinnslátt áður en `Alt + Space` varð sjálfgefið, gætir þú enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að víxla talinnslætti. Umboðaspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri talinnsláttarbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og forskriftir skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valið bakendi sér um upptökuna og umritunina.

### Að bæta við öðru bakendi

Viðbótarbakendi geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá með nafninu `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll við bilun. `stop` verður að heppnast þegar veitandinn er aðgerðalaus eða ekki tiltækur.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veitandann og kallar á `omarchy-dictation-use <backend>` eftir vel heppnaða uppsetningu, sem stöðvar fyrra bakendið og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við valmyndarfærslu undir `setup.dictation.engine` í gegnum Omarchy valmyndarviðbót til að kalla á það val.
- Valfrjáls skjáborðssamþætting getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
