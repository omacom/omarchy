# Tīmekļa lietotnes

Tīmekļa lietotne ir vietne savā logā bez rāmja, ar savu ierakstu Omarchy izvēlnē un lietotņu režģī un, ja vēlies, ar savu karsto taustiņu. Tā šķiet kā lietotne, bet apakšā ir tavs pārlūks. Omarchy nāk ar vairāku šādu lietotņu komplektu, un tu vari pievienot jebkuru vietni.

## Savu lietotņu pievienošana

Pievieno tīmekļa lietotni, izmantojot _Instalēt > Tīmekļa lietotne_ Omarchy izvēlnē (`Super + Space`). Tā tev prasīs lietotnes nosaukumu, lietotnes URL un ikonas URL, ja nevarēs iegūt ikonu no pašas vietnes. Lieliskas PNG ikonas daudzām populārām tīmekļa lietotnēm vari iegūt vietnē [Dashboard Icons](https://dashboardicons.com).

Pēc tam tā būs pieejama Omarchy izvēlnē (`Super + Space`). Lai tai piešķirtu karsto taustiņu vai mainītu kādu no esošajiem, dodies uz _Iestatījumi > Tastatūra > Taustiņu saīsinājumi_.

Ja vēlies noņemt tīmekļa lietotni, vienkārši dodies uz _Noņemt > Tīmekļa lietotne_ Omarchy izvēlnē.

Divas lietas, kas jāzina:

- Vislabāk ir pieteikties visos savos kontos, izmantojot parastu pārlūku, pirms izmanto tīmekļa lietotnes. Logs bez rāmja labi nestrādā ar 1Password, tāpēc vieglāk ir jau būt pieteikušamies.
- Kad esi tīmekļa lietotnē, pašreizējo URL vari kopēt starpliktuvē, izmantojot `Alt + Shift + L`.

## Komplektā iekļautās tīmekļa lietotnes

| Tīmekļa lietotne | Karstais taustiņš | Kas tā ir |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` jaunam e-pastam) | E-pasta pakalpojums, kas ir lieliska alternatīva cilvēkiem, kuri noguruši no Gmail, Outlook vai Apple Mail. To izstrādā [37signals](https://37signals.com/), kur radās Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendārs, kas nāk kopā ar HEY |
| [Basecamp](https://basecamp.com/) | Omarchy izvēlne | Projekta pārvaldības pakalpojums, kas palīdz mazām komandām strādāt ātrāk, ar visu vienuviet Trello, Slack, Asana, Notion vai kā cita jucekļa vietā. Arī to izstrādā 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Populārākais AI čatbots pasaulē |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI čatbots |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Viens no populārākajiem ziņojumapmaiņas pakalpojumiem pasaulē. Tas atveras ar Omarchy WhatsApp Slim paplašinājumu, kas liek tam sekot tavai tēmai un sakļauj tērzēšanas sarakstu, kad logs ir šaurs |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy izvēlne | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` jaunai publikācijai) | Kur pirmās parādās ziņas |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Populārākā video platforma pasaulē |
| [Netflix](https://www.netflix.com/) | Omarchy izvēlne | Iekļauts jaunās instalācijās |
| [Zoom](https://zoom.us/) | Omarchy izvēlne | Populārākā video saziņas sistēma, ko izmanto ASV. Omarchy aptver Zoom tīmekļa klientu, un Zoom sapulču saites atveras tieši tajā. 40 minūšu sapulces var rīkot bez apmaksāta konta |
| [Discord](https://discord.com/) | Omarchy izvēlne | Kur pulcējas lielākā daļa spēļu un atvērtā koda kopienu, tostarp [paša Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) arī ir tīmekļa lietotne, ar `Super + Shift + M`. Ķīnas izdevums aizstāj pakalpojumus, kas nedarbojas kontinentālajā Ķīnā, ar vietējiem; skat. [lietotņu palaišana](10-hotkeys.md#launching-apps).

## Microsoft lietotnes

Izvēlies _Instalēt > Pakalpojums > Microsoft_, lai pievienotu Outlook, Word, Excel, PowerPoint, Teams un OneDrive kā tīmekļa lietotnes. Katrai lietotnei ir savs palaidējs un tā atveras tieši, izmantojot komerciālos Microsoft 365 URL un tavu esošo pārlūka profilu. Tās atveras tajos pašos logos bez rāmja kā citas Omarchy tīmekļa lietotnes; tās neinstalē atsevišķo Teams for Linux klientu.

Noņem komplektu ar _Noņemt > Pakalpojumi > Microsoft_ vai noņem atsevišķas lietotnes ar _Noņemt > Tīmekļa lietotne_. Tu vari arī instalēt tikai vajadzīgās lietotnes, izmantojot _Instalēt > Tīmekļa lietotne_.

### Citi Microsoft mākoņi un darba profili

Valdības vai suverēnam mākonim rediģē URL attiecīgā palaidēja `Exec=` rindā mapē `~/.local/share/applications/`, piemēram, `Microsoft Teams.desktop`, izmantojot tavas organizācijas norādīto URL. Jebkuru burtisku `%` šajā rindā raksti kā `%%`. Izmaiņas stājas spēkā nākamajā palaišanas reizē. Atkārtoti palaižot komplekta instalētāju, tā palaidēji tiek aizstāti ar noklusējuma URL.

Lai darba pieteikšanās datus turētu atsevišķi, pievieno pārlūka datu direktoriju katra palaidēja `Exec=` rindas beigās:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Aizstāj piemēra direktoriju ar absolūtu ceļu pēc savas izvēles un izmanto vienu un to pašu ceļu visiem sešiem palaidējiem, lai darba pieteikšanās būtu kopīga starp tiem. Tīmekļa lietotnes izmanto Omarchy atlasīto atbalstīto pārlūku, ja noklusējuma pārlūks netiek atbalstīts, atkāpjoties uz Chrome, pēc tam uz Chromium.
