# Desteklenen Donanım ve Sanal Makineler

Intel veya AMD işlemcili bir PC'de Omarchy'yi, [Omarchy'yi Kurmak](02-getting-started.md) bölümünde anlatıldığı gibi x86 ISO ile kurarsınız. Bu bölüm geri kalan her şeyi kapsar: Omarchy'nin desteklediği ARM makineler ve Mac'ler, onu bir sanal makinede nasıl deneyeceğiniz ve onu daha ileri taşıyan topluluk projeleri.

## Desteklenen makineler

| Makine | Nasıl kurulur | Notlar |
| --- | --- | --- |
| Apple Silicon Mac'ler (M1, M2, M3 ve MacBook Neo) | macOS'tan, macOS'in yanına | Bkz. [Apple Silicon için Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac'ler | x86 ISO | macOS'in yerini alır. Bkz. [Intel Mac'ler](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark dizüstü bilgisayarlar | ARM ISO | Bkz. [aşağıda](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Bkz. [aşağıda](#nvidia-dgx-spark) |
| Snapdragon dizüstü bilgisayarlar | Snapdragon ISO | Bkz. [aşağıda](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ve 1440p'ye kadar ekranlar |

### NVIDIA RTX Spark dizüstü bilgisayarlar

ASUS ProArt P14 ve Dell XPS 16 Creator Edition tamamen desteklenir. [Omarchy'yi Kurmak](02-getting-started.md) bölümünde olduğu gibi ARM ISO ile kurun.

Önce dizüstü bilgisayarın firmware'ini güncelleyin: yayın öncesi firmware'de NVIDIA GPU başlatılamaz ve masaüstü onun yerine işlemci tarafından çizilir.

### NVIDIA DGX Spark

DGX Spark tam Omarchy masaüstünü çalıştırır, yani [yerel modeller](32-ai.md#local-models) için bir kutu olmasının yanı sıra günlük bilgisayarınız da olabilir. ARM ISO ile kurun. Bu makinede askıya alma ve hazırda bekletme kapalıdır, bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon dizüstü bilgisayarlar

Snapdragon ISO ile kurun. Omarchy, modeliniz için ses, pil ve grafik firmware'ini kurar, yani üzerinde hiç Windows olmamış bir makinede bile çalışır.

| Ne kadar iyi | Modeller |
| --- | --- |
| En iyi desteklenenler | ASUS Zenbook A14 ve Zenbook A16 |
| Hemen arkasında | Lenovo Yoga Slim 7x |
| Ayrıca çalışanlar | ASUS Zenbook 14, Vivobook S 15 ve S 16 ve ProArt PZ13; Lenovo IdeaPad Slim 5x ve IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ve Surface Pro 11; HP OmniBook X 14 ve OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Daha fazlası için bkz. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B, Omarchy'yi ARM ISO'dan, Bluetooth ve 1440p'ye kadar ekranlarla çalıştırır.

## Sanal makineler

Sanal makine (VM), diskinize hiçbir şey kurmadan Omarchy'yi zaten çalıştırdığınız işletim sisteminin içinde denemenizi sağlar.

| Nerede | Nasıl |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy), macOS 15 veya daha yenisine sahip herhangi bir Apple Silicon Mac'te, macOS'in yanına hiçbir şeyi bölümlendirmenize veya kurmanıza gerek kalmadan Omarchy'yi bir sanal makinede çalıştırır |
| VirtualBox | [Omarchy'yi onun içinde de çalıştırabilirsiniz](https://github.com/omacom/omarchy/discussions/176), ama performans muhtemelen pek iyi olmayacaktır |
| Windows 11'de VMware Workstation | [Omarchy onun içinde de kuruldu](https://github.com/omacom/omarchy/discussions/572) |

Omarchy'yi gerçek bir PC'de kurmadan da deneyebilirsiniz: [Omarchy'yi Kurmak](02-getting-started.md) bölümünde anlatıldığı gibi, kurucunun karşılama ekranında `Space` tuşuna basın.

## Topluluk projeleri

Bunlar Omarchy'nin kendisi tarafından değil, topluluk üyeleri tarafından yapılmıştır.

### Steam Deck

Steam Deck Arch üzerinde çalışır, yani Omarchy'yi Steam Deck'inizde çalıştırabilirsiniz. Altynbek Orumbayev'in [bunu nasıl yapacağınıza dair eksiksiz bir kurulum betiği ve açıklaması](https://github.com/aorumbayev/deckarchy) var. Ne kadar havalı, değil mi!

### NixOS

Omarchy aslında Arch + Hyprland'dir, ama Henry Sipp [kurulumun özünü NixOS'a taşıdı](https://github.com/henrysipp/omarchy-nix). Yani nix-pilled olduysanız, işte size iyi bir başlangıç noktası. En son Omarchy değişiklikleriyle güncel kalabilir de kalmayabilir de, ama yine de oldukça havalı!

## Başka bir şey!

Omarchy'yi burada ele alınmayan bir yapılandırmada çalıştırmaya çalışıyorsanız, [topluluk Discord'u](https://discord.gg/tXFUdasqhY) üzerindeki #omarchy-on-other kanalına katılın.
