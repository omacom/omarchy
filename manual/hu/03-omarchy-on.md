# Támogatott hardver és virtuális gépek

Egy Intel vagy AMD processzoros PC-re az x86 ISO-val telepíted az Omarchy-t, az [Omarchy telepítése](02-getting-started.md) című részben leírtak szerint. Ez a fejezet minden mást lefed: azokat az ARM gépeket és Mac gépeket, amelyeket az Omarchy támogat, és azt is, hogyan próbálhatod ki virtuális gépben.

## Támogatott gépek

| Gép | Telepítés módja | Megjegyzések |
| --- | --- | --- |
| Apple Silicon Mac gépek (M1, M2, M3 és a MacBook Neo) | macOS-ből, a macOS mellé | Lásd [Omarchy Apple Siliconra](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac gépek | x86 ISO | Felváltja a macOS-t. Lásd [Intel Mac gépek](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptopok | ARM ISO | Lásd [lent](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Lásd [lent](#nvidia-dgx-spark) |
| Snapdragon laptopok | Snapdragon ISO | Lásd [lent](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth és akár 1440p felbontású kijelzők |

### NVIDIA RTX Spark laptopok

Az ASUS ProArt P14 és a Dell XPS 16 Creator Edition teljes mértékben támogatott. Telepítsd az ARM ISO-val, az [Omarchy telepítése](02-getting-started.md) című részben leírtak szerint. Azon is dolgozunk, hogy hamarosan az MSI, a Lenovo és a HP RTX Spark gépei is megkapják a tanúsítást.

Először frissítsd a laptop firmware-ét: kiadás előtti firmware-rel az NVIDIA GPU nem tud elindulni, és helyette a processzor rajzolja ki az asztalt.

### NVIDIA DGX Spark

A DGX Spark a teljes Omarchy asztalt futtatja, így a mindennapi számítógéped is lehet, amellett, hogy [helyi modellekhez](32-ai.md#local-models) is használhatod. Telepítsd az ARM ISO-val. Ezen a gépen a felfüggesztés és a hibernálás ki van kapcsolva, lásd [energiagazdálkodás, alvás és hibernálás](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptopok

Telepítsd a Snapdragon ISO-val. Az Omarchy telepíti a modelledhez tartozó hang-, akkumulátor- és grafikai firmware-t, így olyan gépen is működik, amelyen még soha nem volt Windows.

A kiemelt választások az **ASUS Zenbook A14** és a **Zenbook A16**, valamint a **Lenovo Yoga Slim 7x**. Az összes ellenőrzött modell:

| Generáció | Modellek |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) és Zenbook A16; HP OmniBook Ultra 14 és OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) és IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" és 15") és Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 és S 16, valamint ProArt PZ13; Dell XPS 13 9345 (a Googlebookot is beleértve) és Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 és OmniBook 3 (14-hz0 és 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x és IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" és 15"), Surface Pro 11 és Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" és 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

További információért lásd [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

A Raspberry Pi 4 Model B az ARM ISO-ról futtatja az Omarchy-t, Bluetooth-szal és akár 1440p felbontású kijelzőkkel.

## Virtuális gépek

Egy virtuális gép (VM) lehetővé teszi, hogy a már használt operációs rendszereden belül próbáld ki az Omarchy-t, anélkül hogy bármit is telepítenél a lemezedre.

| Hol | Hogyan |
| --- | --- |
| Apple Silicon Mac | A [Try Omarchy](https://github.com/omacom/try-omarchy) az Omarchy-t virtuális gépben futtatja bármely Apple Silicon Mac gépen, macOS 15 vagy újabb rendszerrel, anélkül hogy bármit is particionálnod vagy a macOS mellé telepítened kellene |
| VirtualBox | [Abban is futtathatod az Omarchy-t](https://github.com/omacom/omarchy/discussions/176), de a teljesítmény valószínűleg nem lesz valami nagy szám |
| VMware Workstation Windows 11-en | [Az Omarchy-t abban is beállították már](https://github.com/omacom/omarchy/discussions/572) |

Már az Omarchy-t használod? Az Omamox további Omarchy gépeket futtat benne, ami jól jön, ha ki akarsz próbálni valamit, vagy saját számítógépet akarsz adni egy agentnek. Telepítsd az `omarchy pkg add omamox` paranccsal, majd futtasd az `omarchy vm open` parancsot.

Az Omarchy-t valódi PC-n is kipróbálhatod telepítés nélkül: nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, az [Omarchy telepítése](02-getting-started.md) című részben leírtak szerint.

## Valami más!

Ha olyan konfiguráción próbálod futtatni az Omarchy-t, amelyről itt nem esik szó, csatlakozz a #omarchy-on-other csatornához a [közösségi Discordon](https://discord.gg/tXFUdasqhY).
