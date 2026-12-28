# Neovim

[Neovim](https://neovim.io/) är en tangentbordsstyrd textredigerare som körs i terminalen. Den är inte standardredigeraren på nya installationer (det är [Plain](20-guis.md#plain)), men den installeras med en komplett uppsättning, paketet `omarchy-nvim`, som har finslipats med kärlek för att visa det bästa av vad som är möjligt direkt från start. Utan att du behöver skriva en enda rad konfiguration! Den bygger på [LazyVim](https://www.lazyvim.org/), en distribution av Neovim-plugins och konfigurationer. Den är fantastisk.

Neovim är en modern implementation av [vi-redigeraren](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) som skapades av Bill Joy redan 1976. Det är en modal redigerare där infogningsläge och kommandoläge är åtskilda, och det är lite av en superkraft när du väl har lärt dig ens bara en del av den otroligt djupa uppsättningen tangentbordskommandon. Men inlärningskurvan är också rejäl!

## Starta Neovim

Det är oftast enklast att köra Neovim från terminalen genom att navigera till katalogen du vill arbeta i och skriva `n`. `n` är aliaset för `nvim`, som som standard öppnar den aktuella katalogen. Du kan öppna en enskild fil med `n myfile.txt`.

`Super + Shift + N` startar din standardredigerare, som är Plain på nya installationer. Välj Neovim under _Setup > Defaults > Editor_ för att den ska starta Neovim i stället.

## Lära sig vim

Om du är helt ny på redigering i vim-stil rekommenderar jag att du kollar in [ThePrimeagens serie Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) på YouTube. Den lär dig grunderna. Var bara medveten om att det, till skillnad från mer välbekanta vanliga redigerare, kommer att ta längre tid för dig att bli grundläggande skicklig med vim. Men när du väl blir det är belöningen också större.

Om du vill lära dig det grundläggande vim-språket har jag skrivit om [den tredelade syntaxen](https://world.hey.com/dhh/wonderful-vi-a1d034d3) och om hur du får till de där sjuka kombinationsmanövrerna!

Neovim går i princip att konfigurera i oändlighet. Om du verkligen vill gå all in kan du skapa din egen Neovim-konfiguration från grunden. Det finns en bra kurs från [Typecraft om att sätta upp Neovim från grunden](https://www.youtube.com/watch?v=zHTeCSVAFNY). Och [ThePrimeagen har en också](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Grunderna i LazyVim

Jag tänker inte lära dig vim i den här korta introduktionen, men jag kan visa dig några grunder i LazyVim och hur du tar dig runt.

Först och främst har Neovim idén med leader-tangenten. Det är i princip porten till alla kommandon. LazyVim har satt den till `Space`. Så tryck bara på den, vänta en sekund, så ser du en massa alternativ förklarade direkt på plats.

Här är några grundläggande kommandon som jag använder hela tiden:

- `Space Space` - Hitta valfri fil i den aktuella katalogen med fuzzy-sökning.
- `Space S G` - Sök i alla filer med grep och förhandsgranskning.
- `Space E` - Växla filträdet på/av.
- `Ctrl + W W` - Hoppa från filträdet till redigeraren och tillbaka.
- `Shift + H` - Flytta åt vänster mellan de öppna flikarna (vim kallar dem buffertar).
- `Shift + L` - Flytta åt höger mellan de öppna flikarna.
- `Space B D` - Stäng en flik.
- `Space B O` - Stäng alla andra flikar utom den aktuella.
- `Space G G` - Starta LazyGit i en flytande ruta från den aktuella katalogen.
- `Space U W` - Växla mjuk radbrytning.

Medan du är i filträdet (`Space E` för att visa det, `Ctrl + W W` för att hoppa dit) kan du lägga till en ny fil med `a` eller en ny katalog med `A`. Tryck på `?` medan du är i trädet för att se alla kommandon.

Du kan se alla möjliga kommandon på [LazyVims sida med tangentkartor](https://www.lazyvim.org/keymaps), och de ovanför finns också i referensen för [snabbtangenter](10-hotkeys.md#neovim-w-lazyvim).

## Använda Neovim för sudo-redigeringar

Om du behöver redigera filer som du bara kan ändra som administratör (root), kör `sudoedit /etc/sudoers.d/00-sudo-only-file`. Det öppnar din standardredigerare, så ställ in Neovim under _Setup > Defaults > Editor_ om du vill ha den där med alla dina plugins.
