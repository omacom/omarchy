# Omarchy'yi Kurmak

Apple Silicon Mac'te, ISO veya USB bellek olmadan, bunun yerine macOS'ten kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](05-mac-support.md#omarchy-for-apple-silicon).

Desteklenen diğer makinelerde Omarchy, en hızlı modern makinelerde bir dakikadan kısa sürede, daha eski bir bilgisayarda bile en fazla 5 dakikada bir USB bellekten kurulur. Kurulum her zaman tamamen şifrelidir ve tam disk kurulumu seçilen sürücüyü siler, bu yüzden mevcut bir sürücüyü kullanmadan önce yedek aldığınızdan emin olun!

1. Makineniz için [Omarchy ISO'sunu indirin](https://omarchy.org/) (aşağıdaki [hangi ISO](#which-iso) bölümüne bakın).
2. USB belleğe yazın. Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/) veya Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın.
3. UEFI ayarlarınızda **Secure Boot**'u kapatın (eski PC'lerin BIOS dediği ürün yazılımı ekranı), ama **TPM 2.0**'yi açık bırakın. Omarchy Secure Boot'u destekler, ama USB bellek kendisi henüz o açıkken başlatılamaz, bu yüzden Omarchy kurulduktan sonra [onu ayarlarsınız](49-security.md#secure-boot).
4. Bellekten başlatın.
5. Yapılandırma sorularını cevaplayın ve şu şekilde onaylayın:

![Kurulum programının cevaplarınızı gösteren inceleme tablosu, altında Evet ve "Hayır, değiştir" ile](images/install-config.webp)

6. Kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum gösterisini izleyin.

![Kurulum programının Omarchy'nin 2.51 saniyede kurulduğunu bildirmesi, bir Şimdi Yeniden Başlat düğmesiyle](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

Kurmaya hazır değil misiniz? Disklerinize dokunmadan tam Omarchy masaüstünü denemek için kurulum programının karşılama ekranında `Space` tuşuna basın. Makinenizin donanımı ve sürücüleri oturum için ayarlanır, böylece Wi-Fi, sesi, temaları ve uygulamaları gerçekten test edebilirsiniz.

### Hangi ISO

Üç ISO var, bu yüzden makineniz için olanı seçin:

- Intel veya AMD işlemcili PC'ler için **x86**.
- NVIDIA DGX Spark, ASUS ve Dell'den RTX Spark dizüstü bilgisayarlar ve Raspberry Pi 4 için **ARM**.
- Qualcomm Snapdragon işlemcili dizüstü bilgisayarlar için **Snapdragon**.

Çin anakarasında, bunun yerine Çin sürümünün ISO'larını [omarchy.cn](https://omarchy.cn/) adresinden indirin.

### Tam disk veya çift önyükleme

Kurulum programı iki tür kurulum sunar:

- **Tam disk kurulumu** tüm sürücüyü devralır ve siler.
- **Boş alan kurulumu** Omarchy'yi bir sürücüdeki ayrılmamış alana yerleştirir. Windows veya başka bir işletim sisteminin yanında çift önyükleme yapmanın yolu budur. Önce Windows'ta BitLocker'ı kapatmanız gerekecek. Bkz. [çift önyükleme kurulumu](04-dual-boot-install.md).

### Kablolu veya 2.4ghz klavye kullanın!

Tam disk şifrelemesi, bir PC'de BIOS'a girmek için Bluetooth klavye kullanamamanız gibi, başlangıçta parolayı bir Bluetooth klavyeden girmenize izin vermez. 2.4ghz dongle veya kablo kullanan bir klavyeye ihtiyacınız olacak (ki kablo gecikme açısından da çok daha iyidir!). Şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)'e bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri için (bir aile üyesi, yeni bir çalışan, bir alıcı) kuruyorsanız, kişisel soruları onların adına cevaplamamalısınız. Kurulum programının en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı önerecektir.

Sistem hemen kurulur, ama tüm kişisel kurulum (klavye düzeni, kullanıcı adı, parola) makine ilk kez başlatılana kadar ertelenir. Sürücü yine de şifrelidir ve yeni sahibin o ilk başlatmada seçtiği parola, şifreleme parolası da olur.

Zaten kullanmakta olduğunuz bir makine de yeniden kurulum olmadan devredilebilir. Bkz. [bilgisayarı sıfırlama](49-security.md).

### Katılımsız kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde, klavye ve sihirbaz olmadan tamamen kendi başına da kurulabilir. Omarchy'yi VM'ler ve filo makineleri için bir temel imaj olarak görmenin yolu budur. Bkz. [katılımsız kurulumlar](06-unattended-installs.md).

### Şifreleme

Şifreleme olmadan kurulum seçeneği yoktur. Kaybolması veya çalınması mümkün olan herhangi bir bilgisayar için güvenli ve sorumlu seçim budur. Donanımınıza erişimi olan birinin verilerinize ulaşabilmesini istemezsiniz!

Disk parolasını yazacak kimsenin bulunmadan başlatılması gereken bir makine için, örneğin uzak bir makine veya bir ajana verdiğiniz bir makine için, bunun yerine [Parolasız giriş](49-security.md#passwordless-login)'i açın.

### Dil

Omarchy, omarchy.org ile aynı set olan 50 dil konuşur ve varsayılan İngilizcedir. Değiştirmek için Omarchy menüsünü açın ve _Kurulum > Bölge > Dil_ yolunu izleyin ya da bir terminalde `omarchy language <code>` çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da bunu izler. Zaten açık olan uygulamalar, onları yeniden başlattığınızda geçiş yapar.

![İngilizce, Katalanca, Yunanca, Lehçe ve Sinhalaca arasında geçiş yapan Omarchy menüsü](images/language-menu.webp)

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kağıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleri ve 24 saatlik saatle İngilizce), her seçimin bir örnek gösterdiği _Kurulum > Bölge > Biçimler_ altında bir bölge seçin ya da `omarchy region formats <code>` çalıştırın (`omarchy region formats list` kodları gösterir). _Dille aynı_, dilin kendi biçimlerine geri döner. Dil değişimi gibi, sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürümde gelir. Çin sürümü, Omarchy'nin Çin yansılarına (güncellemelerin indirildiği sunucular) ve engellenenlerin yerine Çin anakarasında çalışan uygulamalara, kısayol tuşlarıyla birlikte sahiptir. Küresel sürüm geri kalan her şeydir. Kurulum programı, Çin anakarası saat diliminden Çin sürümünü seçer.

Geçiş yapmak için _Kurulum > Bölge > Sürüm_ altında _Çin_ veya _Küresel_'i seçin ya da `omarchy region set cn` veya `omarchy region set global` çalıştırın. Sürümün uygulamalarını ve kısayol tuşlarını ekler ve sistemi hemen kendi yansı sunucularından günceller; npm, pip ve Go gibi geliştirici araçları bir sonraki yeniden başlatmanızdan sonra bunu izler.

### Takılırsanız yardım

Takılırsanız, [topluluk Discord](https://omarchy.org/discord) sunucusundaki _#omarchy-help_ kanalında genellikle yardım etmeye istekli birini bulabilirsiniz.
