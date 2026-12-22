# Terminalappar

En TUI (terminal user interface) är en app i helskärm som körs inne i terminalen och styrs från tangentbordet. Omarchy lutar sig mot dem eftersom de är snabba, de följer ditt tema, och de fungerar likadant över SSH. Det här är de som kommer installerade.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) är ett härligt alternativ till något som GitHub Desktop-appen, och den körs inne i terminalen.

Du kan köra den direkt genom att gå till valfri katalog som hanteras av Git och köra `lazygit`. Eller så kan du köra den inne i [Neovim](30-neovim.md) där den kan startas med `Space G G`.

Du hoppar mellan de olika panelerna med `Tab`. I Files-panelen väljer du filer för staging med `Space`, och sedan kan du skapa en ny commit med `c`. Du kan se alla tillgängliga kommandon med `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) är en vacker resurshanterare som visar minnes-, CPU-, disk- och nätverksanvändning. Den listar också alla aktiva processer och låter dig hantera dem.

Omarchy kallar den Activity Monitor (Task Manager, om du kommer från Windows), och du startar den från appstartaren eller genom att trycka på `Super + Shift + T`. Den öppnas som ett flytande fönster, som du kan göra till en tile med `Super + T`.

## Herdr

[Herdr](https://herdr.dev) är en arbetsytehanterare för terminalen gjord för att köra kodnings[agenter](32-ai.md). Den ger dig arbetsytor, flikar och paneler, och håller alla igång i en beständig session som du kan koppla loss från och komma tillbaka till senare, ungefär som [Tmux](25-terminal.md#tmux).

Du startar den (eller återansluter till din befintliga session) från appstartaren eller med `Super + Ctrl + Return`. Omarchy levereras med en Herdr-konfiguration som speglar dess Tmux-konfiguration, så prefixtangenten är `Ctrl + Space` här också. Du kan bläddra bland alla snabbtangenter med `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) visar systeminformation, som kärnversion, uppetid, tema, CPU, minne med mera. Den är en efterföljare till det populära neofetch-verktyget.

Omarchy har paketerat detta som _System > About_ i Omarchy-menyn (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) är en retromusikspelare för terminalen inspirerad av Winamp 2.x, komplett med inbyggda radiostationer för lo-fi beats. Starta den med `Super + Shift + Alt + M`, eller från Omarchy-menyn under _Apps_. Tryck på `?` för hela listan över tangenter.

## Vad gäller Wi-Fi och Bluetooth?

Du hittar inga TUI:er för Wi-Fi och Bluetooth. De jobben tillhör panelerna i [den övre raden](09-the-top-bar.md#the-panels). Klicka på Wi-Fi-ikonen i den övre raden (eller tryck på `Super + Ctrl + N`) för att se nätverk och ansluta, och klicka på Bluetooth-ikonen (eller tryck på `Super + Ctrl + B`) för att para ihop och ansluta enheter. Se [nätverk](36-networking.md) för mer.

## Lägga till dina egna

Valfritt terminalprogram kan få hela appbehandlingen. Gå till _Install > TUI_ i Omarchy-menyn (`Super + Space`), ge den ett namn, ett startkommando, en fönsterstil och en ikon, så dyker den upp i appstartaren som vilken annan app som helst. Du kan ta bort den igen under _Remove > TUI_.
