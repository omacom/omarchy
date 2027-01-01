# Podprta strojna oprema in navidezni stroji

Na računalniku s procesorjem Intel ali AMD namestiš Omarchy z x86 ISO, kot je opisano v [Nameščanje Omarchyja](02-getting-started.md). To poglavje zajema vse drugo: stroje ARM in Mace, ki jih Omarchy podpira, ter kako ga preizkusiti v navideznem stroju.

## Podprti stroji

| Stroj | Kako namestiti | Opombe |
| --- | --- | --- |
| Maci z Apple Silicon (M1, M2, M3 in MacBook Neo) | Iz macOS, poleg macOS | Glej [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Maci | x86 ISO | Nadomesti macOS. Glej [Intel Maci](05-mac-support.md#intel-macs) |
| Prenosniki NVIDIA RTX Spark | ARM ISO | Glej [spodaj](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Glej [spodaj](#nvidia-dgx-spark) |
| Prenosniki Snapdragon | Snapdragon ISO | Glej [spodaj](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth in zasloni do 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 in Dell XPS 16 Creator Edition sta popolnoma podprta. Namesti z ARM ISO, kot v [Nameščanje Omarchyja](02-getting-started.md). Prizadevamo si, da bodo kmalu certificirani tudi stroji RTX Spark proizvajalcev MSI, Lenovo in HP.

Najprej posodobi vdelano programsko opremo prenosnika: pri predizdajni vdelani programski opremi se NVIDIA GPU ne more zagnati in namizje namesto njega riše procesor.

### NVIDIA DGX Spark

DGX Spark poganja celotno namizje Omarchy, zato je lahko tvoj vsakdanji računalnik in hkrati naprava za [lokalne modele](32-ai.md#local-models). Namesti z ARM ISO. Zaustavitev in hibernacija sta na tem stroju izklopljeni, glej [napajanje, spanje in hibernacija](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Namesti s Snapdragon ISO. Omarchy namesti vdelano programsko opremo za zvok, baterijo in grafiko za tvoj model, zato deluje tudi na stroju, ki nikoli ni imel nameščenega Windows.

Vrhunska izbira so **ASUS Zenbook A14** in **Zenbook A16** ter **Lenovo Yoga Slim 7x**. Vsi preverjeni modeli:

| Generacija | Modeli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) in Zenbook A16; HP OmniBook Ultra 14 in OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) in IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" in 15") in Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 in S 16 ter ProArt PZ13; Dell XPS 13 9345 (vključno z Googlebook) in Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 in OmniBook 3 (14-hz0 in 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x in IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" in 15"), Surface Pro 11 in Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" in 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Za več glej [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B poganja Omarchy z ARM ISO, z Bluetooth in zasloni do 1440p.

## Navidezni stroji

Navidezni stroj (VM) ti omogoča, da Omarchy preizkusiš znotraj operacijskega sistema, ki ga že uporabljaš, ne da bi karkoli namestil na svoj disk.

| Kje | Kako |
| --- | --- |
| Mac z Apple Silicon | [Preizkusi Omarchy](https://github.com/omacom/try-omarchy) poganja Omarchy v navideznem stroju na vsakem Macu z Apple Silicon z macOS 15 ali novejšim, ne da bi bilo treba karkoli particionirati ali nameščati poleg macOS |
| VirtualBox | [Tudi v njem lahko poganjaš Omarchy](https://github.com/omacom/omarchy/discussions/176), vendar zmogljivost verjetno ne bo odlična |
| VMware Workstation v Windows 11 | [Omarchy so namestili tudi v njem](https://github.com/omacom/omarchy/discussions/572) |

Že uporabljaš Omarchy? Omamox v njem poganja dodatne stroje z Omarchy, kar pride prav, ko želiš nekaj preizkusiti ali agentu dati lasten računalnik. Namesti ga z `omarchy pkg add omamox`, nato zaženi `omarchy vm open`.

Omarchy lahko preizkusiš tudi na pravem računalniku, ne da bi ga namestil: na pozdravnem zaslonu namestitvenega programa pritisni `Space`, kot je opisano v [Nameščanje Omarchyja](02-getting-started.md).

## Nekaj drugega!

Če poskušaš Omarchy zagnati na konfiguraciji, ki tukaj ni zajeta, se pridruži kanalu #omarchy-on-other na [Discordu skupnosti](https://discord.gg/tXFUdasqhY).
