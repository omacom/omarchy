# Funkcije ljuske

Omarchy dolazi sa skupom funkcija ljuske: kratkim naredbama koje upisuješ u terminal, a koje pojednostavljuju uobičajene zadatke i sažimaju zamršene pozive s parametrima.

## Kompresija

- `compress [file/dir]`: Izradi tar.gz arhivu od datoteke/direktorija.
- `decompress [file.tar.gz]`: Raspakiraj tar.gz datoteku.

## Pogoni

- `iso2sd [image.iso]`: Izradi pogon za pokretanje na SD kartici pomoću navedene iso datoteke, uz interaktivni odabir pogona.
- `format-drive [device] [name]`: Formatiraj cijeli disk s jednom exFAT particijom (koja radi i na Windowsu i na macOS-u). Pokreni je bez argumenata da vidiš dostupne pogone. Oprez!

## Rasporedi za razvoj

Trenutni razvojni rasporedi s više okana za Tmux. Pogledaj [funkcije Tmux rasporeda](25-terminal.md#tmux-layout-functions) da vidiš kako svaki od njih izgleda.

- `tdl [ai]`: Izradi Tmux Dev Layout s tvojim uređivačem, AI agentom i terminalom. Koristi aliase agenata, poput `tdl c` za opencode ili `tdl cx` za Claude Code, ili proslijedi drugog agenta da pokreneš oba, poput `tdl c cx`. Postavi terminalski uređivač poput Neovima pod _Setup > Defaults > Editor_ da ga dobiješ u lijevom oknu; Plain se otvara u vlastitom prozoru.
- `tds`: Izradi Tmux Dev Square s Neovimom, praćenjem diffa (putem `hunk diff --watch`), terminalom i opencodeom. Prvo instaliraj Hunk iz _Install > CLI_ i OpenCode iz _Install > AI > CLI_.
- `tdlm [ai]`: Izradi `tdl` prozor za svaki poddirektorij u trenutačnom direktoriju.
- `tsl [count] [command]`: Izradi roj okana posloženih u mrežu, pri čemu sva pokreću istu naredbu (odlično za AI agente).

Isti su rasporedi dostupni i za [Herdr](29-tuis.md#herdr) kao `hdl`, `hds`, `hdlm` i `hsl`.

## Git worktreei

Worktree je drugi checkout istog repozitorija u vlastitom direktoriju, pa možeš raditi na dvije grane odjednom.

- `ga [branch]`: Izradi novi worktree i granu pokraj trenutačnog repozitorija i uskoči u njega.
- `gd`: Ukloni trenutačni worktree i njegovu granu (prvo traži potvrdu).

## Rsync watcheri

- `rsw [source] [destination]`: Pokreni pozadinski watcher koji pomoću rsynca sinkronizira izvor na odredište kad god se nešto promijeni. Odredište može biti udaljeni host, poput `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Prikaži popis svih aktivnih watchera.
- `dsw`: Zaustavi sve aktivne watchere.

## SSH prosljeđivanje portova

Idealno za web razvoj uz privilegije sigurnog konteksta za localhost prema udaljenom računalu.

- `fip`: Proslijedi jedan ili više portova s udaljenog hosta na localhost putem SSH-a.
- `dip`: Prekini vezu jednog ili više proslijeđenih portova.
- `lip`: Prikaži popis svih aktivnih SSH prosljeđivanja portova.

Recimo da pokreneš razvojni poslužitelj na portu `3000` na računalu dostupnom kao `nyc-dev`; tada možeš pokrenuti `fip nyc-dev 3000` da proslijediš taj port, pa `localhost:3000` zapravo doseže `nyc-dev:3000`, ali bez potrebe za SSL certifikatima za uspostavu sigurnog konteksta potrebnog za testiranje web socketa i sličnog.

## SSH ponovno povezivanje

Sam `ssh` omotan je funkcijom koja počisti terminal ako veza umre dok su ga zauzeli udaljeni Tmux, Herdr ili uređivač, a zatim se automatski ponovno povezuje kad interaktivna sesija padne (`Ctrl + C` zaustavlja petlju ponovnih pokušaja).
