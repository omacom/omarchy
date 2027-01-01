# Útdráttur texta og diktering

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr hverju sem er á skjánum, eða tala hann.

### Útdráttur texta

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir útdrátt texta. Tesseract, opinn OCR (textagreiningar) hugbúnaður, breytir því vali síðan fljótt í texta og setur hann á klippiborðið. Síðan ýtirðu bara á `Super + V` til að líma. Það er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, með restinni af [tökutólunum](14-screenshots-recording.md).

Þetta er mjög hjálplegt til að grípa heimilisföng úr fótum á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Diktering

Haltu `Right Alt` inni og talaðu, og dikteraði textinn birtist í virka innsláttarsvæðinu. Eða ýttu á `Alt + Space` til að byrja að diktera og aftur til að stoppa.

Tveir dikteringsbakendar (forritin sem umrita) eru studdir, og sömu flýtilyklar virka með báðum. Veldu einn í gegnum _Setup > Dictation > Engine_ í Omarchy-valmyndinni. Að velja bakenda setur hann upp ef þörf krefur og gerir hann sjálfgefinn fyrir dikteringu.

| Bakendi | Hvernig hann virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn í nýjum uppsetningum á öllum öðrum tungumálum, þar sem það að ýta á `Alt + Space` í fyrsta skipti setur hann upp (65MB niðurhal). Notar skýjavinnslu án niðurhals á líkönum fyrir notkun án nettengingar | Eiginn stillingagluggi þar sem þú velur skýja- eða staðbundna vinnslu. `omarchy update` heldur honum uppfærðum |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Sjálfgefinn í nýjum uppsetningum á arabísku, kínversku, hollensku, ensku, frönsku, þýsku, grísku, ítölsku, japönsku, kóresku, pólsku, portúgölsku, spænsku og víetnömsku, og hann heyrir sjálfur hvert þeirra þú talar. Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 430MB niðurhal, auk um 440MB á Intel Panther Lake, þar sem hann keyrir á NPU. Fjarlægir líka „um“ og falskar byrjanir | Ekkert þarf að setja upp. Hann skrifar allt í einu þegar þú stoppar, eða um leið og þú talar með _Setup > Dictation > Live_. Nöfn í glugganum sem þú dikterar í koma rétt út, því hann les gluggann á meðan þú talar, án þess að geyma eða senda neitt. Skráðu önnur nöfn og hugtök sem hann fær rangt undir _Setup > Dictation > Words_, eitt í hverri línu. Á meðan hann hlustar fer tónlist og myndbönd í hlé, hljóðnematákn birtist í efstu stikunni og ljómi fylgir rödd þinni eftir neðri brún gluggans |

Keyrðu `omarchy default dictation` til að sjá hvor er valinn.

Nokkur atriði um lyklana:

- `Right Alt` byrjar líka dikteringu þegar það er notað með öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því inni einu og sér í smástund til að diktera. AltGr ýtt með öðrum lykli skrifar enn stafinn sinn.
- Að velja Superwhisper gerir eigin halda-flýtilykil þess óvirkan og setur eigin kveikja/slökkva-lykil þess á `Ctrl + Alt + Space`, sem heldur honum aðskildum frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og flýtilykill þess til að hætta við er áfram tiltækur. Engin stilling Superwhisper er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir dikteringu upp áður en `Alt + Space` varð sjálfgefið gætirðu enn haft `F9` fyrir þrýsta-og-tala eða `Super + Ctrl + X` til að kveikja og slökkva á dikteringu. Umboðaspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri dikteringsbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og skriptur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valdi bakendinn sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Aðrir bakendar geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyranlega skrá sem heitir `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og svarar strax, með stöðukóða sem er ekki núll við bilun. `stop` verður að heppnast þegar veitandinn er aðgerðarlaus eða ótiltækur.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veitandann og kallar á `omarchy-dictation-use <backend>` eftir tekna uppsetningu, sem stoppar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við valmyndarfærslu undir `setup.dictation.engine` í gegnum viðbót við Omarchy-valmyndina til að kalla á þann veljara.
- Valfrjáls samþætting við skjáborð getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
