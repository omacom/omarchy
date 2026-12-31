# Terminal-apps

En TUI (terminal user interface) er en fuldskærmsapp, der kører inde i terminalen og styres fra tastaturet. Omarchy satser på dem, fordi de er hurtige, de følger dit tema, og de virker på samme måde over SSH. Det er dem, der er installeret fra start.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) er et dejligt alternativ til noget som GitHub Desktop-applikationen, og den kører inde i terminalen.

Du kan køre den direkte ved at gå til en vilkårlig mappe, der administreres af Git, og køre `lazygit`. Eller du kan køre den inde i [Neovim](30-neovim.md), hvor den kan startes med `Space G G`.

Du hopper mellem de forskellige paneler med `Tab`. I panelet Files vælger du filer til staging med `Space`, og derefter kan du oprette en ny commit med `c`. Du kan se alle de tilgængelige kommandoer med `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) er en smuk ressourceovervågning, der viser forbrug af hukommelse, CPU, disk og netværk. Den viser også alle aktive processer og lader dig administrere dem.

Omarchy kalder den Activity Monitor (Task Manager, hvis du kommer fra Windows), og du starter den fra appstarteren eller ved at trykke på `Super + Shift + T`. Den åbner som et flydende vindue, som du kan lægge i fliselayout med `Super + T`.

## Herdr

[Herdr](https://herdr.dev) er en terminal-workspace-manager lavet til at køre kodende [agenter](32-ai.md). Den giver dig workspaces, faner og paneler og holder dem alle kørende i en vedvarende session, du kan koble fra og vende tilbage til senere, meget ligesom [Tmux](25-terminal.md#tmux).

Du starter den (eller genopretter forbindelsen til din eksisterende session) fra appstarteren eller med `Super + Ctrl + Return`. Omarchy leverer en Herdr-konfiguration, der spejler dens Tmux-konfiguration, så prefix-tasten også er `Ctrl + Space` her. Du kan gennemse alle genvejstasterne med `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) viser systemoplysninger som kerneversion, oppetid, tema, CPU, hukommelse og mere. Det er en efterfølger til det populære neofetch-værktøj.

Omarchy har pakket dette som _System > About_ i Omarchy-menuen (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) er en retro terminal-musikafspiller inspireret af Winamp 2.x, komplet med indbyggede radiostationer til lo-fi beats. Start den med `Super + Shift + Alt + M`, eller fra Omarchy-menuen under _Apps_. Tryk på `?` for den fulde liste over taster.

## Hvad med Wi-Fi og Bluetooth?

Du finder ikke TUI'er til Wi-Fi og Bluetooth. De opgaver hører til panelerne i [den øverste bjælke](09-the-top-bar.md#the-panels). Klik på Wi-Fi-ikonet i den øverste bjælke (eller tryk på `Super + Ctrl + N`) for at se netværk og oprette forbindelse, og klik på Bluetooth-ikonet (eller tryk på `Super + Ctrl + B`) for at parre og tilslutte enheder. Se [netværk](36-networking.md) for mere.

## Tilføj dine egne

Ethvert terminalprogram kan få den fulde appbehandling. Gå til _Install > TUI_ i Omarchy-menuen (`Super + Space`), giv det et navn, en startkommando, en vinduesstil og et ikon, og så dukker det op i appstarteren ligesom enhver anden applikation. Du kan fjerne det igen under _Remove > TUI_.
