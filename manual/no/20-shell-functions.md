# Skallfunksjoner

Omarchy leveres med et sett skallfunksjoner for å forenkle vanlige oppgaver og kapsle inn kronglete parameterkall.

## Komprimering

- `compress [file/dir]`: Lag et tar.gz-arkiv fra filen/katalogen.
- `decompress [file.tar.gz]`: Pakk ut en tar.gz-fil.

## Disker

- `iso2sd [image.iso]`: Lag en oppstartbar stasjon på et SD-kort ved hjelp av den refererte iso-filen og ved å velge stasjonen interaktivt.
- `format-drive [device] [name]`: Formater en hel disk med en enkelt exFAT-partisjon (som også fungerer på Windows og macOS). Kjør den uten argumenter for å se de tilgjengelige stasjonene. Vær forsiktig!

## Utviklingsoppsett

Øyeblikkelige utviklingsoppsett med flere ruter for tmux:

- `tdl [ai]`: Lag et Tmux Dev Layout med editoren din, en AI-agent og en terminal. Bruk agent-aliasene, som `tdl c` for opencode eller `tdl cx` for Claude Code, eller oppgi en andre agent for å kjøre begge, som `tdl c cx`. Angi en terminaleditor som Neovim under _Setup > Defaults > Editor_ for å få den i venstre rute; Plain åpnes i sitt eget vindu.
- `tds`: Lag en Tmux Dev Square med Neovim, diff-overvåking (via `hunk diff --watch`), terminal og opencode. Installer Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_ først.
- `tdlm [ai]`: Lag et `tdl`-vindu for hver underkatalog i gjeldende katalog.
- `tsl [count] [command]`: Lag en sverm av ruter flislagt i et rutenett, der alle kjører samme kommando (perfekt for AI-agenter).

De samme oppsettene er tilgjengelige for Herdr som `hdl`, `hds`, `hdlm` og `hsl`.

## Git-arbeidstrær

- `ga [branch]`: Opprett et nytt arbeidstre og en ny gren ved siden av gjeldende repository og hopp inn i det.
- `gd`: Fjern gjeldende arbeidstre og grenen til det (ber om bekreftelse først).

## Rsync-overvåkere

- `rsw [source] [destination]`: Start en bakgrunnsovervåker som rsync-er kilde til destinasjon hver gang noe endres. Destinasjonen kan være en ekstern vert, som `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Vis alle aktive overvåkere.
- `dsw`: Stopp alle aktive overvåkere.

## SSH-portvideresending

Ideelt for å drive webutvikling med privilegier for sikker kontekst på localhost mot en ekstern maskin.

- `fip`: Videresend én eller flere porter fra en ekstern vert til localhost via SSH.
- `dip`: Koble fra én eller flere videresendte porter.
- `lip`: Vis alle aktive SSH-portvideresendinger.

Si at du starter en utviklingsserver på port `3000` på en maskin som er tilgjengelig som `nyc-dev`, da kan du kjøre `fip nyc-dev 3000` for å videresende den porten, slik at `localhost:3000` faktisk når `nyc-dev:3000`, men uten behov for SSL-sertifikater for å etablere den sikre konteksten som trengs for å teste websockets eller lignende.

## SSH-gjenoppretting av tilkobling

Selve `ssh` er pakket inn i en funksjon som rydder opp i terminalen hvis en tilkobling dør mens en ekstern tmux, Herdr eller editor har tatt den i bruk, og deretter automatisk kobler til på nytt når en interaktiv økt faller ut (Ctrl-C stopper løkken med nye forsøk).
