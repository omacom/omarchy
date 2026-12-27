# Kommer du fra Mac eller Windows

Hvis du har tilbragt år på macOS eller Windows, ved dine fingre hundrede ting, som din hjerne har glemt, at den nogensinde har lært. Dette kapitel er oversættelseslaget: hvor de instinkter hører hjemme i Omarchy. Selve funktionerne er dækket i dybden andre steder. Dette er bare kortet.

### Super er centrum for alting

Alt det muskelminde, du har opbygget omkring Cmd eller Windows-tasten, overføres til én tast: Super. Det er Windows-tasten på et PC-tastatur, og den er ankeret for næsten alle genvejstaster i Omarchy.

Din refleks med Spotlight eller Raycast eller Start-menuen bliver til `Super + Space`. Det åbner Omarchy-menuen, som starter apps, ændrer indstillinger, installerer software, tager skærmbilleder og stort set alt andet. Begynd at skrive for at filtrere. `Super + Alt + Space` viser alle apps i ét gitter, ligesom Launchpad gør. Se [vinduer & arbejdsområder](08-navigation.md).

### Ingen skrivebordsikoner, og docken holder sig væk

Der er ingen ikoner at arrangere på skrivebordet. Der er en dock, men den skjuler sig, så snart et arbejdsområde har et vindue, indtil du skubber markøren til dens kant af skærmen (den nederste, medmindre du flytter den). Se [docken](08-navigation.md#the-dock).

Apps starter fra en genvejstast eller fra menuen: `Super + Return` til terminalen, `Super + Shift + Return` til browseren og `Super + K` til en liste over alt, hvad der er tilknyttet.

Det eneste vedvarende stykke UI er [den øverste bjælke](09-the-top-bar.md), som dækker det, menulinjen, systembakken og Notification Center gjorde for dig før. Næsten alle widgets på den gør noget ved venstre-, højre- og midterklik.

### Vinduer placerer sig selv

Det største skift i tankegang: Du trækker ikke vinduer rundt eller snapper dem til halve skærme. Åbn et vindue, og det fylder hele skærmen. Åbn et mere, og de deler den. Du fisker aldrig et vindue frem under et andet, fordi vinduer ikke overlapper.

Når du virkelig har brug for et flydende vindue, skifter `Super + T` det aktive ud af tiling (og tilbage igen). Men giv tiling en reel chance først. Det er hjertet i det hele. [Vinduer & arbejdsområder](08-navigation.md) guider dig igennem det.

Arbejdsområder vil føles velkendte: De er macOS Spaces eller virtuelle skriveborde i Windows, bortset fra at du rent faktisk vil bruge dem, fordi `Super + 1/2/3/4` springer direkte til et, og `Super + Shift + 1/2/3/4` sender det aktive vindue derhen. Ingen animationsforsinkelse, bare øjeblikkelige spring. Det betyder, at du måske ikke engang har brug for flere skærme, hvis du var vant til det før.

### Kopiér og indsæt virker bare

På Mac havde du Cmd + C overalt. På Windows havde du Ctrl + C overalt, undtagen i terminalen, hvor det dræber dit program. Omarchy giver dig `Super + C`, `Super + X` og `Super + V`, og de virker overalt, også i terminalen. Ingen særskilt refleks at lære til shellen.

Folk fra Windows: Din udklipsholderhistorik med Win + V bor på `Super + Ctrl + V`, og den gemmer både billeder og tekst. Se [udklipsholder](11-unified-clipboard-history.md).

### Oversættelsestabellen

| Du rækker ud efter | I Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start-menu | `Super + Space`, Omarchy-menuen |
| AirDrop | LocalSend via `Super + Ctrl + S`. Se [skrivebordsapps](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` eller `Print Screen`. Se [skærmbilleder & optagelse](14-screenshots-recording.md) |
| Del skærm i et opkald | Start det fra opkaldet, og vælg derefter en skærm, et vindue eller et område. Se [skærmdeling](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printere & scannere | _Print Settings_ i appgitteret (`Super + Alt + Space`). Se [hvordan tilføjer jeg en printer?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Notifikationshistorik på `Super + Shift + Alt + ,` |
| Time Machine (til systemet) | Automatiske [systemsnapshots](48-system-snapshots.md) ved hver opdatering |
| App Store / download af et installationsprogram | _Install_ i menuen eller `omarchy pkg add`. Se [andre pakker](17-other-packages.md) |
| Systemindstillinger / Kontrolpanel | _Setup_ i menuen, som redigerer almindelige konfigurationsfiler. Se [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files på `Super + Shift + F`. Se [skrivebordsapps](20-guis.md#files) |
| Safari / Edge | Google Chrome på `Super + Shift + Return`; vælg en anden under _Setup > Defaults > Browser_. Se [browsere](18-browsers.md) |
| Preview / Photos | Omaview til billeder, video og musik, Document Viewer til PDF'er. Se [skrivebordsapps](20-guis.md#omaview) |
| TextEdit / Notepad | Plain på `Super + Shift + N`; vælg en anden under _Setup > Defaults > Editor_ |

### Nogle ting er virkelig anderledes

Mange indstillinger bor i tekstfiler, du redigerer, ikke i paneler, du klikker dig igennem. Det lyder primitivt, indtil du opdager, at det betyder, at hver eneste tilpasning kan ses, kopieres til din næste maskine og sættes under versionskontrol. _Setup_-menuen sender dig direkte ind i den rigtige fil og genstarter det, der skal genstartes, når du er færdig.

Opdateringer kommer gennem én kommando, _Update > Omarchy_, som opdaterer selve Omarchy og alle pakker på systemet og tager et snapshot først. Ingen opdateringsprogrammer pr. app, der plager dig på tilfældige tidspunkter. Se [opdateringer](47-updates.md).

Software kommer fra en pakkehåndtering, ikke fra downloadede installationsprogrammer. Se [andre pakker](17-other-packages.md).

Og når du lukker et vindue, lukker appen rent faktisk. Der findes intet macOS-limbo, hvor programmet bliver ved med at køre uden vinduer. `Super + W` (eller `Super + Q`, hvis det er den fingervane, du kom med) betyder væk.

### På Mac-hardware

Omarchy kører godt på Intel-Macs og på M1-, M2- og M3-Macs med Omarchy for Apple Silicon. Se [Mac-understøttelse](05-mac-support.md). Og tastaturet er venligt mod dig: Omarchy ombinder ingenting, og Linux behandler Command-tasten som Super, så Super sidder lige der, hvor Cmd altid var. Din tommelfinger vil ikke bemærke skiftet.

### Giv det to uger

Instinkterne overføres hurtigere, end du tror. Skim kapitlet om [genvejstaster](10-hotkeys.md) én gang, og hver gang du går blank på en binding, så tryk på `Super + K`. Den viser dig dem alle. Det er den eneste genvejstast, du rent faktisk skal huske udenad.
