# Terminálalkalmazások

A TUI (terminal user interface) egy teljes képernyős alkalmazás, amely a terminálon belül fut, és billentyűzetről vezérelhető. Az Omarchy azért támaszkodik rájuk, mert gyorsak, követik a témádat, és SSH-n keresztül is ugyanúgy működnek. Ezek azok, amelyek telepítve érkeznek.

## Lazygit

A [Lazygit](https://github.com/jesseduffield/lazygit) egy élvezetes alternatívája például a GitHub Desktop alkalmazásnak, és a terminálon belül fut.

Futtathatod közvetlenül úgy, hogy bármely Git által kezelt könyvtárba lépsz, és futtatod a `lazygit` parancsot. Vagy futtathatod a [Neovim](30-neovim.md) belsejében, ahol a `Space G G` billentyűkombinációval indítható.

A különböző panelek között a `Tab` billentyűvel ugrálhatsz. A Files panelen a `Space` billentyűvel jelölöd ki a fájlokat stagingre, majd a `c` billentyűvel hozhatsz létre egy új commitot. Az összes elérhető parancsot a `?` billentyűvel nézheted meg.

## Btop

A [Btop](https://github.com/aristocratos/btop) egy gyönyörű erőforrás-kezelő, amely mutatja a memória-, CPU-, lemez- és hálózathasználatot. Felsorolja az összes aktív folyamatot is, és lehetővé teszi azok kezelését.

Az Omarchy Activity Monitornak hívja (Feladatkezelő, ha Windowsról érkezel), és az alkalmazásindítóból indíthatod, vagy a `Super + Shift + T` lenyomásával. Lebegő ablakként nyílik meg, amelyet a `Super + T` billentyűkombinációval csempézhetsz.

## Herdr

A [Herdr](https://herdr.dev) egy terminálos munkaterület-kezelő, amelyet kódoló [ügynökök](32-ai.md) futtatására készítettek. Munkaterületeket, lapokat és paneleket ad, és mindegyiket futva tartja egy állandó munkamenetben, amelyről leválhatsz, és amelyhez később visszatérhetsz, nagyjából úgy, mint a [Tmux](25-terminal.md#tmux).

Az alkalmazásindítóból indíthatod (vagy újracsatlakozhatsz a meglévő munkamenetedhez), vagy a `Super + Ctrl + Return` billentyűkombinációval. Az Omarchy olyan Herdr-konfigurációval érkezik, amely tükrözi a Tmux-konfigurációját, így itt is a `Ctrl + Space` az előtagbillentyű. Az összes gyorsbillentyűt a `Super + Ctrl + K` billentyűkombinációval böngészheted át.

## Fastfetch

A [Fastfetch](https://github.com/fastfetch-cli/fastfetch) rendszerinformációkat mutat, például a kernel verzióját, az üzemidőt, a témát, a CPU-t, a memóriát és még sok mást. A népszerű neofetch eszköz utódja.

Az Omarchy ezt _System > About_ néven csomagolta be az Omarchy menübe (`Super + Space`).

## Cliamp

A [Cliamp](https://www.cliamp.stream/) egy retró terminálos zenelejátszó, amelyet a Winamp 2.x ihletett, lo-fi beatekhez való beépített rádióállomásokkal kiegészülve. Indítsd a `Super + Shift + Alt + M` billentyűkombinációval, vagy az Omarchy menüből az _Apps_ alatt. A `?` megnyomásával megkapod a billentyűk teljes listáját.

## Mi a helyzet a Wi-Fi-vel és a Bluetoothszal?

Nem fogsz TUI-kat találni a Wi-Fi-hez és a Bluetoothhoz. Ezek a feladatok a [felső sáv](09-the-top-bar.md#the-panels) paneljeire tartoznak. Kattints a Wi-Fi ikonra a felső sávban (vagy nyomd le a `Super + Ctrl + N` billentyűkombinációt) a hálózatok megtekintéséhez és a csatlakozáshoz, és kattints a Bluetooth ikonra (vagy nyomd le a `Super + Ctrl + B` billentyűkombinációt) eszközök párosításához és csatlakoztatásához. További információért lásd a [hálózatkezelést](36-networking.md).

## Saját hozzáadása

Bármely terminálprogram megkaphatja a teljes alkalmazáskezelést. Menj az _Install > TUI_ menüpontra az Omarchy menüben (`Super + Space`), adj neki egy nevet, egy indítási parancsot, egy ablakstílust és egy ikont, és megjelenik az alkalmazásindítóban, mint bármely más alkalmazás. Újra eltávolíthatod a _Remove > TUI_ alatt.
