# Obsługiwany sprzęt i maszyny wirtualne

Na PC z procesorem Intel lub AMD instalujesz Omarchy za pomocą obrazu ISO x86, tak jak opisano w [Instalowanie Omarchy](02-getting-started.md). Ten rozdział obejmuje wszystko inne: maszyny ARM i Maci obsługiwane przez Omarchy, sposoby wypróbowania go w maszynie wirtualnej oraz projekty społeczności, które idą z nim jeszcze dalej.

## Obsługiwane maszyny

| Maszyna | Jak zainstalować | Uwagi |
| --- | --- | --- |
| Maci z Apple Silicon (M1, M2, M3 i MacBook Neo) | Z macOS, obok macOS | Zobacz [Omarchy na Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Maci z Intel | Obraz ISO x86 | Zastępuje macOS. Zobacz [Maci z Intel](05-mac-support.md#intel-macs) |
| Laptopy NVIDIA RTX Spark | Obraz ISO ARM | Zobacz [poniżej](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | Obraz ISO ARM | Zobacz [poniżej](#nvidia-dgx-spark) |
| Laptopy Snapdragon | Obraz ISO Snapdragon | Zobacz [poniżej](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | Obraz ISO ARM | Bluetooth i wyświetlacze do 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 i Dell XPS 16 Creator Edition są w pełni obsługiwane. Zainstaluj za pomocą obrazu ISO ARM, tak jak w [Instalowanie Omarchy](02-getting-started.md).

Najpierw zaktualizuj oprogramowanie układowe laptopa: przy przedpremierowym oprogramowaniu układowym GPU NVIDIA nie może się uruchomić, a pulpit jest rysowany przez procesor.

### NVIDIA DGX Spark

DGX Spark uruchamia pełny pulpit Omarchy, więc może być twoim komputerem do codziennego użytku, a także maszyną do [modeli lokalnych](32-ai.md#local-models). Zainstaluj za pomocą obrazu ISO ARM. Wstrzymywanie i hibernacja są na tej maszynie wyłączone, zobacz [zasilanie, uśpienie i hibernacja](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Zainstaluj za pomocą obrazu ISO Snapdragon. Omarchy instaluje oprogramowanie układowe dźwięku, baterii i grafiki dla twojego modelu, więc działa nawet na maszynie, na której nigdy nie było Windows.

Najlepsze wybory to **ASUS Zenbook A14** i **Zenbook A16**, a tuż za nimi **Lenovo Yoga Slim 7x**. Wszystkie zweryfikowane modele:

| Generacja | Modele |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) i Zenbook A16; HP OmniBook Ultra 14 i OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 i Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" i 15") i Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 i S 16 oraz ProArt PZ13; Dell XPS 13 9345 (w tym Googlebook) i Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 i OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" i 15"), Surface Pro 11 i Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" i 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Zobacz [Are We ARM Yet?](https://arewearmyet.com/), aby dowiedzieć się więcej.

### Raspberry Pi 4

Raspberry Pi 4 Model B uruchamia Omarchy z obrazu ISO ARM, z Bluetooth i wyświetlaczami do 1440p.

## Maszyny wirtualne

Maszyna wirtualna (VM) pozwala wypróbować Omarchy wewnątrz systemu operacyjnego, którego już używasz, bez instalowania czegokolwiek na dysku.

| Gdzie | Jak |
| --- | --- |
| Mac z Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) uruchamia Omarchy w maszynie wirtualnej na każdym Macu z Apple Silicon z macOS 15 lub nowszym, bez potrzeby dzielenia dysku na partycje ani instalowania czegokolwiek obok macOS |
| VirtualBox | [Omarchy możesz uruchomić także w nim](https://github.com/omacom/omarchy/discussions/176), ale wydajność prawdopodobnie nie będzie świetna |
| VMware Workstation w Windows 11 | [Omarchy zostało skonfigurowane także w nim](https://github.com/omacom/omarchy/discussions/572) |

Możesz też wypróbować Omarchy na prawdziwym PC bez instalowania go: naciśnij `Space` na ekranie powitalnym instalatora, tak jak opisano w [Instalowanie Omarchy](02-getting-started.md).

## Projekty społeczności

Tworzą je członkowie społeczności, a nie samo Omarchy.

### Steam Deck

Steam Deck działa na Arch, co oznacza, że możesz uruchomić Omarchy na swoim Steam Decku. Altynbek Orumbayev ma [pełny skrypt instalacyjny i wyjaśnienie, jak to zrobić](https://github.com/aorumbayev/deckarchy). Czy to nie świetne!

### NixOS

Omarchy to tak naprawdę Arch + Hyprland, ale Henry Sipp [przeniósł esencję tej konfiguracji do NixOS](https://github.com/henrysipp/omarchy-nix). Więc jeśli połknąłeś nixową pigułkę, to dobry punkt wyjścia. Może, ale nie musi, nadążać za najnowszymi zmianami w Omarchy, ale mimo to jest to całkiem fajne!

## Coś innego!

Jeśli próbujesz uruchomić Omarchy na konfiguracji, której tu nie opisano, dołącz do kanału #omarchy-on-other na [Discordzie społeczności](https://discord.gg/tXFUdasqhY).
