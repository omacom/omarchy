# Navigering

Allt i Omarchy sker via tangentbordet — _ALLT!_ När systemet startar för första gången kan du bokstavligen inte göra någonting med bara musen. Men du kan trycka på `Super + Space` för att visa Omarchy Menu och härifrån kan du göra i stort sett allt.

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att använda systemet för det mesta. Vi kan bli snabbare än så! Alla de viktigaste programmen är bundna direkt till individuella snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så får du se magin med Hyprlands tiling i praktiken:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan sedan trycka på `Super + J` för att stapla dem ovanpå varandra i stället för sida vid sida:

 ![navigation-stacked](images/navigation-stacked.webp)

Tryck på `Super + J` igen för att återställa dem till positionerna sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Aktivitetsmonitorn. Den visas som ett flytande fönster, med en titelrad att dra det i och knappar för att minimera, maximera, lägga det sida vid sida och stänga det. Varje flytande fönster får en sådan, var det än befinner sig. Du kan lägga det sida vid sida med dess tiling-knapp eller `Super + T` (och trycka på det igen för att göra det flytande igen, eftersom ett fönster som lagts sida vid sida inte har någon titelrad). Tryck nu på `Super + Shift + F` för att öppna filhanteraren. Du får en snygg uppställning i fyra delar:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerar mellan de fönster du vill aktivera med `Super + Arrow`. Det växlar fokus och flyttar markören till mitten av det nya programmet. Vid kanten av en skärm fortsätter det till bildskärmen på den sidan.

Om du trycker på `Super + Shift + 2` flyttar du det aktuella fokuserade programmet till den andra arbetsytan. `Super + Shift + 1` flyttar tillbaka det. (Och `Super + Shift + Alt + 2` flyttar det aktuella fokuserade programmet till den andra arbetsytan utan att växla till den).

Med mer än en bildskärm har varje bildskärm sina egna arbetsytor 1 till 10. `Super + 2` går till den andra arbetsytan på den bildskärm du befinner dig på, och varje bildskärms övre fält visar dess egna arbetsytor och den som den visar. `Super + Tab` bläddrar igenom arbetsytorna på den bildskärm du befinner dig på. `Super + Shift + Ctrl + Arrows` flyttar fönstret du befinner dig på till bildskärmen i den riktningen, till den arbetsyta som den visar, och `Super + Shift + Alt + Arrows` flyttar arbetsytan du befinner dig på till bildskärmen i den riktningen, där den får samma nummer om det är ledigt. En bildskärm behåller sina arbetsytor när du kopplar bort den: de ansluter sig till en annan skärms arbetsytor, numrerade efter dem som den redan har, och går tillbaka till sina gamla nummer när bildskärmen återvänder.

Om du håller ned `Super` och använder musen för att klicka på ett fönster kan du ordna om var det sitter. Om du håller ned `Super` och använder höger musknapp kan du fritt ändra storlek på fönstret.

Du stänger ett fönster med `Super + W` eller `Super + Q` (och stänger alla fönster med `Ctrl + Alt + Delete`).

Du kan också gå till helskärm med `Super + F` eller till och med bara till full bredd (med det övre fältet kvar) med `Super + Alt + F` eller till helskärm inom ett fönster med `Super + Ctrl + F` (bra för YouTube!).

### Dwindle kontra rullningslayout

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enda arbetsyta synliga hela tiden, även om den måste krympa dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan också välja att göra en arbetsyta till rullningslayouten, där fönster radats upp sida vid sida bortom skärmens synliga kant. Eller så kan du göra den flytande, där fönster överlappar fritt och du placerar dem själv.

Att trycka på `Super + L` gör en enskild arbetsyta flytande, att trycka igen gör den rullande, och ett tredje tryck återställer den till dwindle. `Super + Alt + L` går igenom dem åt andra hållet. Ett fönster som ändå flyter — ett som du har poppat ut med `Super + T`, eller en app som alltid öppnas flytande — fortsätter att flyta när arbetsytan går tillbaka till tiling. Det övre fältet markerar den arbetsyta du befinner dig på med dess layout: en kvadrat för dwindle, en triangel för flytande och en cirkel för rullande. Att klicka på den markeringen bläddrar också igenom layouten, och det gör även display-tangenten på bärbara datorer som har en sådan.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valet gäller per arbetsyta, och det sitter kvar. Så du kan ha arbetsyta 1 på dwindle för surfande och arbetsyta 2 på rullande för kod, och de kommer tillbaka på det sättet efter en omstart.

Om du vill använda rullningslayouten som standard kan du ställa in det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar, och du flyttar och storleksändrar dem själv. Varje fönster får en titelrad i ditt temas färger, med knappar för att minimera, maximera, lägga sida vid sida och stänga. `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess app för att ta tillbaka det. Klicka på ett fönster för att föra det längst fram. Ändra storlek på det från valfri kant eller valfritt hörn. Dubbelklicka på en titelrad för att maximera fönstret samtidigt som du behåller det övre fältet i sikte, och igen för att få tillbaka dess gamla storlek. Chrome och andra Chromium-baserade webbläsare, Disks och Document Viewer hoppar över titelraden och använder sin egen sidhuvudsrad i stället; `Super + Alt + F` maximerar dem, och `Super + M` minimerar dem.

Varje arbetsyta har en docka, med dina fästa appar, allt som körs, och ett rutnät med varje app bakom appar-knappen, som `Super + Alt + Space` och _Apps_ i Omarchy-menyn också öppnar. Högerklicka på en app i rutnätet, eller tryck på `Delete`, för att avinstallera den. Klicka på en app för att öppna den, eller för att föra dess fönster längst fram; klicka igen för att bläddra igenom dess fönster. Files tar bara tillbaka ett fönster från den arbetsyta du befinner dig på och öppnar annars ett nytt, och Terminal och Agent startar alltid ytterligare ett, även om ett minimerat fönster kommer tillbaka först. Mellanklick öppnar ett nytt fönster. Dra en ikon längs dockan för att flytta den; att dra en körande app in bland de andra behåller den där. Högerklicka för att behålla en app i dockan, ta bort den eller avsluta den. Dockan stannar ute medan en arbetsyta är tom, och när arbetsytan väl har ett fönster gömmer den sig tills pekaren når dess kant. Ett helskärmsfönster gömmer den helt och hållet. Dra appar-knappen mot en annan kant av skärmen för att flytta dockan dit. Högerklicka på den för _Position_, för att välja en kant, _Layout_, för att ställa in standardlayouten så som _Appearance > Workspace Layout_ gör, och _Visibility_, för att behålla dockan alltid på, låta den första appen gömma den, eller behålla den alltid dold. `omarchy dock visibility always` ställer in det från en terminal. Ikonerna står bara på en tom arbetsyta, och på en glasartad hylla som suddar ut det som finns bakom dem när arbetsytan väl har ett fönster; _Background_ i samma meny behåller dem _Glassy_ eller _Clear_ alltid i stället, så som _Appearance > Dock > Dock Background_ och `omarchy dock background glassy` gör. Positionen finns också under _Appearance > Dock > Dock Position_, och `omarchy dock position left` ställer in den från en terminal. Appar du behåller i dockan är nedtonade medan de inte körs. För att stänga av dockan, använd _Appearance > Dock > Dock Visibility > Disable Dock_ eller `omarchy dock visibility off`.

Nya arbetsytor, och alla som du inte har gett en egen layout med `Super + L`, använder standardlayouten. Att ändra standarden återställer varje arbetsyta utan fönster till den, medan en med fönster på behåller den layout den har. Ett fönster som minimerats till dockan räknas fortfarande som ett fönster på den arbetsyta det lämnade. Välj den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

### Gruppera fönster

Fönster kan grupperas med `Super + G`. När du väl är i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ett fönster ut ur grupperingen med `Super + Alt + G` eller ta isär hela gruppen genom att trycka på `Super + G` igen. Slutligen kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Poppa ut fönster

Du kan poppa ut ett fönster ur dess tilldelning till en arbetsyta med `Super + O`. Det fäster det som ett flytande fönster som följer dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbetsyta

Det finns en särskild scratchpad-arbetsyta i full storlek som lägger sig över den arbetsyta du för närvarande befinner dig på. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal som du vill interagera med snabbt utan att lämna den aktuella arbetsytan.

### Quake-konsol

Slutligen finns det en Quake-konsol i halv höjd som faller ned över den arbetsyta du för närvarande befinner dig på. Växla den med `Super + the key above Tab` (grave på amerikanska layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den din standardagent, eller ber dig välja en om du inte har valt någon än. Medan konsolen innehåller ett enda fönster faller den ned som en centrerad panel i stället för att sträcka sig över skärmen. Lägg en andra app på den och den går tillbaka till full bredd, så att de två får plats att sitta sida vid sida.

För att flytta ett fönster bort från antingen scratchpaden eller konsolen, skicka det direkt till en annan arbetsyta med något som `Super + Shift + 1`.

### Det tar ett tag att vänja sig!

Det tar ett litet tag att vänja sig vid att navigera skrivbordet så här, men när du väl gör det blir det svårt att gå tillbaka till en traditionell musdriven skrivbordsupplevelse!
