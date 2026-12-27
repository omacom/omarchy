# Fönster och arbetsytor

Omarchy är en skrivbordsmiljö med tiling: fönster arrangerar sig själva för att fylla skärmen istället för att överlappa varandra, och du flyttar mellan dem, och mellan arbetsytor (virtuella skrivbord), från tangentbordet. Allt i Omarchy sker via tangentbordet. _ALLT!_

När systemet startar första gången får du en tom arbetsyta med toppfältet och dockan, och du kan klicka på en app i dockan eller på Omarchy-logotypen i toppfältet. Men det snabba sättet är att trycka `Super + Space` för att visa Omarchy-menyn, och härifrån kan du göra i stort sett allt.

![En tom arbetsyta med toppfältet ovanför och dockan med fästa appar nedanför](images/navigation-dock.webp)

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att använda systemet för det mesta. Det går att göra det snabbare än så! Alla viktigaste appar är direkt bundna till egna snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så får du se magin med Hyprlands tiling i praktiken:

![En webbläsare och en terminal i tiling sida vid sida](images/navigation-browser-terminal.webp)

Då kan du trycka `Super + J` för att stapla dem ovanpå varandra istället för sida vid sida:

![Webbläsaren staplad ovanpå terminalen](images/navigation-stacked.webp)

Tryck `Super + J` igen för att få tillbaka dem till placeringen sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Activity Monitor. Den visas som ett flytande fönster, med en titelrad att dra i och knappar för att minimera, maximera, lägga i tiling och stänga den. Varje flytande fönster får en sådan, var det än befinner sig. Du kan lägga den i tiling med dess tiling-knapp eller `Super + T` (och tryck samma igen för att göra den flytande igen, eftersom ett tiling-fönster inte har någon titelrad). Tryck nu `Super + Shift + F` för att öppna filhanteraren. Du får en prydlig fyrvägsuppställning:

![Fyra tiling-fönster: webbläsare, terminal, Activity Monitor och filhanterare](images/navigation-fourway-tiling.webp)

### Att flytta runt

Det här är snabbtangenterna du kommer att använda hela dagen. Hela listan finns i [snabbtangenter](10-hotkeys.md), och `Super + K` visar den på skärmen.

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Arrow` | Flytta fokus till fönstret i den riktningen. Markören flyttas till dess mitt, och vid kanten av en skärm fortsätter fokus till bildskärmen på den sidan |
| `Super + Shift + Arrow` | Byt plats på fönstret med det i den riktningen |
| `Super + 2` | Gå till den andra arbetsytan |
| `Super + Shift + 2` | Flytta det fokuserade fönstret till den andra arbetsytan (`Super + Shift + 1` flyttar tillbaka det) |
| `Super + Shift + Alt + 2` | Flytta det fokuserade fönstret till den andra arbetsytan utan att byta till den |
| `Super + W` eller `Super + Q` | Stäng fönstret |
| `Ctrl + Alt + Delete` | Stäng alla fönster |
| `Super + F` | Helskärm |
| `Super + Alt + F` | Full bredd, med toppfältet kvar |
| `Super + Ctrl + F` | Helskärm i fönstret (bra för YouTube!) |

Om du håller ned `Super` och använder musen för att klicka på ett fönster kan du ordna om var det sitter. Om du håller ned `Super` och använder höger musknapp kan du ändra storlek på fönstret fritt.

### Mer än en bildskärm

Med mer än en bildskärm har varje bildskärm sina egna arbetsytor 1 till 10, och varje bildskärms toppfält visar dess egna arbetsytor och den som den visar för tillfället.

- `Super + 2` går till den andra arbetsytan på den bildskärm du befinner dig på.
- `Super + Tab` växlar mellan arbetsytorna på den bildskärm du befinner dig på.
- `Super + Shift + Ctrl + Arrows` flyttar fönstret du befinner dig på till bildskärmen i den riktningen, till arbetsytan som den visar.
- `Super + Shift + Alt + Arrows` flyttar arbetsytan du befinner dig på till bildskärmen i den riktningen, där den får samma nummer om det är ledigt.

En bildskärm behåller sina arbetsytor när du kopplar ur den: de ansluter sig till en annan skärms, numrerade efter dem den redan har, och går tillbaka till sina gamla nummer när bildskärmen kommer tillbaka.

### Dwindle jämfört med scrolling-layout

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enda arbetsyta synliga hela tiden, även om den måste krympa dem.

![Dwindle-layouten med tre fönster som delar en arbetsyta](images/navigation-dwindle-layout.webp)

Men du kan också välja att göra en arbetsyta till scrolling-layouten där fönster radats upp sida vid sida, bortom skärmens synliga kant. Eller så kan du göra den flytande, där fönster överlappar fritt och du placerar dem själv.

![Scrolling-layouten med två fönster i full höjd och ett meddelande om att arbetsytans layout är inställd på scrolling](images/navigation-scrolling-layout.webp)

Om du trycker `Super + L` blir en enskild arbetsyta flytande, om du trycker igen blir den scrolling, och ett tredje tryck tar den tillbaka till dwindle. `Super + Alt + L` går igenom dem åt andra hållet.

Toppfältet markerar arbetsytan du befinner dig på med dess layout: en fyrkant för dwindle, en triangel för flytande och en cirkel för scrolling. Om du klickar på den markeringen växlar layouten också, och det gör även display-tangenten på bärbara datorer som har en sådan.

Valet gäller per arbetsyta, och det sitter kvar. Så du kan behålla arbetsyta 1 på dwindle för att surfa och arbetsyta 2 på scrolling för kod, och de kommer tillbaka på det sättet efter en omstart.

Ett fönster som flyter ändå (ett du tog ut med `Super + T`, eller en app som alltid öppnas flytande) fortsätter att flyta när arbetsytan går tillbaka till tiling.

### Standardlayouten

Nya arbetsytor, och alla som du inte har gett en egen layout med `Super + L`, använder standardlayouten. Välj den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

Om du ändrar standarden återställs varje arbetsyta utan fönster till den, medan en arbetsyta med fönster på behåller layouten den har. Ett fönster som minimerats till dockan räknas fortfarande som ett fönster på arbetsytan det lämnade.

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar varandra, och du flyttar och storleksändrar dem själv. Varje fönster får en titelrad i temats färger, med knappar för att minimera, maximera, lägga i tiling och stänga.

![En flytande arbetsyta med överlappande fönster, vart och ett med en titelrad och knappar för att minimera, maximera, lägga i tiling och stänga](images/navigation-floating-workspace.webp)

- Klicka på ett fönster för att ta fram det.
- Ändra storlek på det från valfri kant eller valfritt hörn.
- Dubbelklicka på en titelrad för att maximera fönstret medan toppfältet fortfarande syns, och igen för att få tillbaka dess gamla storlek.
- `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess app för att få tillbaka det.

Chrome och andra Chromium-baserade webbläsare får samma titelrad, eftersom Omarchy ställer in dem på att använda systemets titelrad. En webbläsare som du har bytt tillbaka till dess egen ram hoppar över titelraden och använder istället sin egen sidhuvudsrad; `Super + Alt + F` maximerar den, och `Super + M` minimerar den.

### Dockan

Varje arbetsyta har en docka, med dina fästa appar, allt som körs, och en appar-knapp som öppnar ett rutnät med varje app. `Super + Alt + Space` och _Apps_ i Omarchy-menyn öppnar också det rutnätet. Dockan håller sig undan medan en arbetsyta är tom, och när arbetsytan har ett fönster gömmer den sig tills pekaren når dess kant. Ett helskärmsfönster gömmer den helt och hållet.

![Dockan visad över två tiling-fönster, filhanteraren och Neovim](images/navigation-dock-windows.webp)

![Appar-rutnätet med ett sökfält och en ikon för varje installerad app](images/navigation-apps-grid.webp)

| Gör så här | För att |
| --- | --- |
| Klicka på en app | Öppna den, eller ta fram dess fönster. Klicka igen för att växla mellan dess fönster |
| Mittenklicka på en app | Öppna ett nytt fönster |
| Högerklicka på en app | Behålla den i dockan, ta bort den därifrån eller avsluta den |
| Dra en ikon längs dockan | Flytta den. Om du drar en körande app in bland de andra behålls den där |
| Dra appar-knappen mot en annan kant av skärmen | Flytta dockan dit |
| Högerklicka på appar-knappen | Ställa in _Position_, _Layout_, _Visibility_ och _Background_ |
| Högerklicka på en app i rutnätet, eller tryck `Delete` | Avinstallera den |

Några appar svarar annorlunda på ett klick. Files hämtar bara tillbaka ett fönster från arbetsytan du befinner dig på och öppnar annars ett nytt. Terminal och Agent startar alltid ett nytt fönster till, även om ett minimerat fönster kommer tillbaka först. Appar som du behåller i dockan är nedtonade medan de inte körs.

Appar-knappens meny, _Appearance_ i Omarchy-menyn och kommandon i en terminal ändrar alla samma inställningar:

| Inställning | Vad den gör | I Omarchy-menyn | Från en terminal |
| --- | --- | --- | --- |
| _Position_ | Väljer vilken kant av skärmen dockan sitter på | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Ställer in [standardlayouten](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Håller dockan alltid på, låter den första appen gömma den, eller håller den alltid dold | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Håller ikonerna alltid _Glassy_ eller _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Om du inte ställer in en bakgrund står ikonerna bara på en tom arbetsyta, och på en glasaktig hylla som gör det som ligger bakom dem suddigt när arbetsytan har ett fönster.

För att stänga av dockan, använd _Appearance > Dock > Visibility > Disable_ eller `omarchy dock visibility off`. Den kommer då bara fram medan ett fönster är minimerat, så att du kan få tillbaka det fönstret, om inte fältet har en [fönsterlista eller menyrad](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Skrivbordsikoner

Skrivbordet är bart som det kommer. _Appearance > Desktop Icons_ lägger ikoner längs vänster eller höger sida av det, för din dator, hemmapp, dokument, disk, nätverk, webbläsare, terminal, inställningar och papperskorg. Dubbelklicka på en för att öppna den.

För att bara ha några av dem, namnge dem du vill ha, i ordning:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppera fönster

En grupp är flera fönster som delar en tiling-ruta, som flikar. Du grupperar fönster med `Super + G`. När du väl är i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ett fönster ut ur grupperingen med `Super + Alt + G` eller ta isär hela gruppen genom att trycka `Super + G` igen. Till sist kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Att ta ut fönster

Du kan ta ut ett fönster från dess arbetsytetilldelning med `Super + O`. Då fästs det som ett flytande fönster som följer med dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

![Activity Monitor uttagen och flytande ovanför två tiling-fönster](images/navigation-popped-window.webp)

### Scratchpad-arbetsyta

Det finns en speciell scratchpad-arbetsyta i full storlek som lägger sig över arbetsytan du befinner dig på för tillfället. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal som du vill interagera med snabbt utan att lämna den aktuella arbetsytan.

### Quake-konsol

Till sist finns det en Quake-konsol i halv höjd som fälls ner över arbetsytan du befinner dig på för tillfället. Växla den med `Super + the key above Tab` (grave på US-layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den en terminal. Om du hellre vill ha din standard-[agent](32-ai.md) där, välj den under _Setup > Keyboard > Qconsole_. Maskiner som installerades innan den här inställningen fanns stannar på agenten tills du ändrar den.

Medan konsolen innehåller ett enda fönster fälls den ner som en centrerad panel istället för att spänna över skärmen. Lägg en andra app på den så går den tillbaka till full bredd, så att de två får plats sida vid sida.

För att flytta ett fönster från antingen scratchpad eller konsolen, skicka det direkt till en annan arbetsyta med något i stil med `Super + Shift + 1`.

### Det tar lite tid att vänja sig!

Det tar lite tid att vänja sig vid att navigera på skrivbordet så här, men när du väl gör det blir det svårt att gå tillbaka till en traditionell musstyrd skrivbordsupplevelse!
