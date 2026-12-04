# Funkcije lupine

Omarchy ima nabor funkcij lupine, ki poenostavijo pogosta opravila in zapakirajo zapletene klice s parametri.

## Stiskanje

- `compress [file/dir]`: Ustvari arhiv tar.gz iz datoteke/imenika.
- `decompress [file.tar.gz]`: Razširi datoteko tar.gz.

## Pogoni

- `iso2sd [image.iso]`: Ustvari zagonski pogon na kartici SD z uporabo navedene datoteke iso in interaktivno izbiro pogona.
- `format-drive [device] [name]`: Formatiraj celoten disk z eno samo particijo exFAT (ki deluje tudi v sistemih Windows in macOS). Zaženi ga brez argumentov, da si ogledaš razpoložljive pogone. Previdno!

## Razvojne postavitve

Takojšnje razvojne postavitve z več podokni za tmux:

- `tdl [ai]`: Ustvari Tmux Dev Layout z urejevalnikom, agentom umetne inteligence in terminalom. Uporabi vzdevke agentov, na primer `tdl c` za opencode ali `tdl cx` za Claude Code, ali podaj drugega agenta, da zaženeš oba, na primer `tdl c cx`. Nastavi terminalski urejevalnik, kot je Neovim, v razdelku _Setup > Defaults > Editor_, da ga dobiš v levem podoknu; Plain se odpre v svojem oknu.
- `tds`: Ustvari Tmux Dev Square z urejevalnikom Neovim, opazovanjem razlik (prek `hunk diff --watch`), terminalom in opencode. Najprej namesti Hunk iz _Install > CLI_ in OpenCode iz _Install > AI > CLI_.
- `tdlm [ai]`: Ustvari okno `tdl` za vsak podimenik v trenutnem imeniku.
- `tsl [count] [command]`: Ustvari roj podoken, razporejenih v mrežo, ki vsa izvajajo isti ukaz (odlično za agente umetne inteligence).

Iste postavitve so na voljo za Herdr kot `hdl`, `hds`, `hdlm` in `hsl`.

## Delovna drevesa Git

- `ga [branch]`: Ustvari novo delovno drevo in vejo poleg trenutnega repozitorija in skoči vanj.
- `gd`: Odstrani trenutno delovno drevo in njegovo vejo (najprej zahteva potrditev).

## Nadzorniki Rsync

- `rsw [source] [destination]`: Zaženi nadzornik v ozadju, ki z rsync sinhronizira vir na cilj, kadar koli se kaj spremeni. Cilj je lahko oddaljeni gostitelj, na primer `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Prikaži vse aktivne nadzornike.
- `dsw`: Ustavi vse aktivne nadzornike.

## Posredovanje vrat SSH

Idealno za razvoj spleta s privilegiji varnega konteksta za localhost pri delu z oddaljenim računalnikom.

- `fip`: Posreduj ena ali več vrat z oddaljenega gostitelja na localhost prek SSH.
- `dip`: Prekini povezavo enih ali več posredovanih vrat.
- `lip`: Prikaži vsa aktivna posredovanja vrat SSH.

Recimo, da na računalniku, dostopnem kot `nyc-dev`, zaženeš razvojni strežnik na vratih `3000`, nato lahko zaženeš `fip nyc-dev 3000`, da posreduješ ta vrata, tako da `localhost:3000` dejansko doseže `nyc-dev:3000`, a brez potrebe po potrdilih SSL za vzpostavitev varnega konteksta, potrebnega za preskušanje websocketov ali podobnega.

## Ponovno povezovanje SSH

`ssh` je sam ovit v funkcijo, ki pospravi terminal, če povezava umre, medtem ko ga je zasedel oddaljeni tmux, Herdr ali urejevalnik, nato pa se samodejno znova poveže, ko interaktivna seja pade (Ctrl-C ustavi zanko ponovnih poskusov).
