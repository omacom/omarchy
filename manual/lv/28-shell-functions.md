# Apvalka funkcijas

Omarchy nāk ar apvalka funkciju kopumu: īsām komandām, ko ievadāt terminālī, kuras vienkāršo biežus uzdevumus un paslēpj aiz sevis sarežģītus parametru izsaukumus.

## Saspiešana

- `compress [file/dir]`: Izveidojiet tar.gz arhīvu no faila/direktorija.
- `decompress [file.tar.gz]`: Atarhivējiet tar.gz failu.

## Diski

- `iso2sd [image.iso]`: Izveidojiet sāknējamu disku SD kartē, izmantojot norādīto iso failu un interaktīvi izvēloties disku.
- `format-drive [device] [name]`: Formatējiet visu disku ar vienu exFAT nodalījumu (kas darbojas arī Windows un macOS). Palaidiet to bez argumentiem, lai redzētu pieejamos diskus. Esiet uzmanīgi!

## Izstrādes izkārtojumi

Tūlītēji vairāku rūšu izstrādes izkārtojumi Tmux. Skatiet [Tmux izkārtojuma funkcijas](25-terminal.md#tmux-layout-functions), lai uzzinātu, kā katrs no tiem izskatās.

- `tdl [ai]`: Izveidojiet Tmux Dev Layout ar savu redaktoru, AI aģentu un termināli. Izmantojiet aģentu aizstājvārdus, piemēram, `tdl c` priekš opencode vai `tdl cx` priekš Claude Code, vai norādiet otru aģentu, lai palaistu abus, piemēram, `tdl c cx`. Iestatiet termināļa redaktoru, piemēram, Neovim, sadaļā _Setup > Defaults > Editor_, lai tas būtu kreisajā rūtī; Plain atveras savā logā.
- `tds`: Izveidojiet Tmux Dev Square ar Neovim, diff vērošanu (izmantojot `hunk diff --watch`), termināli un opencode. Vispirms instalējiet Hunk no _Install > CLI_ un OpenCode no _Install > AI > CLI_.
- `tdlm [ai]`: Izveidojiet `tdl` logu katrai apakšdirektorijai pašreizējā direktorijā.
- `tsl [count] [command]`: Izveidojiet rūšu spietu, kas izkārtots režģī un kurās visās darbojas viena un tā pati komanda (lieliski piemērots AI aģentiem).

Tie paši izkārtojumi ir pieejami [Herdr](29-tuis.md#herdr) kā `hdl`, `hds`, `hdlm` un `hsl`.

## Git darba koki

Darba koks ir otra tā paša repozitorija kopija atsevišķā direktorijā, tāpēc varat vienlaikus strādāt ar diviem zariem.

- `ga [branch]`: Izveidojiet jaunu darba koku un zaru blakus pašreizējam repozitorijam un pārejiet uz to.
- `gd`: Noņemiet pašreizējo darba koku un tā zaru (vispirms prasa apstiprinājumu).

## Rsync vērotāji

- `rsw [source] [destination]`: Palaidiet fona vērotāju, kas sinhronizē ar rsync avotu uz mērķi ikreiz, kad kaut kas mainās. Mērķis var būt attāls resursdators, piemēram, `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Uzskaitiet visus aktīvos vērotājus.
- `dsw`: Apturiet visus aktīvos vērotājus.

## SSH portu pārsūtīšana

Ideāli piemērots tīmekļa izstrādei ar localhost drošā konteksta privilēģijām attālā datorā.

- `fip`: Pārsūtiet vienu vai vairākus portus no attāla resursdatora uz localhost, izmantojot SSH.
- `dip`: Atvienojiet vienu vai vairākus pārsūtītos portus.
- `lip`: Uzskaitiet visas aktīvās SSH portu pārsūtīšanas.

Pieņemsim, ka palaižat izstrādes serveri portā `3000` datorā, kas pieejams kā `nyc-dev`, tad varat palaist `fip nyc-dev 3000`, lai pārsūtītu šo portu, tāpēc `localhost:3000` patiešām sasniedz `nyc-dev:3000`, bet bez nepieciešamības pēc SSL sertifikātiem, lai izveidotu drošo kontekstu, kas nepieciešams tīmekļa ligzdu vai līdzīgu lietu testēšanai.

## SSH pārsavienojums

Pats `ssh` ir ietverts funkcijā, kas sakopj termināli, ja savienojums pārtrūkst, kamēr to ir pārņēmis attāls Tmux, Herdr vai redaktors, un pēc tam automātiski atjauno savienojumu, kad interaktīva sesija pārtrūkst (`Ctrl + C` aptur atkārtoto mēģinājumu ciklu).
