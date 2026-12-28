# Güncellemeler

Tek bir menü girdisi her şeyi güncel tutar: Omarchy menüsündeki (`Super + Space`) _Update > Omarchy_, ya da terminalde `omarchy update`. Omarchy'nin kendisini ve sistemdeki her paketi günceller ve önce bir [anlık görüntü](48-system-snapshots.md) alır; böylece kötü bir güncellemeyi geri almak her zaman yalnızca bir yeniden başlatma uzağınızdadır.

Yeni bir sürüm çıktığında, saatinizin sağında bir dairesel ok simgesi belirir. Üzerine tıklayın, güncelleme süreci başlayacaktır.

![Üst çubukta saatin yanındaki güncelleme simgesi](images/update-available.webp)

### Bir güncelleme ne yapar

Omarchy'nin kendisi, [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) üzerinden normal pacman paketleri (pacman, Arch'ın paket yöneticisidir) olarak kurulur. Bir güncelleme:

1. Sistemin mevcut halinin anlık görüntüsünü alır.
2. [En son Omarchy sürümünü](https://github.com/omacom/omarchy/releases) kurar ve [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) üzerinden tüm sistem paketlerini günceller.
3. Bekleyen geçiş işlemlerini, yani mevcut kurulumunuzu yeni sürümle uyumlu hale getiren küçük betikleri çalıştırır.
4. Varsa, kurduğunuz [AUR](https://aur.archlinux.org/) paketlerini günceller.

### pacman veya yay ile doğrudan güncelleme yapmayın

Arch'a zaten aşinaysanız, kendiniz `pacman -Syu` veya `yay -Syu` çalıştırmak cazip gelebilir. Ama o zaman Omarchy'nin yeni paketlerle birlikte çalıştırdığı anlık görüntüyü, geçiş işlemlerini ve yapılandırma güncellemelerini kaçırırsınız. Omarchy bu yüzden doğrudan sistem yükseltmesini durdurur ve bunun yerine sizi `omarchy update` komutuna yönlendirir. (Gerçekten ne yaptığınızı biliyorsanız, koruma mekanizması size bunu tek bir işlem için nasıl aşacağınızı söyler.)

### Sorunlu güncellemeleri geri alma

Bir güncellemeden sonra sorun yaşarsanız, sistemi hemen öncesinde alınan anlık görüntüye geri alın. Omarchy menüsünde _System > Snapshots_ öğesini seçin ya da makine başlarken `Space` tuşunu basılı tutun ve güncellemeden önceki anlık görüntüyü seçin. Limine ile önyükleme yapan eski kurulumlarda, Limine başlarken herhangi bir tuşa basın ve anlık görüntüyü oradan seçin. Makine hiç başlamadığında ne yapılacağı da dahil olmak üzere tüm prosedür için bkz. [sistem anlık görüntüleri](48-system-snapshots.md).

Bozulan şey güncelleme değil de yapılandırma dosyalarınızsa, bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

### Donanım yazılımı güncellemeleri

Eskiyecek tek şey paketleriniz değildir. Birçok dizüstü bilgisayar ve çevre birimi, BIOS, SSD ve dock donanım yazılımını Linux Vendor Firmware Service üzerinden sunar ve Omarchy menüsündeki _Update > Firmware_, donanımınız için bekleyen ne varsa getirip kurar. İlk çalıştırdığınızda `fwupd` paketini kurar. Pek çok donanım yazılımı ancak yeniden başlatma sırasında yazılabilir, bu yüzden sizden yeniden başlatma istenirse şaşırmayın.

BIOS'un kendisinde bir ayarı değiştirmeniz gerektiğinde, sistem menüsünde (`Super + Escape`) `Alt` tuşunu basılı tutun; _Reboot_, _Reboot to BIOS_ haline gelir ve önyükleme sırasında doğru tuşu yakalamaya çalışmanıza gerek kalmadan doğrudan donanım yazılımı kurulumuna yeniden başlatır. Terminalden karşılığı `omarchy system firmware` komutudur.

### Dört kanal

Bir kanal, güncellemelerinizin ne kadar taze olacağına karar verir. Çoğu kişi stable kanalında kalmalıdır.

| Kanal | Ne alırsınız | Kimler için |
| --- | --- | --- |
| stable | [Resmi sürümler](https://github.com/omacom/omarchy/releases/), ayrıca en son Arch paketlerinin bir ay gerisinden gelen [stable Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror); böylece yeni uyumsuzluklar size sorun çıkarmadan önce yakalanır | Herkes. Yeni kurulumlar buradan başlar (Apple Silicon üzerinde edge; orada _Update > Channel_ altında stable seçebilirsiniz). |
| RC | Bir sonraki büyük sürümün sürüm adayı, son doğrulama için | Son rötuşlara yardım etmek isteyen herkes. Discord'da #omarchy-release-candidates kanalına gelip takılın. |
| edge | En son Omarchy geliştirme derlemeleri ve en son Arch paketleri, çıkar çıkmaz | Linux konusunda deneyimli, sorun yaşayan bir sistemi nasıl kurtaracağını bilen ve sorunları erkenden fark etmeye yardım etmek isteyen kişiler. |
| dev | `~/omarchy` içindeki kaynak kodun bir git kopyasına doğrudan bağlı Omarchy, edge paketleriyle birlikte | Doğrudan Omarchy üzerinde çalışan ve bozulmalara katlanmaya razı, deneyimli Linux kullanıcıları. |

Kanallar arasında Omarchy menüsünden _Update > Channel_ ile ya da terminalde `omarchy channel set <stable|rc|edge|dev>` komutuyla geçiş yapın; nerede olduğunuzu görmek için `omarchy channel current` komutunu kullanın.

### Çekirdek değiştirme

Çekirdek, Linux'un özüdür, donanımınızla konuşan kısmıdır. Omarchy kendi `linux-omarchy` çekirdeğini önyükler, ancak yanında başkalarını da kurulu tutabilirsiniz; örneğin stok Arch `linux` çekirdeğini ya da test ettiğiniz deneysel bir derlemeyi.

Birden fazla çekirdek olduğunda, Omarchy menüsündeki _Update > Kernel_, varsayılan olarak önyüklenenin yanında bir onay işaretiyle bunları listeler. Başka birini seçin, parolanızı bir kez girin; bir sonraki yeniden başlatmadan sonra o önyüklenecektir. Diğer çekirdekler önyükleme menüsünde kalır, böylece yeni varsayılan sorun çıkarırsa yine de elinizle birini seçebilirsiniz.

Terminalde:

- `omarchy kernel` mevcut varsayılanı gösterir.
- `omarchy kernel list` kurulu olanları gösterir.
- `omarchy kernel set <kernel>` değiştirir.
