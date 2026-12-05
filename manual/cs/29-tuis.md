# Terminálové aplikace

TUI (terminálové uživatelské rozhraní) je aplikace přes celou obrazovku, která běží uvnitř terminálu a ovládá se z klávesnice. Omarchy na ně sází, protože jsou rychlé, řídí se vaším tématem a přes SSH fungují stejně. Tady jsou ty, které jsou nainstalované.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) je příjemná alternativa k něčemu jako aplikaci GitHub Desktop a běží uvnitř terminálu.

Můžete ho spustit přímo: přejděte do libovolného adresáře spravovaného Gitem a spusťte `lazygit`. Nebo ho můžete spustit uvnitř [Neovim](30-neovim.md), kde ho nastartujete pomocí `Space G G`.

Mezi různými panely přeskakujete pomocí `Tab`. V panelu Files vybíráte soubory ke stagingu pomocí `Space` a pak můžete vytvořit nový commit pomocí `c`. Všechny dostupné příkazy uvidíte pomocí `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) je krásný správce zdrojů, který ukazuje využití paměti, CPU, disku a sítě. Také vypisuje všechny aktivní procesy a umožňuje vám je spravovat.

Omarchy mu říká Activity Monitor (Správce úloh, pokud přecházíte z Windows) a spustíte ho ze spouštěče aplikací nebo stisknutím `Super + Shift + T`. Otevře se jako plovoucí okno, které můžete přepnout do dlaždicového režimu pomocí `Super + T`.

## Herdr

[Herdr](https://herdr.dev) je správce pracovních prostorů pro terminál vytvořený pro spouštění kódovacích [agentů](32-ai.md). Dává vám pracovní prostory, karty a panely a drží je všechny spuštěné v trvalé relaci, od které se můžete odpojit a později se k ní vrátit, podobně jako [Tmux](25-terminal.md#tmux).

Spustíte ho (nebo se znovu připojíte ke své stávající relaci) ze spouštěče aplikací nebo pomocí `Super + Ctrl + Return`. Omarchy dodává konfiguraci Herdr, která zrcadlí jeho konfiguraci Tmuxu, takže prefixová klávesa je i tady `Ctrl + Space`. Všechny klávesové zkratky si můžete prohlédnout pomocí `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) zobrazuje informace o systému, jako je verze kernelu, doba běhu, téma, CPU, paměť a další. Je nástupcem oblíbeného nástroje neofetch.

Omarchy to zabalila jako _System > About_ v nabídce Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) je retro hudební přehrávač pro terminál inspirovaný Winampem 2.x, včetně vestavěných rádiových stanic s lo-fi beaty. Spustíte ho pomocí `Super + Shift + Alt + M` nebo z nabídky Omarchy pod _Apps_. Stisknutím `?` zobrazíte úplný seznam kláves.

## Co Wi-Fi a Bluetooth?

TUI pro Wi-Fi a Bluetooth nenajdete. Tyhle práce patří panelům v [horní liště](09-the-top-bar.md#the-panels). Klikněte na ikonu Wi-Fi v horní liště (nebo stiskněte `Super + Ctrl + N`), abyste viděli sítě a připojili se, a klikněte na ikonu Bluetooth (nebo stiskněte `Super + Ctrl + B`), abyste spárovali a připojili zařízení. Další informace najdete v části [síťování](36-networking.md).

## Přidání vlastní

Plného zacházení jako s aplikací se může dočkat každý terminálový program. Jděte do _Install > TUI_ v nabídce Omarchy (`Super + Space`), dejte mu název, příkaz pro spuštění, styl okna a ikonu a objeví se ve spouštěči aplikací jako každá jiná aplikace. Znovu ho můžete odstranit pod _Remove > TUI_.
