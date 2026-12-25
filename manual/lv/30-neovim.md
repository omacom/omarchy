# Neovim

[Neovim](https://neovim.io/) ir ar tastatūru vadāms teksta redaktors, kas darbojas terminālī. Jaunās instalācijās tas nav noklusējuma redaktors (tas ir [Plain](20-guis.md#plain)), taču tas ir instalēts ar pilnīgu iestatījumu, `omarchy-nvim` pakotni, kas ir ar mīlestību noslīpēta, lai parādītu labāko, kas iespējams jau uzreiz pēc instalēšanas. Bez nepieciešamības tev pašam uzrakstīt kaut vienu konfigurācijas rindiņu! Tā ir veidota uz [LazyVim](https://www.lazyvim.org/) bāzes, kas ir Neovim spraudņu un konfigurāciju distributīvs. Tas ir lielisks.

Neovim ir mūsdienīga [vi redaktora](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) implementācija, ko Bill Joy izveidoja jau tālajā 1976. gadā. Tas ir modāls redaktors, kurā ievades režīms un komandu režīms ir atdalīti, un tā ir savā ziņā superspēja, tiklīdz apgūsti kaut tikai daļu no neticami plašā taustiņu komandu kopuma. Taču apgūšanas līkne arī ir visai stāva!

## Neovim palaišana

Parasti visvieglāk Neovim ir vadīt no termināļa, pārejot uz direktoriju, kurā vēlies strādāt, un ierakstot `n`. `n` ir `nvim` aizstājējapzīmējums, kas pēc noklusējuma atvērs pašreizējo direktoriju. Atsevišķu failu vari atvērt ar `n myfile.txt`.

`Super + Shift + N` palaiž tavu noklusējuma redaktoru, kas jaunās instalācijās ir Plain. Sadaļā _Setup > Defaults > Editor_ izvēlies Neovim, lai tā vietā tiktu palaists Neovim.

## vim apgūšana

Ja vim stila rediģēšana tev ir pilnīgi sveša, iesaku noskatīties [ThePrimeagen sēriju Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) pakalpojumā YouTube. Tas iemācīs tev pamatus. Tikai zini, ka atšķirībā no pazīstamākiem populārajiem redaktoriem tev prasīs ilgāku laiku, lai apgūtu vim vismaz pamatlīmenī. Taču, kad to izdarīsi, ieguvums arī būs lielāks.

Ja vēlies apgūt vim valodas pamatus, esmu rakstījis par [trīsdaļīgo sintaksi](https://world.hey.com/dhh/wonderful-vi-a1d034d3) un par to, kā izpildīt tos iespaidīgos kombinētos gājienus!

Neovim ir praktiski bezgalīgi konfigurējams. Ja tiešām vēlies trakot, vari izveidot pats savu Neovim konfigurāciju no nulles. Ir lielisks [Typecraft kurss par Neovim iestatīšanu no nulles](https://www.youtube.com/watch?v=zHTeCSVAFNY). Un [ThePrimeagen arī tāds ir](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVim pamati

Šajā īsajā ievadā es tev vim nemācīšu, taču varu parādīt dažus LazyVim pamatus un to, kā tajā orientēties.

Vispirms, Neovim ir tāda lieta kā līdertaustiņš. Tas būtībā ir vārti uz visām komandām. LazyVim tam ir iestatījis `Space`. Tāpēc vienkārši nospied to, uzgaidi sekundi, un redzēsi virkni iespēju ar paskaidrojumiem tieši turpat.

Šeit ir dažas pamatkomandas, kuras lietoju visu laiku:

- `Space Space` - Atrodi jebkuru failu pašreizējā direktorijā ar izplūdušo meklēšanu.
- `Space S G` - Meklē visos failos, izmantojot grep, ar priekšskatījumu.
- `Space E` - Ieslēdz/izslēdz failu koku.
- `Ctrl + W W` - Pārej no failu koka uz redaktoru un atpakaļ.
- `Shift + H` - Pārvietojies pa kreisi starp atvērtajām cilnēm (vim tās sauc par buferiem).
- `Shift + L` - Pārvietojies pa labi starp atvērtajām cilnēm.
- `Space B D` - Aizver cilni.
- `Space B O` - Aizver visas pārējās cilnes, izņemot pašreizējo.
- `Space G G` - Palaiž LazyGit peldošā rūtī no pašreizējā direktorija.
- `Space U W` - Ieslēdz/izslēdz mīksto rindu aplaušanu.

Kamēr esi failu kokā (`Space E`, lai to parādītu, `Ctrl + W W`, lai uz to pārietu), vari pievienot jaunu failu ar `a` vai jaunu direktoriju ar `A`. Nospied `?`, kamēr esi kokā, lai redzētu visas komandas.

Visas iespējamās komandas vari redzēt [LazyVim taustiņu kartējumu lapā](https://www.lazyvim.org/keymaps), un iepriekš minētās ir arī [karsto taustiņu](10-hotkeys.md#neovim-w-lazyvim) uzziņā.

## Neovim izmantošana sudo rediģēšanai

Ja nepieciešams rediģēt failus, kurus vari mainīt tikai kā administrators (root), palaid `sudoedit /etc/sudoers.d/00-sudo-only-file`. Tas atver tavu noklusējuma redaktoru, tāpēc iestati Neovim sadaļā _Setup > Defaults > Editor_, ja vēlies to tur ar visiem saviem spraudņiem.
