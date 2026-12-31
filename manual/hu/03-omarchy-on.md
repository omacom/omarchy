# Támogatott hardverek és virtuális gépek

Egy Intel vagy AMD processzoros PC-re az x86 ISO-val telepíted az Omarchy-t, az [Omarchy telepítése](02-getting-started.md) fejezetben leírtak szerint. Ez a fejezet minden mást lefed: az Omarchy által támogatott ARM gépeket és Maceket, hogyan próbálhatod ki virtuális gépben, és a közösségi projekteket, amelyek még tovább viszik.

## Támogatott gépek

| Gép | Telepítés módja | Megjegyzések |
| --- | --- | --- |
| Apple Silicon Macek (M1, M2, M3 és a MacBook Neo) | macOS-ből, a macOS mellé | Lásd: [Omarchy Apple Siliconra](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macek | x86 ISO | Felváltja a macOS-t. Lásd: [Intel Macek](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptopok | ARM ISO | Lásd [lent](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Lásd [lent](#nvidia-dgx-spark) |
| Snapdragon laptopok | Snapdragon ISO | Lásd [lent](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth és kijelzők 1440p felbontásig |

### NVIDIA RTX Spark laptopok

Az ASUS ProArt P14 és a Dell XPS 16 Creator Edition teljes mértékben támogatott. Az ARM ISO-val telepítsd, az [Omarchy telepítése](02-getting-started.md) fejezetben leírtak szerint.

Először frissítsd a laptop firmware-ét: kiadás előtti firmware-rel az NVIDIA GPU nem tud elindulni, és az asztalt helyette a processzor rajzolja ki.

### NVIDIA DGX Spark

A DGX Spark a teljes Omarchy asztalt futtatja, így a mindennapi számítógéped is lehet, nem csak egy doboz [helyi modellekhez](32-ai.md#local-models). Az ARM ISO-val telepítsd. Ezen a gépen a felfüggesztés és a hibernálás ki van kapcsolva, lásd: [energia, alvás és hibernálás](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptopok

A Snapdragon ISO-val telepítsd. Az Omarchy telepíti a modelledhez tartozó hang-, akkumulátor- és grafikus firmware-t, így olyan gépen is működik, amelyen soha nem volt Windows.

A zászlóshajó-választások az **ASUS Zenbook A14** és a **Zenbook A16**, szorosan mögöttük a **Lenovo Yoga Slim 7x**. Az összes ellenőrzött modell:

| Generáció | Modellek |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) és Zenbook A16; HP OmniBook Ultra 14 és OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 és Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" és 15") és Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 és S 16, valamint ProArt PZ13; Dell XPS 13 9345 (beleértve a Googlebookot) és Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 és OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x és IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" és 15"), Surface Pro 11 és Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" és 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

További információkért lásd: [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

A Raspberry Pi 4 Model B az ARM ISO-ról futtatja az Omarchy-t, Bluetooth-szal és 1440p felbontásig támogatott kijelzőkkel.

## Virtuális gépek

Egy virtuális gép (VM) lehetővé teszi, hogy a már használt operációs rendszereden belül próbáld ki az Omarchy-t, anélkül, hogy bármit telepítenél a lemezedre.

| Hol | Hogyan |
| --- | --- |
| Apple Silicon Mac | A [Try Omarchy](https://github.com/omacom/try-omarchy) virtuális gépben futtatja az Omarchy-t bármely Apple Silicon Macen macOS 15 vagy újabb rendszerrel, anélkül, hogy bármit particionálnod vagy a macOS mellé telepítened kellene |
| VirtualBox | [Abban is futtathatod az Omarchy-t](https://github.com/omacom/omarchy/discussions/176), de a teljesítmény valószínűleg nem lesz valami nagy szám |
| VMware Workstation Windows 11-en | [Az Omarchy-t abban is beállították már](https://github.com/omacom/omarchy/discussions/572) |

Valódi PC-n telepítés nélkül is kipróbálhatod az Omarchy-t: nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, az [Omarchy telepítése](02-getting-started.md) fejezetben leírtak szerint.

## Közösségi projektek

Ezeket a közösség tagjai készítik, nem maga az Omarchy.

### Steam Deck

A Steam Deck Archot futtat, ami azt jelenti, hogy az Omarchy-t a Steam Decked-en is futtathatod. Altynbek Orumbayevnek van [egy teljes telepítő szkriptje és magyarázata arról, hogyan kell ezt megcsinálni](https://github.com/aorumbayev/deckarchy). Milyen menő már!

### NixOS

Az Omarchy valójában Arch + Hyprland, de Henry Sipp [átvitte a beállítás lényegét NixOS-re](https://github.com/henrysipp/omarchy-nix). Szóval ha bevetted a nix-pirulát, ez egy jó kiindulópont. Lehet, hogy lépést tart a legújabb Omarchy változásokkal, lehet, hogy nem, de ettől még elég menő!

## Valami más!

Ha olyan konfiguráción próbálod futtatni az Omarchy-t, amelyet ez a fejezet nem fed le, csatlakozz a #omarchy-on-other csatornához [a közösségi Discordon](https://discord.gg/tXFUdasqhY).
