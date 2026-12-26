# Windows ile Çift Önyükleme

Omarchy'yi Windows'un (veya başka bir işletim sisteminin) yanına aynı sürücüye kurabilir ve bilgisayar başladığında aralarında seçim yapabilirsiniz. Omarchy'nin yalnızca ayrılmamış alana ihtiyacı var; bu alanı Windows'u küçülterek oluşturursunuz. Omarchy tarafı, tam sürücü kurulumunda olduğu gibi, standart Linux disk şifrelemesi olan LUKS ile şifrelenir.

İşin tamamı dört adımdan oluşuyor:

1. Windows'ta açıksa [BitLocker](#bitlocker)'ı kapatın.
2. Windows bölümünü küçülterek [alan açın](#making-space-on-windows).
3. [Omarchy'yi kurun](#installing-omarchy) boş alana.
4. Önyükleme sırasında [işletim sisteminizi seçin](#choosing-your-os-at-boot).

Başlamadan önce kaybetmeyi göze alamayacağınız her şeyi yedekleyin. Bölümleri yeniden boyutlandırmak rutin bir iş, ama yine de sürücünüzde yapılan bir ameliyat.

## BitLocker

BitLocker, Windows'un disk şifrelemesidir ve disk hâlâ onu kullanıyorsa Omarchy kurucusu durur. Bu yüzden önce onu kapatın:

1. Windows'ta, o diskteki her sürücü için **Control Panel > BitLocker Drive Encryption** bölümünden BitLocker'ı kapatın veya **Settings > Privacy & security > Device encryption** seçeneğini kapatın.
2. Birimi küçültmeden önce şifre çözme işleminin bitmesini bekleyin.

BitLocker'ı askıya almak burada yeterli değil. (Askıya almak, [Secure Boot kurulumundan](49-security.md#windows-and-bitlocker) önce yaptığınız şeydir; o farklı bir iştir.)

![Cihaz şifrelemesi kapatılmış Windows Ayarları](images/dual-boot-7.webp)

## Windows'ta Alan Açma

1. Başlat menüsüne `disk management` yazın ve **Create and format hard disk partitions** seçeneğini belirleyin.

![Windows başlat menüsünde "disk management" araması](images/dual-boot-1.webp)

2. Windows bölümüne sağ tıklayın ve **Shrink Volume** seçeneğini belirleyin.

![Disk Management'ta C: bölümüne sağ tıklanması ve Shrink Volume seçeneğinin seçilmesi](images/dual-boot-2.webp)

3. Birimi küçültmek istediğiniz miktarı girin. Bu, önyükleme bölümü de dahil olmak üzere gelecekteki Omarchy kurulumunuzun boyutu olacak.

![Küçültülecek miktar olarak 51200 MB girilmiş Shrink iletişim kutusu](images/dual-boot-3.webp)

Bitirdiğinizde, bu örnekte 50GB'lik bölümün Omarchy'nin kurulacağı yer olduğu, buna benzer bir şey görmelisiniz.

![C: bölümünden sonra 50 GB ayrılmamış alan gösteren Disk Management](images/dual-boot-4.webp)

## Omarchy'yi Kurma

Omarchy USB belleğini başlatın ve [Omarchy'yi Kurma](02-getting-started.md) bölümündeki gibi kurucudan geçin. Tek fark, diskinizi seçtikten sonra ortaya çıkıyor: size **Free space install** seçeneği sunuluyor. Kurucunun tüm diski silmesini engellemek için onu seçin.

!["Free space install (alongside existing data)" seçili kurucu](images/dual-boot-5.webp)

Her şeyin iyi göründüğünü onaylayın ve kurulumun normal şekilde bitmesini bekleyin.

![Kurucunun Omarchy'yi 50 GB boş alana kurmak için onay istemesi](images/dual-boot-6.webp)

## Önyükleme Sırasında İşletim Sisteminizi Seçme

Omarchy ile Windows arasında nasıl seçim yapacağınız, işletim sistemini başlatan küçük program olan önyükleyicinize bağlıdır. Hangisine sahip olduğunuzu görmek için `omarchy boot backend` komutunu çalıştırın:

| Yazdırdığı | Windows'a nasıl geçilir |
| --- | --- |
| `systemd-boot` | Windows önyükleme menüsünde kendiliğinden görünür. Menü görünmezse, bilgisayar başlarken `Space` tuşunu basılı tutun. Windows listelenmemişse, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin. |
| `limine` | Windows'u menüye eklemek için `limine-scan` komutunu çalıştırın. Menüyü açmak için Limine başlar başlamaz herhangi bir tuşa basın. |

## BitLocker'ı Tekrar Açma

BitLocker'ı daha sonra tekrar açarsanız, Windows'u Omarchy'nin menüsünden değil, bilgisayarınızın kendi önyükleme menüsünden başlatın. Omarchy'nin menüsünden başlatıldığında Windows, BitLocker kurtarma anahtarını ister.

Ve daha sonra Secure Boot kurarsanız, bunu yapmadan önce [BitLocker'ı askıya alın](49-security.md#windows-and-bitlocker).

## Windows'u Yeniden Kurma

Bu bilgisayar Windows ile geldiyse, ürün anahtarı ürün yazılımında saklanır. Onu yazdırmak için `omarchy windows key` komutunu çalıştırın; böylece Windows'u bu makineye bir daha kurarsanız tekrar etkinleştirebilirsiniz.
