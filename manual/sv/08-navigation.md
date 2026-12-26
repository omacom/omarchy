# Fönster och arbetsytor

Omarchy är ett skrivbord med rutlayout: fönster ordnar sig själva så att de fyller skärmen i stället för att överlappa varandra, och du flyttar mellan dem, och mellan arbetsytor (virtuella skrivbord), från tangentbordet. Allt i Omarchy sker via tangentbordet. _ALLT!_

När systemet startar första gången får du en tom arbetsyta med den övre panelen och dockan, och du kan klicka på en app i dockan eller på Omarchy-logotypen i den övre panelen. Men det snabba sättet är att trycka på `Super + Space` för att visa Omarchy-menyn, och härifrån kan du göra i stort sett allt.

![En tom arbetsyta med den övre panelen ovanför och dockan med fästa appar nedanför](images/navigation-dock.webp)

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att använda systemet för det mesta. Du kan bli snabbare än så! Alla de viktigaste apparna är direkt bundna till egna snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så får du se Hyprlands rutlayoutsmagi i praktiken:

![En webbläsare och en terminal sida vid sida i rutlayout](images/navigation-browser-terminal.webp)

Du kan sedan trycka på `Super + J` för att stapla dem ovanpå varandra i stället för sida vid sida:

![Webbläsaren staplad ovanpå terminalen](images/navigation-stacked.webp)

Tryck på `Super + J` igen för att återställa dem sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Activity Monitor. Den visas som ett flytande fönster, med en titelrad att dra den i och knappar för att minimera, maximera, lägga den i rutlayout och stänga den. Varje flytande fönster får en sådan, var det än befinner sig. Du kan lägga den i rutlayout med dess rutlayoutsknapp eller med `Super + T` (och trycka på samma tangent igen för att göra den flytande igen, eftersom ett fönster i rutlayout inte har någon titelrad). Tryck nu på `Super + Shift + F` för att öppna filhanteraren. Du får en snygg uppdelning i fyra delar:

![Fyra fönster i rutlayout: webbläsare, terminal, aktivitetsövervakare och filhanterare](images/navigation-fourway-tiling.webp)

### Att flytta runt

Det här är snabbtangenterna du kommer att använda hela dagen. Hela listan finns i [snabbtangenter](10-hotkeys.md), och `Super + K` visar den på skärmen.

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Arrow` | Flytta fokus till fönstret i den riktningen. Markören flyttas till dess mitt, och vid kanten av en skärm fortsätter fokus till bildskärmen på den sidan |
| `Super + Shift + Arrow` | Byt plats på fönstret och fönstret i den riktningen |
| `Super + 2` | Gå till den andra arbetsytan |
| `Super + Shift + 2` | Flytta det fokuserade fönstret till den andra arbetsytan (`Super + Shift + 1` flyttar tillbaka det) |
| `Super + Shift + Alt + 2` | Flytta det fokuserade fönstret till den andra arbetsytan utan att växla till den |
| `Super + W` eller `Super + Q` | Stäng fönstret |
| `Ctrl + Alt + Delete` | Stäng alla fönster |
| `Super + F` | Helskärm |
| `Super + Alt + F` | Full bredd, med den övre panelen kvar |
| `Super + Ctrl + F` | Helskärm inom fönstret (bra för YouTube!) |

Om du håller ned `Super` och klickar på ett fönster med musen kan du ordna om var det sitter. Om du håller ned `Super` och använder höger musknapp kan du ändra fönstrets storlek fritt.

### Mer än en bildskärm

Med mer än en bildskärm har varje bildskärm sina egna arbetsytor 1 till 10, och varje bildskärms övre panel visar dess egna arbetsytor och den som den visar.

- `Super + 2` går till den andra arbetsytan på den bildskärm du befinner dig på.
- `Super + Tab` växlar mellan arbetsytorna på den bildskärm du befinner dig på.
- `Super + Shift + Ctrl + Arrows` flyttar fönstret du befinner dig på till bildskärmen i den riktningen, till den arbetsyta som den visar.
- `Super + Shift + Alt + Arrows` flyttar arbetsytan du befinner dig på till bildskärmen i den riktningen, där den får samma nummer om det är ledigt.

En bildskärm behåller sina arbetsytor när du kopplar bort den: de ansluter till en annan skärms arbetsytor, numrerade efter dem den redan har, och går tillbaka till sina gamla nummer när bildskärmen återvänder.

### Layouterna dwindle och scrolling

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enda arbetsyta synliga hela tiden, även om den måste krympa dem.

![Layouten dwindle med tre fönster som delar på en arbetsyta](images/navigation-dwindle-layout.webp)

Men du kan också välja att göra en arbetsyta till layouten scrolling, där fönster radats upp sida vid sida bortom skärmens synliga kant. Eller så kan du göra den flytande, där fönster överlappar fritt och du placerar dem själv.

![Layouten scrolling med två fönster i full höjd och ett meddelande om att arbetsytans layout är inställd på scrolling](images/navigation-scrolling-layout.webp)

Att trycka på `Super + L` gör en enskild arbetsyta flytande, ett nytt tryck gör den till scrolling, och ett tredje tryck återställer den till dwindle. `Super + Alt + L` går igenom dem åt andra hållet.

Den övre panelen markerar arbetsytan du befinner dig på med dess layout: en kvadrat för dwindle, en triangel för flytande och en cirkel för scrolling. Att klicka på det märket växlar också layout, och det gör även visningstangenten på bärbara datorer som har en sådan.

Valet gäller per arbetsyta, och det bevaras. Så du kan ha arbetsyta 1 på dwindle för surfning och arbetsyta 2 på scrolling för kod, och de kommer tillbaka så efter en omstart.

Ett fönster som ändå flyter (ett som du har lyft ut med `Super + T`, eller en app som alltid öppnas flytande) fortsätter att flyta när arbetsytan går tillbaka till rutlayout.

### Standardlayouten

Nya arbetsytor, och alla som du inte har gett en egen layout med `Super + L`, använder standardlayouten. Välj den under _Utseende > Arbetsytans layout_: Rutlayout, Flytande eller Scrolling. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

Att ändra standarden återställer varje arbetsyta utan fönster till den, medan en arbetsyta med fönster på behåller den layout den har. Ett fönster som minimerats till dockan räknas fortfarande som ett fönster på den arbetsyta det lämnade.

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar, och du flyttar och storleksändrar dem själv. Varje fönster får en titelrad i ditt temas färger, med knappar för att minimera, maximera, lägga i rutlayout och stänga.

![En flytande arbetsyta med överlappande fönster, vart och ett med en titelrad och knappar för att minimera, maximera, lägga i rutlayout och stänga](images/navigation-floating-workspace.webp)

- Klicka på ett fönster för att ta fram det.
- Ändra dess storlek från valfri kant eller valfritt hörn.
- Dubbelklicka på en titelrad för att maximera fönstret samtidigt som den övre panelen förblir synlig, och igen för att få tillbaka dess gamla storlek.
- `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess app för att ta tillbaka det.

Chrome och andra Chromium-baserade webbläsare får samma titelrad, eftersom Omarchy ställer in dem på att använda systemets titelrad. En webbläsare som du har växlat tillbaka till dess egen ram hoppar över titelraden och använder i stället sitt eget sidhuvud; `Super + Alt + F` maximerar den, och `Super + M` minimerar den.

### Dockan

Varje arbetsyta har en docka, med dina fästa appar, allt som körs, och en appknapp som öppnar ett rutnät med varje app. `Super + Alt + Space` och _Appar_ i Omarchy-menyn öppnar också det rutnätet. Dockan håller sig framme medan en arbetsyta är tom, och när arbetsytan har ett fönster döljer den sig tills pekaren når dess kant. Ett fönster i helskärm döljer den helt.

![Dockan visad över två fönster i rutlayout, filhanteraren och Neovim](images/navigation-dock-windows.webp)

![Apprutnätet med ett sökfält och en ikon för varje installerad app](images/navigation-apps-grid.webp)

| Gör så här | För att |
| --- | --- |
| Klicka på en app | Öppna den, eller ta fram dess fönster. Klicka igen för att växla mellan dess fönster |
| Mellanklicka på en app | Öppna ett nytt fönster |
| Högerklicka på en app | Behålla den i dockan, ta bort den därifrån eller avsluta den |
| Dra en ikon längs dockan | Flytta den. Att dra en app som körs in bland de andra behåller den där |
| Dra appknappen mot en annan kant av skärmen | Flytta dockan dit |
| Högerklicka på appknappen | Ställa in _Position_, _Layout_, _Synlighet_ och _Bakgrund_ |
| Högerklicka på en app i rutnätet, eller tryck på `Delete` | Avinstallera den |

Några appar svarar annorlunda på ett klick. Files tar bara tillbaka ett fönster från den arbetsyta du befinner dig på och öppnar annars ett nytt. Terminal och Agent startar alltid ett nytt fönster, även om ett minimerat fönster kommer tillbaka först. Appar som du behåller i dockan är nedtonade medan de inte körs.

Appknappens meny, _Utseende_ i Omarchy-menyn och kommandon i en terminal ändrar alla samma inställningar:

| Inställning | Vad den gör | I Omarchy-menyn | Från en terminal |
| --- | --- | --- | --- |
| _Position_ | Väljer vilken kant av skärmen dockan sitter på | _Utseende > Docka > Position_ | `omarchy dock position left` |
| _Layout_ | Ställer in [standardlayouten](#the-default-layout) | _Utseende > Arbetsytans layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Synlighet_ | Håller dockan alltid på, låter den första appen dölja den eller håller den alltid dold | _Utseende > Docka > Synlighet_ | `omarchy dock visibility always` |
| _Bakgrund_ | Håller ikonerna _Glassy_ eller _Clear_ alltid | _Utseende > Docka > Bakgrund_ | `omarchy dock background glassy` |

Om du inte ställer in en bakgrund står ikonerna nakna på en tom arbetsyta, och på en glasig hylla som gör det som ligger bakom dem suddigt när arbetsytan har ett fönster.

För att stänga av dockan använder du _Utseende > Docka > Synlighet > Inaktivera_ eller `omarchy dock visibility off`.

### Skrivbordsikoner

Skrivbordet är bart som det kommer. _Utseende > Skrivbordsikoner_ placerar ikoner längs dess vänstra eller högra sida, för din dator, hemmapp, dokument, disk, nätverk, webbläsare, terminal, inställningar och papperskorg. Dubbelklicka på en för att öppna den.

För att bara ha några av dem namnger du dem du vill ha, i ordning:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Att gruppera fönster

En grupp är flera fönster som delar på en ruta, som flikar. Du grupperar fönster med `Super + G`. När du väl är i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ett fönster ut ur grupperingen med `Super + Alt + G` eller ta isär hela gruppen genom att trycka på `Super + G` igen. Slutligen kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Att lyfta ut fönster

Du kan lyfta ut ett fönster ur dess tilldelning till arbetsytan med `Super + O`. Det fäster det som ett flytande fönster som följer med dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

![Aktivitetsövervakaren utlyft och flytande ovanför två fönster i rutlayout](images/navigation-popped-window.webp)

### Arbetsytan scratchpad

Det finns en särskild scratchpad-arbetsyta i full storlek som lägger sig över den arbetsyta du för närvarande befinner dig på. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal som du vill interagera med snabbt utan att lämna den aktuella arbetsytan.

### Quake-konsolen

Slutligen finns det en Quake-konsol i halv höjd som fälls ned över den arbetsyta du för närvarande befinner dig på. Växla den med `Super + the key above Tab` (gravtecken på amerikanska layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den din standard-[agent](32-ai.md), eller ber dig välja en om du inte har valt någon än. Medan konsolen bara innehåller ett enda fönster fälls den ned som en centrerad panel i stället för att spänna över skärmen. Placera en andra app på den så går den tillbaka till full bredd, så att de två får plats sida vid sida.

För att flytta ett fönster från vare sig scratchpaden eller konsolen skickar du det direkt till en annan arbetsyta med något som `Super + Shift + 1`.

### Det tar lite tid att vänja sig!

Det tar lite tid att vänja sig vid att navigera på skrivbordet på det här sättet, men när du väl gör det blir det svårt att gå tillbaka till en traditionell musdriven skrivbordsupplevelse!
