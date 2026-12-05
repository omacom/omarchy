# Omarchy na...

### Apple Silicon Macovi

Omarchy for Apple Silicon radi na M1, M2 i M3 Macovima i MacBooku Neo te se instalira uz macOS. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) u poglavlju o podršci za Mac.

### Isprobajte Omarchy na Macu

[Isprobajte Omarchy](https://github.com/omacom/try-omarchy) pokreće Omarchy u virtualnom stroju na bilo kojem Apple Silicon Macu s macOS-om 15 ili novijim, bez ikakvog particioniranja ili instaliranja uz macOS.

### Prijenosna računala NVIDIA RTX Spark

ASUS ProArt P14 i Dell XPS 16 Creator Edition u potpunosti su podržani. Instalirajte pomoću ARM ISO-a, kao u [Početak rada](02-getting-started.md). Prvo ažurirajte firmver prijenosnog računala: na predizdanju firmvera NVIDIA GPU se ne može pokrenuti, pa radnu površinu umjesto toga iscrtava procesor.

### NVIDIA DGX Spark

DGX Spark pokreće punu Omarchy radnu površinu, pa može biti vaše svakodnevno računalo, kao i stroj za [lokalne modele](17-ai.md#local-models). Instalirajte pomoću ARM ISO-a.

### Snapdragon prijenosna računala

Instalirajte pomoću Snapdragon ISO-a. ASUS Zenbook A14 i Zenbook A16 najbolje su podržani, a Lenovo Yoga Slim 7x odmah je iza njih. Ovi također rade: ASUS Zenbook 14, Vivobook S 15 i S 16 te ProArt PZ13; Lenovo IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 i Surface Pro 11; HP OmniBook X 14 i OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; i Anduril BlueChip. Više pogledajte na [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy instalira firmver za zvuk, bateriju i grafiku za vaš model, pa radi čak i na stroju koji nikada nije imao Windows na sebi.

### Raspberry Pi 4

Raspberry Pi 4 Model B pokreće Omarchy s ARM ISO-a, s Bluetoothom i zaslonima do 1440p.

### VirtualBox

VirtualBox je popularan VM runner. [Omarchy možete pokrenuti i unutar njega](https://github.com/omacom/omarchy/discussions/176). Ali performanse vjerojatno neće biti sjajne.

### VMware Workstation na Windowsu 11

Još jedan popularan VM runner za Windows. [Omarchy je postavljen i unutar njega](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck radi na Archu, što znači da Omarchy možete pokrenuti na svom Steam Decku. Altynbek Orumbayev ima [potpunu skriptu za postavljanje i objašnjenje kako to učiniti](https://github.com/aorumbayev/deckarchy). Kako je to cool!

### NixOS

Omarchy je zapravo Arch + Hyprland, ali Henry Sipp je [prenio bit te postave na NixOS](https://github.com/henrysipp/omarchy-nix). Pa ako ste se nix-pillali, evo dobre početne točke. Možda će, a možda i neće ostati u koraku s najnovijim Omarchy promjenama, ali svejedno je prilično cool!

### Nešto drugo!

Ako pokušavate natjerati Omarchy da radi na konfiguraciji koja nije zadana, trebali biste se pridružiti kanalu #omarchy-on-other na [Discordu naše zajednice](https://discord.gg/tXFUdasqhY).
