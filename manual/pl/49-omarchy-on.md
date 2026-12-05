# Omarchy na...

### Maki z Apple Silicon

Omarchy dla Apple Silicon działa na Makach z M1, M2 i M3 oraz na MacBooku Neo i instaluje się obok macOS. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) w rozdziale o obsłudze Maków.

### Wypróbuj Omarchy na Maku

[Wypróbuj Omarchy](https://github.com/omacom/try-omarchy) uruchamia Omarchy w maszynie wirtualnej na dowolnym Maku z Apple Silicon z systemem macOS 15 lub nowszym, bez konieczności dzielenia dysku na partycje ani instalowania czegokolwiek obok macOS.

### Laptopy NVIDIA RTX Spark

ASUS ProArt P14 i Dell XPS 16 Creator Edition są w pełni obsługiwane. Zainstaluj z obrazu ISO dla ARM, tak jak w [Pierwszych krokach](02-getting-started.md). Najpierw zaktualizuj oprogramowanie układowe laptopa: przy przedpremierowym oprogramowaniu układowym GPU NVIDIA nie może się uruchomić, a pulpit jest zamiast tego rysowany przez procesor.

### NVIDIA DGX Spark

Na DGX Spark działa pełny pulpit Omarchy, więc może to być Twój codzienny komputer, a także maszyna do [modeli lokalnych](17-ai.md#local-models). Zainstaluj z obrazu ISO dla ARM.

### Laptopy ze Snapdragonem

Zainstaluj z obrazu ISO dla Snapdragona. Najlepiej obsługiwane są ASUS Zenbook A14 i Zenbook A16, a tuż za nimi plasuje się Lenovo Yoga Slim 7x. Te też działają: ASUS Zenbook 14, Vivobook S 15 i S 16 oraz ProArt PZ13; Lenovo IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 i Surface Pro 11; HP OmniBook X 14 i OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; oraz Anduril BlueChip. Więcej informacji znajdziesz na [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy instaluje oprogramowanie układowe dźwięku, baterii i grafiki dla Twojego modelu, więc działa nawet na maszynie, która nigdy nie miała na sobie Windowsa.

### Raspberry Pi 4

Raspberry Pi 4 Model B uruchamia Omarchy z obrazu ISO dla ARM, z Bluetooth i wyświetlaczami do 1440p.

### VirtualBox

VirtualBox to popularny program do uruchamiania VM. [W nim też możesz uruchomić Omarchy](https://github.com/omacom/omarchy/discussions/176). Ale wydajność prawdopodobnie nie będzie świetna.

### VMware Workstation na Windows 11

Kolejny popularny program do uruchamiania VM dla Windows. [W nim również skonfigurowano Omarchy](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck działa na Archu, co oznacza, że możesz uruchomić Omarchy na swoim Steam Decku. Altynbek Orumbayev ma [pełny skrypt konfiguracyjny i wyjaśnienie, jak to zrobić](https://github.com/aorumbayev/deckarchy). Czyż to nie jest fajne!

### NixOS

Omarchy to tak naprawdę Arch + Hyprland, ale Henry Sipp [przeniósł sedno tej konfiguracji na NixOS](https://github.com/henrysipp/omarchy-nix). Więc jeśli wziąłeś już nixową pigułkę, oto dobry punkt wyjścia. Może, ale nie musi, nadążać za najnowszymi zmianami w Omarchy, ale mimo wszystko jest całkiem fajne!

### Coś innego!

Jeśli próbujesz uruchomić Omarchy na konfiguracji, która nie jest domyślna, dołącz do kanału #omarchy-on-other na [Discordzie naszej społeczności](https://discord.gg/tXFUdasqhY).
