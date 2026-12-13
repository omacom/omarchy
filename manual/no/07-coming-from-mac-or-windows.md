# Kommer du fra Mac eller Windows

Hvis du har brukt årevis på macOS eller Windows, vet fingrene dine hundre ting hjernen din har glemt at den noen gang lærte. Dette kapittelet er oversettelseslaget: hvor de instinktene hører hjemme i Omarchy. Selve funksjonene er grundig dekket andre steder. Dette er bare kartet.

### Super er sentrum for alt

All muskelhukommelsen du har bygget opp rundt Cmd eller Windows-tasten, overføres til én tast: Super. Det er Windows-tasten på et PC-tastatur, og den er ankeret for nesten alle hurtigtaster i Omarchy.

Refleksen din med Spotlight eller Raycast eller Start-menyen blir `Super + Space`. Det åpner Omarchy-menyen, som starter apper, endrer innstillinger, installerer programvare, tar skjermbilder og stort sett alt annet. Begynn å skrive for å filtrere. `Super + Alt + Space` viser alle apper i ett rutenett, slik Launchpad gjør. Se [vinduer og arbeidsområder](08-navigation.md).

### Ingen skrivebordsikoner, og dokken holder seg unna

Det er ingen ikoner å ordne på skrivebordet. Det finnes en dokk, men den skjuler seg så snart et arbeidsområde har et vindu, helt til du skyver pekeren til den kanten av skjermen (den nederste, med mindre du flytter den). Se [dokken](08-navigation.md#the-dock).

Apper starter fra en hurtigtast eller fra menyen: `Super + Return` for terminalen, `Super + Shift + Return` for nettleseren og `Super + K` for en liste over alt som er tilordnet.

Den ene faste delen av brukergrensesnittet er [topplinjen](09-the-top-bar.md), som dekker det menylinjen, systemstatusfeltet og Notification Center gjorde for deg før. Nesten alle widgeter på den gjør noe ved venstre-, høyre- og midtklikk.

### Vinduer plasserer seg selv

Det største tankespranget: Du drar ikke vinduer rundt eller fester dem til skjermhalvdeler. Åpne et vindu, og det tar hele skjermen. Åpne et til, og de deler den. Du fisker aldri et vindu fram fra under et annet, fordi vinduer ikke overlapper.

Når du virkelig trenger et flytende vindu, slår `Super + T` det aktive vinduet ut av flisleggingen (og tilbake). Men gi flisleggingen en reell sjanse først. Det er hjertet i det hele. [Vinduer og arbeidsområder](08-navigation.md) går gjennom det med deg.

Arbeidsområder vil føles kjente: De er macOS Spaces eller virtuelle skrivebord i Windows, bortsett fra at du faktisk kommer til å bruke dem, fordi `Super + 1/2/3/4` hopper rett til ett og `Super + Shift + 1/2/3/4` sender det aktive vinduet dit. Ingen animasjonsforsinkelse, bare umiddelbare hopp. Det betyr at du kanskje ikke engang trenger flere skjermer, hvis du var vant til det før.

### Kopier og lim inn bare fungerer

På Mac hadde du Cmd + C overalt. På Windows hadde du Ctrl + C overalt, unntatt terminalen, der det dreper programmet ditt. Omarchy gir deg `Super + C`, `Super + X` og `Super + V`, og de fungerer overalt, også i terminalen. Ingen egen refleks å lære for skallet.

Dere fra Windows: Utklippstavlehistorikken din fra Win + V bor på `Super + Ctrl + V`, og den rommer bilder så vel som tekst. Se [utklippstavle](11-unified-clipboard-history.md).

### Oversettelsestabellen

| Du strekker deg etter | I Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start-meny | `Super + Space`, Omarchy-menyen |
| AirDrop | LocalSend, via `Super + Ctrl + S`. Se [skrivebordsapper](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` eller `Print Screen`. Se [skjermbilder og opptak](14-screenshots-recording.md) |
| Del skjerm i en samtale | Start den fra samtalen, og velg deretter en skjerm, et vindu eller et område. Se [skjermdeling](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Skrivere og skannere | _Print Settings_ i apprutenettet (`Super + Alt + Space`). Se [hvordan legger jeg til en skriver?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Varselshistorikk på `Super + Shift + Alt + ,` |
| Time Machine (for systemet) | Automatiske [systemøyeblikksbilder](48-system-snapshots.md) ved hver oppdatering |
| App Store / nedlasting av et installasjonsprogram | _Install_ i menyen, eller `omarchy pkg add`. Se [andre pakker](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ i menyen, som redigerer enkle konfigurasjonsfiler. Se [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, på `Super + Shift + F`. Se [skrivebordsapper](20-guis.md#files) |
| Safari / Edge | Google Chrome på `Super + Shift + Return`; velg en annen under _Setup > Defaults > Browser_. Se [nettlesere](18-browsers.md) |
| Preview / Photos | Omaview for bilder, video og musikk, Document Viewer for PDF-er. Se [skrivebordsapper](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, på `Super + Shift + N`; velg en annen under _Setup > Defaults > Editor_ |

### Noen ting er faktisk annerledes

Mange innstillinger bor i tekstfiler du redigerer, ikke paneler du klikker deg gjennom. Det høres primitivt ut helt til du innser at det betyr at hver justering kan ses, kopieres til din neste maskin og legges i versjonskontroll. _Setup_-menyen slipper deg rett inn i riktig fil og starter det som må startes på nytt, når du er ferdig.

Oppdateringer kommer gjennom én kommando, _Update > Omarchy_, som oppdaterer selve Omarchy og hver pakke på systemet, og tar et øyeblikksbilde først. Ingen oppdateringsprogrammer per app som maser på deg i tide og utide. Se [oppdateringer](47-updates.md).

Programvare kommer fra en pakkebehandler, ikke fra nedlastede installasjonsprogrammer. Se [andre pakker](17-other-packages.md).

Og når du lukker et vindu, avsluttes appen faktisk. Det finnes ingen macOS-limbo der programmet fortsetter å kjøre uten vinduer. `Super + W` (eller `Super + Q`, hvis det er fingerminnet du kom med) betyr borte.

### På Mac-maskinvare

Omarchy kjører bra på Intel-Macer, og på M1-, M2- og M3-Macer med Omarchy for Apple Silicon. Se [Mac-støtte](05-mac-support.md). Og tastaturet er snilt mot deg: Omarchy tilordner ingenting på nytt, og Linux behandler Command-tasten som Super, så Super sitter akkurat der Cmd alltid var. Tommelen din vil ikke merke flyttingen.

### Gi det to uker

Instinktene overføres raskere enn du skulle tro. Skum gjennom kapittelet om [hurtigtaster](10-hotkeys.md) én gang, og når du står fast på en tilordning, trykk `Super + K`. Den viser deg alle sammen. Det er den eneste hurtigtasten du faktisk må lære utenat.
