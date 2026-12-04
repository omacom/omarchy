# Shellfuncties

Omarchy wordt geleverd met een reeks shellfuncties om veelvoorkomende taken te vereenvoudigen en ingewikkelde parameteraanroepen in te kapselen.

## Compressie

- `compress [file/dir]`: Maak een tar.gz-archief van het bestand/de map.
- `decompress [file.tar.gz]`: Pak een tar.gz-bestand uit.

## Schijven

- `iso2sd [image.iso]`: Maak een opstartbare schijf op een SD-kaart met het opgegeven iso-bestand en kies de schijf interactief.
- `format-drive [device] [name]`: Formatteer een volledige schijf met één exFAT-partitie (die ook werkt op Windows en macOS). Voer het zonder argumenten uit om de beschikbare schijven te zien. Wees voorzichtig!

## Dev-layouts

Directe ontwikkelingslay-outs met meerdere panelen voor tmux:

- `tdl [ai]`: Maak een Tmux Dev Layout met je editor, een AI-agent en een terminal. Gebruik de agent-aliassen, zoals `tdl c` voor opencode of `tdl cx` voor Claude Code, of geef een tweede agent op om beide te draaien, zoals `tdl c cx`. Stel een terminaleditor zoals Neovim in onder _Setup > Defaults > Editor_ om deze in het linkerpaneel te krijgen; Plain opent in een eigen venster.
- `tds`: Maak een Tmux Dev Square met Neovim, diff-bewaking (via `hunk diff --watch`), terminal en opencode. Installeer eerst Hunk via _Install > CLI_ en OpenCode via _Install > AI > CLI_.
- `tdlm [ai]`: Maak een `tdl`-venster voor elke submap in de huidige map.
- `tsl [count] [command]`: Maak een zwerm panelen die in een raster zijn betegeld en allemaal dezelfde opdracht uitvoeren (ideaal voor AI-agenten).

Dezelfde lay-outs zijn beschikbaar voor Herdr als `hdl`, `hds`, `hdlm` en `hsl`.

## Git-worktrees

- `ga [branch]`: Maak een nieuwe worktree en branch naast de huidige repository en spring er direct in.
- `gd`: Verwijder de huidige worktree en de bijbehorende branch (vraagt eerst om bevestiging).

## Rsync-watchers

- `rsw [source] [destination]`: Start een watcher op de achtergrond die met rsync de bron naar de bestemming kopieert wanneer er iets verandert. De bestemming kan een externe host zijn, zoals `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Toon alle actieve watchers.
- `dsw`: Stop alle actieve watchers.

## SSH-portforwarding

Ideaal voor webontwikkeling met de privileges van een beveiligde localhost-context tegen een externe machine.

- `fip`: Stuur een of meer poorten van een externe host via SSH door naar localhost.
- `dip`: Verbreek de verbinding van een of meer doorgestuurde poorten.
- `lip`: Toon alle actieve SSH-portforwards.

Stel dat je een dev-server start op poort `3000` op een machine die bereikbaar is als `nyc-dev`, dan kun je `fip nyc-dev 3000` uitvoeren om die poort door te sturen, zodat `localhost:3000` daadwerkelijk `nyc-dev:3000` bereikt, maar zonder dat er SSL-certificaten nodig zijn om de beveiligde context tot stand te brengen die nodig is voor het testen van websockets en dergelijke.

## SSH-herverbinding

`ssh` zelf is verpakt in een functie die de terminal opruimt als een verbinding wegvalt terwijl een externe tmux, Herdr of editor deze heeft geclaimd, en vervolgens automatisch opnieuw verbinding maakt wanneer een interactieve sessie wegvalt (Ctrl-C stopt de herhalingslus).
