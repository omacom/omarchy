# Omarchy'yi Kurmak

Apple Silicon bir Mac'te, ISO veya USB bellek olmadan, bunun yerine macOS üzerinden kurulum yaparsınız. Bkz. [Apple Silicon için Omarchy](05-mac-support.md#omarchy-for-apple-silicon).

Desteklenen diğer makinelerde Omarchy, en hızlı modern makinelerde birkaç saniye gibi kısa bir sürede, daha eski bir bilgisayarda bile en fazla 30 saniyede bir USB bellekten kurulur. Kurulum her zaman tamamen şifrelidir ve tam disk kurulumu seçilen sürücüyü siler, bu yüzden mevcut bir sürücüyü kullanmadan önce yedek aldığınızdan emin olun!

1. Makineniz için [Omarchy ISO'sunu indirin](https://omarchy.org/) (aşağıdaki [hangi ISO](#which-iso) bölümüne bakın).
2. Onu bir USB belleğe yazın. Windows'ta [Rufus](https://rufus.ie/), Mac'te [balenaEtcher](https://etcher.balena.io/), Linux'ta [caligula](https://github.com/ifd3f/caligula) kullanın.
3. UEFI ayarlarınızda **Secure Boot**'u kapatın (eski PC'lerin BIOS dediği donanım yazılımı ekranı), ama **TPM 2.0**'ı açık bırakın. Omarchy, Secure Boot'u destekler, ancak USB belleğin kendisi henüz o açıkken başlayamaz, bu yüzden Omarchy kurulduktan sonra [onu ayarlarsınız](49-security.md#secure-boot).
4. Bellekten önyükleme yapın.
5. Yapılandırma sorularını yanıtlayın ve şu şekilde onaylayın:

   ![Kurulum programının yanıtlarınızı gösteren inceleme tablosu, altında Evet ve "Hayır, değiştir" ile](images/install-config.webp)

6. Kurulumunuz için bir sürücü seçin, arkanıza yaslanın ve kurulum şovunu izleyin.

   ![Kurulum programının Omarchy'nin 2.51 saniyede kurulduğunu bildirmesi, bir Şimdi Yeniden Başlat düğmesiyle](images/install-done.webp)

Artık Omarchy'ye hazırsınız!

Kurmaya hazır değil misiniz? Disklerinize dokunmadan tam Omarchy masaüstünü denemek için kurulum programının karşılama ekranında `Space` tuşuna basın. Makinenizin donanımı ve sürücüleri oturum için ayarlanır, böylece Wi-Fi'yi, sesi, temaları ve uygulamaları gerçekten test edebilirsiniz.

### Hangi ISO

Üç ISO var, bu yüzden makineniz için olanı seçin:

- **x86**, Intel veya AMD işlemcili PC'ler için.
- **ARM**, NVIDIA DGX Spark, ASUS ve Dell'in RTX Spark dizüstü bilgisayarları ve Raspberry Pi 4 için.
- **Snapdragon**, Qualcomm Snapdragon işlemcili dizüstü bilgisayarlar için.

Çin anakarasında, bunun yerine Çin sürümünün ISO'larını [omarchy.cn](https://omarchy.cn/) adresinden indirin.

### Tam disk veya çift önyükleme

Kurulum programı iki tür kurulum sunar:

- **Tam disk kurulumu** tüm sürücüyü ele geçirir ve siler.
- **Boş alan kurulumu** Omarchy'yi bir sürücüdeki ayrılmamış alana yerleştirir. Windows veya başka bir işletim sisteminin yanında çift önyükleme yapmanın yolu budur. Önce Windows'ta BitLocker'ı kapatmanız gerekir. Bkz. [çift önyükleme kurulumu](04-dual-boot-install.md).

### Kablolu veya 2.4ghz bir klavye kullanın!

Tam disk şifrelemesi, başlangıçta parolayı bir Bluetooth klavyeden girmenize izin vermez, tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamamanız gibi. 2.4ghz bir dongle veya bir kablo kullanan bir klavyeye ihtiyacınız olacak (ki kablo, gecikme açısından zaten çok daha iyidir!). Ben şahsen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)'a bayılıyorum!

### Başka bir sahip için kurulum

Bir makineyi başka biri için (bir aile üyesi, yeni bir çalışan, bir alıcı) ayarlıyorsanız, kişisel soruları onların adına yanıtlamamalısınız. Kurulum programının en ilk ekranında (klavye seçimi) `Ctrl + C` tuşlarına basın; Omarchy bunun yerine makineyi başka bir sahip için hazırlamayı teklif edecektir.

Sistem hemen kurulur, ancak tüm kişisel kurulum (klavye düzeni, kullanıcı adı, parola) makine ilk kez önyüklenene kadar ertelenir. Sürücü yine şifrelidir ve yeni sahibin o ilk önyüklemede seçtiği parola, şifreleme parolası da olur.

Zaten kullanmakta olduğunuz bir makine de yeniden kurulum olmadan devredilebilir. Bkz. [bilgisayarı sıfırlama](49-security.md).

### Katılımsız kurulumlar

ISO, yapılandırması ikinci bir sürücüde kendisine verildiğinde, klavye ve sihirbaz olmadan tamamen kendi başına da kurulabilir. Omarchy'yi VM'ler ve filo makineleri için bir temel imaj olarak değerlendirmenin yolu budur. Bkz. [katılımsız kurulumlar](06-unattended-installs.md).

### Şifreleme

Şifreleme olmadan kurulum seçeneği yoktur. Kaybolma veya çalınma ihtimali olan her bilgisayar için güvenli ve sorumlu seçim budur. Donanımınıza erişimi olan hiç kimsenin verilerinize ulaşabilmesini istemezsiniz!

Uzak bir makine veya bir agent'a teslim ettiğiniz bir makine gibi, disk parolasını yazacak kimse olmadan önyüklenmesi gereken bir makine için bunun yerine [Parolasız giriş](49-security.md#passwordless-login) özelliğini açın.

### Takılırsanız yardım

Takılırsanız, genellikle [topluluk Discord'u](https://omarchy.org/discord) üzerindeki _#omarchy-help_ kanalında yardım etmeye istekli birini bulabilirsiniz.
