# Tīmekļa lietotnes

Tīmekļa lietotne ir vietne savā logā bez rāmja, ar savu ierakstu Omarchy izvēlnē un lietotņu režģī un, ja vēlies, arī ar savu karsto taustiņu. Tā šķiet kā lietotne, bet apakšā ir tavs pārlūks. Omarchy nāk ar vairāku šādu lietotņu kopumu, un tu vari pievienot jebkuru vietni.

## Pievieno savas

Pievieno tīmekļa lietotni, izmantojot _Install > Web App_ Omarchy izvēlnē (`Super + Space`). Tā tev prasīs lietotnes nosaukumu, lietotnes URL un ikonas URL, ja tā nevar izgūt ikonu no pašas vietnes. Daudzām populārām tīmekļa lietotnēm lieliskas PNG ikonas vari atrast vietnē [Dashboard Icons](https://dashboardicons.com).

Pēc tam tai varēsi piekļūt Omarchy izvēlnē (`Super + Space`). Lai piešķirtu tai karsto taustiņu vai mainītu kādu no esošajiem, dodies uz _Setup > Keyboard > Keybindings_.

Ja vēlies noņemt tīmekļa lietotni, vienkārši dodies uz _Remove > Web App_ Omarchy izvēlnē.

Divas lietas, kas jāzina:

- Vislabāk ir pieteikties visos savos kontos, izmantojot parastu pārlūku, pirms lieto tīmekļa lietotnes. Logs bez rāmja labi nedarbojas ar 1Password, tāpēc ir vieglāk, ja jau esi pieteicies.
- Kad esi tīmekļa lietotnē, pašreizējo URL vari kopēt starpliktuvē, izmantojot `Alt + Shift + L`.

## Tīmekļa lietotnes, kas nāk instalētas

| Tīmekļa lietotne | Karstais taustiņš | Kas tā ir |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-pasts | `Super + Shift + E` (`Super + Shift + Alt + E` jaunam e-pastam) | E-pasta pakalpojums, kas ir lieliska alternatīva cilvēkiem, kuri ir noguruši no Gmail, Outlook vai Apple Mail. To ir izveidojis [37signals](https://37signals.com/), kur radās Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendārs, kas nāk kopā ar HEY |
| [Basecamp](https://basecamp.com/) | Omarchy izvēlne | Projektu pārvaldības pakalpojums, kas palīdz mazām komandām strādāt ātrāk, jo viss ir vienuviet, nevis Trello, Slack, Asana, Notion vai kā cita juceklis. Arī to ir izveidojis 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Populārākais AI tērzēšanas bots pasaulē |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI tērzēšanas bots |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Viens no populārākajiem ziņojumapmaiņas pakalpojumiem pasaulē. Tas atveras ar Omarchy WhatsApp Slim paplašinājumu, kas liek tam sekot tavai tēmai un sakļauj tērzēšanas sarakstu, kad logs ir šaurs |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy izvēlne | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` jaunam ierakstam) | Vieta, kur parādās jaunākās ziņas |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Populārākā video platforma pasaulē |
| [Netflix](https://www.netflix.com/) | Omarchy izvēlne | Iekļauts jaunās instalācijās |
| [Zoom](https://zoom.us/) | Omarchy izvēlne | Populārākā video tērzēšanas sistēma, ko izmanto ASV. Omarchy aptver Zoom tīmekļa klientu, un Zoom sapulču saites atveras tieši tajā. 40 minūšu sapulces var rīkot bez maksas konta |
| [Discord](https://discord.com/) | Omarchy izvēlne | Vieta, kur uzturas lielākā daļa spēļu un atvērtā pirmkoda kopienu, tostarp [paša Omarchy kopiena](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) arī ir tīmekļa lietotne — ar `Super + Shift + M`. Ķīnas izdevumā pakalpojumi, kas nedarbojas kontinentālajā Ķīnā, ir aizstāti ar vietējiem; sk. [lietotņu palaišanu](10-hotkeys.md#launching-apps).

## Microsoft lietotnes

Izvēlies _Install > Service > Microsoft_, lai pievienotu Outlook, Word, Excel, PowerPoint, Teams un OneDrive kā tīmekļa lietotnes. Katrai lietotnei ir savs palaidējs, un tā atveras tieši, izmantojot komerciālos Microsoft 365 URL un tavu esošo pārlūka profilu. Tās atveras tajos pašos logos bez rāmja kā citas Omarchy tīmekļa lietotnes; tās neinstalē atsevišķo Teams for Linux klientu.

Noņem paketi ar _Remove > Service > Microsoft_ vai noņem atsevišķas lietotnes ar _Remove > Web App_. Tu vari arī instalēt tikai tās lietotnes, kuras vēlies, izmantojot _Install > Web App_.

### Citi Microsoft mākoņi un darba profili

Valdības vai suverēnam mākonim rediģē URL rindā `Exec=` attiecīgajā palaidējā mapē `~/.local/share/applications/`, piemēram, `Microsoft Teams.desktop`, izmantojot tavas organizācijas nodrošināto URL. Jebkuru burtisku `%` šajā rindā raksti kā `%%`. Izmaiņas stājas spēkā nākamajā palaišanas reizē. Paketes instalētāja atkārtota palaišana aizstāj tā palaidējus ar noklusējuma URL.

Lai darba pieteikšanās datus turētu atsevišķi, katra palaidēja rindai `Exec=` pievieno pārlūka datu direktoriju:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Aizstāj piemēra direktoriju ar absolūtu ceļu pēc savas izvēles un izmanto vienu un to pašu ceļu visiem sešiem palaidējiem, lai koplietotu darba pieteikšanās datus starp tiem. Tīmekļa lietotnes izmanto Omarchy atlasīto atbalstīto pārlūku, un, ja noklusējuma pārlūks netiek atbalstīts, tās pāriet uz Chrome, pēc tam uz Chromium.
