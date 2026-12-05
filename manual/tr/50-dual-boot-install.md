# Çift Önyükleme Kurulumu

Omarchy'yi Windows veya diğer kurulumların yanına tek bir bölüme kurabilirsiniz.

Bu kurulum yöntemi bölümü yine de LUKS ile şifreler, bu yüzden temelde tam disk kurulumundan farksızdır ve yalnızca diskte boş alan olmasını gerektirir.

## Windows'ta Yer Açma

Windows'un yanına kurmak için başlat menüsüne `disk management` yazın ve **Sabit disk bölümleri oluştur ve biçimlendir** seçeneğini seçin.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows BitLocker kullanıyorsa, önce [kapatın](#bitlocker). Ardından bölüme sağ tıklayın ve **Birimi Küçült** seçeneğini seçin.

![dual-boot-2](images/dual-boot-2.webp)

 Birimi ne kadar küçültmek istediğinizi girin. Bunun, önyükleme bölümü dahil olmak üzere gelecekteki Omarchy kurulumunuzun boyutu olacağını unutmayın.

 ![dual-boot-3](images/dual-boot-3.webp)

İşiniz bittiğinde, bu örnekte Omarchy'yi kuracağımız 50GB'lik bölümün olduğu buna benzer bir şey görmelisiniz.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy'yi Kurma

Omarchy için kurulum süreci temelde normaldekiyle aynıdır. Diskinizi seçtikten sonra size **Boş alana kurulum** seçeneği sunulacak. Tam diski silmeyi önlemek için o seçeneği seçin.

 ![dual-boot-5](images/dual-boot-5.webp)

Her şeyin iyi göründüğünü onaylayın ve kurulumun normal şekilde bitmesini bekleyin.
 ![dual-boot-6](images/dual-boot-6.webp)

## Önyükleme sırasında işletim sisteminizi seçme

Hangi önyükleme menüsüne sahip olduğunuzu görmek için `omarchy-boot-backend` çalıştırın:

- **`systemd-boot`:** Windows menüde kendiliğinden görünür. Menü görünmezse, bilgisayar başlarken `Space` tuşunu basılı tutun. Windows listelenmiyorsa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin.
- **`limine`:** Windows'u menüye eklemek için `limine-scan` çalıştırın. Menüyü açmak için Limine başlar başlamaz herhangi bir tuşa basın.

## BitLocker

Kurulum programı, disk hâlâ BitLocker kullanıyorsa durur. Windows'ta, o diskteki her sürücü için **Denetim Masası > BitLocker Sürücü Şifrelemesi** bölümünden BitLocker'ı kapatın veya **Ayarlar > Gizlilik ve güvenlik > Cihaz şifrelemesi** seçeneğini kapatın. Birimi küçültmeden önce şifre çözme işleminin bitmesini bekleyin. BitLocker'ı askıya almak yeterli değildir.

 ![dual-boot-7](images/dual-boot-7.webp)

BitLocker'ı daha sonra tekrar açarsanız, Windows'u Omarchy'ninkinden değil, bilgisayarınızın kendi önyükleme menüsünden başlatın. Omarchy'nin menüsünden başlatıldığında, Windows BitLocker kurtarma anahtarını ister. Ayrıca Secure Boot'u kurmadan önce [BitLocker'ı askıya alın](48-security.md#windows-and-bitlocker).

## Windows'u Yeniden Kurma

Bu bilgisayar Windows ile geldiyse, ürün anahtarı donanım yazılımında saklanır. Yazdırılması için `omarchy windows key` çalıştırın, böylece Windows'u bu makineye bir gün yeniden kurarsanız tekrar etkinleştirebilirsiniz.
