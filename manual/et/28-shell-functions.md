# Kestafunktsioonid

Omarchyga on kaasas hulk kestafunktsioone: lühikesed käsud, mille tipid terminali ja mis lihtsustavad igapäevaseid toiminguid ning koondavad keerulised parameetritega kutsed kokku.

## Pakkimine

- `compress [file/dir]`: Loo failist/kataloogist tar.gz arhiiv.
- `decompress [file.tar.gz]`: Paki tar.gz fail lahti.

## Kettad

- `iso2sd [image.iso]`: Loo viidatud iso-faili abil SD-kaardile buuditav ketas, valides ketta interaktiivselt.
- `format-drive [device] [name]`: Vorminda terve ketas ühe exFAT partitsiooniga (mis töötab ka Windowsis ja macOS-is). Käivita see ilma argumentideta, et näha saadaolevaid kettaid. Ole ettevaatlik!

## Arenduspaigutused

Kohe valmis mitme paaniga arenduspaigutused Tmuxile. Vaata [Tmuxi paigutusfunktsioonid](25-terminal.md#tmux-layout-functions), et näha, milline igaüks välja näeb.

- `tdl [ai]`: Loo Tmuxi arenduspaigutus koos oma redaktori, AI agendi ja terminaliga. Kasuta agendi aliaseid, nagu `tdl c` opencode jaoks või `tdl cx` Claude Code jaoks, või anna kaasa teine agent, et käitada mõlemat, nagu `tdl c cx`. Määra _Setup > Defaults > Editor_ all terminaliredaktor, näiteks Neovim, et saada see vasakule paanile; Plain avaneb oma aknas.
- `tds`: Loo Tmuxi arendusruut koos Neovimi, erinevuste jälgimisega (läbi `hunk diff --watch`), terminali ja opencode'iga. Paigalda esmalt Hunk kohast _Install > CLI_ ja OpenCode kohast _Install > AI > CLI_.
- `tdlm [ai]`: Loo `tdl` aken iga alamkataloogi jaoks praeguses kataloogis.
- `tsl [count] [command]`: Loo ruudustikuna paigutatud paanide parv, kus kõigis töötab sama käsk (suurepärane AI agentide jaoks).

Samad paigutused on saadaval [Herdr](29-tuis.md#herdr) jaoks kujul `hdl`, `hds`, `hdlm` ja `hsl`.

## Giti töötpuud

Töötpuu on sama hoidla teine väljavõte oma kataloogis, nii et saad töötada korraga kahel harul.

- `ga [branch]`: Loo praeguse hoidla kõrvale uus töötpuu ja haru ning mine kohe sinna sisse.
- `gd`: Eemalda praegune töötpuu ja selle haru (küsib esmalt kinnitust).

## Rsync jälgijad

- `rsw [source] [destination]`: Käivita taustal jälgija, mis rsyncib lähtekoha sihtkohta iga kord, kui midagi muutub. Sihtkoht võib olla kaughost, näiteks `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Loetle kõik aktiivsed jälgijad.
- `dsw`: Peata kõik aktiivsed jälgijad.

## SSH pordiedastus

Ideaalne veebiarenduseks localhosti turvalise konteksti õigustega kaugmasina vastu.

- `fip`: Edasta üks või mitu porti kaughostist localhosti SSH kaudu.
- `dip`: Ühenda lahti üks või mitu edastatud porti.
- `lip`: Loetle kõik aktiivsed SSH pordiedastused.

Oletame, et käivitad arendusserveri pordil `3000` masinas, millele pääseb ligi nimega `nyc-dev`, siis saad selle pordi edastamiseks käivitada `fip nyc-dev 3000`, nii et `localhost:3000` jõuab tegelikult `nyc-dev:3000` juurde, kuid ilma SSL-sertifikaatide vajaduseta turvalise konteksti loomiseks, mida on vaja näiteks veebisokettide või muu sarnase testimiseks.

## SSH taasühendamine

`ssh` ise on mähitud funktsiooni, mis puhastab terminali, kui ühendus katkeb ajal, mil kaug-Tmux, Herdr või redaktor on selle enda alla võtnud, ning ühendab seejärel automaatselt uuesti, kui interaktiivne seanss katkeb (`Ctrl + C` peatab uuesti proovimise tsükli).
