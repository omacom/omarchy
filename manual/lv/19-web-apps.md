# Tīmekļa lietotnes

Tīmekļa lietotne ir vietne savā logā bez rāmja, ar savu ierakstu Omarchy izvēlnē un lietotņu režģī un, ja vēlies, ar savu karsto taustiņu. Tā šķiet kā lietotne, bet apakšā ir tavs pārlūks. Omarchy nāk ar vairāku šādu lietotņu kopu, un tu vari pievienot jebkuru vietni.

## Savu lietotņu pievienošana

Pievieno tīmekļa lietotni, izmantojot _Install > Web App_ Omarchy izvēlnē (`Super + Space`). Tā tev prasīs lietotnes nosaukumu, lietotnes URL un ikonas URL, ja nevarēs izgūt ikonu no pašas vietnes. Lieliskas PNG ikonas daudzām populārām tīmekļa lietotnēm vari iegūt vietnē [Dashboard Icons](https://dashboardicons.com).

Tā pēc tam būs pieejama Omarchy izvēlnē (`Super + Space`). Lai piešķirtu tai karsto taustiņu vai mainītu kādu no esošajiem, dodies uz _Setup > Keyboard > Keybindings_.

Ja vēlies noņemt tīmekļa lietotni, vienkārši dodies uz _Remove > Web App_ Omarchy izvēlnē.

Divas lietas, kas jāzina:

- Vislabāk ir ielogoties visos savos kontos ar parastu pārlūku, pirms lieto tīmekļa lietotnes. Logs bez rāmja labi nedarbojas ar 1Password, tāpēc ir vieglāk, ja jau esi ielogojies.
- Kad esi tīmekļa lietotnē, pašreizējo URL vari kopēt starpliktuvē ar `Alt + Shift + L`.

## Tīmekļa lietotnes, kas jau ir instalētas

| Tīmekļa lietotne | Karstais taustiņš | Kas tas ir |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` jaunam e-pastam) | E-pasta pakalpojums, kas ir lieliska alternatīva cilvēkiem, kuri noguruši no Gmail, Outlook vai Apple Mail. To izgatavo [37signals](https://37signals.com/), kur radās Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendārs, kas nāk komplektā ar HEY |
| [Basecamp](https://basecamp.com/) | Omarchy izvēlne | Projektu vadības pakalpojums, kas palīdz mazām komandām strādāt ātrāk, jo viss ir vienā vietā, nevis juceklis no Trello, Slack, Asana, Notion vai vēl kaut kā. Arī to izgatavo 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Populārākais AI čatbots pasaulē |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI čatbots |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Viens no populārākajiem ziņojumapmaiņas pakalpojumiem pasaulē. Tas atveras ar Omarchy WhatsApp Slim paplašinājumu, kas liek tam sekot tavai tēmai un sakļauj tērzēšanas sarakstu, kad logs ir šaurs |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` jaunam ierakstam) | Kur pirmās parādās ziņas |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Populārākā video platforma pasaulē |
| [Netflix](https://www.netflix.com/) | Omarchy izvēlne | Iekļauts jaunās instalācijās |
| [Zoom](https://zoom.us/) | Omarchy izvēlne | Populārākā videočata sistēma, ko lieto ASV. Omarchy ietver Zoom tīmekļa klientu, un Zoom sapulču saites atveras tieši tajā. 40 minūšu sapulces var rīkot bez maksas konta |
| [Discord](https://discord.com/) | Omarchy izvēlne | Kur uzturas lielākā daļa spēļu un atvērtā pirmkoda kopienu, tostarp [paša Omarchy kopiena](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) arī ir tīmekļa lietotne, ar `Super + Shift + M`. Ķīnas izdevums aizvieto pakalpojumus, kas kontinentālajā Ķīnā nedarbojas, ar vietējiem; sk. [lietotņu palaišanu](10-hotkeys.md#launching-apps).

## Google lietotnes

Jaunās instalācijās Omarchy izvēlnē ir _Google Services_ palaidējs. Atver to, un tā vietā parādās zemāk minētās tīmekļa lietotnes.

Izvēlies _Install > Service > Google_, lai kā tīmekļa lietotnes pievienotu Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets un Slides. Noņem komplektu ar _Remove > Service > Google_ vai noņem atsevišķas lietotnes ar _Remove > Web App_. _Remove > Preinstalls_ atstāj komplektu vietā.

Divām no tām ir karstie taustiņi, kas atver vietni neatkarīgi no tā, vai esi instalējis komplektu: `Super + Shift + Ctrl + G` pakalpojumam Messages un `Super + Shift + P` pakalpojumam Photos.

## Microsoft lietotnes

Izvēlies _Install > Service > Microsoft_, lai kā tīmekļa lietotnes pievienotu Outlook, Word, Excel, PowerPoint, Teams un OneDrive. Katrai lietotnei ir savs palaidējs, un tās atveras tieši, izmantojot komerciālos Microsoft 365 URL un tavu esošo pārlūka profilu. Tās atveras tajos pašos logos bez rāmja kā citas Omarchy tīmekļa lietotnes; tās neinstalē atsevišķo Teams for Linux klientu.

Noņem komplektu ar _Remove > Service > Microsoft_ vai noņem atsevišķas lietotnes ar _Remove > Web App_. Tu vari instalēt arī tikai tās lietotnes, kuras vēlies, izmantojot _Install > Web App_.

### Citi Microsoft mākoņi un darba profili

Valdības vai suverēna mākoņa gadījumā rediģē URL attiecīgā palaidēja `Exec=` rindā sadaļā `~/.local/share/applications/`, piemēram, `Microsoft Teams.desktop`, izmantojot URL, ko norādījusi tava organizācija. Jebkuru burtisku `%` šajā rindā raksti kā `%%`. Izmaiņas stājas spēkā nākamajā palaišanas reizē. Komplekta instalētāja atkārtota palaišana aizvieto tā palaidējus ar noklusējuma URL.

Lai darba pieteikšanās datus turētu atsevišķi, katra palaidēja `Exec=` rindai pievieno pārlūka datu direktoriju:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Piemēra direktoriju aizvieto ar absolūtu ceļu pēc savas izvēles un izmanto vienu un to pašu ceļu visiem sešiem palaidējiem, lai koplietotu darba pieteikšanās datus starp tiem. Tīmekļa lietotnes izmanto Omarchy izvēlēto atbalstīto pārlūku, un, ja noklusējuma pārlūks netiek atbalstīts, pāriet uz Chrome, pēc tam uz Chromium.
