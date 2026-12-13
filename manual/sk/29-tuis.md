# Terminálové aplikácie

TUI (terminal user interface) je aplikácia na celú obrazovku, ktorá beží vnútri terminálu a ovláda sa z klávesnice. Omarchy na ne vsádza, pretože sú rýchle, riadia sa vašou témou a fungujú rovnako aj cez SSH. Toto sú tie, ktoré sú nainštalované.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) je skvelá alternatíva k niečomu ako aplikácia GitHub Desktop a beží vnútri terminálu.

Môžete ho spustiť priamo tak, že prejdete do ľubovoľného adresára spravovaného Gitom a spustíte `lazygit`. Alebo ho môžete spustiť vnútri [Neovim](30-neovim.md), kde sa spúšťa pomocou `Space G G`.

Medzi rôznymi panelmi prepínate pomocou `Tab`. V paneli Files vyberáte súbory na staging pomocou `Space` a potom môžete vytvoriť nový commit pomocou `c`. Všetky dostupné príkazy si môžete pozrieť pomocou `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) je krásny správca zdrojov, ktorý ukazuje využitie pamäte, CPU, disku a siete. Zobrazuje aj všetky aktívne procesy a umožňuje ich spravovať.

Omarchy ho volá Activity Monitor (Správca úloh, ak prichádzate z Windowsu) a spustíte ho zo spúšťača aplikácií alebo stlačením `Super + Shift + T`. Otvorí sa ako plávajúce okno, ktoré môžete ukotviť ako dlaždicu pomocou `Super + T`.

## Herdr

[Herdr](https://herdr.dev) je správca pracovných priestorov v termináli vytvorený na spúšťanie kódovacích [agentov](32-ai.md). Dáva vám pracovné priestory, karty a panely a všetky ich necháva bežať v trvalej relácii, od ktorej sa môžete odpojiť a neskôr sa k nej vrátiť, podobne ako [Tmux](25-terminal.md#tmux).

Spustíte ho (alebo sa znova pripojíte k svojej existujúcej relácii) zo spúšťača aplikácií alebo pomocou `Super + Ctrl + Return`. Omarchy dodáva konfiguráciu Herdr, ktorá zrkadlí jeho konfiguráciu Tmux, takže prefixový kláves je tu tiež `Ctrl + Space`. Všetky klávesové skratky si môžete prezrieť pomocou `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) ukazuje systémové informácie, ako je verzia jadra, doba prevádzky, téma, CPU, pamäť a ďalšie. Je nástupcom populárneho nástroja neofetch.

Omarchy ho zabalil ako _System > About_ v menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) je retro hudobný prehrávač v termináli inšpirovaný Winampom 2.x, vrátane vstavaných rozhlasových staníc pre lo-fi beaty. Spustíte ho pomocou `Super + Shift + Alt + M` alebo z menu Omarchy v časti _Apps_. Stlačením `?` zobrazíte úplný zoznam klávesov.

## A čo Wi-Fi a Bluetooth?

TUIs pre Wi-Fi a Bluetooth nenájdete. Tieto úlohy patria panelom v [hornom paneli](09-the-top-bar.md#the-panels). Kliknite na ikonu Wi-Fi v hornom paneli (alebo stlačte `Super + Ctrl + N`), ak chcete vidieť siete a pripojiť sa, a kliknite na ikonu Bluetooth (alebo stlačte `Super + Ctrl + B`) na spárovanie a pripojenie zariadení. Viac nájdete v časti [sieťovanie](36-networking.md).

## Pridanie vlastných

Ktorýkoľvek program v termináli môže dostať plnohodnotné zaobchádzanie ako aplikácia. Prejdite do _Install > TUI_ v menu Omarchy (`Super + Space`), dajte mu názov, príkaz na spustenie, štýl okna a ikonu a zobrazí sa v spúšťači aplikácií ako ktorákoľvek iná aplikácia. Odstrániť ho môžete znova v časti _Remove > TUI_.
