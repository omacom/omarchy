# Funkcije ljuske

Omarchy dolazi sa skupom funkcija ljuske za pojednostavljivanje uobičajenih zadataka i enkapsuliranje zamršenih poziva s parametrima.

## Kompresija

- `compress [file/dir]`: Stvorite tar.gz arhivu od datoteke/direktorija.
- `decompress [file.tar.gz]`: Raspakirajte tar.gz datoteku.

## Pogoni

- `iso2sd [image.iso]`: Stvorite pogon za podizanje sustava na SD kartici pomoću navedene iso datoteke i interaktivnim odabirom pogona.
- `format-drive [device] [name]`: Formatirajte cijeli disk s jednom exFAT particijom (koja radi i na Windowsu i na macOS-u). Pokrenite ga bez argumenata da biste vidjeli dostupne pogone. Budite oprezni!

## Razvojni rasporedi

Trenutačni razvojni rasporedi s više okana za tmux:

- `tdl [ai]`: Stvorite Tmux Dev Layout s vašim uređivačem, AI agentom i terminalom. Koristite aliase agenata, poput `tdl c` za opencode ili `tdl cx` za Claude Code, ili proslijedite drugog agenta da biste pokrenuli oba, poput `tdl c cx`. Postavite terminalski uređivač poput Neovim pod _Setup > Defaults > Editor_ da biste ga dobili u lijevom oknu; Plain se otvara u vlastitom prozoru.
- `tds`: Stvorite Tmux Dev Square s Neovim, praćenjem diff-a (putem `hunk diff --watch`), terminalom i opencode. Najprije instalirajte Hunk iz _Install > CLI_ i OpenCode iz _Install > AI > CLI_.
- `tdlm [ai]`: Stvorite `tdl` prozor za svaki poddirektorij u trenutnom direktoriju.
- `tsl [count] [command]`: Stvorite roj okana popločanih u mrežu, pri čemu sva pokreću istu naredbu (odlično za AI agente).

Isti rasporedi dostupni su za Herdr kao `hdl`, `hds`, `hdlm` i `hsl`.

## Git worktreei

- `ga [branch]`: Stvorite novi worktree i granu pokraj trenutnog repozitorija i uskočite u njega.
- `gd`: Uklonite trenutni worktree i njegovu granu (najprije traži potvrdu).

## Rsync promatrači

- `rsw [source] [destination]`: Pokrenite pozadinskog promatrača koji rsynca izvor na odredište kad god se nešto promijeni. Odredište može biti udaljeni host, poput `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Navedite sve aktivne promatrače.
- `dsw`: Zaustavite sve aktivne promatrače.

## SSH prosljeđivanje portova

Idealno za web razvoj s privilegijama sigurnog konteksta localhosta prema udaljenom računalu.

- `fip`: Proslijedite jedan ili više portova s udaljenog hosta na localhost putem SSH.
- `dip`: Odspojite jedan ili više proslijeđenih portova.
- `lip`: Navedite sva aktivna SSH prosljeđivanja portova.

Recimo da pokrenete razvojni poslužitelj na portu `3000` na stroju dostupnom kao `nyc-dev`, tada možete pokrenuti `fip nyc-dev 3000` da biste proslijedili taj port, tako da `localhost:3000` zapravo doseže `nyc-dev:3000`, ali bez potrebe za SSL certifikatima za uspostavljanje sigurnog konteksta potrebnog za testiranje web socketa i sličnog.

## Ponovno povezivanje SSH-a

Sam `ssh` omotan je u funkciju koja čisti terminal ako veza umre dok ju je zauzeo udaljeni tmux, Herdr ili uređivač, a zatim se automatski ponovno povezuje kada interaktivna sesija padne (Ctrl-C zaustavlja petlju ponovnih pokušaja).
