# Neovim

A [Neovim](https://neovim.io/) egy billentyűzetvezérelt szövegszerkesztő, amely a terminálban fut. Új telepítéseken nem ez az alapértelmezett szerkesztő (az a [Plain](20-guis.md#plain)), de telepítve érkezik egy teljes összeállítással, az `omarchy-nvim` csomaggal, amelyet szeretettel hangoltak úgy, hogy megmutassa a legjobbat abból, ami dobozból kivéve lehetséges. Anélkül, hogy egyetlen sor konfigurációt is írnod kellene! A [LazyVim](https://www.lazyvim.org/) alapjaira épül, amely Neovim-bővítmények és -konfigurációk disztribúciója. Egyszerűen király.

A Neovim a Bill Joy által még 1976-ban létrehozott [vi szerkesztő](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) modern megvalósítása. Modális szerkesztő, amelyben a beszúrási mód és a parancsmód különválik, és igazi szupererő, amint elsajátítod akár csak egy részét is a hihetetlenül mély billentyűparancs-készletnek. De a tanulási görbéje is elég meredek!

## A Neovim indítása

Általában a legegyszerűbb a Neovimot a terminálból irányítani: navigálj el abba a könyvtárba, amelyben dolgozni szeretnél, és írd be, hogy `n`. Az `n` az `nvim` aliasa, amely alapértelmezetten a jelenlegi könyvtárat nyitja meg. Egyetlen fájlt az `n myfile.txt` paranccsal nyithatsz meg.

A `Super + Shift + N` az alapértelmezett szerkesztődet indítja el, amely új telepítéseken a Plain. Válaszd a Neovimot a _Setup > Defaults > Editor_ alatt, ha azt szeretnéd, hogy helyette a Neovim induljon.

## A vim megtanulása

Ha teljesen új vagy a vim-stílusú szerkesztésben, azt ajánlom, nézd meg [ThePrimeagen Vim As Your Editor sorozatát](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) a YouTube-on. Ez megtanítja neked az alapokat. Csak tudd, hogy az ismerősebb, elterjedt szerkesztőkkel ellentétben tovább fog tartani, mire alapvető jártasságra teszel szert a vimben. De ha egyszer sikerül, a megtérülés is nagyobb.

Ha szeretnéd elsajátítani az alapvető vim nyelvet, írtam [a háromrészes szintaxisról](https://world.hey.com/dhh/wonderful-vi-a1d034d3), és arról is, hogyan hozd össze azokat a beteg kombómozdulatokat!

A Neovim gyakorlatilag végtelenül konfigurálható. Ha igazán meg akarsz őrülni, létrehozhatod a saját Neovim-konfigurációdat a nulláról. Van egy nagyszerű kurzus [Typecrafttól a Neovim nulláról való beállításáról](https://www.youtube.com/watch?v=zHTeCSVAFNY). És [ThePrimeagennek is van egy](https://www.youtube.com/watch?v=w7i4amO_zaE).

## A LazyVim alapjai

Ebben a rövid bevezetőben nem foglak megtanítani vimre, de meg tudok mutatni néhány LazyVim-alapot, és azt, hogyan igazodj el benne.

Először is: a Neovimban létezik a leader billentyű fogalma. Ez gyakorlatilag az összes parancs kapuja. A LazyVim ezt a `Space` billentyűre állította. Csak nyomd meg, várj egy másodpercet, és egy csomó lehetőséget fogsz látni soron belül elmagyarázva.

Íme néhány alapparancs, amelyet állandóan használok:

- `Space Space` - Bármely fájl fuzzy keresése az aktuális könyvtárban.
- `Space S G` - Keresés minden fájlban greppel, előnézettel.
- `Space E` - A fastruktúra be-/kikapcsolása.
- `Ctrl + W W` - Ugrás a fastruktúrából a szerkesztőbe és vissza.
- `Shift + H` - Mozgás balra a megnyitott lapok között (a vim buffereknek hívja őket).
- `Shift + L` - Mozgás jobbra a megnyitott lapok között.
- `Space B D` - Lap bezárása.
- `Space B O` - Az összes többi lap bezárása az aktuálison kívül.
- `Space G G` - A LazyGit indítása lebegő panelen az aktuális könyvtárból.
- `Space U W` - A lágy sortörés be-/kikapcsolása.

Amíg a fastruktúrában vagy (`Space E` a megjelenítéséhez, `Ctrl + W W` az odaugráshoz), új fájlt az `a`, új könyvtárat pedig az `A` billentyűvel adhatsz hozzá. Nyomd meg a `?` billentyűt a fában az összes parancs megtekintéséhez.

Az összes lehetséges parancsot megnézheted a [LazyVim Keymaps oldalon](https://www.lazyvim.org/keymaps), a fenti parancsok pedig a [gyorsbillentyűk](10-hotkeys.md#neovim-w-lazyvim) referenciában is szerepelnek.

## A Neovim használata sudo szerkesztésekhez

Ha olyan fájlokat kell szerkesztened, amelyeket csak rendszergazdaként (root) módosíthatsz, futtasd a `sudoedit /etc/sudoers.d/00-sudo-only-file` parancsot. Ez az alapértelmezett szerkesztődet nyitja meg, ezért állítsd be a Neovimot a _Setup > Defaults > Editor_ alatt, ha ott szeretnéd használni az összes bővítményeddel együtt.
