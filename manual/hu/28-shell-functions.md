# Shell függvények

Az Omarchy egy sor shell függvényt is tartalmaz: rövid parancsokat, amelyeket a terminálba írsz be, és amelyek leegyszerűsítik a gyakori feladatokat, valamint becsomagolják a bonyolult paraméteres hívásokat.

## Tömörítés

- `compress [file/dir]`: tar.gz archívum létrehozása a fájlból/könyvtárból.
- `decompress [file.tar.gz]`: tar.gz fájl kicsomagolása.

## Meghajtók

- `iso2sd [image.iso]`: Bootolható meghajtó létrehozása SD-kártyán a hivatkozott iso fájl használatával, a meghajtó interaktív kiválasztásával.
- `format-drive [device] [name]`: Egy teljes lemez formázása egyetlen exFAT partícióval (amely Windowson és macOS-en is működik). Argumentumok nélkül futtatva megnézheted az elérhető meghajtókat. Légy óvatos!

## Fejlesztői elrendezések

Azonnali, többpaneles fejlesztői elrendezések Tmuxhoz. Nézd meg a [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions) részt, hogy lásd, hogyan néz ki mindegyik.

- `tdl [ai]`: Tmux Dev Layout létrehozása a szerkesztőddel, egy AI-ügynökkel és egy terminállal. Használd az ügynökaliasokat, például a `tdl c` parancsot az opencode-hoz vagy a `tdl cx` parancsot a Claude Code-hoz, vagy adj meg egy második ügynököt mindkettő futtatásához, például `tdl c cx`. Állíts be egy terminálos szerkesztőt, például a Neovimot a _Setup > Defaults > Editor_ alatt, hogy a bal oldali panelben jelenjen meg; a Plain a saját ablakában nyílik meg.
- `tds`: Tmux Dev Square létrehozása Neovimmal, diff figyeléssel (a `hunk diff --watch` segítségével), terminállal és opencode-dal. Előbb telepítsd a Hunkot az _Install > CLI_ menüből, az OpenCode-ot pedig az _Install > AI > CLI_ menüből.
- `tdlm [ai]`: `tdl` ablak létrehozása az aktuális könyvtár minden alkönyvtárához.
- `tsl [count] [command]`: Panelek rajának létrehozása rácsmintában elrendezve, mindegyik ugyanazt a parancsot futtatja (nagyszerű AI-ügynökökhöz).

Ugyanezek az elrendezések elérhetők a [Herdr](29-tuis.md#herdr) esetén is `hdl`, `hds`, `hdlm` és `hsl` néven.

## Git worktree-k

A worktree ugyanannak a repositorynak egy második checkoutja a saját könyvtárában, így egyszerre dolgozhatsz két branchen.

- `ga [branch]`: Új worktree és branch létrehozása az aktuális repository mellett, majd átugrás bele.
- `gd`: Az aktuális worktree és a hozzá tartozó branch eltávolítása (előbb megerősítést kér).

## Rsync figyelők

- `rsw [source] [destination]`: Háttérben futó figyelő indítása, amely rsynccel szinkronizálja a forrást a célra, valahányszor bármi megváltozik. A cél lehet távoli host is, például `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Az összes aktív figyelő listázása.
- `dsw`: Az összes aktív figyelő leállítása.

## SSH porttovábbítás

Ideális olyan webfejlesztéshez, ahol a localhost secure-context jogosultságait használod egy távoli géppel szemben.

- `fip`: Egy vagy több port továbbítása egy távoli hostról a localhostra SSH-n keresztül.
- `dip`: Egy vagy több továbbított port leválasztása.
- `lip`: Az összes aktív SSH porttovábbítás listázása.

Tegyük fel, hogy elindítasz egy dev szervert a `3000`-es porton egy `nyc-dev` néven elérhető gépen; ekkor futtathatod a `fip nyc-dev 3000` parancsot a port továbbításához, így a `localhost:3000` valójában a `nyc-dev:3000`-et éri el, de SSL-tanúsítványok nélkül is megkapod azt a secure contextet, amelyre például web socketek teszteléséhez vagy hasonlókhoz van szükség.

## SSH újracsatlakozás

Maga az `ssh` is egy függvénybe van csomagolva, amely rendbe teszi a terminált, ha egy kapcsolat megszakad, miközben egy távoli Tmux, Herdr vagy szerkesztő lefoglalta azt, majd automatikusan újracsatlakozik, ha egy interaktív munkamenet megszakad (a `Ctrl + C` leállítja az újrapróbálkozási ciklust).
