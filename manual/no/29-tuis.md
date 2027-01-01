# Terminalapper

En TUI (terminal user interface) er en fullskjermsapp som kjører inne i terminalen og styres fra tastaturet. Omarchy satser på dem fordi de er raske, de følger temaet ditt, og de fungerer på samme måte over SSH. Dette er de som følger med installert.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) er et herlig alternativ til noe som GitHub Desktop-applikasjonen, og den kjører inne i terminalen.

Du kan kjøre den direkte, ved å gå til en hvilken som helst mappe som administreres av Git og kjøre `lazygit`. Eller du kan kjøre den inne i [Neovim](30-neovim.md) der den kan startes med `Space G G`.

Du hopper mellom de ulike panelene med `Tab`. I Files-panelet velger du filer for staging med `Space`, og deretter kan du opprette en ny commit med `c`. Du kan se alle de tilgjengelige kommandoene med `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) er en vakker ressursmonitor som viser bruk av minne, CPU, disk og nettverk. Den lister også opp alle aktive prosesser, og lar deg administrere dem.

Omarchy kaller den Activity Monitor (Task Manager, hvis du kommer fra Windows), og du starter den fra appstarteren eller ved å trykke `Super + Shift + T`. Den åpnes som et flytende vindu, som du kan flislegge med `Super + T`.

## Herdr

[Herdr](https://herdr.dev) er en arbeidsområdebehandler for terminalen laget for å kjøre kode-[agenter](32-ai.md). Den gir deg arbeidsområder, faner og paneler, og holder dem alle kjørende i en vedvarende økt du kan koble fra og komme tilbake til senere, omtrent som [Tmux](25-terminal.md#tmux).

Du starter den (eller kobler deg til den eksisterende økten din igjen) fra appstarteren eller med `Super + Ctrl + Return`. Omarchy leverer en Herdr-konfigurasjon som speiler Tmux-konfigurasjonen, så prefikstasten er `Ctrl + Space` her også. Du kan bla gjennom alle hurtigtastene med `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) viser systeminformasjon, som kjerneversjon, oppetid, tema, CPU, minne og mer. Den er en etterfølger til det populære neofetch-verktøyet.

Omarchy har pakket dette som _System > About_ i Omarchy-menyen (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) er en retro musikkspiller for terminalen inspirert av Winamp 2.x, komplett med innebygde radiostasjoner for lo-fi beats. Start den med `Super + Shift + Alt + M`, eller fra Omarchy-menyen under _Apps_. Trykk `?` for den fullstendige listen over taster.

## Hva med Wi-Fi og Bluetooth?

Du finner ingen TUI-er for Wi-Fi og Bluetooth. De jobbene hører til panelene i [toppfeltet](09-the-top-bar.md#the-panels). Klikk på Wi-Fi-ikonet i toppfeltet (eller trykk `Super + Ctrl + N`) for å se nettverk og koble til, og klikk på Bluetooth-ikonet (eller trykk `Super + Ctrl + B`) for å pare og koble til enheter. Se [nettverk](36-networking.md) for mer.

## Legg til dine egne

Ethvert terminalprogram kan få den fulle appbehandlingen. Gå til _Install > TUI_ i Omarchy-menyen (`Super + Space`), gi det et navn, en startkommando, en vindusstil og et ikon, så dukker det opp i appstarteren som enhver annen applikasjon. Du kan fjerne det igjen under _Remove > TUI_.
