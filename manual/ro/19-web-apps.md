# Aplicații web

O aplicație web este un site web în propria fereastră fără ramă, cu propria intrare în meniul Omarchy și în grila de aplicații și, dacă vrei, cu propria tastă rapidă. Se simte ca o aplicație, dar dedesubt se află browserul tău. Omarchy vine cu un set de astfel de aplicații și poți adăuga orice site.

## Adăugarea propriei aplicații

Adaugă o aplicație web folosind _Install > Web App_ din meniul Omarchy (`Super + Space`). Îți va cere numele aplicației, URL-ul aplicației și URL-ul pictogramei, dacă nu poate prelua pictograma de pe site. Poți găsi pictograme PNG grozave pentru multe aplicații web populare pe [Dashboard Icons](https://dashboardicons.com).

Va fi apoi accesibilă prin meniul Omarchy (`Super + Space`). Pentru a-i atribui o tastă rapidă sau pentru a schimba una dintre cele existente, mergi la _Setup > Keyboard > Keybindings_.

Dacă vrei să elimini o aplicație web, mergi pur și simplu la _Remove > Web App_ din meniul Omarchy.

Două lucruri de știut:

- Cel mai bine este să te autentifici în toate conturile folosind un browser obișnuit înainte de a folosi aplicațiile web. Fereastra fără ramă nu funcționează bine cu 1Password, așa că este mai ușor să fii deja autentificat.
- Când ești într-o aplicație web, poți copia URL-ul curent în clipboard folosind `Alt + Shift + L`.

## Aplicațiile web instalate implicit

| Aplicație web | Tastă rapidă | Ce este |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pentru un e-mail nou) | Un serviciu de e-mail care este o alternativă grozavă pentru oamenii sătui de Gmail, Outlook sau Apple Mail. Este creat de [37signals](https://37signals.com/), locul unde a apărut Omarchy |
| HEY Calendar | `Super + Shift + C` | Calendarul care vine cu HEY |
| [Basecamp](https://basecamp.com/) | Meniul Omarchy | Un serviciu de gestionare a proiectelor care ajută echipele mici să se miște mai repede, cu totul într-un singur loc în loc de un amestec de Trello, Slack, Asana, Notion sau orice altceva. Creat tot de 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Cel mai popular chatbot AI din lume |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbotul de la xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Unul dintre cele mai populare servicii de mesagerie din lume. Se deschide cu extensia WhatsApp Slim de la Omarchy, care îl face să urmeze tema ta și restrânge lista de conversații atunci când fereastra este îngustă |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Meniul Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pentru o postare nouă) | Acolo unde apar știrile de ultimă oră |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Cea mai populară platformă video din lume |
| [Netflix](https://www.netflix.com/) | Meniul Omarchy | Inclus la instalările noi |
| [Zoom](https://zoom.us/) | Meniul Omarchy | Cel mai popular sistem de videochat folosit în SUA. Omarchy încapsulează clientul web al Zoom, iar linkurile de întâlnire Zoom se deschid direct în el. Întâlnirile de 40 de minute pot fi organizate fără un cont plătit |
| [Discord](https://discord.com/) | Meniul Omarchy | Acolo unde își petrec timpul majoritatea comunităților de gaming și open source, inclusiv [propria comunitate Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) este și el o aplicație web, pe `Super + Shift + M`. Ediția pentru China înlocuiește serviciile care nu funcționează în China continentală cu unele locale; vezi [lansarea aplicațiilor](10-hotkeys.md#launching-apps).

## Aplicații Microsoft

Selectează _Install > Service > Microsoft_ pentru a adăuga Outlook, Word, Excel, PowerPoint, Teams și OneDrive ca aplicații web. Fiecare aplicație are propriul lansator și se deschide direct, folosind URL-urile comerciale Microsoft 365 și profilul tău de browser existent. Se deschid în aceleași ferestre fără ramă ca celelalte aplicații web ale Omarchy; nu instalează clientul separat Teams for Linux.

Elimină pachetul cu _Remove > Services > Microsoft_ sau elimină aplicații individuale cu _Remove > Web App_. Poți instala și doar aplicațiile pe care le vrei prin _Install > Web App_.

### Alte clouduri Microsoft și profiluri de lucru

Pentru un cloud guvernamental sau suveran, editează URL-ul de pe linia `Exec=` din lansatorul relevant de sub `~/.local/share/applications/`, precum `Microsoft Teams.desktop`, folosind URL-ul furnizat de organizația ta. Scrie orice `%` literal din acea linie ca `%%`. Modificările se aplică la următoarea lansare. Rularea din nou a programului de instalare a pachetului înlocuiește lansatoarele acestuia cu URL-urile implicite.

Pentru a păstra autentificările de la lucru separate, adaugă un director de date al browserului la linia `Exec=` a fiecărui lansator:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Înlocuiește directorul din exemplu cu o cale absolută la alegerea ta și folosește aceeași cale pentru toate cele șase lansatoare, pentru a partaja autentificările de la lucru între ele. Aplicațiile web folosesc browserul acceptat selectat de Omarchy, revenind la Chrome, apoi la Chromium, atunci când browserul implicit nu este acceptat.
