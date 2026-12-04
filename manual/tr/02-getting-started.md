# Başlarken

Omarchy bir ISO kullanılarak kurulur. Tüm diski ele geçiren tam disk kurulumu ile Omarchy'yi bir sürücüdeki ayrılmamış alana yerleştiren boş alan kurulumu arasında seçim yapabilirsiniz — Windows veya başka bir işletim sisteminin yanına çift önyükleme bu şekilde yapılır (bkz. [çift önyükleme kurulumu](50-dual-boot-install.md) — önce Windows'ta BitLocker'ı kapatmanız gerekeceğini unutmayın). Her iki durumda da kurulum varsayılan olarak tam şifreleme kullanır ve tam disk seçeneği seçilen sürücüyü silecektir, bu yüzden mevcut bir sürücüyü kullanmadan önce yedek aldığınızdan emin olun!

Apple Silicon Mac'te, ISO veya USB bellek olmadan, bunun yerine macOS'tan kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Önce [Omarchy ISO'sunu indirin](https://omarchy.org/), bir USB belleğe yazın (Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/) veya Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın) ve bellekten önyükleme yapın.

USB bellekten önyükleme yapmadan önce UEFI ayarlarınızda **Secure Boot** özelliğini kapatın, ancak **TPM 2.0** özelliğini açık bırakın. Omarchy kurulduktan sonra [Secure Boot'u ayarlayabilirsiniz](48-security.md#secure-boot).

Ardından yapılandırma sorularını yanıtlayın ve şu şekilde onaylayın:

 ![install-config](images/install-config.webp)

Ardından kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum şovunu izleyin. En hızlı modern makinelerde bir dakikadan kısa sürede tamamlanabilir, ancak daha eski bir bilgisayarda bile 5 dakikadan fazla sürmemelidir.

 ![install-done](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

### Kablolu veya 2.4ghz klavye kullanın!

Tam disk şifrelemesi, başlangıçta parolayı Bluetooth klavyeden girmenize izin vermez. Tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamayacağınız gibi. Ya 2.4ghz dongle kullanan ya da kablolu bir klavyeye ihtiyacınız olacak (ki gecikme açısından da çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) modeline bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri için kuruyorsanız — bir aile üyesi, yeni bir çalışan, bir alıcı — kişisel soruları onlar adına yanıtlamamalısınız. Yükleyicinin en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı teklif edecektir. Sistem hemen kurulur, ancak tüm kişisel kurulum — klavye düzeni, kullanıcı adı, parola — makine ilk kez açılana kadar ertelenir. Sürücü yine şifrelenir ve yeni sahibin o ilk açılışta seçtiği parola, şifreleme parolası da olur. (Zaten kullanmakta olduğunuz bir makine de yeniden kurulum yapmadan devredilebilir — bkz. [bilgisayarı sıfırlama](48-security.md).)

### Gözetimsiz kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde tamamen kendi başına da kurulum yapabilir — klavye yok, sihirbaz yok. Omarchy'yi VM'ler ve filo makineleri için temel imaj olarak kullanmanın yolu budur. Bkz. [gözetimsiz kurulumlar](51-unattended-installs.md).

### Şifreleme

Omarchy her zaman şifrelemeyle kurulur. Kaybolma veya çalınma ihtimali olan her bilgisayar için güvenli, sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Disk parolasını yazacak kimsenin olmadan açılması gereken bir makine için, örneğin uzak bir makine veya bir agent'a teslim ettiğiniz bir makine için, bunun yerine [Parolasız giriş](48-security.md#passwordless-login) özelliğini açın.

### Dil

Omarchy, omarchy.org ile aynı set olmak üzere 50 dil konuşur ve varsayılan dil İngilizcedir. Değiştirmek için Omarchy menüsünü açın ve _Setup > Region > Language_ yolunu izleyin veya bir terminalde `omarchy language <code>` komutunu çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da bunu takip eder. Zaten açık olan uygulamalar, onları yeniden başlattığınızda geçiş yapar.

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kağıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleri ve 24 saatlik saatle İngilizce), _Setup > Region > Formats_ altında bir bölge seçin; burada her seçim bir örnek gösterir, veya `omarchy region formats <code>` komutunu çalıştırın (`omarchy region formats list` kodları gösterir). _Same as language_ seçeneği, dilin kendi formatlarına geri döner. Bir dil değişikliği gibi, bu da sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürüm hâlinde gelir. China sürümünde Omarchy'nin China aynaları ve engellenenlerin yerine Çin anakarasında çalışan uygulamalar, kısayollarıyla birlikte bulunur; global sürüm ise geri kalan her şeydir. Yükleyici, Çin anakarası saat diliminden China sürümünü seçer. Değiştirmek için _Setup > Region > Edition_ altında _China_ veya _Global_ seçin veya `omarchy region set cn` ya da `omarchy region set global` komutunu çalıştırın. Sürümün uygulamalarını ve kısayollarını ekler ve sistemi aynalarından hemen günceller; npm, pip ve Go gibi geliştirici araçları bir sonraki yeniden başlatmanızdan sonra takip eder.

### Takılırsanız yardım

Takılırsanız, genellikle [topluluk Discord](https://omarchy.org/discord) sunucusundaki _#omarchy-help_ kanalında yardım etmeye istekli birini bulabilirsiniz.
