# Omarchy na...

### Macy s Apple Silicon

Omarchy pre Apple Silicon beží na Macoch s M1, M2 a M3 a na MacBooku Neo a nainštaluje sa popri macOS. Pozrite si [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) v kapitole o podpore Macov.

### Vyskúšajte Omarchy na Macu

[Vyskúšajte Omarchy](https://github.com/omacom/try-omarchy) spustí Omarchy vo virtuálnom stroji na akomkoľvek Macu s Apple Silicon s macOS 15 alebo novším, bez toho, aby ste museli čokoľvek deliť na partície alebo inštalovať popri macOS.

### Laptopy s NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition sú plne podporované. Nainštalujte pomocou ARM ISO, ako je uvedené v časti [Začíname](02-getting-started.md). Najprv aktualizujte firmvér laptopu: pri predprodukčnom firmvéri sa NVIDIA GPU nedokáže spustiť a pracovnú plochu namiesto toho vykresľuje procesor.

### NVIDIA DGX Spark

Na DGX Spark beží kompletná pracovná plocha Omarchy, takže môže byť vaším každodenným počítačom aj mašinou pre [lokálne modely](17-ai.md#local-models). Nainštalujte pomocou ARM ISO.

### Laptopy so Snapdragonom

Nainštalujte pomocou Snapdragon ISO. Najlepšie podporované sú ASUS Zenbook A14 a Zenbook A16, tesne za nimi Lenovo Yoga Slim 7x. Fungujú aj tieto: ASUS Zenbook 14, Vivobook S 15 a S 16 a ProArt PZ13; Lenovo IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 a Surface Pro 11; HP OmniBook X 14 a OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; a Anduril BlueChip. Viac nájdete na [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy nainštaluje firmvér pre zvuk, batériu a grafiku pre váš model, takže funguje aj na počítači, na ktorom nikdy nebol Windows.

### Raspberry Pi 4

Na Raspberry Pi 4 Model B beží Omarchy z ARM ISO, s Bluetooth a displejmi až do 1440p.

### VirtualBox

VirtualBox je populárny nástroj na spúšťanie VM. [Omarchy môžete spustiť aj v ňom](https://github.com/omacom/omarchy/discussions/176). Výkon však pravdepodobne nebude skvelý.

### VMware Workstation na Windows 11

Ďalší populárny nástroj na spúšťanie VM pre Windows. [Omarchy sa podarilo rozbehnúť aj v ňom](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck beží na Archu, čo znamená, že Omarchy môžete spustiť aj na svojom Steam Decku. Altynbek Orumbayev má [kompletný inštalačný skript a vysvetlenie, ako na to](https://github.com/aorumbayev/deckarchy). Nie je to paráda!

### NixOS

Omarchy je v skutočnosti Arch + Hyprland, ale Henry Sipp [preniesol podstatu tohto nastavenia do NixOS](https://github.com/henrysipp/omarchy-nix). Ak ste teda už úplne prepadli Nixu, tu máte dobrý východiskový bod. Možno bude držať krok s najnovšími zmenami v Omarchy a možno nie, ale aj tak je to dosť super!

### Niečo iné!

Ak sa snažíte rozbehnúť Omarchy na konfigurácii, ktorá nie je predvolená, mali by ste sa pridať do kanála #omarchy-on-other na [našom komunitnom Discorde](https://discord.gg/tXFUdasqhY).
