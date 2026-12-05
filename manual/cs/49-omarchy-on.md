# Omarchy na...

### Macy s Apple Silicon

Omarchy pro Apple Silicon běží na Macích s M1, M2 a M3 a na MacBooku Neo a instaluje se vedle macOS. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) v kapitole o podpoře Maců.

### Vyzkoušejte Omarchy na Macu

[Try Omarchy](https://github.com/omacom/try-omarchy) spouští Omarchy ve virtuálním počítači na jakémkoli Macu s Apple Silicon a macOS 15 nebo novějším, aniž byste museli cokoli rozdělovat na oddíly nebo instalovat vedle macOS.

### Notebooky s NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition jsou plně podporované. Instalujte pomocí ARM ISO, stejně jako v [Začínáme](02-getting-started.md). Nejprve aktualizujte firmware notebooku: s předprodukčním firmwarem se NVIDIA GPU nedokáže spustit a plochu místo ní vykresluje procesor.

### NVIDIA DGX Spark

Na DGX Spark běží kompletní desktop Omarchy, takže může být vaším každodenním počítačem i strojem pro [lokální modely](17-ai.md#local-models). Instalujte pomocí ARM ISO.

### Notebooky se Snapdragon

Instalujte pomocí Snapdragon ISO. Nejlépe podporované jsou ASUS Zenbook A14 a Zenbook A16, hned za nimi Lenovo Yoga Slim 7x. Fungují i tyto: ASUS Zenbook 14, Vivobook S 15 a S 16 a ProArt PZ13; Lenovo IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 a Surface Pro 11; HP OmniBook X 14 a OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; a Anduril BlueChip. Další informace najdete na [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy nainstaluje firmware pro zvuk, baterii a grafiku pro váš model, takže funguje i na stroji, na kterém nikdy nebyl Windows.

### Raspberry Pi 4

Na Raspberry Pi 4 Model B běží Omarchy z ARM ISO, s Bluetooth a displeji až do rozlišení 1440p.

### VirtualBox

VirtualBox je oblíbený nástroj pro spouštění VM. [Omarchy můžete spustit i v něm](https://github.com/omacom/omarchy/discussions/176). Výkon ale pravděpodobně nebude nic moc.

### VMware Workstation ve Windows 11

Další oblíbený nástroj pro spouštění VM pro Windows. [I v něm už bylo Omarchy zprovozněno](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck běží na Arch, což znamená, že na svém Steam Decku můžete spustit Omarchy. Altynbek Orumbayev má [kompletní instalační skript a vysvětlení, jak na to](https://github.com/aorumbayev/deckarchy). Jak skvělé to je!

### NixOS

Omarchy je ve skutečnosti Arch + Hyprland, ale Henry Sipp [převedl podstatu tohoto nastavení na NixOS](https://github.com/henrysipp/omarchy-nix). Takže pokud jste nix-pilled, tady máte dobrý výchozí bod. Může, ale nemusí držet krok s nejnovějšími změnami v Omarchy, ale i tak je to docela skvělé!

### Něco jiného!

Pokud se snažíte zprovoznit Omarchy na konfiguraci, která není výchozí, měli byste se připojit ke kanálu #omarchy-on-other na [našem komunitním Discordu](https://discord.gg/tXFUdasqhY).
