# Neovim

[Neovim](https://neovim.io/) és un editor de text que es controla amb el teclat i s'executa al terminal. No és l'editor predeterminat a les instal·lacions noves (aquest és [Plain](20-guis.md#plain)), però ve instal·lat amb una configuració completa, el paquet `omarchy-nvim`, afinat amb molta cura per mostrar el millor del que és possible des del primer moment. Sense que hagis d'escriure ni una sola línia de configuració! Està construït sobre [LazyVim](https://www.lazyvim.org/), una distribució de connectors i configuracions de Neovim. És fantàstic.

Neovim és una implementació moderna de [l'editor vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) creat per Bill Joy allà pel 1976. És un editor modal on el mode d'inserció i el mode d'ordres estan separats, i és una mena de superpoder un cop n'aprens fins i tot només una part del conjunt d'ordres de tecles increïblement profund. Però també té una corba d'aprenentatge considerable!

## Iniciar Neovim

Normalment, la manera més fàcil de fer servir Neovim és des del terminal: ves al directori on vols treballar i escriu `n`. La `n` és l'àlies de `nvim`, que per defecte obrirà el directori actual. Pots obrir un sol fitxer amb `n myfile.txt`.

`Super + Shift + N` obre el teu editor predeterminat, que és Plain a les instal·lacions noves. Tria Neovim a _Setup > Defaults > Editor_ perquè obri Neovim en lloc seu.

## Aprendre vim

Si ets completament nou en l'edició a l'estil vim, et recomano que facis una ullada a [la sèrie Vim As Your Editor de ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) a YouTube. T'ensenyarà els conceptes bàsics. Tingues present que, a diferència dels editors més coneguts i habituals, trigaràs més a assolir un domini bàsic de vim. Però un cop l'assoleixis, la recompensa també serà més gran.

Si vols aprendre el llenguatge bàsic de vim, he escrit sobre [la sintaxi en tres parts](https://world.hey.com/dhh/wonderful-vi-a1d034d3) i sobre com fer aquells moviments combinats tan espectaculars!

Neovim és bàsicament infinitament configurable. Si realment vols embogir, pots crear la teva pròpia configuració de Neovim des de zero. Hi ha un curs fantàstic de [Typecraft sobre com configurar Neovim des de zero](https://www.youtube.com/watch?v=zHTeCSVAFNY). I [ThePrimeagen també en té un](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Conceptes bàsics de LazyVim

No t'ensenyaré vim en aquesta breu introducció, però sí que et puc mostrar alguns conceptes bàsics de LazyVim i com moure-t'hi.

En primer lloc, Neovim té el concepte de la tecla líder. És bàsicament la porta d'entrada a totes les ordres. LazyVim l'ha definida com a `Space`. Així que només has de prémer-la, esperar un segon i veuràs un munt d'opcions explicades en línia.

Aquí tens algunes ordres bàsiques que faig servir constantment:

- `Space Space` - Cerca qualsevol fitxer del directori actual amb cerca difusa.
- `Space S G` - Cerca en tots els fitxers amb grep i amb vista prèvia.
- `Space E` - Activa o desactiva l'arbre de fitxers.
- `Ctrl + W W` - Salta de l'arbre de fitxers a l'editor i a l'inrevés.
- `Shift + H` - Mou-te a l'esquerra entre les pestanyes obertes (vim les anomena buffers).
- `Shift + L` - Mou-te a la dreta entre les pestanyes obertes.
- `Space B D` - Tanca una pestanya.
- `Space B O` - Tanca totes les altres pestanyes excepte l'actual.
- `Space G G` - Obre LazyGit en un panell flotant des del directori actual.
- `Space U W` - Activa o desactiva l'ajust suau de línia.

Mentre ets a l'arbre de fitxers (`Space E` per mostrar-lo, `Ctrl + W W` per saltar-hi), pots afegir un fitxer nou amb `a` o un directori nou amb `A`. Prem `?` mentre ets a l'arbre per veure totes les ordres.

Pots veure totes les ordres possibles a [la pàgina de dreceres de teclat de LazyVim](https://www.lazyvim.org/keymaps), i les de dalt també són a la referència de [dreceres de teclat](10-hotkeys.md#neovim-w-lazyvim).

## Utilitzar Neovim per a edicions amb sudo

Si necessites editar fitxers que només pots canviar com a administrador (root), executa `sudoedit /etc/sudoers.d/00-sudo-only-file`. Obre el teu editor predeterminat, així que defineix Neovim a _Setup > Defaults > Editor_ si el vols allà amb tots els teus connectors.
