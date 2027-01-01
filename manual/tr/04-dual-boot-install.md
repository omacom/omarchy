# Windows ile Dual Boot

Omarchy'yi aynı sürücüde Windows'un (veya başka bir işletim sisteminin) yanına kurabilir ve bilgisayar başlarken aralarında seçim yapabilirsiniz. Omarchy'nin yalnızca ayrılmamış alana ihtiyacı vardır; bu alanı Windows'u küçülterek oluşturursunuz. Omarchy tarafı, tam sürücü kurulumunda olduğu gibi, standart Linux disk şifrelemesi olan LUKS ile şifrelenir.

İşin tamamı dört adımdan oluşur:

1. Windows'ta açıksa [BitLocker](#bitlocker)'ı kapatın.
2. Windows bölümünü küçülterek [alan açın](#making-space-on-windows).
3. [Omarchy'yi](#installing-omarchy) boş alana kurun.
4. Açılışta [işletim sisteminizi seçin](#choosing-your-os-at-boot).

Başlamadan önce kaybetmeyi göze alamayacağınız her şeyi yedekleyin. Bölümleri yeniden boyutlandırmak rutin bir iştir, ancak yine de sürücünüz üzerinde yapılan bir ameliyattır.

## BitLocker

BitLocker, Windows'un disk şifrelemesidir ve disk hâlâ BitLocker kullanıyorsa Omarchy kurulum programı durur. Bu yüzden önce kapatın:

1. Windows'ta, o diskteki her sürücü için **Control Panel > BitLocker Drive Encryption** bölümünden BitLocker'ı kapatın veya **Settings > Privacy & security > Device encryption** seçeneğini kapatın.
2. Birimi küçültmeden önce şifre çözme işleminin tamamlanmasını bekleyin.

BitLocker'ı askıya almak burada yeterli değildir. (Askıya almak, [Secure Boot kurulumu](49-security.md#windows-and-bitlocker) öncesinde yaptığınız şeydir; o farklı bir iştir.)

![Device encryption kapatılmış Windows Settings](images/dual-boot-7.webp)

## Windows'ta Alan Açma

1. Start menüsüne `disk management` yazın ve **Create and format hard disk partitions** seçeneğini belirleyin.

   ![Windows Start menüsünde "disk management" araması](images/dual-boot-1.webp)

2. Windows bölümüne sağ tıklayın ve **Shrink Volume** seçeneğini belirleyin.

   ![Disk Management içinde C: bölümüne sağ tıklanması ve Shrink Volume seçeneğinin seçilmesi](images/dual-boot-2.webp)

3. Birimi küçültmek istediğiniz miktarı girin. Bu, önyükleme bölümü de dahil olmak üzere gelecekteki Omarchy kurulumunuzun boyutu olacaktır.

   ![Küçültme miktarı olarak 51200 MB girilmiş Shrink iletişim kutusu](images/dual-boot-3.webp)

İşiniz bittiğinde buna benzer bir şey görmelisiniz; bu örnekte 50GB'lık bölüm, Omarchy'nin kurulacağı yerdir.

![C: bölümünden sonra 50 GB ayrılmamış alan gösteren Disk Management](images/dual-boot-4.webp)

## Omarchy'yi Kurma

Omarchy USB belleğini önyükleyin ve [Installing Omarchy](02-getting-started.md) bölümünde anlatıldığı gibi kurulum programını çalıştırın. Tek fark, diskinizi seçtikten sonra gelir: size **Free space install** seçeneği sunulur. Kurulum programının tüm diski silmesini önlemek için bu seçeneği belirleyin.

!["Free space install (alongside existing data)" seçeneği seçilmiş kurulum programı](images/dual-boot-5.webp)

Her şeyin doğru göründüğünü onaylayın ve kurulumun normal şekilde tamamlanmasını bekleyin.

![Kurulum programının, Omarchy'nin 50 GB boş alana kurulmasını onaylamanızı istemesi](images/dual-boot-6.webp)

## Açılışta işletim sisteminizi seçme

Omarchy ile Windows arasında nasıl seçim yapacağınız, işletim sistemini başlatan küçük program olan bootloader'ınıza bağlıdır. Hangisine sahip olduğunuzu görmek için `omarchy boot backend` komutunu çalıştırın:

| Şunu yazdırır | Windows'a nasıl ulaşırsınız |
| --- | --- |
| `systemd-boot` | Windows, önyükleme menüsünde kendiliğinden görünür. Menü görünmezse, bilgisayar başlarken `Space` tuşunu basılı tutun. Windows listede yoksa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin. |
| `limine` | Windows'u menüye eklemek için `limine-scan` komutunu çalıştırın. Menüyü açmak için Limine başlar başlamaz herhangi bir tuşa basın. |

## BitLocker'ı tekrar açma

BitLocker'ı daha sonra tekrar açarsanız, Windows'u Omarchy'nin önyükleme menüsünden değil, bilgisayarınızın kendi önyükleme menüsünden başlatın. Omarchy'nin menüsünden başlatıldığında Windows, BitLocker kurtarma anahtarını ister.

Daha sonra Secure Boot kurulumu yaparsanız, bunu yapmadan önce [BitLocker'ı askıya alın](49-security.md#windows-and-bitlocker).

## Windows'u Yeniden Kurma

Bu bilgisayar Windows ile birlikte geldiyse, ürün anahtarı firmware içinde saklanır. Bu makinede Windows'u yeniden kurmanız gerekirse yeniden etkinleştirebilmeniz için anahtarı yazdırmak üzere `omarchy windows key` komutunu çalıştırın.
