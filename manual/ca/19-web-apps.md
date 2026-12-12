# Aplicacions web

Una aplicació web és un lloc web en la seva pròpia finestra sense marc, amb la seva pròpia entrada al menú i a la graella d'aplicacions d'Omarchy i, si vols, la seva pròpia drecera de teclat. Sembla una aplicació, però per sota hi ha el teu navegador. Omarchy en porta un conjunt, i hi pots afegir qualsevol lloc.

## Afegeix-ne una de pròpia

Afegeix una aplicació web amb _Instal·la > Aplicació web_ al menú d'Omarchy (`Super + Space`). Et demanarà el nom de l'aplicació, l'URL de l'aplicació i l'URL de la icona, si no pot recuperar la icona del lloc mateix. Pots aconseguir icones PNG genials per a moltes aplicacions web populars a [Dashboard Icons](https://dashboardicons.com).

Després hi podràs accedir a través del menú d'Omarchy (`Super + Space`). Per donar-li una drecera de teclat, o canviar-ne una de les existents, vés a _Configuració > Teclat > Dreceres de teclat_.

Si vols eliminar una aplicació web, vés simplement a _Elimina > Aplicació web_ al menú d'Omarchy.

Dues coses a tenir en compte:

- És millor que iniciïs sessió a tots els teus comptes amb un navegador normal abans de fer servir les aplicacions web. La finestra sense marc no funciona bé amb 1Password, així que és més fàcil si ja has iniciat sessió.
- Quan ets en una aplicació web, pots copiar l'URL actual al porta-retalls amb `Alt + Shift + L`.

## Les aplicacions web que venen instal·lades

| Aplicació web | Drecera de teclat | Què és |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` per a un correu electrònic nou) | Un servei de correu electrònic que és una gran alternativa per a la gent cansada de Gmail, Outlook o Apple Mail. El fa [37signals](https://37signals.com/), on es va originar Omarchy |
| HEY Calendar | `Super + Shift + C` | El calendari que ve amb HEY |
| [Basecamp](https://basecamp.com/) | Menú d'Omarchy | Un servei de gestió de projectes que ajuda els equips petits a anar més de pressa, amb tot en un sol lloc en comptes d'una barreja de Trello, Slack, Asana, Notion o el que sigui. També el fa 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | El bot de xat d'IA més popular del món |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | El bot de xat de xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Un dels serveis de missatgeria més populars del món. S'obre amb l'extensió WhatsApp Slim d'Omarchy, que fa que segueixi el teu tema i contrau la llista de xats quan la finestra és estreta |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menú d'Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` per a una publicació nova) | On esclaten les notícies |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La plataforma de vídeo més popular del món |
| [Netflix](https://www.netflix.com/) | Menú d'Omarchy | Inclòs en les instal·lacions noves |
| [Zoom](https://zoom.us/) | Menú d'Omarchy | El sistema de videotrucades més popular fet servir als EUA. Omarchy encapsula el client web de Zoom, i els enllaços de reunions de Zoom s'hi obren directament. Es poden fer reunions de 40 minuts sense un compte de pagament |
| [Discord](https://discord.com/) | Menú d'Omarchy | On es reuneix la majoria de comunitats de videojocs i de codi obert, inclosa [la pròpia d'Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) també és una aplicació web, amb `Super + Shift + M`. L'edició de la Xina canvia els serveis que no funcionen a la Xina continental per uns de locals; vegeu [iniciar aplicacions](10-hotkeys.md#launching-apps).

## Aplicacions de Microsoft

Selecciona _Instal·la > Servei > Microsoft_ per afegir Outlook, Word, Excel, PowerPoint, Teams i OneDrive com a aplicacions web. Cada aplicació té el seu propi llançador i s'obre directament, amb els URL comercials de Microsoft 365 i el teu perfil de navegador existent. S'obren a les mateixes finestres sense marc que les altres aplicacions web d'Omarchy; no instal·len el client separat Teams for Linux.

Elimina el paquet amb _Elimina > Serveis > Microsoft_, o elimina aplicacions individuals amb _Elimina > Aplicació web_. També pots instal·lar només les aplicacions que vulguis amb _Instal·la > Aplicació web_.

### Altres núvols de Microsoft i perfils de feina

Per a un núvol governamental o sobirà, edita l'URL de la línia `Exec=` al llançador corresponent, a `~/.local/share/applications/`, com ara `Microsoft Teams.desktop`, fent servir l'URL que t'hagi facilitat la teva organització. Escriu qualsevol `%` literal en aquesta línia com a `%%`. Els canvis s'aplicaran la propera vegada que s'iniciï. Si tornes a executar l'instal·lador del paquet, substituirà els seus llançadors pels URL per defecte.

Per mantenir separats els inicis de sessió de la feina, afegeix un directori de dades del navegador a la línia `Exec=` de cada llançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitueix el directori d'exemple per un camí absolut que triïs i fes servir el mateix camí per als sis llançadors per compartir entre ells els inicis de sessió de la feina. Les aplicacions web fan servir el navegador compatible seleccionat d'Omarchy i, si el navegador per defecte no és compatible, recorren a Chrome i després a Chromium.
