# Omarchy a következőn...

### Apple Silicon Macek

Az Apple Siliconra készült Omarchy M1, M2 és M3 Maceken és a MacBook Neón fut, és a macOS mellé telepíthető. Lásd az [Omarchy Apple Siliconra](44-mac-support.md#omarchy-for-apple-silicon) részt a Mac-támogatásról szóló fejezetben.

### Próbáld ki az Omarchy-t Macen

A [Try Omarchy](https://github.com/omacom/try-omarchy) virtuális gépben futtatja az Omarchy-t bármely Apple Silicon Macen, macOS 15 vagy újabb rendszerrel, anélkül, hogy bármit particionálnod vagy a macOS mellé telepítened kellene.

### NVIDIA RTX Spark laptopok

Az ASUS ProArt P14 és a Dell XPS 16 Creator Edition teljes mértékben támogatott. Telepíts az ARM ISO-val, ahogy a [Kezdő lépések](02-getting-started.md) fejezetben szerepel. Előbb frissítsd a laptop firmware-ét: megjelenés előtti firmware esetén az NVIDIA GPU nem tud elindulni, és az asztalt helyette a processzor rajzolja ki.

### NVIDIA DGX Spark

A DGX Spark a teljes Omarchy asztali környezetet futtatja, így a mindennapi számítógéped is lehet, nem csak egy gép [helyi modellekhez](17-ai.md#local-models). Telepíts az ARM ISO-val.

### Snapdragon laptopok

Telepíts a Snapdragon ISO-val. Az ASUS Zenbook A14 és a Zenbook A16 támogatott a legjobban, szorosan mögöttük a Lenovo Yoga Slim 7x. Ezek is működnek: az ASUS Zenbook 14, Vivobook S 15 és S 16, valamint a ProArt PZ13; a Lenovo IdeaPad Slim 5x és IdeaCentre Mini; a Microsoft Surface Laptop 7, Surface Laptop 8 és Surface Pro 11; a HP OmniBook X 14 és OmniBook 3; az Acer Aspire 16 AI; a Samsung Galaxy Book4 Edge 14; valamint az Anduril BlueChip. További információért lásd az [Are We ARM Yet?](https://arewearmyet.com/) oldalt.

Az Omarchy telepíti a modelledhez való hang-, akkumulátor- és grafikus firmware-t, így olyan gépen is működik, amelyen soha nem volt Windows.

### Raspberry Pi 4

A Raspberry Pi 4 Model B az ARM ISO-ról futtatja az Omarchy-t, Bluetoothszal és akár 1440p felbontású kijelzőkkel.

### VirtualBox

A VirtualBox népszerű VM-futtató. [Az Omarchy-t abban is futtathatod](https://github.com/omacom/omarchy/discussions/176). De a teljesítmény valószínűleg nem lesz nagyszerű.

### VMware Workstation Windows 11-en

Egy másik népszerű VM-futtató Windowsra. [Az Omarchy-t abban is beállították már](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

A Steam Deck Archot futtat, ami azt jelenti, hogy az Omarchy-t a Steam Decked-en is futtathatod. Altynbek Orumbayev készített [egy teljes telepítőszkriptet és magyarázatot arról, hogyan kell megcsinálni](https://github.com/aorumbayev/deckarchy). Hát nem menő!

### NixOS

Az Omarchy valójában Arch + Hyprland, de Henry Sipp [átvitte a beállítás lényegét NixOS-re](https://github.com/henrysipp/omarchy-nix). Szóval ha már nix-pilled vagy, ez egy jó kiindulópont. Lehet, hogy lépést tart a legújabb Omarchy-változásokkal, lehet, hogy nem, de ettől még elég menő!

### Valami máson!

Ha olyan konfiguráción próbálod futtatni az Omarchy-t, amely nem az alapértelmezett, csatlakozz a #omarchy-on-other csatornához a [közösségi Discordunkon](https://discord.gg/tXFUdasqhY).
