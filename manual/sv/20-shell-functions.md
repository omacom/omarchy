# Skalfunktioner

Omarchy levereras med en uppsättning skalfunktioner för att förenkla vanliga uppgifter och kapsla in krångliga parameteranrop.

## Komprimering

- `compress [file/dir]`: Skapa ett tar.gz-arkiv från filen/katalogen.
- `decompress [file.tar.gz]`: Packa upp en tar.gz-fil.

## Enheter

- `iso2sd [image.iso]`: Skapa en startbar enhet på ett SD-kort med den refererade iso-filen och välj enhet interaktivt.
- `format-drive [device] [name]`: Formatera en hel disk med en enda exFAT-partition (som fungerar på Windows och macOS också). Kör utan argument för att se tillgängliga enheter. Var försiktig!

## Dev-layouter

Omedelbara utvecklingslayouter med flera paneler för tmux:

- `tdl [ai]`: Skapa en Tmux Dev Layout med din editor, en AI-agent och en terminal. Använd agentaliasen, som `tdl c` för opencode eller `tdl cx` för Claude Code, eller ange en andra agent för att köra båda, som `tdl c cx`. Ställ in en terminaleditor som Neovim under _Setup > Defaults > Editor_ för att få den i den vänstra panelen; Plain öppnas i sitt eget fönster.
- `tds`: Skapa en Tmux Dev Square med Neovim, diff-bevakning (via `hunk diff --watch`), terminal och opencode. Installera Hunk från _Install > CLI_ och OpenCode från _Install > AI > CLI_ först.
- `tdlm [ai]`: Skapa ett `tdl`-fönster för varje underkatalog i den aktuella katalogen.
- `tsl [count] [command]`: Skapa en svärm av paneler ordnade i ett rutnät, där alla kör samma kommando (perfekt för AI-agenter).

Samma layouter finns tillgängliga för Herdr som `hdl`, `hds`, `hdlm` och `hsl`.

## Git worktrees

- `ga [branch]`: Skapa en ny worktree och branch bredvid det aktuella repositoryt och hoppa in i den.
- `gd`: Ta bort den aktuella worktreen och dess branch (ber om bekräftelse först).

## Rsync-bevakare

- `rsw [source] [destination]`: Starta en bakgrundsbevakare som kör rsync från källa till destination när något ändras. Destinationen kan vara en fjärrvärd, som `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Lista alla aktiva bevakare.
- `dsw`: Stoppa alla aktiva bevakare.

## SSH-portvidarebefordran

Perfekt för webbutveckling med behörigheter för localhost secure-context mot en fjärrdator.

- `fip`: Vidarebefordra en eller flera portar från en fjärrvärd till localhost via SSH.
- `dip`: Koppla från en eller flera vidarebefordrade portar.
- `lip`: Lista alla aktiva SSH-portvidarebefordringar.

Säg att du startar en dev-server på port `3000` på en maskin som är tillgänglig som `nyc-dev`, då kan du köra `fip nyc-dev 3000` för att vidarebefordra den porten, så att `localhost:3000` faktiskt når `nyc-dev:3000`, men utan behov av SSL-certifikat för att upprätta det secure context som behövs för att testa web sockets eller liknande.

## SSH-återanslutning

`ssh` i sig är omslutet av en funktion som städar upp terminalen om en anslutning dör medan en fjärr-tmux, Herdr eller editor har tagit den i anspråk, och sedan automatiskt återansluter när en interaktiv session bryts (Ctrl-C stoppar försöksloopen).
