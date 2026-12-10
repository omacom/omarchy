# Si vens de Mac o de Windows

Si has passat anys a macOS o a Windows, els teus dits saben un centenar de coses que el teu cervell ha oblidat que mai va aprendre. Aquest capítol és la capa de traducció: on van a parar aquests instints a Omarchy. Les funcions en si es tracten a fons en altres llocs. Això és només el mapa.

### Super és el centre de tot

Tota la memòria muscular que has construït al voltant de Cmd o de la tecla de Windows es transfereix a una sola tecla: Super. És la tecla de Windows en un teclat de PC, i és l'àncora de gairebé totes les dreceres de teclat d'Omarchy.

El teu reflex de Spotlight, de Raycast o del menú Inici es converteix en `Super + Space`. Això obre el menú d'Omarchy, que llança aplicacions, canvia la configuració, instal·la programari, captura la pantalla i pràcticament tota la resta. Comença a escriure per filtrar. `Super + Alt + Space` mostra totes les aplicacions en una sola graella, com fa Launchpad. Consulta [finestres i espais de treball](08-navigation.md).

### Sense icones a l'escriptori, i el dock no fa nosa

No hi ha icones per ordenar a l'escriptori. Hi ha un dock, però s'amaga quan un espai de treball té una finestra, fins que portes el punter a la seva vora de la pantalla (la inferior, llevat que el moguis). Consulta [el dock](08-navigation.md#the-dock).

Les aplicacions s'inicien amb una drecera de teclat o des del menú: `Super + Return` per al terminal, `Super + Shift + Return` per al navegador i `Super + K` per a una llista de tot el que hi ha assignat.

L'únic element persistent de la UI és [la barra superior](09-the-top-bar.md), que cobreix el que abans feien per tu la barra de menús, la safata del sistema i el Notification Center. Gairebé tots els widgets que conté fan alguna cosa amb el clic esquerre, dret i central.

### Les finestres es col·loquen soles

El canvi de mentalitat més gran: no arrossegues les finestres d'una banda a l'altra ni les enganxes a meitats de la pantalla. Obres una finestra i ocupa tota la pantalla. N'obres una segona i se la reparteixen. Mai has de pescar una finestra de sota d'una altra, perquè les finestres no se superposen.

Quan de debò necessites una finestra flotant, `Super + T` treu la finestra activa del mosaic (i la hi torna). Però primer dona una oportunitat real al mosaic. És el cor de tot plegat. [Finestres i espais de treball](08-navigation.md) t'hi acompanya pas a pas.

Els espais de treball et resultaran familiars: són els Spaces de macOS o els escriptoris virtuals de Windows, amb la diferència que aquests sí que els faràs servir, perquè `Super + 1/2/3/4` salta directament a un i `Super + Shift + 1/2/3/4` hi envia la finestra activa. Sense retard d'animació, només salts instantanis. Això vol dir que potser ni tan sols necessitaràs diversos monitors, si és que hi estaves acostumat abans.

### Copiar i enganxar funciona sense més

Al Mac tenies Cmd + C a tot arreu. A Windows tenies Ctrl + C a tot arreu, excepte al terminal, on mata el programa. Omarchy et dona `Super + C`, `Super + X` i `Super + V`, i funcionen a tot arreu, també al terminal. Cap reflex separat a aprendre per a la shell.

Si vens de Windows: el teu historial del porta-retalls de Win + V viu a `Super + Ctrl + V`, i guarda imatges a més de text. Consulta [porta-retalls](11-unified-clipboard-history.md).

### La taula de traducció

| El que busques | A Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menú Inici | `Super + Space`, el menú d'Omarchy |
| AirDrop | LocalSend, amb `Super + Ctrl + S`. Consulta [aplicacions d'escriptori](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` o `Print Screen`. Consulta [captures de pantalla i gravació](14-screenshots-recording.md) |
| Compartir la pantalla en una trucada | Inicia-ho des de la trucada i després tria una pantalla, una finestra o una regió. Consulta [compartir la pantalla](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Impressores i escàners | _Print Settings_ a la graella d'aplicacions (`Super + Alt + Space`). Consulta [com puc afegir una impressora?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Historial de notificacions amb `Super + Shift + Alt + ,` |
| Time Machine (per al sistema) | [Instantànies del sistema](48-system-snapshots.md) automàtiques a cada actualització |
| App Store / descarregar un instal·lador | _Install_ al menú, o `omarchy pkg add`. Consulta [altres paquets](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ al menú, que edita fitxers de configuració de text pla. Consulta [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, amb `Super + Shift + F`. Consulta [aplicacions d'escriptori](20-guis.md#files) |
| Safari / Edge | Google Chrome amb `Super + Shift + Return`; tria'n un altre a _Setup > Defaults > Browser_. Consulta [navegadors](18-browsers.md) |
| Preview / Photos | Omaview per a imatges, vídeo i música, Document Viewer per a PDF. Consulta [aplicacions d'escriptori](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, amb `Super + Shift + N`; tria'n un altre a _Setup > Defaults > Editor_ |

### Algunes coses sí que són diferents de debò

Molts ajustos viuen en fitxers de text que edites, no en panells on vas fent clic. Sembla primitiu fins que t'adones que això vol dir que cada retoc es pot veure, copiar a la teva propera màquina i posar sota control de versions. El menú _Setup_ et porta directe al fitxer correcte i reinicia tot el que calgui reiniciar quan has acabat.

Les actualitzacions arriben amb una sola ordre, _Update > Omarchy_, que actualitza el mateix Omarchy i tots els paquets del sistema, fent primer una instantània. Res d'actualitzadors per aplicació que et vinguin a empipar quan menys t'ho esperes. Consulta [actualitzacions](47-updates.md).

El programari ve d'un gestor de paquets, no d'instal·ladors descarregats. Consulta [altres paquets](17-other-packages.md).

I quan tanques una finestra, l'aplicació es tanca de debò. No hi ha aquell llimb de macOS on el programa continua funcionant sense cap finestra. `Super + W` (o `Super + Q`, si és aquesta la memòria que els teus dits portaven en arribar) vol dir que ja no hi és.

### En maquinari Mac

Omarchy funciona bé en Macs amb Intel, i en Macs M1, M2 i M3 amb Omarchy for Apple Silicon. Consulta [suport per a Mac](05-mac-support.md). I el teclat et tracta bé: Omarchy no reassigna res, i Linux tracta la tecla Command com a Super, de manera que Super queda just on sempre hi havia hagut Cmd. El teu polze no notarà el canvi.

### Dona-li dues setmanes

Els instints es transfereixen més de pressa del que et penses. Fes una ullada ràpida al capítol de [dreceres de teclat](10-hotkeys.md) una vegada, i sempre que et quedis en blanc amb una assignació, prem `Super + K`. Te les mostra totes. És l'única drecera de teclat que realment has de memoritzar.
