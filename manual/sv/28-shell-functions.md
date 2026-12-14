# Skalfunktioner

Omarchy levereras med en uppsättning skalfunktioner: korta kommandon som du skriver i terminalen och som förenklar vanliga uppgifter och kapslar in krångliga parameteranrop.

## Komprimering

- `compress [file/dir]`: Skapa ett tar.gz-arkiv från filen/katalogen.
- `decompress [file.tar.gz]`: Expandera en tar.gz-fil.

## Enheter

- `iso2sd [image.iso]`: Skapa en startbar enhet på ett SD-kort med den angivna iso-filen och välj enheten interaktivt.
- `format-drive [device] [name]`: Formatera en hel disk med en enda exFAT-partition (som även fungerar på Windows och macOS). Kör den utan argument för att se tillgängliga enheter. Var försiktig!

## Utvecklingslayouter

Direkta utvecklingslayouter med flera paneler för Tmux. Se [Tmux-layoutfunktioner](25-terminal.md#tmux-layout-functions) för hur var och en av dem ser ut.

- `tdl [ai]`: Skapa en Tmux Dev Layout med din redigerare, en AI-agent och en terminal. Använd agentaliasen, som `tdl c` för opencode eller `tdl cx` för Claude Code, eller ange en andra agent för att köra båda, som `tdl c cx`. Ställ in en terminalredigerare som Neovim under _Setup > Defaults > Editor_ för att få den i den vänstra panelen; Plain öppnas i sitt eget fönster.
- `tds`: Skapa en Tmux Dev Square med Neovim, diff-bevakning (via `hunk diff --watch`), terminal och opencode. Installera Hunk från _Install > CLI_ och OpenCode från _Install > AI > CLI_ först.
- `tdlm [ai]`: Skapa ett `tdl`-fönster för varje underkatalog i den aktuella katalogen.
- `tsl [count] [command]`: Skapa en svärm av paneler ordnade i ett rutnät, där alla kör samma kommando (utmärkt för AI-agenter).

Samma layouter finns tillgängliga för [Herdr](29-tuis.md#herdr) som `hdl`, `hds`, `hdlm` och `hsl`.

## Git-worktrees

En worktree är en andra utcheckning av samma repository i en egen katalog, så att du kan arbeta med två grenar samtidigt.

- `ga [branch]`: Skapa en ny worktree och gren bredvid det aktuella repositoryt och hoppa in i den.
- `gd`: Ta bort den aktuella worktreen och dess gren (ber om bekräftelse först).

## Rsync-bevakare

- `rsw [source] [destination]`: Starta en bakgrundsbevakare som rsyncar källan till destinationen när något ändras. Destinationen kan vara en fjärrvärd, som `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Lista alla aktiva bevakare.
- `dsw`: Stoppa alla aktiva bevakare.

## Vidarebefordran av SSH-portar

Perfekt för webbutveckling med localhost secure-context-privilegier mot en fjärrdator.

- `fip`: Vidarebefordra en eller flera portar från en fjärrvärd till localhost via SSH.
- `dip`: Koppla från en eller flera vidarebefordrade portar.
- `lip`: Lista alla aktiva vidarebefordringar av SSH-portar.

Säg att du startar en utvecklingsserver på port `3000` på en dator som är tillgänglig som `nyc-dev`; då kan du köra `fip nyc-dev 3000` för att vidarebefordra den porten, så att `localhost:3000` faktiskt når `nyc-dev:3000`, men utan att behöva SSL-certifikat för att upprätta den säkra kontext som behövs för att testa websockets eller liknande.

## Återanslutning via SSH

Själva `ssh` är inkapslat i en funktion som rensar upp terminalen om en anslutning dör medan en fjärransluten Tmux, Herdr eller redigerare har tagit över den, och sedan automatiskt återansluter när en interaktiv session bryts (`Ctrl + C` stoppar loopen med nya försök).
