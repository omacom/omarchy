# Terminalapps

Een TUI (terminal user interface) is een app op volledig scherm die in de terminal draait en vanaf het toetsenbord wordt bediend. Omarchy leunt erop omdat ze snel zijn, je thema volgen en via SSH precies hetzelfde werken. Dit zijn de apps die standaard zijn geïnstalleerd.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) is een heerlijk alternatief voor zoiets als de GitHub Desktop-applicatie, en het draait in de terminal.

Je kunt het rechtstreeks uitvoeren door naar een willekeurige door Git beheerde map te gaan en `lazygit` uit te voeren. Of je kunt het in [Neovim](30-neovim.md) uitvoeren, waar het kan worden gestart met `Space G G`.

Je springt met `Tab` tussen de verschillende panelen. In het paneel Files selecteer je bestanden om te stagen met `Space`, en daarna kun je met `c` een nieuwe commit maken. Je kunt alle beschikbare commando's zien met `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) is een prachtige resourcemanager die geheugen-, CPU-, schijf- en netwerkgebruik toont. Het geeft ook alle actieve processen weer en laat je ze beheren.

Omarchy noemt het Activity Monitor (Taakbeheer, als je van Windows komt), en je start het vanuit de app launcher of door op `Super + Shift + T` te drukken. Het opent als een zwevend venster, dat je met `Super + T` kunt tegelen.

## Herdr

[Herdr](https://herdr.dev) is een terminal workspace manager die is gemaakt voor het uitvoeren van coding-[agenten](32-ai.md). Het geeft je workspaces, tabbladen en panelen, en houdt ze allemaal draaiende in een persistente sessie waarvan je kunt loskoppelen en waar je later naar kunt terugkeren, net als [Tmux](25-terminal.md#tmux).

Je start het (of koppelt opnieuw aan je bestaande sessie) vanuit de app launcher of met `Super + Ctrl + Return`. Omarchy levert een Herdr-configuratie die de Tmux-configuratie spiegelt, dus de prefix-toets is hier ook `Ctrl + Space`. Je kunt alle sneltoetsen bekijken met `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) toont systeeminformatie, zoals kernelversie, uptime, thema, CPU, geheugen en meer. Het is een opvolger van de populaire neofetch-tool.

Omarchy heeft dit verpakt als _Systeem > Over_ in het Omarchy-menu (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) is een retro muziekspeler voor de terminal, geïnspireerd op Winamp 2.x, compleet met ingebouwde radiostations voor lo-fi beats. Start het met `Super + Shift + Alt + M`, of vanuit het Omarchy-menu onder _Apps_. Druk op `?` voor de volledige lijst met toetsen.

## Hoe zit het met Wi-Fi en Bluetooth?

Je vindt geen TUI's voor Wi-Fi en Bluetooth. Die taken horen bij de panelen in [de bovenbalk](09-the-top-bar.md#the-panels). Klik op het Wi-Fi-pictogram in de bovenbalk (of druk op `Super + Ctrl + N`) om netwerken te zien en verbinding te maken, en klik op het Bluetooth-pictogram (of druk op `Super + Ctrl + B`) om apparaten te koppelen en te verbinden. Zie [netwerken](36-networking.md) voor meer informatie.

## Je eigen toevoegen

Elk terminalprogramma kan de volledige app-behandeling krijgen. Ga naar _Installeren > TUI_ in het Omarchy-menu (`Super + Space`), geef het een naam, een startcommando, een vensterstijl en een pictogram, en het verschijnt in de app launcher net als elke andere applicatie. Je kunt het weer verwijderen onder _Verwijderen > TUI_.
