# Başlarken

Omarchy bir ISO kullanılarak kurulur. Sürücünün tamamını ele geçiren tam disk kurulumu ile Omarchy'yi bir sürücüdeki ayrılmamış alana yerleştiren boş alan kurulumu arasında seçim yapabilirsiniz — Windows veya başka bir işletim sisteminin yanında çift önyükleme bu şekilde yapılır (bkz. [çift önyüklemeli kurulum](50-dual-boot-install.md) — önce Windows'ta BitLocker'ı kapatmanız gerekeceğini unutmayın). Her iki durumda da kurulum varsayılan olarak tam şifrelemeyle yapılır ve tam disk seçeneği seçilen sürücüyü silecektir, bu yüzden mevcut bir sürücüyü kullanmadan önce mutlaka yedek alın!

Apple Silicon Mac'te, ISO veya USB bellek olmadan, bunun yerine macOS'tan kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Önce [Omarchy ISO'sunu indirin](https://omarchy.org/), bir USB belleğe yazın (Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/) veya Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın) ve bellekten önyükleme yapın.

_BIOS'ta Secure Boot ve/veya TPM'yi kapatmanız gerekir. Omarchy'yi kurabilmek için bunları kapatmak zorundasınız. Bunlar Windows ve Microsoft ile ilişkili Linux dağıtımları için tasarlanmış Microsoft güvenlik düzenleridir._

Ardından yapılandırma sorularını yanıtlayın ve şöyle onaylayın:

 ![install-config](images/install-config.webp)

Ardından kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum gösterisini izleyin. En hızlı modern makinelerde bir dakikanın altında tamamlanabilir, ancak daha eski bir bilgisayarda bile 5 dakikadan fazla sürmemelidir.

 ![install-done](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

### Kablolu veya 2.4ghz klavye kullanın!

Tam disk şifrelemesi, başlangıçta parolayı Bluetooth klavyeden girmenize izin vermez. Tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamayacağınız gibi. Ya 2.4ghz dongle kullanan ya da kablolu bir klavyeye ihtiyacınız olacak (ki bu gecikme açısından zaten çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)'e bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri için — bir aile üyesi, yeni bir çalışan, bir alıcı — kuruyorsanız, kişisel soruları onlar adına yanıtlamamalısınız. Kurulum programının en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı teklif edecektir. Sistem hemen kurulur, ancak tüm kişisel kurulum — klavye düzeni, kullanıcı adı, parola — makine ilk kez önyüklenene kadar ertelenir. Sürücü varsayılan olarak yine şifrelenir ve yeni sahibin o ilk önyüklemede seçtiği parola, şifreleme parolası da olur. (Zaten kullanmakta olduğunuz bir makine de yeniden kurulum yapmadan devredilebilir — bkz. [bilgisayarı sıfırlama](48-security.md).)

### Gözetimsiz kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde tamamen kendi başına — klavyesiz, sihirbazsız — da kurulabilir. Omarchy'yi VM'ler ve filo makineleri için temel görüntü olarak kullanmanın yolu budur. Bkz. [gözetimsiz kurulumlar](51-unattended-installs.md).

### Şifreleme

Omarchy her zaman şifrelemeyle kurulur. Kaybolma veya çalınma ihtimali olan her bilgisayar için güvenli, sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Disk parolasını yazacak kimsenin olmadan önyüklenmesi gereken bir makine için, örneğin uzak bir makine veya bir agent'a teslim ettiğiniz bir makine için, bunun yerine [Parolasız giriş](48-security.md#passwordless-login) özelliğini açın.

### Dil

Omarchy 50 dil konuşur — omarchy.org ile aynı küme — ve İngilizce varsayılandır. Değiştirmek için Omarchy menüsünü açın ve _Setup > Region > Language_ yolunu izleyin veya bir terminalde `omarchy language <code>` komutunu çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da bunu izler. Zaten açık olan uygulamalar, onları yeniden başlattığınızda geçiş yapar.

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kağıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleri ve 24 saatlik saatle İngilizce), _Setup > Region > Formats_ altında bir bölge seçin; burada her seçim bir örnek gösterir, veya `omarchy region formats <code>` komutunu çalıştırın (`omarchy region formats list` kodları gösterir). _Same as language_ dilin kendi biçimlerine geri döner. Dil değişimi gibi, sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürüm halinde gelir. China sürümünde Omarchy'nin China aynaları ve engellenenlerin yerine Çin anakarasında çalışan uygulamalar, kısayollarıyla birlikte bulunur; global sürüm diğer her şeydir. Kurulum programı, Çin anakarası saat diliminden China sürümünü seçer. Değiştirmek için _Setup > Region > Edition_ altında _China_ veya _Global_ seçin veya `omarchy region set cn` ya da `omarchy region set global` komutunu çalıştırın. Sürümün uygulamalarını ve kısayollarını ekler ve sistemi aynalarından hemen günceller; npm, pip ve Go gibi geliştirici araçları bir sonraki yeniden başlatmanızdan sonra izler. ARM makinelerde sistem paketleri global aynalardan gelmeye devam eder, çünkü Çin'inkiler şimdilik yalnızca x86 paketleri taşır.

### Takılırsanız yardım

Takılırsanız, genellikle [topluluk Discord](https://omarchy.org/discord) üzerindeki _#omarchy-help_ kanalında size yardım etmeye istekli birini bulabilirsiniz.
