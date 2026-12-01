# Başlarken

Omarchy bir ISO kullanılarak kurulur. Tüm diski devralan tam disk kurulumu ile Omarchy'yi bir sürücüdeki ayrılmamış alana yerleştiren boş alan kurulumu arasında seçim yapabilirsiniz — Windows veya başka bir işletim sisteminin yanına çift önyükleme ile kurulumu böyle yaparsınız (bkz. [çift önyükleme kurulumu](50-dual-boot-install.md) — önce Windows'ta BitLocker'ı kapatmanız gerekeceğini unutmayın). Her iki durumda da kurulum varsayılan olarak tam şifreleme kullanır ve tam disk seçeneği seçilen sürücüyü silecektir, bu yüzden mevcut bir sürücüyü kullanmadan önce mutlaka yedek alın!

Apple Silicon Mac'te, bunun yerine macOS'tan kurulum yaparsınız; ISO veya USB bellek gerekmez. Bkz. [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Önce [Omarchy ISO'sunu indirin](https://omarchy.org/), bir USB belleğe yazın (Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/), Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın) ve bellekten önyükleme yapın.

_BIOS'ta Secure Boot ve/veya TPM'yi kapatmanız gerekir. Omarchy'yi kurabilmek için bunları kapatmak zorundasınız. Bunlar Windows ve Microsoft ile ilişkili Linux dağıtımları için tasarlanmış Microsoft güvenlik düzenleridir._

Ardından yapılandırma sorularını yanıtlayın ve şu şekilde onaylayın:

 ![install-config](images/install-config.webp)

Ardından kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum şovunu izleyin. En hızlı modern makinelerde bir dakikadan kısa sürede tamamlanabilir, ancak daha eski bir bilgisayarda bile 5 dakikadan fazla sürmemelidir.

 ![install-done](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

### Kablolu veya 2.4ghz bir klavye kullanın!

Tam disk şifrelemesi, başlangıçta parolayı Bluetooth klavyeden girmenize izin vermez. Tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamayacağınız gibi. 2.4ghz dongle kullanan veya kablolu bir klavyeye ihtiyacınız olacak (ki gecikme açısından da çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)'e bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri için kuruyorsanız — bir aile üyesi, yeni bir çalışan, bir alıcı — kişisel soruları onların adına yanıtlamamalısınız. Kurulum programının en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı teklif edecektir. Sistem hemen kurulur, ancak tüm kişisel kurulum — klavye düzeni, kullanıcı adı, parola — makine ilk kez açılana kadar ertelenir. Sürücü yine de varsayılan olarak şifrelenir ve yeni sahibin o ilk açılışta seçtiği parola, aynı zamanda şifreleme parolası da olur. (Zaten kullanmakta olduğunuz bir makine de yeniden kurulum yapmadan devredilebilir — bkz. [bilgisayarı sıfırlama](48-security.md).)

### Gözetimsiz kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde tamamen kendi başına da kurulabilir — klavye yok, sihirbaz yok. Omarchy'yi VM'ler ve filo makineleri için bir temel imaj olarak değerlendirmenin yolu budur. Bkz. [gözetimsiz kurulumlar](51-unattended-installs.md).

### Şifreleme

Omarchy her zaman şifreleme ile kurulur. Kaybolabilecek veya çalınabilecek herhangi bir bilgisayar için güvenli, sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Disk parolasını yazacak kimse olmadan açılması gereken bir makine için, örneğin uzak bir makine veya bir ajana teslim ettiğiniz bir makine için, bunun yerine [Parolasız giriş](48-security.md#passwordless-login) özelliğini açın.

### Dil

Omarchy 50 dil konuşur — omarchy.org ile aynı set — ve varsayılan dil İngilizcedir. Değiştirmek için Omarchy menüsünü açın ve _Kurulum > Bölge > Dil_ yolunu izleyin veya bir terminalde `omarchy language <code>` komutunu çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dilini hemen değiştirir ve sonrasında açtığınız her uygulama da bunu izler. Zaten açık olan uygulamalar, onları yeniden başlattığınızda değişir.

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kâğıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleri ve 24 saatlik saat ile İngilizce), _Kurulum > Bölge > Biçimler_ altında bir bölge seçin; burada her seçim bir örnek gösterir, veya `omarchy region formats <code>` komutunu çalıştırın (`omarchy region formats list` kodları gösterir). _Dille aynı_ seçeneği dilin kendi biçimlerine geri döner. Bir dil değişimi gibi, bu da sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürüm halinde gelir. Çin sürümünde Omarchy'nin Çin yansıları ve engellenenlerin yerine ana kara Çin'de çalışan uygulamalar, kısayollarıyla birlikte bulunur; küresel sürüm ise geri kalan her şeydir. Kurulum programı, Çin sürümünü ana kara Çin saat dilimine göre seçer. Değiştirmek için _Kurulum > Bölge > Sürüm_ altında _Çin_ veya _Küresel_ seçeneğini seçin veya `omarchy region set cn` ya da `omarchy region set global` komutunu çalıştırın. Sürümün uygulamalarını ve kısayollarını ekler ve sistemi yansı hemen günceller; npm, pip ve Go gibi geliştirici araçları bir sonraki yeniden başlatmanızdan sonra bunu izler.

### Takılırsanız yardım

Takılırsanız, genellikle [topluluk Discord](https://omarchy.org/discord) üzerindeki _#omarchy-help_ kanalında size yardım etmeye istekli birini bulabilirsiniz.
