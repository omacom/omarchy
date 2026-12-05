# Güncellemeler

Omarchy ve paketleriniz, Omarchy menüsündeki (`Super + Space`) _Güncelle > Omarchy_ üzerinden güncel tutulur.

Omarchy'nin kendisi, [Omarchy Paket Deposu](https://github.com/omacom-io/omarchy-pkgs) üzerinden normal pacman paketleri olarak kurulur; dolayısıyla bir güncelleme [en son Omarchy sürümünü](https://github.com/omacom/omarchy/releases) kurar, sisteminizi en son sürümle senkronize etmek için bekleyen tüm migrasyonları çalıştırır ve [Omarchy Arch Yansısı](https://github.com/omacom-io/omarchy-mirror) ile [AUR](https://aur.archlinux.org/) üzerinden tüm sistem paketlerini günceller (herhangi bir AUR paketi kurduysanız).

Yeni sürümler çıktığında, saatinizin sağında dairesel bir ok simgesi belirecektir. Ona tıklayın, güncelleme işlemi başlayacaktır.

![update-available](images/update-available.webp)

### Dört kanal

Omarchy dört kanal üzerinden güncellenir: stable, RC, edge ve dev. Yeni kurulumlar stable kanalında başlar (Apple Silicon üzerinde edge; orada _Güncelle > Kanal_ altında stable'ı seçebilirsiniz); bu kanal [resmi sürümleri](https://github.com/omacom/omarchy/releases/) ve en son sürümün bir ay gerisinden gelen [kararlı Omarchy Arch yansısını](https://github.com/omacom-io/omarchy-mirror) takip eder, böylece yapılandırma değişiklikleri gerektiren yeni uyumsuzlukları, insanlara sorun çıkarmadan önce yakalayabiliriz.

Ancak bu olası sorunları tespit etmeye yardımcı olmak isterseniz edge kanalında çalışabilirsiniz. Bu, Omarchy paketlerinizin en son geliştirme derlemelerini takip etmesini sağlar ve en son Arch paketleri çıkar çıkmaz onlara güncellemenize olanak tanır. Bunu yalnızca Linux konusunda deneyimliyseniz ve sorun yaşayan bir sistemi nasıl kurtaracağınızı biliyorsanız yapmalısınız.

Her yeni büyük sürümden önce, RC kanalını kullanarak son doğrulamayı yapacağız. Son rötuşlara yardımcı olmakla ilgileniyorsanız, Discord'daki #omarchy-release-candidates kanalına gelip takılın.

Son olarak, Omarchy'yi edge paketleriyle birlikte `~/omarchy` içindeki kaynak kodun bir git kopyasına doğrudan bağlayan dev kanalı var. Bu kanalı yalnızca deneyimli bir Linux kullanıcısıysanız, doğrudan Omarchy üzerinde çalışıyorsanız ve bozulmalara katlanmaya hazırsanız kullanmalısınız.

Omarchy menüsünden _Güncelle > Kanal_ seçeneğini kullanarak (veya terminalde `omarchy channel set <stable|rc|edge|dev>` komutuyla; nerede olduğunuzu görmek için `omarchy channel current`) kanallar arasında geçiş yapabilirsiniz.

### Çekirdek değiştirme

Omarchy kendi `linux-omarchy` çekirdeğiyle önyüklenir, ancak stok Arch `linux` çekirdeği veya test ettiğiniz deneysel bir derleme gibi başka çekirdekleri de yanında kurulu tutabilirsiniz. Birden fazla çekirdek olduğunda, Omarchy menüsündeki _Güncelle > Çekirdek_ bunları listeler ve varsayılan olarak önyüklenenin yanında bir onay işareti gösterir. Başka birini seçin, parolanızı bir kez girin; bir sonraki yeniden başlatmanın ardından onunla önyüklenecektir. Diğer çekirdekler önyükleme menüsünde kalır, dolayısıyla yeni varsayılan size sorun çıkarırsa yine de elinizle birini seçebilirsiniz. Terminalde, mevcut varsayılanı görmek için `omarchy kernel`, kurulu olanlar için `omarchy kernel list` ve geçiş yapmak için `omarchy kernel set <kernel>` kullanılır.

### Firmware güncellemeleri

Eskiyecek tek şey paketleriniz değildir. Birçok dizüstü bilgisayar ve çevre birimi, BIOS, SSD ve dock firmware'lerini Linux Vendor Firmware Service üzerinden sunar ve Omarchy menüsündeki _Güncelle > Firmware_, donanımınızda bekleyen ne varsa getirip kuracaktır. İlk çalıştırdığınızda `fwupd` paketini kurar. Pek çok firmware yalnızca yeniden başlatma sırasında yazılabilir, bu yüzden sizden yeniden başlatma istenirse şaşırmayın.

BIOS'un kendisinde bir ayarı değiştirmeniz gerektiğinde, sistem menüsünde (`Super + Escape`) `Alt` tuşunu basılı tutun; _Yeniden Başlat_, _BIOS'a Yeniden Başlat_ seçeneğine dönüşür ve önyükleme sırasında doğru tuşu yakalamak zorunda kalmadan doğrudan firmware kurulumuna yeniden başlatır. Terminalden karşılığı `omarchy system firmware` komutudur.

### Doğrudan pacman/yay güncellemeleri hakkında uyarı

Arch'e zaten aşinaysanız, kendiniz `pacman -Syu` veya `yay -Syu` çalıştırma isteği duyabilirsiniz, ancak bunu yaparsanız Omarchy'nin yeni paketlerle birlikte çalıştırdığı anlık görüntüyü, migrasyonları ve yapılandırma güncellemelerini kaçırırsınız. İşte bu yüzden Omarchy, doğrudan bir sistem yükseltmesini gerçekten durduracak ve sizi bunun yerine `omarchy update` komutuna yönlendirecektir. (Gerçekten ne yaptığınızı biliyorsanız, koruma size bunu tek bir işlem için nasıl aşacağınızı söyleyecektir.)

### Kötü güncellemeleri geri alma

Bir güncelleme yaptıktan sonra hiç sorun yaşarsanız, sisteminizi güncellemeden önce alınan anlık görüntüye geri alabilirsiniz. Yeni kurulumlarda, Omarchy menüsünde _Sistem > Anlık Görüntüler_ seçeneğini seçin veya makine başlarken `Space` tuşunu basılı tutun ve güncellemeden önceki anlık görüntüyü seçin. Limine ile önyüklenen eski kurulumlarda, Limine başlarken herhangi bir tuşa basın ve anlık görüntüyü oradan seçin. Bir anlık görüntüyü yeniden sisteminiz yapmak için bkz. [sistem anlık görüntüleri](47-system-snapshots.md).

![bootloader](images/bootloader.webp)

Yapılandırma dosyalarınız bir şekilde bozulduysa, terminalde `omarchy reinstall` kullanarak Omarchy'yi yeniden de kurabilirsiniz. Bu, tüm varsayılan Omarchy paketlerini yeniden kuracak, sizi stable kanalına alacak (Apple Silicon üzerinde edge), çok yeni olan tüm paketleri eski sürüme düşürecek ve tüm yapılandırma dosyalarını sıfırlayacaktır. Bunu yaptığınızda, Omarchy varsayılanlarında yaptığınız tüm kullanıcı yapılandırma değişikliklerinin üzerine yazılacağını unutmayın!
