# Apvalka funkcijas

Omarchy komplektā ir apvalka funkciju kopa, kas atvieglo bieži veicamus uzdevumus un iekapsulē sarežģītus parametru izsaukumus.

## Saspiešana

- `compress [file/dir]`: Izveido tar.gz arhīvu no faila/direktorija.
- `decompress [file.tar.gz]`: Izpleš tar.gz failu.

## Diski

- `iso2sd [image.iso]`: Izveido sāknējamu disku SD kartē, izmantojot norādīto iso failu un interaktīvi izvēloties disku.
- `format-drive [device] [name]`: Formatē visu disku ar vienu exFAT nodalījumu (kas darbojas arī Windows un macOS). Palaid to bez argumentiem, lai redzētu pieejamos diskus. Esi uzmanīgs!

## Izstrādes izkārtojumi

Tūlītēji vairākrūšu izstrādes izkārtojumi tmux:

- `tdl [ai]`: Izveido Tmux Dev Layout ar tavu redaktoru, AI aģentu un termināli. Izmanto aģentu aizstājvārdus, piemēram, `tdl c` priekš opencode vai `tdl cx` priekš Claude Code, vai norādi otru aģentu, lai palaistu abus, piemēram, `tdl c cx`. Iestati termināļa redaktoru, piemēram, Neovim, sadaļā _Setup > Defaults > Editor_, lai tas būtu kreisajā rūtī; Plain atveras savā logā.
- `tds`: Izveido Tmux Dev Square ar Neovim, diff novērošanu (ar `hunk diff --watch`), termināli un opencode. Vispirms instalē Hunk no _Install > CLI_ un OpenCode no _Install > AI > CLI_.
- `tdlm [ai]`: Izveido `tdl` logu katrai apakšdirektorijai pašreizējā direktorijā.
- `tsl [count] [command]`: Izveido rūšu baru, kas izkārtotas režģī un visas palaiž vienu un to pašu komandu (lieliski piemērots AI aģentiem).

Tie paši izkārtojumi ir pieejami Herdr kā `hdl`, `hds`, `hdlm` un `hsl`.

## Git darba koki

- `ga [branch]`: Izveido jaunu worktree un zaru blakus pašreizējam repozitorijam un pāriet tajā.
- `gd`: Noņem pašreizējo worktree un tā zaru (vispirms prasa apstiprinājumu).

## Rsync novērotāji

- `rsw [source] [destination]`: Startē fona novērotāju, kas ar rsync sinhronizē avotu uz galamērķi ikreiz, kad kaut kas mainās. Galamērķis var būt attāls resursdators, piemēram, `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Parāda visus aktīvos novērotājus.
- `dsw`: Aptur visus aktīvos novērotājus.

## SSH portu pārsūtīšana

Ideāli piemērots tīmekļa izstrādei ar localhost drošā konteksta privilēģijām pret attālu iekārtu.

- `fip`: Pārsūta vienu vai vairākus portus no attāla resursdatora uz localhost, izmantojot SSH.
- `dip`: Atvieno vienu vai vairākus pārsūtītos portus.
- `lip`: Parāda visas aktīvās SSH portu pārsūtīšanas.

Pieņemsim, ka tu startē izstrādes serveri portā `3000` iekārtā, kas pieejama kā `nyc-dev`, tad tu vari palaist `fip nyc-dev 3000`, lai pārsūtītu šo portu, tāpēc `localhost:3000` faktiski sasniedz `nyc-dev:3000`, bet bez nepieciešamības pēc SSL sertifikātiem, lai izveidotu drošo kontekstu, kas nepieciešams tīmekļa ligzdu vai tamlīdzīgu lietu testēšanai.

## SSH atkārtota savienojuma izveide

Pats `ssh` ir ietverts funkcijā, kas sakārto termināli, ja savienojums pārtrūkst, kamēr attāls tmux, Herdr vai redaktors to ir pārņēmis, un pēc tam automātiski atjauno savienojumu, kad interaktīva sesija pārtrūkst (Ctrl-C aptur atkārtoto mēģinājumu ciklu).
