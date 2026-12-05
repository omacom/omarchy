# Başlarken

Omarchy bir ISO kullanılarak kurulur. Tüm diski kaplayan tam disk kurulumu ile bir sürücüdeki ayrılmamış alana Omarchy'yi yerleştiren boş alan kurulumu arasında seçim yapabilirsiniz — Windows ya da başka bir işletim sisteminin yanına çift önyükleme yapmanın yolu budur (bkz. [çift önyükleme kurulumu](50-dual-boot-install.md) — unutmayın, önce Windows'ta BitLocker'ı kapatmanız gerekir). Her iki durumda da kurulum her zaman tamamen şifrelidir ve tam disk seçeneği seçilen sürücüyü silecektir; bu yüzden mevcut bir sürücüyü kullanmadan önce yedek aldığınızdan emin olun!

Apple Silicon Mac'te ISO ya da USB bellek olmadan, bunun yerine macOS'tan kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Önce [Omarchy ISO'sunu indirin](https://omarchy.org/), bir USB belleğe yazın (Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/), Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın) ve bellekten önyükleme yapın.

Üç ISO vardır; makinenize uygun olanı seçin:

- Intel ya da AMD işlemcili PC'ler için **x86**.
- NVIDIA DGX Spark, ASUS ve Dell'in RTX Spark dizüstü bilgisayarları ve Raspberry Pi 4 için **ARM**.
- Qualcomm Snapdragon işlemcili dizüstü bilgisayarlar için **Snapdragon**.

Çin anakarasında bunun yerine China sürümünün ISO'larını [omarchy.cn](https://omarchy.cn/) adresinden indirin.

Omarchy Secure Boot'u destekler ve Omarchy kurulduktan sonra [onu ayarlarsınız](48-security.md#secure-boot). USB bellek kendisi henüz o açıkken başlayamaz; bu yüzden belleği önyüklemeden önce UEFI ayarlarınızda **Secure Boot**'u kapatın ama **TPM 2.0**'ı açık bırakın.

Kuruluma hazır değil misiniz? Disklerinize dokunmadan tam Omarchy masaüstünü denemek için kurucunun karşılama ekranında `Space` tuşuna basın. Makinenizin donanımı ve sürücüleri oturum için ayarlanır; böylece Wi-Fi, ses, temalar ve uygulamaları gerçekten test edebilirsiniz.

Ardından yapılandırma sorularını yanıtlayın ve şöyle onaylayın:

 ![install-config](images/install-config.webp)

Sonra kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum gösterisini izleyin. En hızlı modern makinelerde bir dakikanın altında tamamlanabilir ama daha eski bir bilgisayarda bile 5 dakikadan fazla sürmemelidir.

 ![install-done](images/install-done.webp)

Artık Omarchy kullanmaya hazırsınız!

### Kablolu ya da 2.4ghz klavye kullanın!

Tam disk şifrelemesi başlangıçta Bluetooth klavyeden parola girmenize izin vermez. Tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamamanız gibi. Ya 2.4ghz dongle ya da kablo kullanan bir klavyeye ihtiyacınız olacak (ki kablo gecikme açısından da çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)'e bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri — bir aile üyesi, yeni bir çalışan, bir alıcı — için kuruyorsanız kişisel soruları onların adına yanıtlamamalısınız. Kurucunun en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı teklif edecektir. Sistem hemen kurulur ama tüm kişisel kurulum — klavye düzeni, kullanıcı adı, parola — makine ilk kez önyüklenene kadar ertelenir. Sürücü yine şifrelidir ve yeni sahibin o ilk önyüklemede seçtiği parola, şifreleme parolası da olur. (Zaten kullanmakta olduğunuz bir makine de yeniden kurulum olmadan devredilebilir — bkz. [bilgisayarı sıfırlama](48-security.md).)

### Katılımsız kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde tamamen kendi başına da — klavyesiz, sihirbazsız — kurulabilir. Omarchy'yi VM'ler ve filo makineleri için bir temel imaj olarak görmenin yolu budur. Bkz. [katılımsız kurulumlar](51-unattended-installs.md).

### Şifreleme

Omarchy her zaman şifrelemeyle kurulur. Kaybolabilecek ya da çalınabilecek herhangi bir bilgisayar için güvenli ve sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Disk parolasını yazacak kimse olmadan önyüklenmesi gereken bir makine için — uzak bir makine ya da bir agent'a devrettiğiniz makine gibi — bunun yerine [Parolasız oturum açmayı](48-security.md#passwordless-login) açın.

### Dil

Omarchy 50 dil konuşur — omarchy.org ile aynı küme — ve varsayılan English'tir. Değiştirmek için Omarchy menüsünü açın ve _Setup > Region > Language_ yoluna gidin ya da bir terminalde `omarchy language <code>` çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da onu izler. Zaten açık olan uygulamalar onları yeniden başlattığınızda geçiş yapar.

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kağıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin European tarihler ve 24 saatlik saatle English), _Setup > Region > Formats_ altında bir bölge seçin — her seçim bir örnek gösterir — ya da `omarchy region formats <code>` çalıştırın (`omarchy region formats list` kodları gösterir). _Same as language_ dilin kendi biçimlerine geri döner. Dil değişimi gibi, sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürüm halinde gelir. China sürümünde Omarchy'nin China aynaları ve engellenenlerin yerine Çin anakarasında çalışan uygulamalar, kısayollarıyla birlikte bulunur; global sürüm geri kalan her şeydir. Kurucu, China sürümünü Çin anakarası saat diliminden seçer. Değiştirmek için _Setup > Region > Edition_ altında _China_ ya da _Global_ seçin ya da `omarchy region set cn` veya `omarchy region set global` çalıştırın. Sürümün uygulamalarını ve kısayollarını ekler ve sistemi aynalarından hemen günceller; npm, pip ve Go gibi geliştirici araçları bir sonraki yeniden başlatmanızdan sonra izler.

### Takılırsanız yardım

Takılırsanız [topluluk Discord'undaki](https://omarchy.org/discord) _#omarchy-help_ kanalında genellikle yardım etmeye istekli birini bulabilirsiniz.
