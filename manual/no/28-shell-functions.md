# Skallfunksjoner

Omarchy leveres med et sett skallfunksjoner: korte kommandoer du skriver i terminalen som forenkler vanlige oppgaver og pakker inn kronglete parameterkall.

## Komprimering

- `compress [file/dir]`: Opprett et tar.gz-arkiv fra filen/katalogen.
- `decompress [file.tar.gz]`: Pakk ut en tar.gz-fil.

## Disker

- `iso2sd [image.iso]`: Opprett en oppstartbar stasjon på et SD-kort ved å bruke den refererte iso-filen og velge stasjonen interaktivt.
- `format-drive [device] [name]`: Formater en hel disk med én enkelt exFAT-partisjon (som også fungerer på Windows og macOS). Kjør den uten argumenter for å se de tilgjengelige stasjonene. Vær forsiktig!

## Utviklingsoppsett

Umiddelbare utviklingsoppsett med flere ruter for Tmux. Se [Tmux-oppsettfunksjoner](25-terminal.md#tmux-layout-functions) for hvordan hvert av dem ser ut.

- `tdl [ai]`: Opprett et Tmux Dev Layout med editoren din, en AI-agent og en terminal. Bruk agent-aliasene, som `tdl c` for opencode eller `tdl cx` for Claude Code, eller oppgi en andre agent for å kjøre begge, som `tdl c cx`. Sett en terminaleditor som Neovim under _Setup > Defaults > Editor_ for å få den i den venstre ruten; Plain åpnes i sitt eget vindu.
- `tds`: Opprett et Tmux Dev Square med Neovim, diff-overvåking (via `hunk diff --watch`), terminal og opencode. Installer Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_ først.
- `tdlm [ai]`: Opprett et `tdl`-vindu for hver underkatalog i gjeldende katalog.
- `tsl [count] [command]`: Opprett en sverm av ruter flislagt i et rutenett, der alle kjører samme kommando (perfekt for AI-agenter).

De samme oppsettene er tilgjengelige for [Herdr](29-tuis.md#herdr) som `hdl`, `hds`, `hdlm` og `hsl`.

## Git worktrees

Et worktree er en andre utsjekking av det samme repository-et i sin egen katalog, slik at du kan jobbe på to grener samtidig.

- `ga [branch]`: Opprett et nytt worktree og en ny gren ved siden av gjeldende repository og hopp inn i det.
- `gd`: Fjern gjeldende worktree og grenen dens (ber om bekreftelse først).

## Rsync-overvåkere

- `rsw [source] [destination]`: Start en bakgrunnsovervåker som rsync-er kilden til destinasjonen hver gang noe endres. Destinasjonen kan være en ekstern vert, som `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Vis alle aktive overvåkere.
- `dsw`: Stopp alle aktive overvåkere.

## Videresending av SSH-porter

Ideelt for webutvikling med localhost secure-context-privilegier mot en ekstern maskin.

- `fip`: Videresend én eller flere porter fra en ekstern vert til localhost via SSH.
- `dip`: Koble fra én eller flere videresendte porter.
- `lip`: Vis alle aktive videresendinger av SSH-porter.

Si at du starter en utviklingsserver på port `3000` på en maskin som er tilgjengelig som `nyc-dev`, da kan du kjøre `fip nyc-dev 3000` for å videresende den porten, slik at `localhost:3000` faktisk når `nyc-dev:3000`, men uten behov for SSL-sertifikater for å etablere den sikre konteksten som trengs for å teste websockets og lignende.

## SSH-gjenoppkobling

`ssh` selv er pakket inn i en funksjon som rydder opp i terminalen hvis en forbindelse dør mens en ekstern Tmux, Herdr eller editor har gjort krav på den, og deretter automatisk kobler til igjen når en interaktiv økt faller ut (`Ctrl + C` stopper løkken som prøver på nytt).
