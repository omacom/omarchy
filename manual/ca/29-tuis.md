# Aplicacions de terminal

Una TUI (terminal user interface) és una aplicació de pantalla completa que s'executa dins del terminal i es controla des del teclat. Omarchy hi confia perquè són ràpides, segueixen el teu tema i funcionen igual per SSH. Aquestes són les que vénen instal·lades.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) és una alternativa deliciosa a una cosa com l'aplicació GitHub Desktop, i s'executa dins del terminal.

Pots executar-la directament, anant a qualsevol directori gestionat per Git i executant `lazygit`. O pots executar-la dins de [Neovim](30-neovim.md) on es pot iniciar amb `Space G G`.

Saltes entre els diferents panells amb `Tab`. Al panell Files, selecciones fitxers per a la preparació amb `Space`, i després pots crear un nou commit amb `c`. Pots veure totes les ordres disponibles amb `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) és un bell gestor de recursos que mostra l'ús de memòria, CPU, disc i xarxa. També llista tots els processos actius i et permet gestionar-los.

Omarchy l'anomena Activity Monitor (el Task Manager, si véns de Windows), i l'inicies des del llançador d'aplicacions o prement `Super + Shift + T`. S'obre com una finestra flotant, que pots posar en mosaic amb `Super + T`.

## Herdr

[Herdr](https://herdr.dev) és un gestor d'espais de treball de terminal fet per executar [agents](32-ai.md) de programació. Et dona espais de treball, pestanyes i panells, i els manté tots en funcionament en una sessió persistent de la qual pots desconnectar-te i a la qual pots tornar més tard, molt semblant a [Tmux](25-terminal.md#tmux).

L'inicies (o et tornes a connectar a la teva sessió existent) des del llançador d'aplicacions o amb `Super + Ctrl + Return`. Omarchy inclou una configuració de Herdr que reflecteix la seva configuració de Tmux, de manera que la tecla de prefix aquí també és `Ctrl + Space`. Pots consultar totes les dreceres de teclat amb `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) mostra informació del sistema, com la versió del nucli, el temps de funcionament, el tema, la CPU, la memòria i més. És el successor de la popular eina neofetch.

Omarchy ho ha empaquetat com a _System > About_ al menú d'Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) és un reproductor de música de terminal retro inspirat en Winamp 2.x, complet amb emissores de ràdio integrades per a ritmes lo-fi. Llança'l amb `Super + Shift + Alt + M`, o des del menú d'Omarchy a _Apps_. Prem `?` per obtenir la llista completa de tecles.

## I què passa amb el Wi-Fi i el Bluetooth?

No trobaràs TUI per al Wi-Fi i el Bluetooth. Aquestes feines corresponen als panells de [la barra superior](09-the-top-bar.md#the-panels). Fes clic a la icona de Wi-Fi de la barra superior (o prem `Super + Ctrl + N`) per veure les xarxes i connectar-t'hi, i fes clic a la icona de Bluetooth (o prem `Super + Ctrl + B`) per aparellar i connectar dispositius. Consulta [xarxes](36-networking.md) per a més informació.

## Afegir-ne de teves

Qualsevol programa de terminal pot rebre el tractament complet d'aplicació. Vés a _Install > TUI_ al menú d'Omarchy (`Super + Space`), dona-li un nom, una ordre de llançament, un estil de finestra i una icona, i apareixerà al llançador d'aplicacions com qualsevol altra aplicació. Pots eliminar-la de nou a _Remove > TUI_.
