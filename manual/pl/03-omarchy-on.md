# Obsługiwany sprzęt i maszyny wirtualne

Na komputerze PC z procesorem Intel lub AMD instalujesz Omarchy przy użyciu obrazu ISO x86, jak opisano w [Instalowanie Omarchy](02-getting-started.md). Ten rozdział obejmuje wszystko pozostałe: maszyny ARM i komputery Mac obsługiwane przez Omarchy oraz to, jak wypróbować system na maszynie wirtualnej.

## Obsługiwane maszyny

| Maszyna | Jak zainstalować | Uwagi |
| --- | --- | --- |
| Komputery Mac z Apple Silicon (M1, M2, M3 oraz MacBook Neo) | Z systemu macOS, obok systemu macOS | Zobacz [Omarchy dla Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Komputery Mac z procesorem Intel | Obraz ISO x86 | Zastępuje macOS. Zobacz [Komputery Mac z procesorem Intel](05-mac-support.md#intel-macs) |
| Laptopy NVIDIA RTX Spark | Obraz ISO ARM | Zobacz [poniżej](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | Obraz ISO ARM | Zobacz [poniżej](#nvidia-dgx-spark) |
| Laptopy Snapdragon | Obraz ISO Snapdragon | Zobacz [poniżej](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | Obraz ISO ARM | Bluetooth i ekrany do 1440p |

### Laptopy NVIDIA RTX Spark

ASUS ProArt P14 i Dell XPS 16 Creator Edition są w pełni obsługiwane. Zainstaluj przy użyciu obrazu ISO ARM, jak w [Instalowanie Omarchy](02-getting-started.md). Pracujemy nad tym, aby wkrótce certyfikować także maszyny RTX Spark od MSI, Lenovo i HP.

Najpierw zaktualizuj oprogramowanie układowe laptopa: przy wstępnej wersji oprogramowania układowego NVIDIA GPU nie może się uruchomić, a pulpit jest zamiast tego rysowany przez procesor.

### NVIDIA DGX Spark

DGX Spark uruchamia pełny pulpit Omarchy, więc może być Twoim komputerem do codziennego użytku, a także maszyną do [modeli lokalnych](32-ai.md#local-models). Zainstaluj przy użyciu obrazu ISO ARM. Uśpienie i hibernacja są na tej maszynie wyłączone, zobacz [zasilanie, uśpienie i hibernacja](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptopy Snapdragon

Zainstaluj przy użyciu obrazu ISO Snapdragon. Omarchy instaluje oprogramowanie układowe dźwięku, baterii i grafiki dla Twojego modelu, więc działa nawet na maszynie, na której nigdy nie było systemu Windows.

Flagowe wybory to **ASUS Zenbook A14** i **Zenbook A16** oraz **Lenovo Yoga Slim 7x**. Wszystkie zweryfikowane modele:

| Generacja | Modele |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) i Zenbook A16; HP OmniBook Ultra 14 i OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) i IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" i 15") i Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 i S 16 oraz ProArt PZ13; Dell XPS 13 9345 (w tym Googlebook) i Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 i OmniBook 3 (14-hz0 i 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" i 15"), Surface Pro 11 i Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" i 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Zobacz [Are We ARM Yet?](https://arewearmyet.com/), aby dowiedzieć się więcej.

### Raspberry Pi 4

Raspberry Pi 4 Model B uruchamia Omarchy z obrazu ISO ARM, z obsługą Bluetooth i ekranów do 1440p.

## Maszyny wirtualne

Maszyna wirtualna (VM) pozwala wypróbować Omarchy wewnątrz systemu operacyjnego, którego już używasz, bez instalowania czegokolwiek na dysku.

| Gdzie | Jak |
| --- | --- |
| Komputer Mac z Apple Silicon | [Wypróbuj Omarchy](https://github.com/omacom/try-omarchy) uruchamia Omarchy na maszynie wirtualnej na dowolnym komputerze Mac z Apple Silicon z systemem macOS 15 lub nowszym, bez konieczności tworzenia partycji ani instalowania czegokolwiek obok systemu macOS |
| VirtualBox | [Omarchy możesz uruchomić także w tym środowisku](https://github.com/omacom/omarchy/discussions/176), ale wydajność prawdopodobnie nie będzie świetna |
| VMware Workstation w systemie Windows 11 | [Omarchy zostało skonfigurowane także w tym środowisku](https://github.com/omacom/omarchy/discussions/572) |

Korzystasz już z Omarchy? Omamox uruchamia wewnątrz niego kolejne maszyny Omarchy, co przydaje się, gdy chcesz coś wypróbować albo dać agentowi jego własny komputer. Zainstaluj go poleceniem `omarchy pkg add omamox`, a następnie uruchom `omarchy vm open`.

Omarchy możesz wypróbować także na prawdziwym komputerze PC bez instalowania go: naciśnij `Space` na ekranie powitalnym instalatora, jak opisano w [Instalowanie Omarchy](02-getting-started.md).

## Coś innego!

Jeśli próbujesz uruchomić Omarchy w konfiguracji, która nie została tu opisana, dołącz do kanału #omarchy-on-other na [społecznościowym Discordzie](https://discord.gg/tXFUdasqhY).
