# Navigering

Allt i Omarchy sker via tangentbordet — _ALLT!_ När systemet startar för första gången kan du bokstavligen inte göra någonting enbart med musen. Men du kan trycka på `Super + Space` för att visa Omarchy-menyn, och härifrån kan du göra nästan allt.

Men Omarchy-menyn är inte ens tänkt att vara det huvudsakliga sättet att använda systemet för det mesta. Vi kan bli snabbare än så! Alla de viktigaste programmen är bundna direkt till egna snabbtangenter. Du startar terminalen med `Super + Return` och en webbläsare med `Super + Shift + Return`. Prova att göra det ena efter det andra, så får du se magin i Hyprlands tiling i aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan sedan trycka på `Super + J` för att stapla dem ovanpå varandra i stället för sida vid sida:

 ![navigation-stacked](images/navigation-stacked.webp)

Tryck på `Super + J` igen för att återställa dem till sina positioner sida vid sida. Prova sedan `Super + Shift + Arrow Right` medan du är i webbläsaren för att byta plats på fönstren.

Prova nu `Super + Shift + T` för att starta Aktivitetsmonitorn. Den visas som ett flytande fönster, med en titelrad att dra det i och knappar för att minimera, maximera, lägga det i layouten och stänga det. Varje flytande fönster får en sådan, var det än befinner sig. Du kan lägga det i layouten med dess layoutknapp eller `Super + T` (och trycka på den igen för att göra det flytande igen, eftersom ett fönster i layouten inte har någon titelrad). Tryck nu på `Super + Shift + F` för att öppna filhanteraren. Du får en snygg fyrvägsuppställning:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerar mellan det fönster du vill ha aktivt med `Super + Arrow`. Det växlar fokus och flyttar markören till mitten av det nya programmet. Vid kanten av en skärm fortsätter det till skärmen på den sidan.

Om du trycker på `Super + Shift + 2` flyttar du det program som för närvarande har fokus till den andra arbetsytan. `Super + Shift + 1` flyttar tillbaka det. (Och `Super + Shift + Alt + 2` flyttar det program som för närvarande har fokus till den andra arbetsytan utan att växla till den).

Med mer än en skärm har varje skärm sina egna arbetsytor 1 till 10. `Super + 2` går till den andra arbetsytan på den skärm du är på, och varje skärms övre fält visar dess egna arbetsytor och den som den visar. `Super + Tab` bläddrar igenom arbetsytorna på den skärm du är på. `Super + Shift + Ctrl + Arrows` flyttar det fönster du är på till skärmen i den riktningen, till den arbetsyta som den visar, och `Super + Shift + Alt + Arrows` flyttar den arbetsyta du är på över till skärmen i den riktningen, där den tar samma nummer om det är ledigt. En skärm behåller sina arbetsytor när du kopplar bort den: de ansluter till en annan skärms arbetsytor, numrerade efter dem som den redan har, och går tillbaka till sina gamla nummer när skärmen kommer tillbaka.

Om du håller ned `Super` och använder musen för att klicka på ett fönster kan du ordna om var det sitter. Om du håller ned `Super` och använder höger musknapp kan du fritt ändra storlek på fönstret.

Du stänger ett fönster med `Super + W` eller `Super + Q` (och stänger alla fönster med `Ctrl + Alt + Delete`).

Du kan också gå till helskärm med `Super + F` eller till och med bara till full bredd (och behålla det övre fältet) med `Super + Alt + F` eller till helskärm inuti ett fönster med `Super + Ctrl + F` (bra för YouTube!).

### Layouten dwindle jämfört med scrolling

Omarchys standardlayout kallas dwindle. Den håller alla fönster du öppnar på en enda arbetsyta synliga hela tiden, även om den måste krympa dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan också välja att göra en arbetsyta till scrolling-layouten där fönster står uppradade sida vid sida, bortom skärmens synliga kant. Eller så kan du göra den flytande, där fönster överlappar fritt och du placerar dem själv.

Att trycka på `Super + L` gör en enda arbetsyta flytande, att trycka på den igen gör den till scrolling, och ett tredje tryck återställer den till dwindle. `Super + Alt + L` går igenom dem åt andra hållet. Ett fönster som flyter ändå — ett som du har plockat ut med `Super + T`, eller ett program som alltid öppnas flytande — fortsätter att flyta när arbetsytan går tillbaka till tiling. Det övre fältet markerar den arbetsyta du är på med dess layout: en fyrkant för dwindle, en triangel för flytande och en cirkel för scrolling. Att klicka på det märket bläddrar också igenom layouten, och det gör även skärmtangenten på bärbara datorer som har en sådan.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valet gäller per arbetsyta, och det stannar kvar. Så du kan behålla arbetsyta 1 på dwindle för surfning och arbetsyta 2 på scrolling för kod, och de kommer tillbaka på det sättet efter en omstart.

Om du vill använda scrolling-layouten som standard kan du ställa in det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytande arbetsytor

En flytande arbetsyta fungerar som ett traditionellt skrivbord: fönster överlappar, och du flyttar och storleksändrar dem själv. Varje fönster får en titelrad i ditt temas färger, med knappar för att minimera, maximera, lägga det i layouten och stänga det. `Super + M` minimerar också det fokuserade fönstret. Ett minimerat fönster väntar i dockan; klicka på dess program för att ta tillbaka det. Klicka på ett fönster för att ta fram det. Ändra storlek på det från valfri kant eller valfritt hörn. Dubbelklicka på en titelrad för att maximera fönstret samtidigt som det övre fältet förblir synligt, och igen för att få tillbaka dess gamla storlek. Chrome och andra Chromium-baserade webbläsare, Disks och Document Viewer hoppar över titelraden och använder i stället sin egen sidhuvudrad; `Super + Alt + F` maximerar dem, och `Super + M` minimerar dem.

Varje arbetsyta har en docka, med dina fästa program, allt som körs och ett rutnät med varje program bakom appar-knappen, som `Super + Alt + Space` och _Apps_ i Omarchy-menyn också öppnar. Högerklicka på ett program i rutnätet, eller tryck på `Delete`, för att avinstallera det. Klicka på ett program för att öppna det eller för att ta fram dess fönster; klicka igen för att bläddra igenom dess fönster. Files tar bara tillbaka ett fönster från den arbetsyta du är på och öppnar annars ett nytt, och Terminal och Agent startar alltid ett till, fast ett minimerat fönster kommer tillbaka först. Klicka med mittenknappen för att öppna ett nytt fönster. Dra en ikon längs dockan för att flytta den; att dra ett program som körs in bland de andra gör att det stannar kvar där. Högerklicka för att behålla ett program i dockan, ta bort det därifrån eller avsluta det. Dockan förblir framme medan en arbetsyta är tom, och när arbetsytan har ett fönster döljer den sig tills pekaren når dess kant. Ett fönster i helskärm döljer den helt och hållet. Dra appar-knappen mot en annan kant av skärmen för att flytta dockan dit. Högerklicka på den för _Position_, för att välja en kant, _Layout_, för att ställa in standardlayouten på samma sätt som _Appearance > Workspace Layout_ gör, och _Visibility_, för att ha dockan alltid på, låta det första programmet dölja den eller ha den alltid dold. `omarchy dock visibility always` ställer in det från en terminal. Ikonerna står på en glansig hylla som gör allt bakom dem suddigt; _Background > Clear_ i samma meny lämnar dem i stället nakna, precis som _Appearance > Dock > Dock Background > Clear Dock_ och `omarchy dock background none` gör. Positionen finns också under _Appearance > Dock > Dock Position_, och `omarchy dock position left` ställer in den från en terminal. Program som du behåller i dockan är uttonade medan de inte körs. För att stänga av dockan använder du _Appearance > Dock > Dock Visibility > Disable Dock_ eller `omarchy dock visibility off`.

Nya arbetsytor, och alla som du inte har gett en egen layout med `Super + L`, använder standardlayouten. Att ändra standarden återställer varje arbetsyta utan fönster till den, medan en arbetsyta med fönster på behåller den layout den har. Ett fönster som har minimerats till dockan räknas fortfarande som ett fönster på den arbetsyta det lämnade. Välj den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` ställer in den från en terminal.

### Gruppera fönster

Fönster kan grupperas med `Super + G`. När du väl är i en grupp kommer varje fönster du startar medan den är aktiv att tillhöra gruppen. Du kan flytta mellan dessa grupperade fönster med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` för att gå direkt till grupperade fönster i ordning.

Du kan flytta ett fönster ut ur grupperingen med `Super + Alt + G` eller ta isär hela gruppen genom att trycka på `Super + G` igen. Slutligen kan du flytta fönster utanför gruppen in i den med `Super + Alt + Arrows`.

### Plocka ut fönster

Du kan plocka ut ett fönster från dess tilldelning till en arbetsyta med `Super + O`. Det fäster det som ett flytande fönster som följer med dig till vilken arbetsyta du än går till. Perfekt för videospelare och liknande.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbetsyta

Det finns en särskild scratchpad-arbetsyta i full storlek som lägger sig över den arbetsyta du för närvarande är på. Du kommer åt det som finns på den med `Super + S`, och du placerar fönster där med `Super + Alt + S`.

Den fungerar bra för kontroller eller en terminal som du snabbt vill interagera med utan att lämna den aktuella arbetsytan.

### Quake-konsol

Slutligen finns det en Quake-konsol i halv höjd som fälls ned över den arbetsyta du för närvarande är på. Växla den med `Super + the key above Tab` (grav accent på amerikanska layouter), och placera ett fönster där med `Super + Shift + the key above Tab`.

Första gången den öppnas startar den din standardagent, eller ber dig välja en om du inte har valt någon ännu. Medan konsolen innehåller ett enda fönster fälls den ned som en centrerad panel i stället för att spänna över skärmen. Lägg ett andra program på den så går den tillbaka till full bredd, så att de två får plats att sitta sida vid sida.

För att flytta ett fönster från antingen scratchpaden eller konsolen skickar du det direkt till en annan arbetsyta med något i stil med `Super + Shift + 1`.

### Det tar lite tid att vänja sig!

Det tar ett tag att vänja sig vid att navigera på skrivbordet så här, men när du väl gör det blir det svårt att gå tillbaka till en traditionell musstyrd skrivbordsupplevelse!
