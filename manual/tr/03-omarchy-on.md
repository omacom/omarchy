# Desteklenen Donanım ve Sanal Makineler

Intel veya AMD işlemcili bir PC'de, Omarchy'yi [Omarchy'yi Kurma](02-getting-started.md) bölümünde anlatıldığı gibi x86 ISO ile kurarsınız. Bu bölüm geri kalan her şeyi kapsar: Omarchy'nin desteklediği ARM makineler ve Mac'ler ile onu sanal makinede nasıl deneyeceğiniz.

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

ASUS ProArt P14 ve Dell XPS 16 Creator Edition tamamen destekleniyor. [Omarchy'yi Kurma](02-getting-started.md) bölümündeki gibi ARM ISO ile kurun. MSI, Lenovo ve HP'nin RTX Spark makinelerinin de yakında sertifikalandırılması için çalışıyoruz.

Önce dizüstü bilgisayarın firmware'ini güncelleyin: yayın öncesi firmware'de NVIDIA GPU başlatılamaz ve masaüstü bunun yerine işlemci tarafından çizilir.

### NVIDIA DGX Spark

DGX Spark tam Omarchy masaüstünü çalıştırır, bu yüzden [yerel modeller](32-ai.md#local-models) için bir kutu olmanın yanı sıra günlük bilgisayarınız da olabilir. ARM ISO ile kurun. Bu makinede askıya alma ve hazırda bekletme kapalıdır, bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon dizüstü bilgisayarlar

Snapdragon ISO ile kurun. Omarchy, modeliniz için ses, pil ve grafik firmware'ini kurar, bu yüzden üzerinde hiç Windows bulunmamış bir makinede bile çalışır.

Amiral gemisi seçimler **ASUS Zenbook A14** ve **Zenbook A16** ile **Lenovo Yoga Slim 7x**. Doğrulanmış tüm modeller:

| Nesil | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ve Zenbook A16; HP OmniBook Ultra 14 ve OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ve IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ve 15") ve Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ve S 16 ve ProArt PZ13; Dell XPS 13 9345 (Googlebook dahil) ve Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ve OmniBook 3 (14-hz0 ve 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ve IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ve 15"), Surface Pro 11 ve Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ve 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Daha fazlası için bkz. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B, Omarchy'yi ARM ISO'dan Bluetooth ve 1440p'ye kadar ekranlarla çalıştırır.

## Sanal makineler

Sanal makine (VM), Omarchy'yi diskinize hiçbir şey kurmadan, zaten çalıştırdığınız işletim sisteminin içinde denemenizi sağlar.

| Nerede | Nasıl |
| --- | --- |
| Apple Silicon Mac | [Omarchy'yi Deneyin](https://github.com/omacom/try-omarchy), macOS 15 veya daha yeni sürüme sahip herhangi bir Apple Silicon Mac'te Omarchy'yi sanal makinede çalıştırır; macOS'un yanında bölümlendirilecek veya kurulacak hiçbir şey yoktur |
| VirtualBox | [Omarchy'yi onun içinde de çalıştırabilirsiniz](https://github.com/omacom/omarchy/discussions/176), ancak performans muhtemelen harika olmayacaktır |
| Windows 11 üzerinde VMware Workstation | [Omarchy onun içinde de kuruldu](https://github.com/omacom/omarchy/discussions/572) |

Zaten Omarchy'de misiniz? Omamox, içinde daha fazla Omarchy makinesi çalıştırır; bu, bir şeyleri denemek veya bir agent'a kendi bilgisayarını vermek için kullanışlıdır. `omarchy pkg add omamox` ile kurun, ardından `omarchy vm open` komutunu çalıştırın.

Omarchy'yi gerçek bir PC'de kurmadan da deneyebilirsiniz: [Omarchy'yi Kurma](02-getting-started.md) bölümünde anlatıldığı gibi kurulum programının karşılama ekranında `Space` tuşuna basın.

## Başka bir şey!

Omarchy'yi burada kapsanmayan bir yapılandırmada çalıştırmaya çalışıyorsanız, [topluluk Discord](https://discord.gg/tXFUdasqhY) üzerindeki #omarchy-on-other kanalına katılın.
