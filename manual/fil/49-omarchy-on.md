# Omarchy sa...

### Mga Apple Silicon Mac

Tumatakbo ang Omarchy para sa Apple Silicon sa mga M1, M2 at M3 Mac at sa MacBook Neo, at nag-i-install ito katabi ng macOS. Tingnan ang [Omarchy para sa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) sa kabanata tungkol sa suporta sa Mac.

### Subukan ang Omarchy sa isang Mac

Ang [Subukan ang Omarchy](https://github.com/omacom/try-omarchy) ay nagpapatakbo ng Omarchy sa isang virtual machine sa anumang Apple Silicon Mac na may macOS 15 o mas bago, nang walang kailangang i-partition o i-install katabi ng macOS.

### Mga laptop na NVIDIA RTX Spark

Ganap na sinusuportahan ang ASUS ProArt P14 at ang Dell XPS 16 Creator Edition. Mag-install gamit ang ARM ISO, tulad ng nasa [Pagsisimula](02-getting-started.md). I-update muna ang firmware ng laptop: sa pre-release firmware ay hindi makapagsisimula ang NVIDIA GPU, at ang desktop ay iginuguhit ng processor sa halip.

### NVIDIA DGX Spark

Pinapatakbo ng DGX Spark ang buong Omarchy desktop, kaya maaari itong maging pang-araw-araw mong computer pati na rin isang kahon para sa [mga lokal na modelo](17-ai.md#local-models). Mag-install gamit ang ARM ISO.

### Mga laptop na Snapdragon

Mag-install gamit ang Snapdragon ISO. Ang ASUS Zenbook A14 at Zenbook A16 ang pinakamahusay na sinusuportahan, na kasunod na kasunod ang Lenovo Yoga Slim 7x. Gumagana rin ang mga ito: ang ASUS Zenbook 14, Vivobook S 15 at S 16, at ProArt PZ13; ang Lenovo IdeaPad Slim 5x at IdeaCentre Mini; ang Microsoft Surface Laptop 7, Surface Laptop 8, at Surface Pro 11; ang HP OmniBook X 14 at OmniBook 3; ang Acer Aspire 16 AI; ang Samsung Galaxy Book4 Edge 14; at ang Anduril BlueChip. Tingnan ang [Are We ARM Yet?](https://arewearmyet.com/) para sa karagdagang impormasyon.

Nag-i-install ang Omarchy ng firmware para sa tunog, baterya, at graphics para sa iyong modelo, kaya gumagana ito kahit sa isang makina na hindi kailanman nagkaroon ng Windows.

### Raspberry Pi 4

Pinapatakbo ng Raspberry Pi 4 Model B ang Omarchy mula sa ARM ISO, na may Bluetooth at mga display hanggang 1440p.

### VirtualBox

Ang VirtualBox ay isang sikat na VM runner. [Maaari mo ring patakbuhin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/176). Pero malamang na hindi magiging maganda ang performance.

### VMware Workstation sa Windows 11

Isa pang sikat na VM runner para sa Windows. [Na-set up na rin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Tumatakbo ang Steam Deck sa Arch, na nangangahulugang maaari mong patakbuhin ang Omarchy sa iyong Steam Deck. Si Altynbek Orumbayev ay may [buong setup script at paliwanag kung paano ito gawin](https://github.com/aorumbayev/deckarchy). Ang astig niyan!

### NixOS

Ang Omarchy ay talagang Arch + Hyprland, ngunit [dinala ni Henry Sipp ang diwa ng setup sa NixOS](https://github.com/henrysipp/omarchy-nix). Kaya kung na-nix-pill ka na, narito ang isang magandang panimula. Maaari itong manatiling up-to-date o hindi sa pinakabagong mga pagbabago sa Omarchy, pero medyo astig pa rin ito gayunpaman!

### Iba pa!

Kung sinusubukan mong patakbuhin ang Omarchy sa isang configuration na hindi ang default, dapat kang sumali sa #omarchy-on-other channel sa [aming community Discord](https://discord.gg/tXFUdasqhY).
