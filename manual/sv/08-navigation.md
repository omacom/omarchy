# Fönster & arbetsytor

Omarchy är ett tiling-skrivbord: fönster ordnar sig själva för att fylla skärmen i stället för att överlappa varandra, och du flyttar mellan dem, och mellan arbetsytor (virtuella skrivbord), från tangentbordet. Allt i Omarchy sker via tangentbordet. _ALLT!_

När systemet startar första gången får du en tom arbetsyta med den övre panelen och dockan, och du kan klicka på en app i dockan eller på Omarchy-logotypen i den övre panelen. Men det snabba sättet är att trycka på `Super + Space` för att visa Omarchy-menyn, och härifrån kan du göra i stort sett allt.

![En tom arbetsyta med den övre panelen ovanför och dockan med fästa appar nedanför](images/navigation-dock.webp)

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att använda systemet för det mesta. Du kan bli snabbare än så! Alla de viktigaste apparna är bundna direkt till enskilda snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så får du se magin med Hyprlands tiling i praktiken:

![En webbläsare och en terminal sida vid sida i tiling](images/navigation-browser-terminal.webp)

Du kan sedan trycka på `Super + J` för att stapla dem ovanpå varandra i stället för sida vid sida:

![Webbläsaren staplad ovanpå terminalen](images/navigation-stacked.webp)

Tryck på `Super + J` igen för att återställa dem till positionerna sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Activity Monitor. Den visas som ett flytande fönster, med en titelrad att dra den i och knappar för att minimera, maximera, lägga den i tiling och stänga den. Varje flytande fönster får en sådan, var det än befinner sig. Du kan lägga den i tiling med dess tiling-knapp eller `Super + T` (och trycka på det igen för att göra den flytande igen, eftersom ett tiling-fönster inte har någon titelrad). Tryck nu på `Super + Shift + F` för att öppna filhanteraren. Du får en prydlig uppställning med fyra fönster:

![Fyra tiling-fönster: webbläsare, terminal, Activity Monitor och filhanterare](images/navigation-fourway-tiling.webp)

### Att röra sig runt

Det här är snabbtangenterna du kommer att använda hela dagen. Den fullständiga listan finns i [snabbtangenter](10-hotkeys.md), och `Super + K` visar den på skärmen.

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Arrow` | Flytta fokus till fönstret i den riktningen. Markören flyttas till dess mitt, och vid kanten av en skärm fortsätter fokus till bildskärmen på den sidan |
| `Super + Shift + Arrow` | Byt plats på fönstret med det i den riktningen |
| `Super + 2` | Gå till den andra arbetsytan |
| `Super + Shift + 2` | Flytta det fokuserade fönstret till den andra arbetsytan (`Super + Shift + 1` flyttar tillbaka det) |
| `Super + Shift + Alt + 2` | Flytta det fokuserade fönstret till den andra arbetsytan utan att växla till den |
| `Super + W` eller `Super + Q` | Stäng fönstret |
| `Ctrl + Alt + Delete` | Stäng alla fönster |
| `Super + F` | Helskärm |
| `Super + Alt + F` | Full bredd, med den övre panelen kvar |
| `Super + Ctrl + F` | Helskärm inuti fönstret (bra för YouTube!) |

Om du håller ned `Super` och använder musen för att klicka på ett fönster kan du ordna om var det sitter. Om du håller ned `Super` och använder höger musknapp kan du ändra storlek på fönstret fritt.

### Mer än en bildskärm

Med mer än en bildskärm har varje bildskärm sina egna arbetsytor 1 till 10, och varje bildskärms övre panel visar dess egna arbetsytor och den som den visar för tillfället.

- `Super + 2` går till den andra arbetsytan på den bildskärm du befinner dig på.
- `Super + Tab` växlar mellan arbetsytorna på den bildskärm du befinner dig på.
- `Super + Shift + Ctrl + Arrows` flyttar fönstret du befinner dig på till bildskärmen i den riktningen, till den arbetsyta som den visar.
- `Super + Shift + Alt + Arrows` flyttar arbetsytan du befinner dig på till bildskärmen i den riktningen, där den får samma nummer om det är ledigt.

En bildskärm behåller sina arbetsytor när du kopplar ur den: de ansluter till en annan skärms arbetsytor, numrerade efter dem den redan har, och återgår till sina gamla nummer när bildskärmen kommer tillbaka.

### Dwindle jämfört med rullande layout

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enda arbetsyta synliga hela tiden, även om den måste krympa dem.

![Dwindle-layouten med tre fönster som delar på en arbetsyta](images/navigation-dwindle-layout.webp)

Men du kan också välja att göra en arbetsyta till den rullande layouten, där fönster radar upp sig sida vid sida bortom skärmens synliga kant. Eller så kan du göra den flytande, där fönster överlappar fritt och du placerar dem själv.

![Den rullande layouten med två fönster i full höjd och ett meddelande om att arbetsytans layout är inställd på rullande](images/navigation-scrolling-layout.webp)

Att trycka på `Super + L` gör en enskild arbetsyta flytande, att trycka igen gör den rullande, och ett tredje tryck återställer den till dwindle. `Super + Alt + L` går igenom dem åt andra hållet.

Den övre panelen markerar arbetsytan du befinner dig på med dess layout: en fyrkant för dwindle, en triangel för flytande och en cirkel för rullande. Att klicka på det märket växlar också layouten, och det gör även skärmtangenten på bärbara datorer som har en sådan.

Valet gäller per arbetsyta, och det sitter kvar. Så du kan behålla arbetsyta 1 på dwindle för surfning och arbetsyta 2 på rullande för kod, och de kommer tillbaka på det sättet efter en omstart.

Ett fönster som ändå flyter (ett som du har poppat ut med `Super + T`, eller en app som alltid öppnas flytande) fortsätter att flyta när arbetsytan går tillbaka till tiling.

### Standardlayouten

Nya arbetsytor, och alla som du inte har gett en egen layout med `Super + L`, använder standardlayouten. Välj den under _Utseende > Arbetsytans layout_: Tiling, Flytande eller Rullande. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

Att ändra standarden återställer varje arbetsyta utan fönster till den, medan en arbetsyta med fönster på behåller den layout den har. Ett fönster som har minimerats till dockan räknas fortfarande som ett fönster på den arbetsyta det lämnade.

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar, och du flyttar och ändrar storlek på dem själv. Varje fönster får en titelrad i ditt temas färger, med knappar för att minimera, maximera, lägga det i tiling och stänga det.

![En flytande arbetsyta med överlappande fönster, var och en med en titelrad och knappar för att minimera, maximera, lägga i tiling och stänga](images/navigation-floating-workspace.webp)

- Klicka på ett fönster för att ta fram det i förgrunden.
- Ändra storlek på det från valfri kant eller valfritt hörn.
- Dubbelklicka på en titelrad för att maximera fönstret samtidigt som den övre panelen förblir synlig, och igen för att få tillbaka dess gamla storlek.
- `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess app för att ta tillbaka det.

Chrome och andra Chromium-baserade webbläsare får samma titelrad, eftersom Omarchy ställer in dem på att använda systemets titelrad. En webbläsare som du har ställt tillbaka till sin egen ram hoppar över titelraden och använder sin egen sidhuvudsrad i stället; `Super + Alt + F` maximerar den, och `Super + M` minimerar den.

### Dockan

Varje arbetsyta har en docka, med dina fästa appar, allt som körs, och en appknapp som öppnar ett rutnät med varje app. `Super + Alt + Space` och _Apps_ i Omarchy-menyn öppnar också det rutnätet. Dockan håller sig framme medan en arbetsyta är tom, och när arbetsytan väl har ett fönster gömmer den sig tills pekaren når dess kant. Ett helskärmsfönster gömmer den helt och hållet.

![Dockan visad över två tiling-fönster, filhanteraren och Neovim](images/navigation-dock-windows.webp)

![Apparnas rutnät med ett sökfält och en ikon för varje installerad app](images/navigation-apps-grid.webp)

| Gör så här | För att |
| --- | --- |
| Klicka på en app | Öppna den, eller ta fram dess fönster i förgrunden. Klicka igen för att växla mellan dess fönster |
| Mellanklicka på en app | Öppna ett nytt fönster |
| Högerklicka på en app | Behålla den i dockan, ta bort den därifrån, eller avsluta den |
| Dra en ikon längs dockan | Flytta den. Att dra en app som körs in bland de andra behåller den där |
| Dra appknappen mot en annan kant av skärmen | Flytta dockan dit |
| Högerklicka på appknappen | Ställa in _Position_, _Layout_, _Visibility_ och _Background_ |
| Högerklicka på en app i rutnätet, eller tryck på `Delete` | Avinstallera den |

Några appar svarar annorlunda på ett klick. Files tar bara tillbaka ett fönster från den arbetsyta du befinner dig på och öppnar annars ett nytt. Terminal och Agent startar alltid ett nytt fönster, även om ett minimerat fönster kommer tillbaka först. Appar som du behåller i dockan är uttonade medan de inte körs.

Appknappens meny, _Utseende_ i Omarchy-menyn och kommandon i en terminal ändrar alla samma inställningar:

| Inställning | Vad den gör | I Omarchy-menyn | Från en terminal |
| --- | --- | --- | --- |
| _Position_ | Väljer vilken kant av skärmen dockan sitter på | _Utseende > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Ställer in [standardlayouten](#the-default-layout) | _Utseende > Arbetsytans layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Håller dockan alltid på, låter den första appen gömma den, eller håller den alltid gömd | _Utseende > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Håller ikonerna _Glassy_ eller _Clear_ alltid | _Utseende > Dock > Background_ | `omarchy dock background glassy` |

Om du inte ställer in en bakgrund står ikonerna bara på en tom arbetsyta, och på en glasartad hylla som suddar ut det som finns bakom dem när arbetsytan väl har ett fönster.

För att stänga av dockan, använd _Utseende > Dock > Visibility > Disable_ eller `omarchy dock visibility off`.

### Skrivbordsikoner

Skrivbordet är bart som det kommer. _Utseende > Skrivbordsikoner_ lägger ikoner längs vänster eller höger sida av det, för din dator, hemmapp, dokument, disk, nätverk, webbläsare, terminal, inställningar och papperskorg. Dubbelklicka på en för att öppna den.

För att bara ha några av dem, namnge dem du vill ha, i ordning:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppera fönster

En grupp är flera fönster som delar på en ruta, som flikar. Du grupperar fönster med `Super + G`. När du väl befinner dig i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ut ett fönster ur grupperingen med `Super + Alt + G` eller montera isär hela gruppen genom att trycka på `Super + G` igen. Slutligen kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Att poppa ut fönster

Du kan poppa ut ett fönster ur dess tilldelning till arbetsytan med `Super + O`. Det fäster det som ett flytande fönster som följer med dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

![Activity Monitor utpoppad och flytande ovanför två tiling-fönster](images/navigation-popped-window.webp)

### Scratchpad-arbetsyta

Det finns en särskild scratchpad-arbetsyta i full storlek som lägger sig över den arbetsyta du befinner dig på för tillfället. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal som du vill interagera med snabbt utan att lämna den aktuella arbetsytan.

### Quake-konsol

Slutligen finns det en Quake-konsol i halv höjd som faller ned över den arbetsyta du befinner dig på för tillfället. Växla den med `Super + the key above Tab` (grave på US-layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den en terminal. Om du hellre vill ha din standard-[agent](32-ai.md) där, välj den under _Inställningar > Tangentbord > Qconsole_. Maskiner som installerades innan den här inställningen fanns stannar kvar på agenten tills du ändrar den.

Medan konsolen bara innehåller ett enda fönster faller den ned som en centrerad panel i stället för att spänna över skärmen. Lägg en andra app på den och den går tillbaka till full bredd, så att de två får plats att sitta sida vid sida.

För att flytta bort ett fönster från antingen scratchpaden eller konsolen, skicka det direkt till en annan arbetsyta med något som `Super + Shift + 1`.

### Det tar lite tid att vänja sig!

Det tar lite tid att vänja sig vid att navigera på skrivbordet på det här sättet, men när du väl gör det kommer det att vara svårt att gå tillbaka till en traditionell musstyrd skrivbordsupplevelse!
