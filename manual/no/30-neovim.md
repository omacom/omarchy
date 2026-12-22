# Neovim

[Neovim](https://neovim.io/) er en tastaturdrevet teksteditor som kjører i terminalen. Den er ikke standardeditor på nye installasjoner (det er [Plain](20-guis.md#plain)), men den er installert med et komplett oppsett, pakken `omarchy-nvim`, som er blitt kjærlig finstilt for å vise fram det beste av hva som er mulig rett ut av esken. Uten at du trenger å skrive en eneste linje med konfigurasjon! Den er bygget på [LazyVim](https://www.lazyvim.org/), en distribusjon av Neovim-plugins og konfigurasjoner. Den er råbra.

Neovim er en moderne implementasjon av [vi-editoren](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) laget av Bill Joy helt tilbake i 1976. Det er en modal editor der innsettingsmodus og kommandodus holdes adskilt, og det er litt av en superkraft når du først har lært deg bare en liten del av det utrolig dype settet med tastekommandoer. Men det er også en ganske bratt læringskurve!

## Starte Neovim

Det er vanligvis enklest å bruke Neovim fra terminalen ved å navigere til mappen du vil jobbe i og skrive `n`. `n` er aliaset for `nvim`, som åpner gjeldende mappe som standard. Du kan åpne en enkelt fil med `n myfile.txt`.

`Super + Shift + N` starter standardeditoren din, som er Plain på nye installasjoner. Velg Neovim under _Setup > Defaults > Editor_ for å starte Neovim i stedet.

## Lære vim

Hvis du er helt ny til vim-aktig redigering, anbefaler jeg at du sjekker ut [ThePrimeagens Vim As Your Editor-serie](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) på YouTube. Den lærer deg det grunnleggende. Bare vit at i motsetning til mer kjente vanlige editorer, tar det lengre tid å bli grunnleggende stødig i vim. Men når du først er der, er gevinsten også større.

Hvis du vil lære deg det grunnleggende vim-språket, har jeg skrevet om [syntaksen i tre deler](https://world.hey.com/dhh/wonderful-vi-a1d034d3) og hvordan du drar av de syke kombotrekkene!

Neovim kan i praksis konfigureres i det uendelige. Hvis du virkelig vil gå helt bananas, kan du lage din egen Neovim-konfigurasjon fra bunnen av. Det finnes et flott kurs fra [Typecraft om å sette opp Neovim fra bunnen av](https://www.youtube.com/watch?v=zHTeCSVAFNY). Og [ThePrimeagen har ett også](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Grunnleggende LazyVim

Jeg skal ikke lære deg vim i denne korte introduksjonen, men jeg kan vise deg litt av det grunnleggende i LazyVim, og hvordan du kommer deg rundt.

For det første har Neovim idéen om ledertasten. Det er i bunn og grunn inngangen til alle kommandoene. LazyVim har satt den til `Space`. Så bare trykk på den, vent et sekund, og du vil se en haug med valg forklart inne i editoren.

Her er noen grunnleggende kommandoer jeg bruker hele tiden:

- `Space Space` - Uklarsøk etter en hvilken som helst fil i gjeldende mappe.
- `Space S G` - Søk i alle filer med grep med forhåndsvisning.
- `Space E` - Slå filtreet av/på.
- `Ctrl + W W` - Hopp fra filtreet til editoren og tilbake.
- `Shift + H` - Flytt til venstre mellom de åpne fanene (vim kaller dem buffere).
- `Shift + L` - Flytt til høyre mellom de åpne fanene.
- `Space B D` - Lukk en fane.
- `Space B O` - Lukk alle andre faner enn den gjeldende.
- `Space G G` - Start LazyGit i et flytende panel fra gjeldende mappe.
- `Space U W` - Slå myk tekstbryting av/på.

Mens du er i filtreet (`Space E` for å vise det, `Ctrl + W W` for å hoppe over dit), kan du legge til en ny fil med `a` eller en ny mappe med `A`. Trykk `?` mens du er i treet for å se alle kommandoene.

Du kan se alle de mulige kommandoene på [nettstedet LazyVim Keymaps](https://www.lazyvim.org/keymaps), og de ovenfor finnes også i referansen for [snarveier](10-hotkeys.md#neovim-w-lazyvim).

## Bruke Neovim for sudo-redigering

Hvis du trenger å redigere filer som du bare kan endre som administrator (root), kjører du `sudoedit /etc/sudoers.d/00-sudo-only-file`. Det åpner standardeditoren din, så sett Neovim under _Setup > Defaults > Editor_ hvis du vil ha den der med alle pluginene dine.
