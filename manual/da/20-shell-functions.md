# Shellfunktioner

Omarchy leveres med et sæt shellfunktioner, der forenkler almindelige opgaver og indkapsler indviklede parameterkald.

## Komprimering

- `compress [file/dir]`: Opret et tar.gz-arkiv ud fra filen/mappen.
- `decompress [file.tar.gz]`: Udpak en tar.gz-fil.

## Drev

- `iso2sd [image.iso]`: Opret et bootbart drev på et SD-kort ved hjælp af den angivne iso-fil, og vælg drevet interaktivt.
- `format-drive [device] [name]`: Formatér en hel disk med en enkelt exFAT-partition (som også virker på Windows og macOS). Kør den uden argumenter for at se de tilgængelige drev. Pas på!

## Udviklingslayouts

Øjeblikkelige udviklingslayouts med flere ruder til tmux:

- `tdl [ai]`: Opret et Tmux Dev Layout med din editor, en AI-agent og en terminal. Brug agent-aliaserne, som `tdl c` til opencode eller `tdl cx` til Claude Code, eller angiv en anden agent for at køre begge, som `tdl c cx`. Indstil en terminaleditor som Neovim under _Setup > Defaults > Editor_ for at få den i venstre rude; Plain åbner i sit eget vindue.
- `tds`: Opret en Tmux Dev Square med Neovim, diff-overvågning (via `hunk diff --watch`), terminal og opencode. Installér Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_ først.
- `tdlm [ai]`: Opret et `tdl`-vindue for hver undermappe i den aktuelle mappe.
- `tsl [count] [command]`: Opret en sværm af ruder opstillet i et gitter, som alle kører den samme kommando (perfekt til AI-agenter).

De samme layouts findes til Herdr som `hdl`, `hds`, `hdlm` og `hsl`.

## Git-worktrees

- `ga [branch]`: Opret en ny worktree og branch ved siden af det aktuelle repository, og hop ind i den.
- `gd`: Fjern den aktuelle worktree og dens branch (beder om bekræftelse først).

## Rsync-overvågninger

- `rsw [source] [destination]`: Start en baggrundsovervågning, der rsync'er kilde til destination, hver gang noget ændrer sig. Destinationen kan være en fjernvært, som `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Vis alle aktive overvågninger.
- `dsw`: Stop alle aktive overvågninger.

## SSH-portforwarding

Ideel til webudvikling med localhost secure-context-privilegier mod en fjernmaskine.

- `fip`: Videresend en eller flere porte fra en fjernvært til localhost via SSH.
- `dip`: Afbryd en eller flere videresendte porte.
- `lip`: Vis alle aktive SSH-portvideresendelser.

Sig, at du starter en dev-server på port `3000` på en maskine, der er tilgængelig som `nyc-dev`, så kan du køre `fip nyc-dev 3000` for at videresende den port, så `localhost:3000` faktisk når `nyc-dev:3000`, men uden behov for SSL-certifikater til at etablere den sikre kontekst, der er nødvendig for at teste web sockets eller lignende.

## SSH-genforbindelse

Selve `ssh` er pakket ind i en funktion, der rydder op i terminalen, hvis en forbindelse dør, mens en fjern-tmux, Herdr eller editor har taget den i brug, og derefter automatisk genforbinder, når en interaktiv session afbrydes (Ctrl-C stopper genforsøgsløkken).
