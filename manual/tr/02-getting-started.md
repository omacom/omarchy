# Başlarken

Omarchy bir ISO kullanılarak kurulur. Tüm diski ele geçiren tam disk kurulumu ile Omarchy'yi bir diskteki ayrılmamış alana yerleştiren boş alan kurulumu arasında seçim yapabilirsiniz — Windows veya başka bir işletim sisteminin yanına çift önyükleme yapmanın yolu budur (bkz. [çift önyükleme kurulumu](50-dual-boot-install.md) — önce Windows'ta BitLocker'ı kapatmanız gerekeceğini unutmayın). Her iki durumda da kurulum varsayılan olarak tam şifrelemeyle gelir ve tam disk seçeneği seçilen diski silecektir, bu yüzden mevcut bir diski kullanmadan önce mutlaka yedek alın!

Apple Silicon Mac'te, ISO veya USB bellek olmadan, bunun yerine macOS üzerinden kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Önce [Omarchy ISO'sunu indirin](https://omarchy.org/), bir USB belleğe yazın (Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/) veya Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın) ve bellekten başlatın.

_BIOS'ta Secure Boot ve/veya TPM'yi kapatmanız gerekir. Omarchy'yi kurabilmek için bunları kapatmak zorundasınız. Bunlar, Windows ve Microsoft'a bağlı Linux dağıtımları için tasarlanmış Microsoft güvenlik düzenleridir._

Ardından yapılandırma sorularını yanıtlayın ve şu şekilde onaylayın:

 ![install-config](images/install-config.webp)

Sonra kurulumunuz için bir disk seçin, arkanıza yaslanın ve kurulum şovunu izleyin. En hızlı modern makinelerde bir dakikadan kısa sürede tamamlanabilir, ancak daha eski bir bilgisayarda bile 5 dakikadan fazla sürmemelidir.

 ![install-done](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

### Kablolu veya 2.4ghz klavye kullanın!

Tam disk şifrelemesi, başlangıçta Bluetooth klavyeden parola girmenize izin vermez. Tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamamanız gibi. 2.4ghz dongle veya kablo kullanan bir klavyeye ihtiyacınız olacak (ki kablo gecikme açısından zaten çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) modeline bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri için kuruyorsanız — bir aile üyesi, yeni bir çalışan, bir alıcı — kişisel soruları onun adına yanıtlamamalısınız. Kurulum programının en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı teklif edecektir. Sistem hemen kurulur, ancak tüm kişisel kurulum — klavye düzeni, kullanıcı adı, parola — makine ilk kez açılana kadar ertelenir. Disk yine de varsayılan olarak şifrelenir ve yeni sahibin o ilk açılışta seçtiği parola, aynı zamanda şifreleme parolası da olur. (Zaten kullanmakta olduğunuz bir makine de yeniden kurulum yapmadan devredilebilir — bkz. [bilgisayarı sıfırlama](48-security.md).)

### Gözetimsiz kurulumlar

ISO, yapılandırması ikinci bir diskte kendisine verildiğinde tamamen kendi başına da kurulum yapabilir — klavye yok, sihirbaz yok. Omarchy'yi VM'ler ve filo makineleri için temel bir imaj olarak değerlendirmenin yolu budur. Bkz. [gözetimsiz kurulumlar](51-unattended-installs.md).

### Şifreleme

Omarchy her zaman şifrelemeyle kurulur. Kaybolabilecek veya çalınabilecek herhangi bir bilgisayar için güvenli ve sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Uzak bir makine veya bir agent'a teslim ettiğiniz bir makine gibi, disk parolasını yazacak kimsenin olmadığı bir ortamda açılması gereken bir makine için bunun yerine [Parolasız oturum açma](48-security.md#passwordless-login) özelliğini açın.

### Dil

Omarchy 50 dil konuşur — omarchy.org ile aynı set — ve varsayılan dil İngilizcedir. Değiştirmek için Omarchy menüsünü açın ve _Kurulum > Bölge > Dil_ yolunu izleyin veya bir terminalde `omarchy language <code>` komutunu çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da buna uyar. Zaten açık olan uygulamalar, onları yeniden başlattığınızda geçiş yapar.

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kâğıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleriyle ve 24 saatlik saatle İngilizce), _Kurulum > Bölge > Biçimler_ altında, her seçimin bir örnek gösterdiği yerden bir bölge seçin veya `omarchy region formats <code>` komutunu çalıştırın (`omarchy region formats list` kodları gösterir). _Dille aynı_ seçeneği, dilin kendi biçimlerine geri döner. Bir dil değişikliği gibi, bu da sonrasında açtığınız uygulamalara ulaşır.

### Takılırsanız yardım

Takılırsanız, [topluluk Discord](https://omarchy.org/discord) sunucusundaki _#omarchy-help_ kanalında genellikle yardım etmeye istekli birini bulabilirsiniz.
