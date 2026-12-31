# Hardware acceptat și mașini virtuale

Pe un PC cu un procesor Intel sau AMD, instalezi Omarchy cu ISO-ul x86, așa cum este descris în [Instalarea Omarchy](02-getting-started.md). Acest capitol acoperă tot restul: mașinile ARM și Mac-urile pe care le acceptă Omarchy, cum să îl încerci într-o mașină virtuală și proiectele comunității care îl duc mai departe.

## Mașini acceptate

| Mașină | Cum se instalează | Note |
| --- | --- | --- |
| Mac-uri cu Apple Silicon (M1, M2, M3 și MacBook Neo) | Din macOS, alături de macOS | Vezi [Omarchy pentru Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac-uri cu Intel | ISO x86 | Înlocuiește macOS. Vezi [Mac-uri cu Intel](05-mac-support.md#intel-macs) |
| Laptopuri NVIDIA RTX Spark | ISO ARM | Vezi [mai jos](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Vezi [mai jos](#nvidia-dgx-spark) |
| Laptopuri Snapdragon | ISO Snapdragon | Vezi [mai jos](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth și ecrane de până la 1440p |

### Laptopuri NVIDIA RTX Spark

ASUS ProArt P14 și Dell XPS 16 Creator Edition sunt pe deplin acceptate. Instalează cu ISO-ul ARM, ca în [Instalarea Omarchy](02-getting-started.md).

Actualizează mai întâi firmware-ul laptopului: cu firmware-ul preliminar, GPU-ul NVIDIA nu poate porni, iar desktopul este desenat de procesor.

### NVIDIA DGX Spark

DGX Spark rulează desktopul Omarchy complet, așa că poate fi computerul tău de zi cu zi, precum și o mașină pentru [modele locale](32-ai.md#local-models). Instalează cu ISO-ul ARM. Suspendarea și hibernarea sunt dezactivate pe această mașină, vezi [alimentare, repaus și hibernare](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptopuri Snapdragon

Instalează cu ISO-ul Snapdragon. Omarchy instalează firmware-ul de sunet, baterie și grafică pentru modelul tău, așa că funcționează chiar și pe o mașină care nu a avut niciodată Windows pe ea.

Alegerile de top sunt **ASUS Zenbook A14** și **Zenbook A16**, cu **Lenovo Yoga Slim 7x** imediat în urmă. Toate modelele verificate:

| Generație | Modele |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) și Zenbook A16; HP OmniBook Ultra 14 și OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) și IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" și 15") și Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 și S 16 și ProArt PZ13; Dell XPS 13 9345 (inclusiv Googlebook) și Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 și OmniBook 3 (14-hz0 și 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x și IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" și 15"), Surface Pro 11 și Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" și 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Vezi [Are We ARM Yet?](https://arewearmyet.com/) pentru mai multe detalii.

### Raspberry Pi 4

Raspberry Pi 4 Model B rulează Omarchy de pe ISO-ul ARM, cu Bluetooth și ecrane de până la 1440p.

## Mașini virtuale

O mașină virtuală (VM) îți permite să încerci Omarchy în interiorul sistemului de operare pe care îl rulezi deja, fără să instalezi nimic pe disc.

| Unde | Cum |
| --- | --- |
| Mac cu Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) rulează Omarchy într-o mașină virtuală pe orice Mac cu Apple Silicon cu macOS 15 sau mai nou, fără nimic de partiționat sau de instalat alături de macOS |
| VirtualBox | [Poți rula Omarchy și în el](https://github.com/omacom/omarchy/discussions/176), dar performanța probabil nu va fi grozavă |
| VMware Workstation pe Windows 11 | [Omarchy a fost configurat și în el](https://github.com/omacom/omarchy/discussions/572) |

Poți încerca Omarchy și pe un PC real, fără să îl instalezi: apasă `Space` pe ecranul de bun venit al programului de instalare, așa cum este descris în [Instalarea Omarchy](02-getting-started.md).

## Proiecte ale comunității

Acestea sunt realizate de membrii comunității, nu de Omarchy însuși.

### Steam Deck

Steam Deck rulează Arch, ceea ce înseamnă că poți rula Omarchy pe Steam Deck-ul tău. Altynbek Orumbayev are [un script complet de configurare și o explicație despre cum se face](https://github.com/aorumbayev/deckarchy). Cât de tare e asta!

### NixOS

Omarchy este, de fapt, Arch + Hyprland, dar Henry Sipp a [portat esența configurației pe NixOS](https://github.com/henrysipp/omarchy-nix). Așa că, dacă ai fost nix-pilled, acesta e un punct bun de pornire. S-ar putea sau nu să rămână la zi cu cele mai recente schimbări din Omarchy, dar tot e destul de tare!

## Ceva diferit!

Dacă încerci să faci Omarchy să ruleze pe o configurație care nu este acoperită aici, alătură-te canalului #omarchy-on-other de pe [Discordul comunității](https://discord.gg/tXFUdasqhY).
