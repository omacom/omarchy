# Başlarken

Omarchy bir ISO kullanılarak kurulur. Tüm sürücüyü ele geçiren tam disk kurulumu ile Omarchy'yi bir sürücüdeki ayrılmamış alana yerleştiren boş alan kurulumu arasında seçim yapabilirsiniz — Windows ya da başka bir işletim sisteminin yanına çift önyükleme yapmanın yolu budur (bkz. [çift önyükleme kurulumu](50-dual-boot-install.md) — unutmayın, önce Windows'ta BitLocker'ı kapatmanız gerekir). Her iki durumda da kurulum varsayılan olarak tam şifrelemeyle yapılır ve tam disk seçeneği seçilen sürücüyü silecektir, bu yüzden mevcut bir sürücüyü kullanmadan önce mutlaka yedek alın!

Apple Silicon Mac'te, ISO ya da USB bellek olmadan, bunun yerine macOS'tan kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Önce [Omarchy ISO'sunu indirin](https://omarchy.org/), bir USB belleğe yazın (Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/), Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın) ve bellekten önyükleme yapın.

_BIOS'ta Secure Boot ve/veya TPM'yi kapatmak zorundasınız. Omarchy'yi kurabilmek için bunları kapatmanız gerekir. Bunlar, Windows ve Microsoft'a bağlı Linux dağıtımları için tasarlanmış Microsoft güvenlik düzenekleridir._

Ardından yapılandırma sorularını yanıtlayın ve şu şekilde onaylayın:

 ![install-config](images/install-config.webp)

Ardından kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum şovunu izleyin. En hızlı modern makinelerde bir dakikadan kısa sürede tamamlanabilir, ancak daha eski bir bilgisayarda bile 5 dakikadan fazla sürmemelidir.

 ![install-done](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

### Kablolu ya da 2.4ghz klavye kullanın!

Tam disk şifrelemesi, başlangıçta parolayı Bluetooth klavyeden girmenize izin vermez. Tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamayacağınız gibi. Ya 2.4ghz dongle kullanan ya da kablolu bir klavyeye ihtiyacınız olacak (ki kablo, gecikme açısından da çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)'e bayılıyorum!

### Başka bir sahibi için kurulum

Bir makineyi başka biri — bir aile üyesi, yeni bir çalışan, bir alıcı — için kuruyorsanız, kişisel soruları onların adına yanıtlamamalısınız. Kurulum programının en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahibi için hazırlamayı önerecektir. Sistem hemen kurulur, ancak tüm kişisel kurulum — klavye düzeni, kullanıcı adı, parola — makine ilk kez açılana kadar ertelenir. Sürücü yine şifrelidir ve yeni sahibin o ilk açılışta seçtiği parola, aynı zamanda şifreleme parolası da olur. (Zaten kullanmakta olduğunuz bir makine de yeniden kurulum yapılmadan devredilebilir — bkz. [bilgisayarı sıfırlama](48-security.md).)

### Gözetimsiz kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde, tamamen kendi kendine de kurulabilir — klavye yok, sihirbaz yok. Omarchy'yi VM'ler ve filo makineleri için bir temel imaj olarak görmenin yolu budur. Bkz. [gözetimsiz kurulumlar](51-unattended-installs.md).

### Şifreleme

Omarchy her zaman şifrelemeyle kurulur. Kaybolma ya da çalınma ihtimali olan her bilgisayar için güvenli ve sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Disk parolasını yazacak kimsenin olmadığı yerde açılması gereken bir makine için, örneğin uzaktaki bir makine ya da bir agent'a teslim ettiğiniz bir makine için, bunun yerine [Parolasız giriş](48-security.md#passwordless-login) özelliğini açın.

### Dil

Omarchy 50 dil konuşur — omarchy.org ile aynı küme — ve varsayılan dil İngilizcedir. Değiştirmek için Omarchy menüsünü açın ve _Ayarlar > Bölge > Dil_ yolunu izleyin ya da bir terminalde `omarchy language <code>` komutunu çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da bunu izler. Zaten açık olan uygulamalar, onları yeniden başlattığınızda geçiş yapar.

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kâğıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleri ve 24 saatlik saatle İngilizce), _Ayarlar > Bölge > Biçimler_ altında, her seçimin bir örnek gösterdiği yerden bir bölge seçin ya da `omarchy region formats <code>` komutunu çalıştırın (`omarchy region formats list` kodları gösterir). _Dille aynı_, dilin kendi biçimlerine geri döner. Dil değişimi gibi, bu da sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürüm hâlinde gelir. Çin sürümü, Omarchy'nin Çin yansılarına ve anakara Çin'de çalışan uygulamaların, engellenenlerin yerine, kısayol tuşlarıyla birlikte yer almasına sahiptir; küresel sürüm bunun dışındaki her şeydir. Kurulum programı, Çin sürümünü anakara Çin saat diliminden seçer. Değiştirmek için _Ayarlar > Bölge > Sürüm_ altında _Çin_ ya da _Küresel_ seçeneğini seçin ya da `omarchy region set cn` veya `omarchy region set global` komutunu çalıştırın. Bu, sürümün uygulamalarını ve kısayol tuşlarını ekler ve sistemi kendi yansılarından hemen günceller; npm, pip ve Go gibi geliştirici araçları bir sonraki yeniden başlatmanızdan sonra izler.

### Takılırsanız yardım

Takılırsanız, genellikle [topluluk Discord](https://omarchy.org/discord) üzerindeki _#omarchy-help_ kanalında yardım etmeye istekli birini bulabilirsiniz.
