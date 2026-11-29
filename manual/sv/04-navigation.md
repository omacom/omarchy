# Navigering

Allt i Omarchy sker via tangentbordet — _ALLT!_ När systemet startar första gången kan du bokstavligen inte göra ett dugg med enbart musen. Men du kan trycka på `Super + Space` för att visa Omarchy-menyn och härifrån kan du göra nästan allt.

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att styra systemet för det mesta. Vi kan göra det snabbare än så! Alla de viktigaste programmen är bundna direkt till enskilda snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så får du se magin med Hyprlands tiling i aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan sedan trycka på `Super + J` för att stapla dem ovanpå varandra i stället för sida vid sida:

 ![navigation-stacked](images/navigation-stacked.webp)

Tryck på `Super + J` igen för att återställa dem till positionerna sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Aktivitetsmonitorn. Den visas som ett flytande fönster, med en titelrad att dra det i och knappar för att minimera, maximera och stänga det. Varje flytande fönster får en sådan, var det än befinner sig. Du kan lägga det i tiling med `Super + T` (och trycka på det igen för att göra det flytande igen). Tryck nu på `Super + Shift + F` för att öppna filhanteraren. Du får en snygg fyrvägsuppställning:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerar mellan fönstren du vill ska vara aktiva med `Super + Arrow`. Det växlar fokus och flyttar markören till mitten av det nya programmet. Vid kanten av en skärm fortsätter det till bildskärmen på den sidan.

Om du trycker på `Super + Shift + 2` flyttar du det aktuella fokuserade programmet till den andra arbetsytan. `Super + Shift + 1` flyttar tillbaka det. (Och `Super + Shift + Alt + 2` flyttar det aktuella fokuserade programmet till den andra arbetsytan utan att växla till den).

Med mer än en bildskärm har varje bildskärm sina egna arbetsytor 1 till 10. `Super + 2` går till den andra arbetsytan på bildskärmen du befinner dig på, och varje bildskärms översta fält visar dess egna arbetsytor och den den visar. `Super + Tab` växlar mellan arbetsytorna på bildskärmen du befinner dig på. `Super + Shift + Ctrl + Arrows` flyttar fönstret du befinner dig på till bildskärmen i den riktningen, till arbetsytan den visar, och `Super + Shift + Alt + Arrows` flyttar arbetsytan du befinner dig på till bildskärmen i den riktningen, där den tar samma nummer om det är ledigt. En bildskärm behåller sina arbetsytor när du kopplar ur den: de ansluter till en annan skärms, numrerade efter dem den redan har, och går tillbaka under sina gamla nummer när bildskärmen återvänder.

Om du håller ned `Super` och använder musen för att klicka på ett fönster kan du ordna om var det sitter. Om du håller ned `Super` och använder högerknappen på musen kan du fritt ändra storlek på fönstret.

Du stänger ett fönster med `Super + W` eller `Super + Q` (och stänger alla fönster med `Ctrl + Alt + Delete`).

Du kan också gå till fullskärm med `Super + F` eller till och med bara full bredd (med det översta fältet kvar) med `Super + Alt + F` eller fullskärm i ett fönster med `Super + Ctrl + F` (bra för YouTube!).

### Dwindle jämfört med scrolling-layout

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enskild arbetsyta synliga hela tiden, även om den måste krympa dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan också välja att förvandla en arbetsyta till scrolling-layouten där fönster radades upp sida vid sida, bortom skärmens synliga kant. Eller du kan göra den flytande, där fönster överlappar fritt och du placerar dem själv.

Att trycka på `Super + L` gör en enskild arbetsyta flytande, att trycka på det igen gör den till scrolling, och ett tredje tryck återställer den till dwindle. `Super + Alt + L` går igenom dem åt andra hållet. Ett fönster som ändå flyter — ett du har poppat ut med `Super + T`, eller ett program som alltid öppnas flytande — fortsätter att flyta när arbetsytan går tillbaka till tiling. Det översta fältet markerar arbetsytan du befinner dig på med dess layout: en fyrkant för dwindle, en triangel för flytande och en cirkel för scrolling. Att klicka på den markeringen växlar också layouten, och det gör även visningstangenten på bärbara datorer som har en sådan.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valet gäller per arbetsyta, och det sitter kvar. Så du kan ha arbetsyta 1 på dwindle för surfning och arbetsyta 2 på scrolling för kod, och de kommer tillbaka på det sättet efter en omstart.

Om du vill använda scrolling-layouten som standard kan du ställa in det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar, och du flyttar och storleksändrar dem själv. Varje fönster får en titelrad i ditt temas färger, med knappar för att minimera, maximera och stänga. `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess program för att ta tillbaka det. Klicka på ett fönster för att ta fram det. Ändra storlek på det från valfri kant eller valfritt hörn. Dubbelklicka på en titelrad för att maximera fönstret medan det översta fältet förblir synligt, och igen för att få tillbaka dess gamla storlek. Chrome och andra Chromium-baserade webbläsare, Disks och Document Viewer hoppar över titelraden och använder sin egen sidhuvud i stället; `Super + Alt + F` maximerar dem, och `Super + M` minimerar dem.

Varje arbetsyta har en docka, med dina fästa program, allt som körs, och ett rutnät med alla program bakom programknappen, som `Super + Alt + Space` och _Apps_ i Omarchy-menyn också öppnar. Högerklicka på ett program i rutnätet, eller tryck på `Delete`, för att avinstallera det. Klicka på ett program för att öppna det, eller för att ta fram dess fönster; klicka igen för att växla mellan dess fönster. Files tar bara tillbaka ett fönster från arbetsytan du befinner dig på och öppnar annars ett nytt, och Terminal och Agent startar alltid ett till, även om ett minimerat fönster kommer tillbaka först. Mellanklicka för att öppna ett nytt fönster. Dra en ikon längs dockan för att flytta den; att dra ett program som körs in bland de andra behåller det där. Högerklicka för att behålla ett program i dockan, ta bort det, eller avsluta det. Dockan förblir framme medan en arbetsyta är tom, och när arbetsytan väl har ett fönster döljer den sig tills pekaren når dess kant. Ett fullskärmsfönster döljer den helt och hållet. Dra programknappen mot en annan kant av skärmen för att flytta dockan dit. Högerklicka på den för _Position_, för att välja en kant, _Layout_, för att ställa in standardlayouten som _Appearance > Workspace Layout_ gör, och _Visibility_, för att ha dockan alltid på, låta det första programmet dölja den, eller ha den alltid dold. `omarchy dock visibility always` ställer in det från en terminal. Positionen finns också under _Appearance > Dock > Dock Position_, och `omarchy dock position left` ställer in den från en terminal. Program du behåller i dockan är bleknade medan de inte körs. För att behålla dockan till flytande arbetsytor använder du _Appearance > Dock > Dock Only on Floating_ eller `omarchy dock tiling off`.

Nya arbetsytor, och alla du inte har gett en egen layout med `Super + L`, använder standardlayouten. Att ändra standarden återställer varje arbetsyta utan fönster till den, medan en med fönster på behåller layouten den har. Ett fönster som minimerats till dockan räknas fortfarande som ett fönster på arbetsytan det lämnade. Välj den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

### Gruppera fönster

Fönster kan grupperas med `Super + G`. När du väl är i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ett fönster ut ur grupperingen med `Super + Alt + G` eller upplösa hela gruppen genom att trycka på `Super + G` igen. Slutligen kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Fönster som poppas ut

Du kan poppa ut ett fönster från dess arbetsytetilldelning med `Super + O`. Det fäster det som ett flytande fönster som följer med dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbetsyta

Det finns en särskild scratchpad-arbetsyta i full storlek som lägger sig över vilken arbetsyta du än befinner dig på för tillfället. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal du vill interagera med snabbt utan att lämna den aktuella arbetsytan.

### Quake-konsol

Slutligen finns det en Quake-konsol i halv höjd som fälls ned över vilken arbetsyta du än befinner dig på för tillfället. Växla den med `Super + the key above Tab` (grave på US-layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den din standardagent, eller ber dig välja en om du inte har valt någon än. Medan konsolen håller ett enda fönster fälls den ned som en centrerad panel i stället för att spänna över skärmen. Lägg ett andra program på den och den går tillbaka till full bredd, så att de två får plats att sitta sida vid sida.

För att flytta ett fönster från antingen scratchpad eller konsolen skickar du det direkt till en annan arbetsyta med något som `Super + Shift + 1`.

### Det tar lite tid att vänja sig!

Det tar ett tag att vänja sig vid att navigera på skrivbordet på det här sättet, men när du väl gör det blir det svårt att gå tillbaka till en traditionell musdriven skrivbordsupplevelse!
