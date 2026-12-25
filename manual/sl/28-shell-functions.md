# Funkcije lupine

Omarchy prinaša nabor funkcij lupine: kratke ukaze, ki jih vtipkate v terminal in ki poenostavijo pogosta opravila ter zapakirajo zapletene klice s parametri.

## Stiskanje

- `compress [file/dir]`: Ustvarite arhiv tar.gz iz datoteke/mape.
- `decompress [file.tar.gz]`: Razširite datoteko tar.gz.

## Pogoni

- `iso2sd [image.iso]`: Ustvarite zagonski pogon na kartici SD z navedeno datoteko iso, pri čemer pogon izberete interaktivno.
- `format-drive [device] [name]`: Formatirajte celoten disk z eno samo particijo exFAT (ki deluje tudi v sistemih Windows in macOS). Zaženite ga brez argumentov, da vidite razpoložljive pogone. Previdno!

## Razvojne postavitve

Takojšnje razvojne postavitve z več podokni za Tmux. Oglejte si [funkcije postavitve Tmux](25-terminal.md#tmux-layout-functions), da vidite, kako je videti vsaka od njih.

- `tdl [ai]`: Ustvarite Tmux Dev Layout z vašim urejevalnikom, agentom AI in terminalom. Uporabite vzdevke agentov, kot sta `tdl c` za opencode ali `tdl cx` za Claude Code, ali podajte drugega agenta, da zaženete oba, na primer `tdl c cx`. Nastavite terminalski urejevalnik, kot je Neovim, pod _Setup > Defaults > Editor_, da ga dobite v levem podoknu; Plain se odpre v lastnem oknu.
- `tds`: Ustvarite Tmux Dev Square z Neovim, spremljanjem razlik (prek `hunk diff --watch`), terminalom in opencode. Najprej namestite Hunk iz _Install > CLI_ in OpenCode iz _Install > AI > CLI_.
- `tdlm [ai]`: Ustvarite okno `tdl` za vsako podmapo v trenutni mapi.
- `tsl [count] [command]`: Ustvarite roj podoken, razporejenih v mrežo, ki vsa izvajajo isti ukaz (odlično za agente AI).

Iste postavitve so na voljo za [Herdr](29-tuis.md#herdr) kot `hdl`, `hds`, `hdlm` in `hsl`.

## Delovna drevesa Git

Delovno drevo je druga delovna kopija istega repozitorija v lastni mapi, tako da lahko hkrati delate na dveh vejah.

- `ga [branch]`: Ustvarite novo delovno drevo in vejo poleg trenutnega repozitorija ter skočite vanj.
- `gd`: Odstranite trenutno delovno drevo in njegovo vejo (najprej zahteva potrditev).

## Opazovalniki rsync

- `rsw [source] [destination]`: Zaženite opazovalnika v ozadju, ki z rsync sinhronizira vir na cilj, kadar koli se kaj spremeni. Cilj je lahko oddaljeni gostitelj, na primer `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Prikažite vse aktivne opazovalnike.
- `dsw`: Zaustavite vse aktivne opazovalnike.

## Posredovanje vrat SSH

Idealno za spletni razvoj s privilegiji varnega konteksta localhost proti oddaljenemu računalniku.

- `fip`: Posredujte ena ali več vrat z oddaljenega gostitelja na localhost prek SSH.
- `dip`: Prekinite povezavo enih ali več posredovanih vrat.
- `lip`: Prikažite vsa aktivna posredovanja vrat SSH.

Recimo, da zaženete razvojni strežnik na vratih `3000` na računalniku, dostopnem kot `nyc-dev`; nato lahko zaženete `fip nyc-dev 3000`, da posredujete ta vrata, tako da `localhost:3000` dejansko doseže `nyc-dev:3000`, vendar brez potrebe po potrdilih SSL za vzpostavitev varnega konteksta, potrebnega za preizkušanje spletnih vtičnic ali podobnega.

## Ponovna povezava SSH

Sam `ssh` je zavit v funkcijo, ki počisti terminal, če povezava umre, medtem ko ga je zasedel oddaljeni Tmux, Herdr ali urejevalnik, nato pa se samodejno znova poveže, ko interaktivna seja pade (`Ctrl + C` zaustavi zanko ponovnih poskusov).
