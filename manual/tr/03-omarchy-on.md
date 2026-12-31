# Desteklenen Donanım ve Sanal Makineler

Intel veya AMD işlemcili bir PC'de, Omarchy'yi [Omarchy'yi Kurma](02-getting-started.md) bölümünde anlatıldığı gibi x86 ISO ile kurarsınız. Bu bölüm geri kalan her şeyi kapsar: Omarchy'nin desteklediği ARM makineler ve Mac'ler, sanal makinede nasıl deneneceği ve onu daha da ileriye taşıyan topluluk projeleri.

## Desteklenen makineler

| Makine | Nasıl kurulur | Notlar |
| --- | --- | --- |
| Apple Silicon Mac'ler (M1, M2, M3 ve MacBook Neo) | macOS'tan, macOS'un yanına | Bkz. [Apple Silicon için Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac'ler | x86 ISO | macOS'un yerini alır. Bkz. [Intel Mac'ler](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark dizüstü bilgisayarlar | ARM ISO | Bkz. [aşağıda](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Bkz. [aşağıda](#nvidia-dgx-spark) |
| Snapdragon dizüstü bilgisayarlar | Snapdragon ISO | Bkz. [aşağıda](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ve 1440p'ye kadar ekranlar |

### NVIDIA RTX Spark dizüstü bilgisayarlar

ASUS ProArt P14 ve Dell XPS 16 Creator Edition tamamen desteklenir. [Omarchy'yi Kurma](02-getting-started.md) bölümünde olduğu gibi ARM ISO ile kurun.

Önce dizüstü bilgisayarın firmware'ini güncelleyin: yayın öncesi firmware'de NVIDIA GPU başlatılamaz ve masaüstü bunun yerine işlemci tarafından çizilir.

### NVIDIA DGX Spark

DGX Spark tam Omarchy masaüstünü çalıştırır, bu yüzden [yerel modeller](32-ai.md#local-models) için bir kutu olmasının yanı sıra günlük bilgisayarınız da olabilir. ARM ISO ile kurun. Bu makinede askıya alma ve hazırda bekletme kapalıdır, bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon dizüstü bilgisayarlar

Snapdragon ISO ile kurun. Omarchy, modeliniz için ses, pil ve grafik firmware'ini kurar, bu yüzden üzerinde hiç Windows bulunmamış bir makinede bile çalışır.

Amiral gemisi seçimler **ASUS Zenbook A14** ve **Zenbook A16**, hemen arkalarında da **Lenovo Yoga Slim 7x** var. Doğrulanan tüm modeller:

| Nesil | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ve Zenbook A16; HP OmniBook Ultra 14 ve OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ve IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ve 15") ve Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ve S 16 ve ProArt PZ13; Dell XPS 13 9345 (Googlebook dahil) ve Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ve OmniBook 3 (14-hz0 ve 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ve IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ve 15"), Surface Pro 11 ve Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ve 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Daha fazlası için bkz. [Are We ARM Yet?](https://arewearmyet.com/)

### Raspberry Pi 4

Raspberry Pi 4 Model B, Omarchy'yi ARM ISO'dan Bluetooth ve 1440p'ye kadar ekranlarla çalıştırır.

## Sanal makineler

Sanal makine (VM), diskinize hiçbir şey kurmadan Omarchy'yi zaten çalıştırdığınız işletim sisteminin içinde denemenizi sağlar.

| Nerede | Nasıl |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy), macOS 15 veya daha yenisine sahip herhangi bir Apple Silicon Mac'te, macOS'un yanına hiçbir şeyi bölümlendirmenize veya kurmanıza gerek kalmadan Omarchy'yi sanal makinede çalıştırır |
| VirtualBox | [Omarchy'yi onun içinde de çalıştırabilirsiniz](https://github.com/omacom/omarchy/discussions/176), ancak performans muhtemelen pek iyi olmayacaktır |
| Windows 11'de VMware Workstation | [Omarchy bunun içinde de kuruldu](https://github.com/omacom/omarchy/discussions/572) |

Omarchy'yi kurmadan gerçek bir PC'de de deneyebilirsiniz: [Omarchy'yi Kurma](02-getting-started.md) bölümünde anlatıldığı gibi, kurulum programının karşılama ekranında `Space` tuşuna basın.

## Topluluk projeleri

Bunlar Omarchy'nin kendisi tarafından değil, topluluk üyeleri tarafından yapılır.

### Steam Deck

Steam Deck Arch üzerinde çalışır, bu da Omarchy'yi Steam Deck'inizde çalıştırabileceğiniz anlamına gelir. Altynbek Orumbayev'in [bunun nasıl yapılacağına dair tam bir kurulum betiği ve açıklaması](https://github.com/aorumbayev/deckarchy) var. Ne kadar havalı değil mi!

### NixOS

Omarchy aslında Arch + Hyprland'dir, ancak Henry Sipp [kurulumun özünü NixOS'a taşıdı](https://github.com/henrysipp/omarchy-nix). Yani nix-pilled olduysanız, işte size iyi bir başlangıç noktası. En son Omarchy değişiklikleriyle güncel kalabilir de kalmayabilir de, ama yine de oldukça havalı!

## Başka bir şey!

Omarchy'yi burada ele alınmayan bir yapılandırmada çalıştırmaya çalışıyorsanız, [topluluk Discord](https://discord.gg/tXFUdasqhY) üzerindeki #omarchy-on-other kanalına katılın.
