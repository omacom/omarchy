# Kommer du från Mac eller Windows

Om du har tillbringat år med macOS eller Windows kan dina fingrar hundra saker som din hjärna har glömt att den någonsin lärde sig. Det här kapitlet är översättningslagret: var de instinkterna tar vägen i Omarchy. Själva funktionerna behandlas på djupet på andra håll. Det här är bara kartan.

### Super är centrum för allt

Allt muskelminne du har byggt upp kring Cmd eller Windows-tangenten överförs till en enda tangent: Super. Det är Windows-tangenten på ett PC-tangentbord, och den är ankaret för nästan varje snabbtangent i Omarchy.

Din reflex för Spotlight eller Raycast eller Start-menyn blir `Super + Space`. Det öppnar Omarchy-menyn, som startar appar, ändrar inställningar, installerar programvara, tar skärmbilder och gör ungefär allt annat. Börja skriva för att filtrera. `Super + Alt + Space` visar varje app i ett enda rutnät, på samma sätt som Launchpad gör. Se [fönster och arbetsytor](08-navigation.md).

### Inga skrivbordsikoner, och dockan håller sig undan

Det finns inga ikoner att ordna på skrivbordet. Det finns en docka, men den döljer sig så snart en arbetsyta har ett fönster, tills du för pekaren till dess kant av skärmen (den nedre, om du inte flyttar den). Se [dockan](08-navigation.md#the-dock).

Appar startas från en snabbtangent eller från menyn: `Super + Return` för terminalen, `Super + Shift + Return` för webbläsaren och `Super + K` för en lista över allt som är mappat.

Den enda bestående delen av gränssnittet är [den övre panelen](09-the-top-bar.md), som täcker det som menyraden, systemfältet och Notiscenter gjorde för dig tidigare. Nästan varje widget på den gör något vid vänster-, höger- och mittenklick.

### Fönster placerar sig själva

Det största tankeskiftet: du drar inte runt fönster eller fäster dem vid skärmhalvor. Öppna ett fönster och det tar hela skärmen. Öppna ett andra och de delar på den. Du behöver aldrig fiska fram ett fönster under ett annat, eftersom fönster inte överlappar varandra.

När du verkligen behöver ett flytande fönster växlar `Super + T` ut det aktiva fönstret ur rutläggningen (och tillbaka). Men ge rutläggningen en verklig chans först. Den är hjärtat i alltihop. [Fönster och arbetsytor](08-navigation.md) går igenom det med dig.

Arbetsytor kommer att kännas bekanta: de är macOS Spaces eller virtuella skrivbord i Windows, förutom att du faktiskt kommer att använda dem, eftersom `Super + 1/2/3/4` hoppar direkt till en och `Super + Shift + 1/2/3/4` skickar det aktiva fönstret dit. Ingen animationsfördröjning, bara omedelbara hopp. Det betyder att du kanske inte ens behöver flera skärmar, om du var van vid det tidigare.

### Kopiera och klistra in bara fungerar

På Mac hade du Cmd + C överallt. På Windows hade du Ctrl + C överallt, utom i terminalen, där det dödar ditt program. Omarchy ger dig `Super + C`, `Super + X` och `Super + V`, och de fungerar överallt, inklusive i terminalen. Ingen separat reflex att lära sig för skalet.

Ni som kommer från Windows: er urklippshistorik från Win + V finns på `Super + Ctrl + V`, och den lagrar bilder såväl som text. Se [urklipp](11-unified-clipboard-history.md).

### Översättningstabellen

| Du sträcker dig efter | I Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start-menyn | `Super + Space`, Omarchy-menyn |
| AirDrop | LocalSend, via `Super + Ctrl + S`. Se [skrivbordsappar](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` eller `Print Screen`. Se [skärmbilder och inspelning](14-screenshots-recording.md) |
| Dela skärm i ett samtal | Starta det från samtalet och välj sedan en skärm, ett fönster eller en region. Se [skärmdelning](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ i apprutnätet (`Super + Alt + Space`). Se [hur lägger jag till en skrivare?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Notishistorik på `Super + Shift + Alt + ,` |
| Time Machine (för systemet) | Automatiska [systemögonblicksbilder](48-system-snapshots.md) vid varje uppdatering |
| App Store / att ladda ner ett installationsprogram | _Install_ i menyn, eller `omarchy pkg add`. Se [andra paket](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ i menyn, som redigerar vanliga konfigurationsfiler. Se [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, på `Super + Shift + F`. Se [skrivbordsappar](20-guis.md#files) |
| Safari / Edge | Google Chrome på `Super + Shift + Return`; välj en annan under _Setup > Defaults > Browser_. Se [webbläsare](18-browsers.md) |
| Preview / Photos | Omaview för bilder, video och musik, Document Viewer för PDF:er. Se [skrivbordsappar](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, på `Super + Shift + N`; välj en annan under _Setup > Defaults > Editor_ |

### Vissa saker är verkligen annorlunda

Många inställningar bor i textfiler som du redigerar, inte i paneler som du klickar dig igenom. Det låter primitivt tills du inser att det betyder att varje justering kan ses, kopieras till din nästa maskin och läggas i versionshantering. _Setup_-menyn släpper dig direkt in i rätt fil och startar om det som behöver startas om när du är klar.

Uppdateringar kommer genom ett enda kommando, _Update > Omarchy_, som uppdaterar själva Omarchy och varje paket på systemet och tar en ögonblicksbild först. Inga separata uppdaterare för varje app som tjatar på dig vid slumpmässiga tillfällen. Se [uppdateringar](47-updates.md).

Programvara kommer från en pakethanterare, inte från nedladdade installationsprogram. Se [andra paket](17-other-packages.md).

Och när du stänger ett fönster avslutas appen faktiskt. Det finns inget macOS-limbo där programmet fortsätter att köra utan några fönster. `Super + W` (eller `Super + Q`, om det är det fingerminnet du kom med) betyder borta.

### På Mac-hårdvara

Omarchy kör bra på Intel-Macar, och på M1-, M2- och M3-Macar med Omarchy for Apple Silicon. Se [Mac-stöd](05-mac-support.md). Och tangentbordet är snällt mot dig: Omarchy mappar inte om någonting, och Linux behandlar Command-tangenten som Super, så Super sitter precis där Cmd alltid satt. Din tumme kommer inte att märka flytten.

### Ge det två veckor

Instinkterna överförs snabbare än du tror. Skumma igenom kapitlet om [snabbtangenter](10-hotkeys.md) en gång, och när du än står tom på en bindning trycker du på `Super + K`. Den visar dig alla. Det är den enda snabbtangenten du faktiskt måste memorera.
