# Útdráttur texta og diktering

Tvær leiðir til að fá texta án þess að slá hann inn: draga hann út úr hverju sem er á skjánum, eða tala hann.

### Útdráttur texta

Ýttu á `Super + Ctrl + Print Screen` til að velja svæði á skjánum fyrir útdrátt texta. Tesseract, opinn OCR-vél (textagreiningarvél), breytir því vali síðan fljótt í texta og setur hann á klippiborðið. Síðan ýtir þú bara á `Super + V` til að líma. Þetta er líka undir _Trigger > Capture_ í Omarchy-valmyndinni, ásamt hinum [tökutólunum](14-screenshots-recording.md).

Þetta er mjög gagnlegt til að grípa heimilisföng úr fótum á myndum eða símanúmer sem eru felld inn í fyrirsagnir á vefsíðum.

![Tilkynning sem staðfestir að texti úr valinu var afritaður á klippiborðið](images/text-extraction.webp)

### Diktering

Haltu `Right Alt` inni og talaðu, og dikteraði textinn birtist í innsláttarsvæðinu sem er í fókus þegar þú sleppir. Eða ýttu á `Alt + Space` til að byrja að diktera og aftur til að hætta.

Þrír dikteringarbakendar (forritin sem sjá um umritunina) eru studdir, og sömu flýtilyklar virka með þeim öllum. Veldu einn í gegnum _Setup > Defaults > Dictation_ í Omarchy-valmyndinni. Þegar bakendi er valinn er hann settur upp ef þörf krefur og gerður að sjálfgefnum bakenda fyrir diktering.

| Bakendi | Hvernig hann virkar | Stillingar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Sjálfgefinn við nýjar uppsetningar, notar skýjavinnslu án þess að sækja líkön til notkunar án nettengingar | Eiginn stillingagluggi þar sem þú velur skýjavinnslu eða staðbundna vinnslu. Honum er haldið uppfærðum með `omarchy update` |
| [Voxtype](https://voxtype.io/) | Keyrir á vélinni þinni. Hleður inn grunnlíkani fyrir ensku sem tekur 150MB | Skiptu um líkan með `voxtype setup model`, og aðrar stillingar í `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Keyrir á vélinni þinni. Sækir tallíkan sitt við uppsetningu og keyrir sem notendaþjónustan `hex.service` | Opnaðu glugga þess af tákninu í bakkanum í efstu stikunni eða með því að keyra `hex` til að skipta um líkan og breyta öðrum stillingum |

Keyrðu `omarchy default dictation` til að sjá hver er valinn.

Nokkur atriði sem vert er að vita um lyklana:

- `Right Alt` byrjar líka diktering þegar það er notað ásamt öðrum breytilykli, svo notaðu `Left Alt` fyrir flýtilykla sem þurfa Alt.
- Á lyklaborðsuppsetningum þar sem `Right Alt` er AltGr, þar á meðal þegar slík uppsetning er ein þeirra sem þú skiptir yfir í, haltu því inni einu og sér í smástund til að diktera. AltGr ýtt ásamt öðrum lykli slær samt inn stafinn sinn.
- Þegar Superwhisper er valið er eiginn halda-flýtilykill þess gerður óvirkur og eiginn kveikja/slökkva-lykill þess settur á `Ctrl + Alt + Space`, sem heldur honum aðskildum frá upptökulyklum Omarchy. Superwhisper krefst að minnsta kosti eins eigin upptökuflýtilykils, og hætta-við-flýtilykill þess er áfram tiltækur. Engin stilling fyrir Superwhisper er þörf í `~/.config/hypr/`.
- Ef þú settir upp diktering áður en `Alt + Space` varð sjálfgefið gætir þú enn haft `F9` fyrir ýta-til-að-tala eða `Super + Ctrl + X` til að kveikja og slökkva á diktering. Umboðsmannaspjaldið notar líka `Super + Ctrl + X`. Til að losa þessa lykla fyrir forrit og spjaldið skaltu fjarlægja allar eldri dikteringarbindingar undir _Setup > Keyboard > Keybindings_.

Fyrir eigin flýtilykla og skriftur skaltu nota `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Valdi bakendinn sér um upptökuna og umritunina.

### Að bæta við öðrum bakenda

Hægt er að samþætta viðbótarbakenda án þess að breyta Omarchy:

- Útvegaðu keyrsluskrá að nafni `omarchy-dictation-<backend>` á `PATH` sem tekur við `start`, `stop` og `toggle` og skilar strax, með stöðu sem er ekki núll ef villa kemur upp. `stop` verður að heppnast þegar veitan er aðgerðarlaus eða ekki tiltæk.
- Útvegaðu `omarchy-install-dictation-<backend>` fyrir uppsetningu; `omarchy default dictation <backend>` ræsir hana. Hún stillir veituna og kallar á `omarchy-dictation-use <backend>` eftir að uppsetning heppnast, sem stöðvar fyrri bakendann og vistar valið.
- Nöfn bakenda nota lágstafi, tölustafi og bandstrik.
- Bættu við færslu í Defaults-valmyndina í gegnum viðbót við Omarchy-valmyndina til að kalla á það val.
- Valfrjáls samþætting við skjáborðið getur verið í `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
