# Terminalske aplikacije

TUI (terminalski uporabniški vmesnik) je celozaslonska aplikacija, ki teče znotraj terminala in jo upravljate s tipkovnico. Omarchy se nanje močno naslanja, ker so hitre, sledijo vaši temi in delujejo enako prek SSH. Tu so tiste, ki so že nameščene.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) je prijetna alternativa nečemu, kot je aplikacija GitHub Desktop, in teče znotraj terminala.

Zaženete ga lahko neposredno, tako da greste v katerikoli imenik, ki ga upravlja Git, in zaženete `lazygit`. Lahko pa ga zaženete znotraj [Neovim](30-neovim.md), kjer ga zaženete s `Space G G`.

Med različnimi podokni skačete z `Tab`. V podoknu Files datoteke za staging izberete s `Space`, nato pa lahko z `c` ustvarite nov commit. Vse razpoložljive ukaze si lahko ogledate z `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) je lep upravljalnik virov, ki prikazuje porabo pomnilnika, CPU, diska in omrežja. Navaja tudi vse aktivne procese in vam omogoča, da jih upravljate.

Omarchy ga imenuje Activity Monitor (Task Manager, če prihajate z Windows), zaženete pa ga iz zaganjalnika aplikacij ali s pritiskom na `Super + Shift + T`. Odpre se kot plavajoče okno, ki ga lahko razporedite v ploščice s `Super + T`.

## Herdr

[Herdr](https://herdr.dev) je upravljalnik delovnih prostorov v terminalu, ustvarjen za poganjanje kodirnih [agentov](32-ai.md). Omogoča vam delovne prostore, zavihke in podokna ter jih vse ohranja zagnane v obstojni seji, iz katere se lahko odklopite in se vanjo pozneje vrnete, podobno kot [Tmux](25-terminal.md#tmux).

Zaženete ga (ali se znova priklopite na obstoječo sejo) iz zaganjalnika aplikacij ali s `Super + Ctrl + Return`. Omarchy prinaša konfiguracijo za Herdr, ki zrcali njegovo konfiguracijo za Tmux, zato je tipka za predpono tudi tu `Ctrl + Space`. Vse bližnjice na tipkovnici lahko prebrskate s `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) prikazuje informacije o sistemu, kot so različica jedra, čas delovanja, tema, CPU, pomnilnik in še več. Je naslednik priljubljenega orodja neofetch.

Omarchy ga je zapakiral kot _System > About_ v meniju Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) je retro predvajalnik glasbe v terminalu, ki ga je navdihnil Winamp 2.x, skupaj z vgrajenimi radijskimi postajami za lo-fi beate. Zaženite ga s `Super + Shift + Alt + M` ali iz menija Omarchy pod _Apps_. Pritisnite `?` za celoten seznam tipk.

## Kaj pa Wi-Fi in Bluetooth?

Za Wi-Fi in Bluetooth ne boste našli TUI-jev. Te naloge pripadajo panelom v [zgornji vrstici](09-the-top-bar.md#the-panels). Kliknite ikono Wi-Fi v zgornji vrstici (ali pritisnite `Super + Ctrl + N`), da si ogledate omrežja in se povežete, in kliknite ikono Bluetooth (ali pritisnite `Super + Ctrl + B`), da seznanite in povežete naprave. Za več informacij glejte [omrežje](36-networking.md).

## Dodajanje lastnih

Vsak terminalski program lahko dobi popolno obravnavo kot aplikacija. Pojdite na _Install > TUI_ v meniju Omarchy (`Super + Space`), mu dajte ime, ukaz za zagon, slog okna in ikono in pojavil se bo v zaganjalniku aplikacij kot vsaka druga aplikacija. Znova ga lahko odstranite pod _Remove > TUI_.
