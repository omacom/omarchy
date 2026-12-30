# Neovim

[Neovim](https://neovim.io/) er et tastaturdrevet tekstredigeringsprogram, der kører i terminalen. Det er ikke standardeditoren på nye installationer (det er [Plain](20-guis.md#plain)), men det er installeret med en komplet opsætning, pakken `omarchy-nvim`, der med stor omhu er tunet til at vise det bedste af, hvad der er muligt lige ud af boksen. Uden at du skal skrive en eneste linje konfiguration! Det er bygget på [LazyVim](https://www.lazyvim.org/), en distribution af Neovim-plugins og -konfigurationer. Det er fantastisk.

Neovim er en moderne implementering af [vi-editoren](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), skabt af Bill Joy helt tilbage i 1976. Det er en modal editor, hvor indsætningstilstand og kommandotilstand er adskilt, og det er lidt af en superkraft, når du først lærer bare en del af det utroligt dybe sæt tastekommandoer. Men det er også noget af en læringskurve!

## Sådan starter du Neovim

Det er som regel nemmest at styre Neovim fra terminalen ved at navigere til den mappe, du ønsker at arbejde i, og skrive `n`. `n` er aliasset for `nvim`, som som standard åbner den aktuelle mappe. Du kan åbne en enkelt fil med `n myfile.txt`.

`Super + Shift + N` starter din standardeditor, som er Plain på nye installationer. Vælg Neovim under _Setup > Defaults > Editor_ for at få den til at starte Neovim i stedet.

## Lær vim

Hvis du er helt ny inden for vim-lignende redigering, anbefaler jeg, at du tjekker [ThePrimeagens Vim As Your Editor-serie](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) på YouTube. Den lærer dig det grundlæggende. Du skal bare vide, at i modsætning til mere velkendte mainstream-editorer kommer det til at tage dig længere tid at opnå grundlæggende færdigheder med vim. Men når du først gør det, er udbyttet også større.

Hvis du vil lære det grundlæggende vim-sprog, har jeg skrevet om [den tredelte syntaks](https://world.hey.com/dhh/wonderful-vi-a1d034d3) og om, hvordan du udfører de fede combo-moves!

Neovim kan stort set konfigureres i det uendelige. Hvis du virkelig vil gå amok, kan du oprette din egen Neovim-konfiguration fra bunden. Der findes et fantastisk kursus fra [Typecraft om at sætte Neovim op fra bunden](https://www.youtube.com/watch?v=zHTeCSVAFNY). Og [ThePrimeagen har også et](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Det grundlæggende i LazyVim

Jeg har ikke tænkt mig at lære dig vim i denne korte introduktion, men jeg kan vise dig et par grundlæggende ting ved LazyVim, og hvordan du finder rundt.

For det første har Neovim idéen om leader-tasten. Det er grundlæggende indgangen til alle kommandoerne. LazyVim har sat den til `Space`. Så tryk bare på den, vent et sekund, og du vil se en masse valgmuligheder forklaret inline.

Her er nogle grundlæggende kommandoer, jeg bruger hele tiden:

- `Space Space` - Fuzzy-find en fil i den aktuelle mappe.
- `Space S G` - Søg i alle filer med grep med en forhåndsvisning.
- `Space E` - Slå filtræet til/fra.
- `Ctrl + W W` - Hop fra filtræet til editoren og tilbage igen.
- `Shift + H` - Flyt til venstre mellem de åbne faner (vim kalder dem buffers).
- `Shift + L` - Flyt til højre mellem de åbne faner.
- `Space B D` - Luk en fane.
- `Space B O` - Luk alle andre faner end den aktuelle.
- `Space G G` - Start LazyGit i en flydende rude fra den aktuelle mappe.
- `Space U W` - Slå soft wrap til/fra.

Når du er i filtræet (`Space E` for at vise det, `Ctrl + W W` for at hoppe derover), kan du tilføje en ny fil med `a` eller en ny mappe med `A`. Tryk på `?`, mens du er i træet, for at se alle kommandoer.

Du kan se alle de mulige kommandoer på [LazyVim Keymaps-siden](https://www.lazyvim.org/keymaps), og dem ovenfor er også i [genvejstaster](10-hotkeys.md#neovim-w-lazyvim)-referencen.

## Brug Neovim til sudo-redigeringer

Hvis du har brug for at redigere filer, som du kun kan ændre som administrator (root), skal du køre `sudoedit /etc/sudoers.d/00-sudo-only-file`. Det åbner din standardeditor, så indstil Neovim under _Setup > Defaults > Editor_, hvis du vil have den der med alle dine plugins.
