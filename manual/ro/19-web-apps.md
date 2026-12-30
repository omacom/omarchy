# Aplicații web

O aplicație web este un site web în propria fereastră fără ramă, cu propria intrare în meniul Omarchy și în grila de aplicații și, dacă vrei, cu propria tastă rapidă. Pare o aplicație, dar dedesubt este browserul tău. Omarchy vine cu un set de astfel de aplicații și poți adăuga orice site.

## Adăugarea propriei aplicații

Adaugă o aplicație web folosind _Install > Web App_ din meniul Omarchy (`Super + Space`). Îți va cere numele aplicației, URL-ul aplicației și URL-ul pictogramei, dacă nu poate prelua pictograma chiar de pe site. Poți obține pictograme PNG excelente pentru multe aplicații web populare de pe [Dashboard Icons](https://dashboardicons.com).

Va fi apoi accesibilă prin meniul Omarchy (`Super + Space`). Pentru a-i atribui o tastă rapidă sau a schimba una dintre cele existente, mergi la _Setup > Keyboard > Keybindings_.

Dacă vrei să elimini o aplicație web, mergi pur și simplu la _Remove > Web App_ în meniul Omarchy.

Două lucruri pe care trebuie să le știi:

- Cel mai bine este să te autentifici în toate conturile folosind un browser obișnuit înainte să folosești aplicațiile web. Fereastra fără ramă nu funcționează bine cu 1Password, așa că este mai ușor să fii deja autentificat.
- Când ești într-o aplicație web, poți copia URL-ul curent în clipboard folosind `Alt + Shift + L`.

## Aplicațiile web instalate implicit

| Aplicație web | Tastă rapidă | Ce este |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pentru un e-mail nou) | Un serviciu de e-mail care este o alternativă excelentă pentru cei sătui de Gmail, Outlook sau Apple Mail. Este creat de [37signals](https://37signals.com/), de unde a pornit Omarchy |
| HEY Calendar | `Super + Shift + C` | Calendarul care vine cu HEY |
| [Basecamp](https://basecamp.com/) | Meniul Omarchy | Un serviciu de gestionare a proiectelor care ajută echipele mici să avanseze mai repede, cu totul într-un singur loc, în loc de un amestec haotic de Trello, Slack, Asana, Notion sau orice altceva. Creat tot de 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Cel mai popular chatbot AI din lume |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbotul xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Unul dintre cele mai populare servicii de mesagerie din lume. Se deschide cu extensia WhatsApp Slim de la Omarchy, care îl face să urmeze tema ta și restrânge lista de conversații când fereastra este îngustă |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pentru o postare nouă) | Acolo unde știrile apar prima dată |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Cea mai populară platformă video din lume |
| [Netflix](https://www.netflix.com/) | Meniul Omarchy | Inclus la instalările noi |
| [Zoom](https://zoom.us/) | Meniul Omarchy | Cel mai popular sistem de apeluri video folosit în SUA. Omarchy încorporează clientul web Zoom, iar linkurile către întâlnirile Zoom se deschid direct în el. Întâlnirile de 40 de minute pot fi ținute fără un cont plătit |
| [Discord](https://discord.com/) | Meniul Omarchy | Acolo unde își petrec timpul majoritatea comunităților de gaming și open source, inclusiv [cea a Omarchy însăși](https://discord.gg/tXFUdasqhY) |

Și [Spotify](22-commercial-apps-services.md#spotify) este o aplicație web, pe `Super + Shift + M`. Ediția pentru China înlocuiește serviciile care nu funcționează în China continentală cu unele locale; vezi [lansarea aplicațiilor](10-hotkeys.md#launching-apps).

## Aplicații Google

Instalările noi vin cu un lansator _Google Services_ în meniul Omarchy. Deschide-l și va fi înlocuit de aplicațiile web de mai jos.

Selectează _Install > Service > Google_ pentru a adăuga Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets și Slides ca aplicații web. Elimină pachetul cu _Remove > Service > Google_ sau elimină aplicații individuale cu _Remove > Web App_. _Remove > Preinstalls_ lasă pachetul pe loc.

Două dintre ele au taste rapide, care deschid site-ul indiferent dacă ai instalat sau nu pachetul: `Super + Shift + Ctrl + G` pentru Messages și `Super + Shift + P` pentru Photos.

## Aplicații Microsoft

Selectează _Install > Service > Microsoft_ pentru a adăuga Outlook, Word, Excel, PowerPoint, Teams și OneDrive ca aplicații web. Fiecare aplicație are propriul lansator și se deschide direct, folosind URL-urile comerciale Microsoft 365 și profilul tău de browser existent. Se deschid în aceleași ferestre fără ramă ca celelalte aplicații web Omarchy; nu instalează clientul separat Teams for Linux.

Elimină pachetul cu _Remove > Service > Microsoft_ sau elimină aplicații individuale cu _Remove > Web App_. Poți, de asemenea, instala doar aplicațiile pe care le vrei prin _Install > Web App_.

### Alte clouduri Microsoft și profiluri de lucru

Pentru un cloud guvernamental sau suveran, editează URL-ul de pe linia `Exec=` din lansatorul relevant de sub `~/.local/share/applications/`, cum ar fi `Microsoft Teams.desktop`, folosind URL-ul furnizat de organizația ta. Scrie orice `%` literal de pe acea linie ca `%%`. Modificările se aplică la următoarea lansare. Rularea din nou a programului de instalare a pachetului înlocuiește lansatoarele sale cu URL-urile implicite.

Pentru a păstra separat autentificările de lucru, adaugă un director de date al browserului la linia `Exec=` a fiecărui lansator:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Înlocuiește directorul din exemplu cu o cale absolută la alegerea ta și folosește aceeași cale pentru toate cele șase lansatoare, pentru a partaja autentificările de lucru între ele. Aplicațiile web folosesc browserul acceptat selectat de Omarchy, revenind la Chrome, apoi la Chromium, atunci când browserul implicit nu este acceptat.
