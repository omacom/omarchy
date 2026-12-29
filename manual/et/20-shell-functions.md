# Shelli funktsioonid

Omarchyga on kaasas komplekt shelli funktsioone, mis lihtsustavad tavalisi ülesandeid ja kapseldavad keerukaid parameetrikutsesid.

## Pakkimine

- `compress [file/dir]`: Loo failist/kataloogist tar.gz arhiiv.
- `decompress [file.tar.gz]`: Paki tar.gz fail lahti.

## Kettad

- `iso2sd [image.iso]`: Loo viidatud iso-faili abil SD-kaardile alglaaditav ketas, valides ketta interaktiivselt.
- `format-drive [device] [name]`: Vorminda terve ketas ühe exFAT partitsiooniga (mis töötab ka Windowsis ja macOS-is). Käivita see ilma argumentideta, et näha saadaolevaid kettaid. Ole ettevaatlik!

## Arenduspaigutused

Kohe valmis mitme paaniga arenduspaigutused tmuxi jaoks:

- `tdl [ai]`: Loo Tmux Dev Layout oma redaktori, AI agendi ja terminaliga. Kasuta agendi aliaseid, näiteks `tdl c` opencode'i jaoks või `tdl cx` Claude Code'i jaoks, või anna kaasa teine agent, et käitada mõlemat, näiteks `tdl c cx`. Määra terminaliredaktor, näiteks Neovim, jaotises _Setup > Defaults > Editor_, et saada see vasakusse paani; Plain avaneb oma aknas.
- `tds`: Loo Tmux Dev Square Neovimi, diffi jälgimise (läbi `hunk diff --watch`), terminali ja opencode'iga. Paigalda enne Hunk jaotisest _Install > CLI_ ja OpenCode jaotisest _Install > AI > CLI_.
- `tdlm [ai]`: Loo `tdl` aken iga praeguse kataloogi alamkataloogi jaoks.
- `tsl [count] [command]`: Loo ruudustikku paigutatud paanide parv, mis kõik käitavad sama käsku (suurepärane AI agentide jaoks).

Samad paigutused on Herdr jaoks saadaval kujul `hdl`, `hds`, `hdlm` ja `hsl`.

## Git worktree'd

- `ga [branch]`: Loo praeguse repositooriumi kõrvale uus worktree ja haru ning hüppa sinna sisse.
- `gd`: Eemalda praegune worktree ja selle haru (küsib enne kinnitust).

## Rsync jälgijad

- `rsw [source] [destination]`: Käivita taustal jälgija, mis rsyncib lähtekoha sihtkohta iga kord, kui midagi muutub. Sihtkoht võib olla kaughost, näiteks `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Loetle kõik aktiivsed jälgijad.
- `dsw`: Peata kõik aktiivsed jälgijad.

## SSH pordisuunamine

Ideaalne veebiarenduseks localhosti turvakonteksti õigustega kaugmasina vastu.

- `fip`: Suuna üks või mitu porti kaughostist SSH kaudu localhosti.
- `dip`: Ühenda lahti üks või mitu suunatud porti.
- `lip`: Loetle kõik aktiivsed SSH pordisuunamised.

Oletame, et käivitad arendusserveri pordil `3000` masinas, millele pääseb ligi nimega `nyc-dev`, siis saad selle pordi suunamiseks käivitada käsu `fip nyc-dev 3000`, nii et `localhost:3000` jõuab tegelikult aadressini `nyc-dev:3000`, aga ilma SSL-sertifikaatide vajaduseta, et luua turvaline kontekst, mida on vaja näiteks veebisokettide testimiseks või muuks sarnaseks.

## SSH taasühendamine

`ssh` ise on ümbritsetud funktsiooniga, mis korrastab terminali, kui ühendus sureb, samal ajal kui kaug-tmux, Herdr või redaktor on selle enda valdusesse võtnud, ning ühendab seejärel automaatselt uuesti, kui interaktiivne seanss katkeb (Ctrl-C peatab korduskatsete tsükli).
