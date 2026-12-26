# Aplicacions web

Una aplicació web és un lloc web en la seva pròpia finestra sense marc, amb la seva pròpia entrada al menú d'Omarchy i a la graella d'aplicacions i, si vols, la seva pròpia drecera. Sembla una aplicació, però a sota hi ha el teu navegador. Omarchy en porta un conjunt de sèrie, i hi pots afegir qualsevol lloc.

## Afegeix les teves pròpies

Afegeix una aplicació web amb _Instal·la > Aplicació web_ al menú d'Omarchy (`Super + Space`). Et demanarà el nom de l'aplicació, l'URL de l'aplicació i l'URL de la icona, si no pot obtenir la icona del lloc mateix. Pots trobar icones PNG fantàstiques per a moltes aplicacions web populars a [Dashboard Icons](https://dashboardicons.com).

Després hi podràs accedir des del menú d'Omarchy (`Super + Space`). Per assignar-li una drecera, o canviar-ne una de les existents, ves a _Configuració > Teclat > Assignacions de tecles_.

Si vols eliminar una aplicació web, ves simplement a _Elimina > Aplicació web_ al menú d'Omarchy.

Dues coses que has de saber:

- És millor que iniciïs sessió a tots els teus comptes amb un navegador normal abans d'utilitzar les aplicacions web. La finestra sense marc no funciona bé amb 1Password, així que és més fàcil si ja has iniciat sessió.
- Quan ets en una aplicació web, pots copiar l'URL actual al porta-retalls amb `Alt + Shift + L`.

## Les aplicacions web que vénen instal·lades

| Aplicació web | Drecera | Què és |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Correu electrònic | `Super + Shift + E` (`Super + Shift + Alt + E` per a un correu electrònic nou) | Un servei de correu electrònic que és una gran alternativa per a qui està cansat de Gmail, Outlook o Apple Mail. L'ha creat [37signals](https://37signals.com/), on va néixer Omarchy |
| HEY Calendar | `Super + Shift + C` | El calendari que ve amb HEY |
| [Basecamp](https://basecamp.com/) | Menú d'Omarchy | Un servei de gestió de projectes que ajuda els equips petits a anar més de pressa, amb tot en un sol lloc en comptes d'una barreja de Trello, Slack, Asana, Notion o el que sigui. També l'ha creat 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | El xatbot d'IA més popular del món |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | El xatbot de xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Un dels serveis de missatgeria més populars del món. S'obre amb l'extensió WhatsApp Slim d'Omarchy, que fa que segueixi el teu tema i contrau la llista de xats quan la finestra és estreta |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` per a una publicació nova) | On esclaten les notícies |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La plataforma de vídeo més popular del món |
| [Netflix](https://www.netflix.com/) | Menú d'Omarchy | Inclòs a les instal·lacions noves |
| [Zoom](https://zoom.us/) | Menú d'Omarchy | El sistema de videoxat més popular als EUA. Omarchy encapsula el client web de Zoom, i els enllaços de reunió de Zoom s'hi obren directament. Es poden fer reunions de 40 minuts sense un compte de pagament |
| [Discord](https://discord.com/) | Menú d'Omarchy | On es reuneixen la majoria de comunitats de videojocs i de codi obert, inclosa [la pròpia d'Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) també és una aplicació web, amb `Super + Shift + M`. L'edició de la Xina substitueix els serveis que no funcionen a la Xina continental per serveis locals; vegeu [iniciar aplicacions](10-hotkeys.md#launching-apps).

## Aplicacions de Google

Les instal·lacions noves porten un llançador de _Google Services_ al menú d'Omarchy. Quan l'obris, serà substituït per les aplicacions web de sota.

Selecciona _Instal·la > Servei > Google_ per afegir Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets i Slides com a aplicacions web. Elimina el paquet amb _Elimina > Servei > Google_, o elimina aplicacions individuals amb _Elimina > Aplicació web_. _Elimina > Preinstal·lades_ deixa el paquet al seu lloc.

Dues d'elles tenen dreceres, que obren el lloc tant si has instal·lat el paquet com si no: `Super + Shift + Ctrl + G` per a Messages i `Super + Shift + P` per a Photos.

## Aplicacions de Microsoft

Selecciona _Instal·la > Servei > Microsoft_ per afegir Outlook, Word, Excel, PowerPoint, Teams i OneDrive com a aplicacions web. Cada aplicació té el seu propi llançador i s'obre directament, amb els URL comercials de Microsoft 365 i el teu perfil de navegador existent. S'obren a les mateixes finestres sense marc que les altres aplicacions web d'Omarchy; no instal·len el client separat de Teams for Linux.

Elimina el paquet amb _Elimina > Servei > Microsoft_, o elimina aplicacions individuals amb _Elimina > Aplicació web_. També pots instal·lar només les aplicacions que vulguis amb _Instal·la > Aplicació web_.

### Altres núvols de Microsoft i perfils de feina

Per a un núvol governamental o sobirà, edita l'URL de la línia `Exec=` al llançador corresponent de `~/.local/share/applications/`, com ara `Microsoft Teams.desktop`, amb l'URL que t'hagi proporcionat la teva organització. Escriu qualsevol `%` literal d'aquesta línia com a `%%`. Els canvis s'aplicaran la propera vegada que s'iniciï. Si tornes a executar l'instal·lador del paquet, els seus llançadors seran substituïts pels URL per defecte.

Per mantenir separades les sessions de feina, afegeix un directori de dades del navegador a la línia `Exec=` de cada llançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitueix el directori d'exemple per una ruta absoluta que triïs tu i utilitza la mateixa ruta per als sis llançadors per compartir entre ells les sessions de feina. Les aplicacions web utilitzen el navegador compatible seleccionat d'Omarchy i, si el navegador per defecte no és compatible, recorren a Chrome i després a Chromium.
