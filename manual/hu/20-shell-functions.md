# Shell függvények

Az Omarchy egy sor shell függvénnyel érkezik, amelyek leegyszerűsítik a gyakori feladatokat, és becsomagolják a körülményes paraméteres hívásokat.

## Tömörítés

- `compress [file/dir]`: tar.gz archívum készítése a fájlból/könyvtárból.
- `decompress [file.tar.gz]`: tar.gz fájl kicsomagolása.

## Meghajtók

- `iso2sd [image.iso]`: Bootolható meghajtó készítése SD-kártyára a hivatkozott iso fájl felhasználásával, a meghajtót interaktívan kiválasztva.
- `format-drive [device] [name]`: Egy teljes lemez formázása egyetlen exFAT partícióval (amely Windows és macOS alatt is működik). Futtasd argumentumok nélkül az elérhető meghajtók megtekintéséhez. Légy óvatos!

## Fejlesztői elrendezések

Azonnali többpaneles fejlesztői elrendezések tmuxhoz:

- `tdl [ai]`: Hozz létre egy Tmux Dev Layout elrendezést a szerkesztőddel, egy AI-ügynökkel és egy terminállal. Használd az ügynökaliasokat, például a `tdl c` parancsot az opencode-hoz vagy a `tdl cx` parancsot a Claude Code-hoz, vagy adj meg egy második ügynököt mindkettő futtatásához, például `tdl c cx`. Állíts be egy terminálos szerkesztőt, például a Neovimot a _Setup > Defaults > Editor_ alatt, hogy a bal oldali panelen jelenjen meg; a Plain külön ablakban nyílik meg.
- `tds`: Hozz létre egy Tmux Dev Square-t Neovimmal, diff figyeléssel (`hunk diff --watch` segítségével), terminállal és opencode-dal. Előbb telepítsd a Hunkot az _Install > CLI_ menüből és az OpenCode-ot az _Install > AI > CLI_ menüből.
- `tdlm [ai]`: Hozz létre egy `tdl` ablakot az aktuális könyvtár minden alkönyvtárához.
- `tsl [count] [command]`: Hozz létre egy panelrajt rácsba rendezve, amelyek mind ugyanazt a parancsot futtatják (remek AI-ügynökökhöz).

Ugyanezek az elrendezések Herdrhez is elérhetők `hdl`, `hds`, `hdlm` és `hsl` néven.

## Git worktree-k

- `ga [branch]`: Hozz létre egy új worktree-t és branchet az aktuális repository mellett, és lépj be oda.
- `gd`: Töröld az aktuális worktree-t és a branchét (előbb megerősítést kér).

## Rsync figyelők

- `rsw [source] [destination]`: Indíts el egy háttérben futó figyelőt, amely rsynccel szinkronizálja a forrást a célra, valahányszor bármi megváltozik. A cél lehet távoli host is, például `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listázd az összes aktív figyelőt.
- `dsw`: Állítsd le az összes aktív figyelőt.

## SSH porttovábbítás

Ideális webfejlesztéshez, amikor localhost secure-context jogosultságokkal dolgozol egy távoli gép ellenében.

- `fip`: Továbbíts egy vagy több portot egy távoli hostról localhostra SSH-n keresztül.
- `dip`: Bonts egy vagy több továbbított portot.
- `lip`: Listázd az összes aktív SSH porttovábbítást.

Tegyük fel, hogy elindítasz egy fejlesztői szervert a `3000` porton egy `nyc-dev` néven elérhető gépen, majd futtathatod a `fip nyc-dev 3000` parancsot a port továbbításához, így a `localhost:3000` valójában a `nyc-dev:3000` címet éri el, de SSL tanúsítványok nélkül, amelyek a web socketek és hasonlók teszteléséhez szükséges secure context létrehozásához kellenének.

## SSH újracsatlakozás

Maga az `ssh` egy függvénybe van csomagolva, amely rendbe teszi a terminált, ha egy kapcsolat megszakad, miközben egy távoli tmux, Herdr vagy szerkesztő lefoglalta azt, majd automatikusan újracsatlakozik, ha egy interaktív munkamenet megszakad (a Ctrl-C leállítja az újrapróbálkozási ciklust).
