# Podržani hardver i virtualni strojevi

Na PC-ju s Intel ili AMD procesorom Omarchy instalirate pomoću x86 ISO-a, kao što je opisano u [Instaliranje Omarchy](02-getting-started.md). Ovo poglavlje pokriva sve ostalo: ARM strojeve i Macove koje Omarchy podržava te kako ga isprobati u virtualnom stroju.

## Podržani strojevi

| Stroj | Kako instalirati | Napomene |
| --- | --- | --- |
| Apple Silicon Macovi (M1, M2, M3 i MacBook Neo) | Iz macOS-a, uz macOS | Pogledajte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macovi | x86 ISO | Zamjenjuje macOS. Pogledajte [Intel Macovi](05-mac-support.md#intel-macs) |
| Prijenosna računala NVIDIA RTX Spark | ARM ISO | Pogledajte [ispod](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Pogledajte [ispod](#nvidia-dgx-spark) |
| Prijenosna računala Snapdragon | Snapdragon ISO | Pogledajte [ispod](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth i zasloni do 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 i Dell XPS 16 Creator Edition u potpunosti su podržani. Instalirajte pomoću ARM ISO-a, kao u [Instaliranje Omarchy](02-getting-started.md). Radimo na tome da uskoro certificiramo i RTX Spark strojeve tvrtki MSI, Lenovo i HP.

Najprije ažurirajte firmver prijenosnog računala: na predizdanju firmvera NVIDIA GPU ne može se pokrenuti, pa radnu površinu umjesto njega iscrtava procesor.

### NVIDIA DGX Spark

DGX Spark pokreće punu Omarchy radnu površinu, pa može biti vaše svakodnevno računalo, kao i stroj za [lokalne modele](32-ai.md#local-models). Instalirajte pomoću ARM ISO-a. Na ovom su stroju isključeni obustava i hibernacija, pogledajte [napajanje, spavanje i hibernacija](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Instalirajte pomoću Snapdragon ISO-a. Omarchy instalira firmver za zvuk, bateriju i grafiku za vaš model, pa radi čak i na stroju na kojem nikad nije bio Windows.

Najbolji su izbori **ASUS Zenbook A14** i **Zenbook A16** te **Lenovo Yoga Slim 7x**. Svi provjereni modeli:

| Generacija | Modeli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) i Zenbook A16; HP OmniBook Ultra 14 i OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) i IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" i 15") i Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 i S 16 te ProArt PZ13; Dell XPS 13 9345 (uključujući Googlebook) i Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 i OmniBook 3 (14-hz0 i 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" i 15"), Surface Pro 11 i Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" i 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Više potražite na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B pokreće Omarchy s ARM ISO-a, uz Bluetooth i zaslone do 1440p.

## Virtualni strojevi

Virtualni stroj (VM) omogućuje vam da isprobate Omarchy unutar operacijskog sustava koji već koristite, bez instaliranja ičega na disk.

| Gdje | Kako |
| --- | --- |
| Apple Silicon Mac | [Isprobajte Omarchy](https://github.com/omacom/try-omarchy) pokreće Omarchy u virtualnom stroju na bilo kojem Apple Silicon Macu s macOS-om 15 ili novijim, bez particioniranja ili instaliranja bilo čega uz macOS |
| VirtualBox | [Omarchy možete pokrenuti i unutar toga](https://github.com/omacom/omarchy/discussions/176), ali performanse vjerojatno neće biti sjajne |
| VMware Workstation na Windows 11 | [Omarchy je također postavljen unutar toga](https://github.com/omacom/omarchy/discussions/572) |

Već koristite Omarchy? Omamox unutar njega pokreće više Omarchy strojeva, što je zgodno za isprobavanje nečega ili davanje agentu vlastitog računala. Instalirajte ga pomoću `omarchy pkg add omamox`, a zatim pokrenite `omarchy vm open`.

Omarchy možete isprobati i na pravom PC-ju bez instaliranja: pritisnite `Space` na početnom zaslonu instalacijskog programa, kao što je opisano u [Instaliranje Omarchy](02-getting-started.md).

## Nešto drugo!

Ako pokušavate pokrenuti Omarchy na konfiguraciji koja ovdje nije obrađena, pridružite se kanalu #omarchy-on-other na [Discordu zajednice](https://discord.gg/tXFUdasqhY).
