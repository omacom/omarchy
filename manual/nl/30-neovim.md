# Neovim

[Neovim](https://neovim.io/) is een toetsenbordgestuurde teksteditor die in de terminal draait. Het is niet de standaardeditor op nieuwe installaties (dat is [Plain](20-guis.md#plain)), maar het wordt geïnstalleerd met een complete setup, het `omarchy-nvim`-pakket, dat met liefde is afgesteld om direct uit de doos het beste te laten zien van wat er mogelijk is. Zonder dat je ook maar één regel configuratie hoeft te schrijven! Het is gebouwd op [LazyVim](https://www.lazyvim.org/), een distributie van Neovim-plugins en -configuraties. Het is geweldig.

Neovim is een moderne implementatie van [de vi-editor](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) die helemaal terug in 1976 is gemaakt door Bill Joy. Het is een modale editor waarbij de invoegmodus en de commandmodus gescheiden zijn, en het is een beetje een superkracht zodra je zelfs maar een subset leert van de ongelooflijk diepe set toetscommando's. Maar het is ook nogal een leercurve!

## Neovim starten

Meestal is het het makkelijkst om Neovim vanuit de terminal aan te sturen door naar de map te navigeren waarin je wilt werken en `n` te typen. De `n` is de alias voor `nvim`, waarmee standaard de huidige map wordt geopend. Je kunt een enkel bestand openen met `n myfile.txt`.

`Super + Shift + N` start je standaardeditor, wat Plain is op nieuwe installaties. Kies Neovim onder _Setup > Defaults > Editor_ om in plaats daarvan Neovim te laten starten.

## Vim leren

Als je helemaal nieuw bent met bewerken in vim-stijl, raad ik je aan om [ThePrimeagen's Vim As Your Editor-serie](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) op YouTube te bekijken. Daar leer je de basis. Weet alleen dat het, anders dan bij meer vertrouwde mainstream-editors, langer gaat duren voordat je vim enigszins onder de knie hebt. Maar zodra dat lukt, is de beloning ook groter.

Als je de basis van de vim-taal wilt oppikken, heb ik geschreven over [de driedelige syntaxis](https://world.hey.com/dhh/wonderful-vi-a1d034d3) en hoe je die vette combo-moves uitvoert!

Neovim is in feite eindeloos configureerbaar. Als je echt helemaal los wilt gaan, kun je je eigen Neovim-configuratie helemaal vanaf nul maken. Er is een geweldige cursus van [Typecraft over Neovim vanaf nul instellen](https://www.youtube.com/watch?v=zHTeCSVAFNY). En [ThePrimeagen heeft er ook een](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVim-basis

Ik ga je in deze korte introductie geen vim leren, maar ik kan je wel een paar basisdingen van LazyVim laten zien, en hoe je je weg vindt.

Ten eerste heeft Neovim het idee van de leader-toets. Dat is in feite de toegangspoort tot alle commando's. LazyVim heeft die ingesteld op `Space`. Druk daar dus gewoon op, wacht een seconde, en je ziet een heleboel opties inline uitgelegd.

Hier zijn een paar basiscommando's die ik de hele tijd gebruik:

- `Space Space` - Fuzzy-zoek een willekeurig bestand in de huidige map.
- `Space S G` - Doorzoek alle bestanden met grep met een preview.
- `Space E` - Schakel de bestandsboom aan/uit.
- `Ctrl + W W` - Spring van de bestandsboom naar de editor en weer terug.
- `Shift + H` - Ga naar links tussen de open tabbladen (vim noemt ze buffers).
- `Shift + L` - Ga naar rechts tussen de open tabbladen.
- `Space B D` - Sluit een tabblad.
- `Space B O` - Sluit alle andere tabbladen behalve het huidige.
- `Space G G` - Start LazyGit in een zwevend paneel vanuit de huidige map.
- `Space U W` - Schakel zachte tekstterugloop aan/uit.

Terwijl je in de bestandsboom bent (`Space E` om hem te tonen, `Ctrl + W W` om ernaartoe te springen), kun je een nieuw bestand toevoegen met `a` of een nieuwe map met `A`. Druk op `?` terwijl je in de boom bent om alle commando's te zien.

Je kunt alle mogelijke commando's zien op [de LazyVim Keymaps-pagina](https://www.lazyvim.org/keymaps), en de bovenstaande staan ook in het [sneltoetsen](10-hotkeys.md#neovim-w-lazyvim)-overzicht.

## Neovim gebruiken voor sudo-bewerkingen

Als je bestanden moet bewerken die je alleen als beheerder (root) kunt wijzigen, voer dan `sudoedit /etc/sudoers.d/00-sudo-only-file` uit. Daarmee wordt je standaardeditor geopend, dus stel Neovim in onder _Setup > Defaults > Editor_ als je het daar wilt hebben met al je plugins.
