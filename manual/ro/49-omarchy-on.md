# Omarchy pe...

### Mac-uri cu Apple Silicon

Omarchy pentru Apple Silicon rulează pe Mac-uri M1, M2 și M3 și pe MacBook Neo și se instalează alături de macOS. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) în capitolul despre suportul pentru Mac.

### Încearcă Omarchy pe un Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) rulează Omarchy într-o mașină virtuală pe orice Mac cu Apple Silicon cu macOS 15 sau mai nou, fără nimic de partiționat sau de instalat alături de macOS.

### Laptopuri NVIDIA RTX Spark

ASUS ProArt P14 și Dell XPS 16 Creator Edition sunt complet acceptate. Instalează cu ISO-ul ARM, ca în [Primii pași](02-getting-started.md). Actualizează mai întâi firmware-ul laptopului: cu firmware pre-release, GPU-ul NVIDIA nu poate porni, iar desktopul este desenat de procesor în schimb.

### NVIDIA DGX Spark

DGX Spark rulează desktopul Omarchy complet, așa că poate fi computerul tău de zi cu zi, precum și o mașină pentru [modele locale](17-ai.md#local-models). Instalează cu ISO-ul ARM.

### Laptopuri Snapdragon

Instalează cu ISO-ul Snapdragon. ASUS Zenbook A14 și Zenbook A16 sunt cel mai bine acceptate, cu Lenovo Yoga Slim 7x chiar în spatele lor. Funcționează și acestea: ASUS Zenbook 14, Vivobook S 15 și S 16 și ProArt PZ13; Lenovo IdeaPad Slim 5x și IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 și Surface Pro 11; HP OmniBook X 14 și OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; și Anduril BlueChip. Vezi [Are We ARM Yet?](https://arewearmyet.com/) pentru mai multe detalii.

Omarchy instalează firmware-ul pentru sunet, baterie și grafică pentru modelul tău, așa că funcționează chiar și pe o mașină care nu a avut niciodată Windows pe ea.

### Raspberry Pi 4

Raspberry Pi 4 Model B rulează Omarchy de pe ISO-ul ARM, cu Bluetooth și ecrane până la 1440p.

### VirtualBox

VirtualBox este un program popular pentru rularea de VM-uri. [Poți rula Omarchy și în el](https://github.com/omacom/omarchy/discussions/176). Dar performanța probabil nu va fi grozavă.

### VMware Workstation pe Windows 11

Un alt program popular pentru rularea de VM-uri pentru Windows. [Omarchy a fost configurat și în el](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck rulează pe Arch, ceea ce înseamnă că poți rula Omarchy pe Steam Deck-ul tău. Altynbek Orumbayev are [un script complet de configurare și o explicație despre cum se face](https://github.com/aorumbayev/deckarchy). Cât de tare e asta!

### NixOS

Omarchy este, de fapt, Arch + Hyprland, dar Henry Sipp a [portat esența configurării pe NixOS](https://github.com/henrysipp/omarchy-nix). Așa că, dacă ai fost nix-pilled, acesta e un bun punct de plecare. S-ar putea sau nu să rămână la zi cu cele mai recente modificări din Omarchy, dar e destul de tare oricum!

### Altceva!

Dacă încerci să faci Omarchy să ruleze pe o configurație care nu este cea implicită, ar trebui să te alături canalului #omarchy-on-other de pe [Discordul comunității noastre](https://discord.gg/tXFUdasqhY).
