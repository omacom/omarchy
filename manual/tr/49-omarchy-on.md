# Omarchy ... üzerinde

### Apple Silicon Mac'ler

Apple Silicon için Omarchy, M1, M2 ve M3 Mac'lerde ve MacBook Neo'da çalışır ve macOS'un yanına kurulur. Mac desteği bölümündeki [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon) başlığına bakın.

### Omarchy'yi Mac'te Deneyin

[Omarchy'yi Deneyin](https://github.com/omacom/try-omarchy), macOS 15 veya daha yeni bir sürüme sahip herhangi bir Apple Silicon Mac'te Omarchy'yi sanal makinede çalıştırır; bölümlendirecek ya da macOS'un yanına kuracak hiçbir şey yoktur.

### NVIDIA RTX Spark dizüstü bilgisayarlar

ASUS ProArt P14 ve Dell XPS 16 Creator Edition tamamen destekleniyor. [Başlangıç](02-getting-started.md) bölümünde anlatıldığı gibi ARM ISO ile kurun. Önce dizüstü bilgisayarın firmware'ini güncelleyin: yayın öncesi firmware'de NVIDIA GPU başlatılamaz ve masaüstü onun yerine işlemci tarafından çizilir.

### NVIDIA DGX Spark

DGX Spark, tam Omarchy masaüstünü çalıştırır, yani [yerel modeller](17-ai.md#local-models) için bir kutu olmasının yanı sıra günlük bilgisayarınız da olabilir. ARM ISO ile kurun.

### Snapdragon dizüstü bilgisayarlar

Snapdragon ISO ile kurun. ASUS Zenbook A14 ve Zenbook A16 en iyi desteklenenler, hemen arkalarında da Lenovo Yoga Slim 7x geliyor. Bunlar da çalışıyor: ASUS Zenbook 14, Vivobook S 15 ve S 16 ile ProArt PZ13; Lenovo IdeaPad Slim 5x ve IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ve Surface Pro 11; HP OmniBook X 14 ve OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; ve Anduril BlueChip. Daha fazlası için [Are We ARM Yet?](https://arewearmyet.com/) sayfasına bakın.

Omarchy, modelinize ait ses, pil ve grafik firmware'ini kurar, yani üzerinde hiç Windows bulunmamış bir makinede bile çalışır.

### Raspberry Pi 4

Raspberry Pi 4 Model B, ARM ISO ile Omarchy'yi Bluetooth ve 1440p'ye kadar ekran desteğiyle çalıştırır.

### VirtualBox

VirtualBox popüler bir VM çalıştırıcısıdır. [Omarchy'yi onun içinde de çalıştırabilirsiniz](https://github.com/omacom/omarchy/discussions/176). Ama performans muhtemelen pek iyi olmayacaktır.

### Windows 11 üzerinde VMware Workstation

Windows için bir başka popüler VM çalıştırıcısı. [Omarchy onun içinde de kuruldu](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck, Arch üzerinde çalışır, yani Omarchy'yi Steam Deck'inizde çalıştırabilirsiniz. Altynbek Orumbayev'in [bunu nasıl yapacağınıza dair eksiksiz bir kurulum betiği ve açıklaması](https://github.com/aorumbayev/deckarchy) var. Ne kadar havalı, değil mi!

### NixOS

Omarchy aslında Arch + Hyprland, ama Henry Sipp [kurulumun özünü NixOS'a taşıdı](https://github.com/henrysipp/omarchy-nix). Yani nix hapını yuttuysanız, işte size iyi bir başlangıç noktası. En son Omarchy değişiklikleriyle güncel kalabilir de kalmayabilir de, ama yine de oldukça havalı!

### Başka bir şey!

Varsayılan olmayan bir yapılandırmada Omarchy'yi çalıştırmaya çalışıyorsanız, [topluluk Discord'umuzdaki](https://discord.gg/tXFUdasqhY) #omarchy-on-other kanalına katılmalısınız.
