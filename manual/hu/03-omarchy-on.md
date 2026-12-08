# Támogatott hardverek és virtuális gépek

Intel vagy AMD processzoros PC-re az x86 ISO-val telepíted az Omarchy-t, az [Omarchy telepítése](02-getting-started.md) leírása szerint. Ez a fejezet minden másról szól: az Omarchy által támogatott ARM-es gépekről és Macekről, arról, hogyan próbálhatod ki virtuális gépben, valamint azokról a közösségi projektekről, amelyek még tovább viszik.

## Támogatott gépek

| Gép | Telepítés módja | Megjegyzések |
| --- | --- | --- |
| Apple Silicon Macek (M1, M2, M3 és a MacBook Neo) | macOS-ből, a macOS mellé | Lásd: [Omarchy Apple Siliconra](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macek | x86 ISO | Lecseréli a macOS-t. Lásd: [Intel Macek](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptopok | ARM ISO | Lásd [lent](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Lásd [lent](#nvidia-dgx-spark) |
| Snapdragon laptopok | Snapdragon ISO | Lásd [lent](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth és legfeljebb 1440p felbontású kijelzők |

### NVIDIA RTX Spark laptopok

Az ASUS ProArt P14 és a Dell XPS 16 Creator Edition teljes mértékben támogatott. Az ARM ISO-val telepítsd, az [Omarchy telepítése](02-getting-started.md) leírása szerint.

Előbb frissítsd a laptop firmware-ét: a megjelenés előtti firmware-rel az NVIDIA GPU nem tud elindulni, és az asztalt helyette a processzor rajzolja ki.

### NVIDIA DGX Spark

A DGX Spark a teljes Omarchy asztali környezetet futtatja, így a mindennapi számítógéped is lehet, amellett, hogy [helyi modellek](32-ai.md#local-models) futtatására szolgáló gép. Az ARM ISO-val telepítsd. Ezen a gépen a felfüggesztés és a hibernálás ki van kapcsolva, lásd: [energiaellátás, alvás és hibernálás](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptopok

A Snapdragon ISO-val telepítsd. Az Omarchy telepíti a modelledhez tartozó hang-, akkumulátor- és grafikus firmware-t, így olyan gépen is működik, amelyen soha nem volt Windows.

| Támogatottság | Modellek |
| --- | --- |
| Legjobban támogatott | ASUS Zenbook A14 és Zenbook A16 |
| Közvetlenül mögöttük | Lenovo Yoga Slim 7x |
| Szintén működnek | ASUS Zenbook 14, Vivobook S 15 és S 16, valamint ProArt PZ13; Lenovo IdeaPad Slim 5x és IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 és Surface Pro 11; HP OmniBook X 14 és OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

További információkért lásd: [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

A Raspberry Pi 4 Model B az ARM ISO-ról futtatja az Omarchy-t, Bluetooth-szal és legfeljebb 1440p felbontású kijelzőkkel.

## Virtuális gépek

Egy virtuális gép (VM) segítségével a már használt operációs rendszereden belül próbálhatod ki az Omarchy-t, anélkül hogy bármit is a lemezedre telepítenél.

| Hol | Hogyan |
| --- | --- |
| Apple Silicon Mac | A [Try Omarchy](https://github.com/omacom/try-omarchy) bármely, macOS 15-öt vagy újabbat futtató Apple Silicon Macen virtuális gépben futtatja az Omarchy-t, anélkül hogy particionálnod kellene vagy bármit telepítened kellene a macOS mellé |
| VirtualBox | [Abban is futtathatod az Omarchy-t](https://github.com/omacom/omarchy/discussions/176), de a teljesítmény valószínűleg nem lesz valami nagy szám |
| VMware Workstation Windows 11-en | [Az Omarchy-t abban is beállították már](https://github.com/omacom/omarchy/discussions/572) |

Valódi PC-n is kipróbálhatod az Omarchy-t telepítés nélkül: nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, az [Omarchy telepítése](02-getting-started.md) leírása szerint.

## Közösségi projektek

Ezeket a közösség tagjai készítik, nem maga az Omarchy.

### Steam Deck

A Steam Deck Archot futtat, ami azt jelenti, hogy a Steam Deckedre is felteheted az Omarchy-t. Altynbek Orumbayevnek van [egy teljes telepítőszkriptje és magyarázata arról, hogyan csináld](https://github.com/aorumbayev/deckarchy). Ugye, milyen menő!

### NixOS

Az Omarchy valójában Arch + Hyprland, de Henry Sipp [átvitte a beállítás lényegét NixOS-re](https://github.com/henrysipp/omarchy-nix). Szóval ha nix-pilled lettél, ez egy jó kiindulópont. Lehet, hogy naprakész marad a legújabb Omarchy-változásokkal, lehet, hogy nem, de ettől még elég menő!

## Valami más!

Ha olyan konfiguráción próbálod futtatni az Omarchy-t, amelyről itt nincs szó, csatlakozz a #omarchy-on-other csatornához [a közösségi Discordon](https://discord.gg/tXFUdasqhY).
