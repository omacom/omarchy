# Támogatott hardver és virtuális gépek

Egy Intel vagy AMD processzoros PC-re az x86 ISO-val telepíted az Omarchy-t, ahogyan az [Omarchy telepítése](02-getting-started.md) című fejezetben szerepel. Ez a fejezet minden mást lefed: azokat az ARM gépeket és Maceket, amelyeket az Omarchy támogat, azt, hogyan próbálhatod ki virtuális gépben, valamint azokat a közösségi projekteket, amelyek még tovább viszik.

## Támogatott gépek

| Gép | Hogyan telepíthető | Megjegyzések |
| --- | --- | --- |
| Apple Silicon Macek (M1, M2, M3 és a MacBook Neo) | macOS alól, a macOS mellé | Lásd: [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macek | x86 ISO | A macOS-t váltja fel. Lásd: [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptopok | ARM ISO | Lásd [lent](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Lásd [lent](#nvidia-dgx-spark) |
| Snapdragon laptopok | Snapdragon ISO | Lásd [lent](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth és kijelzők akár 1440p-ig |

### NVIDIA RTX Spark laptops

Az ASUS ProArt P14 és a Dell XPS 16 Creator Edition teljes mértékben támogatott. Telepítsd az ARM ISO-val, ahogyan az [Omarchy telepítése](02-getting-started.md) című fejezetben szerepel.

Előbb frissítsd a laptop firmware-jét: kiadás előtti firmware esetén az NVIDIA GPU nem tud elindulni, és az asztalt helyette a processzor rajzolja ki.

### NVIDIA DGX Spark

A DGX Spark a teljes Omarchy asztalt futtatja, így a mindennapi számítógéped is lehet, azon túl, hogy egy gép a [helyi modellek](32-ai.md#local-models) számára. Telepítsd az ARM ISO-val. Ezen a gépen a felfüggesztés és a hibernálás ki van kapcsolva, lásd: [energiaellátás, alvás és hibernálás](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Telepítsd a Snapdragon ISO-val. Az Omarchy telepíti a modelledhez tartozó hang-, akkumulátor- és grafikai firmware-t, így egy olyan gépen is működik, amelyen még soha nem volt Windows.

A zászlóshajó-választások az **ASUS Zenbook A14** és a **Zenbook A16**, szorosan mögöttük a **Lenovo Yoga Slim 7x**. Minden ellenőrzött modell:

| Generáció | Modellek |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) és Zenbook A16; HP OmniBook Ultra 14 és OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) és IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" és 15") és Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 és S 16, valamint ProArt PZ13; Dell XPS 13 9345 (beleértve a Googlebookot) és Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 és OmniBook 3 (14-hz0 és 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x és IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" és 15"), Surface Pro 11 és Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" és 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

További információkért lásd: [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

A Raspberry Pi 4 Model B az ARM ISO-val futtatja az Omarchy-t, Bluetooth-szal és akár 1440p-s kijelzőkkel.

## Virtuális gépek

Egy virtuális gép (VM) lehetővé teszi, hogy kipróbáld az Omarchy-t a már futtatott operációs rendszereden belül, anélkül, hogy bármit telepítenél a lemezedre.

| Hol | Hogyan |
| --- | --- |
| Apple Silicon Mac | A [Try Omarchy](https://github.com/omacom/try-omarchy) az Omarchy-t virtuális gépben futtatja bármely Apple Silicon Macen macOS 15 vagy újabb rendszerrel, anélkül, hogy bármit partícionálnod kellene vagy telepítened kellene a macOS mellé |
| VirtualBox | [Abban is futtathatod az Omarchy-t](https://github.com/omacom/omarchy/discussions/176), de a teljesítmény valószínűleg nem lesz nagyszerű |
| VMware Workstation on Windows 11 | [Az Omarchy-t abban is beállították már](https://github.com/omacom/omarchy/discussions/572) |

Valódi PC-n is kipróbálhatod az Omarchy-t telepítés nélkül: nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, ahogyan az [Omarchy telepítése](02-getting-started.md) című fejezetben szerepel.

## Közösségi projektek

Ezeket a közösség tagjai készítik, nem maga az Omarchy.

### Steam Deck

A Steam Deck Archot futtat, ami azt jelenti, hogy a Steam Deckedre is felteheted az Omarchy-t. Altynbek Orumbayevnak van [egy teljes telepítő szkriptje és magyarázata arról, hogyan kell ezt megcsinálni](https://github.com/aorumbayev/deckarchy). Mennyire menő már ez!

### NixOS

Az Omarchy igazából Arch + Hyprland, de Henry Sipp [átvitte a beállítás lényegét NixOS-re](https://github.com/henrysipp/omarchy-nix). Szóval ha már nix-pilled lettél, itt egy jó kiindulópont. Lehet, hogy naprakész marad a legújabb Omarchy-változásokkal, lehet, hogy nem, de ettől még elég menő!

## Valami más!

Ha egy olyan konfiguráción próbálod futtatni az Omarchy-t, amelyről itt nem esik szó, csatlakozz a #omarchy-on-other csatornához a [közösségi Discordon](https://discord.gg/tXFUdasqhY).
