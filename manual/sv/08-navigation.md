# Fönster & arbetsytor

Omarchy är ett skrivbord med kaklade fönster: fönstren ordnar sig så att de fyller skärmen i stället för att överlappa varandra, och du flyttar mellan dem, och mellan arbetsytor (virtuella skrivbord), från tangentbordet. Allt i Omarchy sker via tangentbordet. _ALLT!_

Det snabbaste sättet att lära sig det är att låta Omi visa dig: välj _Lär dig > Rundtur med Omi_ i Omarchy-menyn, eller klicka på aviseringen du får vid en ny installation. Hon öppnar några appar, flyttar runt dem och låter dig sedan prova snabbtangenterna själv. Det tar ett par minuter, sätter på ljudet om det är tystat och slutar med `Super + D`.

När systemet startar första gången får du en tom arbetsyta med den övre panelen och dockan, och du kan klicka på en app i dockan eller på Omarchy-logotypen i den övre panelen. Men det snabba sättet är att trycka på `Super + Space` för att visa Omarchy-menyn, och härifrån kan du göra nästan allt.

![En tom arbetsyta med den övre panelen ovanför och dockan med fästa appar nedanför](images/navigation-dock.webp)

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att använda systemet för det mesta. Du kan bli snabbare än så! Alla de viktigaste apparna är bundna direkt till enskilda snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så ser du magin med Hyprlands kakling i praktiken:

![En webbläsare och en terminal kaklade sida vid sida](images/navigation-browser-terminal.webp)

Du kan sedan trycka på `Super + J` för att stapla dem ovanpå varandra i stället för sida vid sida:

![Webbläsaren staplad ovanpå terminalen](images/navigation-stacked.webp)

Tryck på `Super + J` igen för att återställa dem till positionerna sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Activity Monitor. Den visas som ett flytande fönster, med en titelrad att dra det i och knappar för att minimera, maximera, kakla och stänga det. Varje flytande fönster får en sådan, var det än är. Du kan kakla det med dess kakelknapp eller `Super + T` (och trycka på det igen för att göra det flytande igen, eftersom ett kaklat fönster inte har någon titelrad). Tryck nu på `Super + Shift + F` för att öppna filhanteraren. Du får en snygg fyrvägsuppställning:

![Fyra kaklade fönster: webbläsare, terminal, aktivitetsmonitor och filhanterare](images/navigation-fourway-tiling.webp)

### Att flytta runt

Det här är snabbtangenterna du kommer att använda hela dagen. Den fullständiga listan finns i [snabbtangenter](10-hotkeys.md), och `Super + K` visar den på skärmen.

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Arrow` | Flytta fokus till fönstret i den riktningen. Markören flyttar till dess mitt, och vid kanten av en skärm fortsätter fokus till bildskärmen på den sidan |
| `Super + Shift + Arrow` | Byt plats på fönstret med det i den riktningen |
| `Super + 2` | Gå till den andra arbetsytan |
| `Super + Shift + 2` | Flytta det fokuserade fönstret till den andra arbetsytan (`Super + Shift + 1` flyttar tillbaka det) |
| `Super + Shift + Alt + 2` | Flytta det fokuserade fönstret till den andra arbetsytan utan att växla till den |
| `Super + W` eller `Super + Q` | Stäng fönstret |
| `Ctrl + Alt + Delete` | Stäng alla fönster |
| `Super + F` | Fullskärm |
| `Super + Alt + F` | Full bredd, med den övre panelen kvar |
| `Super + Ctrl + F` | Fullskärm i fönstret (bra för YouTube!) |

Om du håller ned `Super` och använder musen för att klicka på ett fönster kan du ordna om var det sitter. Om du håller ned `Super` och använder höger musknapp kan du ändra storlek på fönstret fritt.

### Mer än en bildskärm

Med mer än en bildskärm har varje bildskärm sina egna arbetsytor 1 till 10, och varje bildskärms övre panel visar dess egna arbetsytor och den den visar.

- `Super + 2` går till den andra arbetsytan på bildskärmen du är på.
- `Super + Tab` växlar mellan arbetsytorna på bildskärmen du är på.
- `Super + Shift + Ctrl + Arrows` flyttar fönstret du är på till bildskärmen i den riktningen, till arbetsytan den visar.
- `Super + Shift + Alt + Arrows` flyttar arbetsytan du är på över till bildskärmen i den riktningen, där den får samma nummer om det är ledigt.

En bildskärm behåller sina arbetsytor när du kopplar ur den: de ansluter till en annan skärms, numrerade efter dem den redan har, och går tillbaka till sina gamla nummer när bildskärmen återvänder.

### Dwindle mot rullande layout

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enda arbetsyta synliga hela tiden, även om den måste krympa dem.

![Dwindle-layouten med tre fönster som delar en arbetsyta](images/navigation-dwindle-layout.webp)

Men du kan också välja att göra en arbetsyta till den rullande layouten där fönster är uppradade sida vid sida, bortom skärmens synliga kant. Eller du kan göra den flytande, där fönster överlappar fritt och du placerar dem själv.

![Den rullande layouten med två fönster i full höjd och ett meddelande om att arbetsytans layout är inställd på rullande](images/navigation-scrolling-layout.webp)

Att trycka på `Super + L` gör en enskild arbetsyta flytande, att trycka igen gör den rullande, och ett tredje tryck återställer den till dwindle. `Super + Alt + L` går igenom dem åt andra hållet.

Den övre panelen markerar arbetsytan du är på med dess layout: en fyrkant för dwindle, en triangel för flytande och en cirkel för rullande. Att klicka på det märket växlar layouten också, och det gör även skärmtangenten på bärbara datorer som har en sådan.

Valet gäller per arbetsyta, och det sitter kvar. Så du kan behålla arbetsyta 1 på dwindle för surfning och arbetsyta 2 på rullande för kod, och de kommer tillbaka så efter en omstart.

Ett fönster som flyter ändå (ett du poppade ut med `Super + T`, eller en app som alltid öppnas flytande) fortsätter att flyta när arbetsytan går tillbaka till kakling.

### Standardlayouten

Nya arbetsytor, och alla du inte har gett en egen layout med `Super + L`, använder standardlayouten. Välj den under _Utseende > Arbetsytans layout_: Kakling, Flytande eller Rullande. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

Att ändra standarden återställer varje arbetsyta utan fönster till den, medan en med fönster på behåller layouten den har. Ett fönster minimerat till dockan räknas fortfarande som ett fönster på arbetsytan det lämnade.

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar, och du flyttar och storleksändrar dem själv. Varje fönster får en titelrad i ditt temas färger, med knappar för att minimera, maximera, kakla och stänga.

![En flytande arbetsyta med överlappande fönster, vart och ett med en titelrad och knappar för att minimera, maximera, kakla och stänga](images/navigation-floating-workspace.webp)

- Klicka på ett fönster för att ta fram det.
- Ändra storlek på det från valfri kant eller valfritt hörn.
- Dubbelklicka på en titelrad för att maximera fönstret samtidigt som den övre panelen hålls i sikte, och igen för att få tillbaka dess gamla storlek.
- `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess app för att ta tillbaka det.

Chrome och andra Chromium-baserade webbläsare får samma titelrad, eftersom Omarchy ställer in dem på att använda systemets titelrad. En webbläsare du har växlat tillbaka till dess egen ram hoppar över titelraden och använder sin egen sidhuvudsrad i stället; `Super + Alt + F` maximerar den, och `Super + M` minimerar den.

### Dockan

Varje arbetsyta har en docka, med dina fästa appar, allt som körs, och en appknapp som öppnar ett rutnät med varje app. `Super + Alt + Space` och _Appar_ i Omarchy-menyn öppnar det rutnätet också. Dockan stannar framme medan en arbetsyta är tom, och när arbetsytan har ett fönster gömmer den sig tills pekaren når dess kant. Ett fullskärmsfönster gömmer den helt.

![Dockan visad över två kaklade fönster, filhanteraren och Neovim](images/navigation-dock-windows.webp)

![Apparnas rutnät med ett sökfält och en ikon för varje installerad app](images/navigation-apps-grid.webp)

| Gör detta | För att |
| --- | --- |
| Klicka på en app | Öppna den, eller ta fram dess fönster. Klicka igen för att växla mellan dess fönster |
| Mittenklicka på en app | Öppna ett nytt fönster |
| Högerklicka på en app | Behålla den i dockan, ta bort den eller avsluta den |
| Dra en ikon längs dockan | Flytta den. Att dra en körande app in bland de andra behåller den där |
| Dra appknappen mot en annan kant av skärmen | Flytta dockan dit |
| Högerklicka på appknappen | Ställa in _Position_, _Layout_, _Synlighet_ och _Bakgrund_ |
| Högerklicka på en app i rutnätet, eller tryck på `Delete` | Avinstallera den |

Några appar svarar annorlunda på ett klick. Files tar bara tillbaka ett fönster från arbetsytan du är på och öppnar annars ett nytt. Terminal och Agent startar alltid ett annat fönster, fast ett minimerat fönster kommer tillbaka först. Appar du behåller i dockan är uttonade medan de inte körs.

Appknappens meny, _Utseende_ i Omarchy-menyn och kommandon i en terminal ändrar alla samma inställningar:

| Inställning | Vad den gör | I Omarchy-menyn | Från en terminal |
| --- | --- | --- | --- |
| _Position_ | Väljer kanten av skärmen som dockan sitter på | _Utseende > Docka > Position_ | `omarchy dock position left` |
| _Layout_ | Ställer in [standardlayouten](#the-default-layout) | _Utseende > Arbetsytans layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Synlighet_ | Håller dockan alltid på, får den första appen att gömma den, eller håller den alltid dold | _Utseende > Docka > Synlighet_ | `omarchy dock visibility always` |
| _Bakgrund_ | Håller ikonerna alltid _Glassy_ eller _Clear_ | _Utseende > Docka > Bakgrund_ | `omarchy dock background glassy` |

Om du inte ställer in en bakgrund står ikonerna nakna på en tom arbetsyta, och på en glasartad hylla som suddar ut det som finns bakom dem när arbetsytan har ett fönster.

För att stänga av dockan, använd _Utseende > Docka > Synlighet > Inaktivera_ eller `omarchy dock visibility off`. Den kommer då bara fram medan ett fönster är minimerat, så att du kan få tillbaka det fönstret, om inte panelen har en [fönsterlista eller menyrad](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Skrivbordsikoner

Skrivbordet är tomt som det kommer. _Utseende > Skrivbordsikoner_ placerar ikoner längs dess vänstra eller högra sida, för din dator, hemmapp, dokument, disk, nätverk, webbläsare, terminal, inställningar och papperskorg. Dubbelklicka på en för att öppna den.

För att bara ha några av dem, namnge dem du vill ha, i ordning:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppera fönster

En grupp är flera fönster som delar en kakelplatta, som flikar. Du grupperar fönster med `Super + G`. När du är i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ett fönster ut ur grupperingen med `Super + Alt + G` eller montera ner hela gruppen genom att trycka på `Super + G` igen. Slutligen kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Att poppa ut fönster

Du kan poppa ut ett fönster från dess arbetsytetilldelning med `Super + O`. Det fäster det som ett flytande fönster som följer dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

![Aktivitetsmonitorn utpoppad och flytande ovanför två kaklade fönster](images/navigation-popped-window.webp)

### Scratchpad-arbetsyta

Det finns en särskild scratchpad-arbetsyta i full storlek som lägger sig över arbetsytan du är på just nu. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal du vill interagera med snabbt utan att lämna den aktuella arbetsytan.

### Quake-konsol

Slutligen finns det en Quake-konsol i halv höjd som faller ner över arbetsytan du är på just nu. Växla den med `Super + the key above Tab` (grave på US-layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den en terminal. Om du hellre vill ha din standard[agent](32-ai.md) där, välj den under _Konfiguration > Tangentbord > Qconsole_. Maskiner installerade innan den här inställningen fanns stannar på agenten tills du ändrar det.

Medan konsolen håller ett enda fönster faller den ner som en centrerad panel i stället för att spänna över skärmen. Lägg en andra app på den och den går tillbaka till full bredd, så att de två får plats att sitta sida vid sida.

För att flytta ett fönster från antingen scratchpad eller konsolen, skicka det direkt till en annan arbetsyta med något som `Super + Shift + 1`.

### Det tar lite tid att vänja sig!

Det tar en liten stund att vänja sig vid att navigera på skrivbordet så här, men när du väl gör det blir det svårt att gå tillbaka till en traditionell musstyrd skrivbordsupplevelse!
