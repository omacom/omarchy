# Obsługiwany sprzęt i maszyny wirtualne

Na komputerze PC z procesorem Intel lub AMD instalujesz Omarchy przy użyciu ISO x86, jak opisano w [Instalowaniu Omarchy](02-getting-started.md). Ten rozdział omawia wszystko inne: maszyny ARM i komputery Mac obsługiwane przez Omarchy, jak wypróbować go w maszynie wirtualnej oraz projekty społeczności, które posuwają to dalej.

## Obsługiwane maszyny

| Maszyna | Jak zainstalować | Uwagi |
| --- | --- | --- |
| Komputery Mac z Apple Silicon (M1, M2, M3 oraz MacBook Neo) | Z poziomu macOS, obok macOS | Zobacz [Omarchy dla Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Komputery Mac z procesorem Intel | ISO x86 | Zastępuje macOS. Zobacz [Komputery Mac z procesorem Intel](05-mac-support.md#intel-macs) |
| Laptopy NVIDIA RTX Spark | ISO ARM | Zobacz [poniżej](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Zobacz [poniżej](#nvidia-dgx-spark) |
| Laptopy Snapdragon | ISO Snapdragon | Zobacz [poniżej](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth i wyświetlacze do 1440p |

### Laptopy NVIDIA RTX Spark

Komputery ASUS ProArt P14 i Dell XPS 16 Creator Edition są w pełni obsługiwane. Zainstaluj przy użyciu ISO ARM, jak opisano w [Instalowaniu Omarchy](02-getting-started.md).

Najpierw zaktualizuj oprogramowanie układowe laptopa: przy przedpremierowym oprogramowaniu układowym GPU NVIDIA nie może się uruchomić, a pulpit jest rysowany przez procesor.

### NVIDIA DGX Spark

DGX Spark obsługuje pełny pulpit Omarchy, więc może być Twoim codziennym komputerem, a także maszyną do [modeli lokalnych](32-ai.md#local-models). Zainstaluj przy użyciu ISO ARM. Wstrzymywanie i hibernacja są na tej maszynie wyłączone, zobacz [zasilanie, uśpienie i hibernacja](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptopy Snapdragon

Zainstaluj przy użyciu ISO Snapdragon. Omarchy instaluje oprogramowanie układowe dźwięku, baterii i grafiki dla Twojego modelu, więc działa nawet na maszynie, na której nigdy nie było systemu Windows.

| Poziom obsługi | Modele |
| --- | --- |
| Najlepiej obsługiwane | ASUS Zenbook A14 i Zenbook A16 |
| Tuż za nimi | Lenovo Yoga Slim 7x |
| Również działają | ASUS Zenbook 14, Vivobook S 15 i S 16 oraz ProArt PZ13; Lenovo IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 i Surface Pro 11; HP OmniBook X 14 i OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Więcej informacji znajdziesz na stronie [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B obsługuje Omarchy z ISO ARM, z Bluetooth i wyświetlaczami do 1440p.

## Maszyny wirtualne

Maszyna wirtualna (VM) pozwala wypróbować Omarchy wewnątrz systemu operacyjnego, którego już używasz, bez instalowania czegokolwiek na dysku.

| Gdzie | Jak |
| --- | --- |
| Mac z Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) uruchamia Omarchy w maszynie wirtualnej na każdym Macu z Apple Silicon z systemem macOS 15 lub nowszym, bez potrzeby partycjonowania czegokolwiek ani instalowania czegokolwiek obok macOS |
| VirtualBox | [Możesz uruchomić Omarchy także w tym środowisku](https://github.com/omacom/omarchy/discussions/176), ale wydajność prawdopodobnie nie będzie świetna |
| VMware Workstation w systemie Windows 11 | [Omarchy zostało skonfigurowane także w tym środowisku](https://github.com/omacom/omarchy/discussions/572) |

Możesz też wypróbować Omarchy na prawdziwym komputerze PC bez instalowania go: naciśnij `Space` na ekranie powitalnym instalatora, jak opisano w [Instalowaniu Omarchy](02-getting-started.md).

## Projekty społeczności

Tworzą je członkowie społeczności, a nie samo Omarchy.

### Steam Deck

Steam Deck działa na Arch, co oznacza, że możesz uruchomić Omarchy na swoim Steam Decku. Altynbek Orumbayev przygotował [pełny skrypt instalacyjny i wyjaśnienie, jak to zrobić](https://github.com/aorumbayev/deckarchy). Czyż to nie jest świetne!

### NixOS

Omarchy to tak naprawdę Arch + Hyprland, ale Henry Sipp [przeniósł sedno tej konfiguracji do NixOS](https://github.com/henrysipp/omarchy-nix). Więc jeśli złapałeś bakcyla Nix, oto dobry punkt wyjścia. Może, ale nie musi, nadążać za najnowszymi zmianami w Omarchy, ale mimo to jest całkiem fajne!

## Coś innego!

Jeśli próbujesz uruchomić Omarchy w konfiguracji, która nie została tu opisana, dołącz do kanału #omarchy-on-other na [społecznościowym Discordzie](https://discord.gg/tXFUdasqhY).
