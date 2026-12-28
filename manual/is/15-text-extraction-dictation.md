# Textaútdráttur og talinnsláttur

Tvær leiðir til að fá texta án þess að slá hann inn: dragðu hann út úr hverju sem er á skjánum, eða talaðu hann.

### Textaútdráttur

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum til textaútdráttar. Tesseract, OCR-vél (textagreining) með opnum kóða, breytir því vali svo fljótt í texta og setur hann á klemmuspjaldið. Ýttu svo bara á `Super + V` til að líma. Þetta er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, ásamt hinum [tökutólunum](14-screenshots-recording.md).

Þetta nýtist mjög vel til að sækja heimilisföng úr fótum á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu hafi verið afritaður á klemmuspjaldið](images/text-extraction.webp)

### Talinnsláttur

Haltu `Right Alt` inni og talaðu, þá birtist inntalaði textinn í innsláttarsvæðinu sem er í fókus þegar þú sleppir. Eða ýttu á `Alt + Space` til að byrja að tala inn texta og aftur til að hætta.

Fjórir bakendar fyrir talinnslátt (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklarnir virka með þeim öllum. Veldu einn í gegnum _Setup > Defaults > Dictation_ í Omarchy-valmyndinni. Þegar þú velur bakenda setur það hann upp ef þörf krefur og gerir hann að sjálfgefnum bakenda fyrir talinnslátt.

| Bakendi | Hvernig hann virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn í nýjum uppsetningum, notar skýjavinnslu án þess að sækja líkön til notkunar án nettengingar | Eiginn stillingagluggi hans, þar sem þú velur vinnslu í skýi eða á staðnum. `omarchy update` heldur honum uppfærðum |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Keyrir alfarið á vélinni þinni, án reiknings eða bakgrunnsþjónustu. 420MB niðurhal. Fjarlægir líka „um“ og falskar byrjanir, aðeins á ensku | Ekkert þarf að setja upp. Á meðan hann hlustar birtist hljóðnemamerki í efstu stikunni og ljómi fylgir röddinni þinni eftir neðri brún gluggans |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Skiptu um líkan með `voxtype setup model`, og breyttu öðrum stillingum í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem `hex.service` notandaþjónustan | Opnaðu gluggann hans úr bakkamerkinu í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og breyta öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hvaða bakendi er valinn.

Nokkur atriði sem vert er að vita um lyklana:

- `Right Alt` byrjar líka talinnslátt þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein sem þú skiptir yfir í, haltu því inni einu og sér í smástund til að tala inn texta. AltGr ýtt samtímis öðrum lykli ritar enn stafinn sinn.
- Þegar þú velur Superwhisper verður eiginn halda-inni flýtilykill hans óvirkur og eiginn rofi hans stilltur á `Ctrl + Alt + Space`, svo hann haldist aðskilinn frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við flýtilykill hans er áfram tiltækur. Engin stilling á Superwhisper er nauðsynleg í `~/.config/hypr/`.
- Ef þú settir talinnslátt upp áður en `Alt + Space` varð sjálfgefið gætir þú enn verið með `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á talinnslætti. Umboðsmannaspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri bindingar fyrir talinnslátt undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og skriptur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valinn bakendi sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Auka bakendar geta samþæst án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá sem heitir `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll ef eitthvað mistekst. `stop` verður að heppnast þegar veitandinn er aðgerðarlaus eða ekki tiltækur.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veitandann og kallar á `omarchy-dictation-use <backend>` eftir að uppsetningu lýkur með góðum árangri, sem stöðvar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults-valmyndinni í gegnum viðbót við Omarchy-valmyndina til að kalla á þann veljara.
- Valfrjáls samþætting við skjáborðið getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
