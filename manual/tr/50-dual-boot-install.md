# Çift Önyüklemeli Kurulum

Omarchy'yi Windows'un veya diğer kurulumların yanına tek bir bölüme kurabilirsiniz.

Bu kurulum yöntemi varsayılan olarak bölüm için hâlâ LUKS şifrelemesiyle gelir, bu yüzden aslında tam sürücü kurulumundan farkı yoktur ve yalnızca diskte kullanılabilir boş alan olmasını gerektirir.

## Windows'ta Yer Açma

Windows'un yanına kurmak için başlat menüsüne `disk management` yazın ve **Create and format hard disk partitions** seçeneğini seçin.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows BitLocker kullanıyorsa, önce [kapatın](#bitlocker). Ardından bölüme sağ tıklayın ve **Shrink Volume** seçeneğini seçin.

![dual-boot-2](images/dual-boot-2.webp)

 Birimi ne kadar küçültmek istediğinizi girin. Bunun, önyükleme bölümü dahil olmak üzere gelecekteki Omarchy kurulumunuzun boyutu olacağını unutmayın.

 ![dual-boot-3](images/dual-boot-3.webp)

Bitirdiğinizde, bu örnekte Omarchy'yi kuracağımız yer olan 50GB'lik bölüme benzer bir şey görmelisiniz.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy'yi Kurma

Omarchy için kurulum süreci aslında normaldekiyle aynıdır. Diskinizi seçtikten sonra size **Free space install** seçeneği sunulacaktır. Tam diskin silinmesini önlemek için bu seçeneği seçin.

 ![dual-boot-5](images/dual-boot-5.webp)

Her şeyin iyi göründüğünü onaylayın ve kurulumun normal şekilde bitmesini bekleyin.
 ![dual-boot-6](images/dual-boot-6.webp)

## Önyükleme sırasında işletim sisteminizi seçme

Hangi önyükleme menüsüne sahip olduğunuzu görmek için `omarchy-boot-backend` komutunu çalıştırın:

- **`systemd-boot`:** Windows menüde kendiliğinden görünür. Menü görünmezse, bilgisayar başlarken `Space` tuşunu basılı tutun. Windows listelenmiyorsa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin.
- **`limine`:** Windows'u menüye eklemek için `limine-scan` komutunu çalıştırın. Menüyü açmak için Limine başlar başlamaz herhangi bir tuşa basın.

## BitLocker

Disk hâlâ BitLocker kullanıyorsa kurulum programı durur. Windows'ta, o diskteki her sürücü için **Control Panel > BitLocker Drive Encryption** bölümünden BitLocker'ı kapatın veya **Settings > Privacy & security > Device encryption** seçeneğini kapatın. Birimi küçültmeden önce şifre çözme işleminin bitmesini bekleyin. BitLocker'ı askıya almak yeterli değildir.

 ![dual-boot-7](images/dual-boot-7.webp)

BitLocker'ı daha sonra tekrar açarsanız, Secure Boot'u kurmadan önce [askıya alın](48-security.md#windows-and-bitlocker).

## Windows'u Yeniden Kurma

Bu bilgisayar Windows ile geldiyse, ürün anahtarı ürün yazılımında saklanır. Yazdırmak için `omarchy windows key` komutunu çalıştırın, böylece Windows'u bu makineye bir gün yeniden kurarsanız tekrar etkinleştirebilirsiniz.
