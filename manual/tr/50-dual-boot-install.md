# Çift Önyükleme ile Kurulum

Omarchy'yi Windows veya diğer kurulumların yanına tek bir bölüme kurabilirsiniz.

Bu kurulum yöntemi varsayılan olarak bölüm için hâlâ LUKS şifrelemesiyle gelir, bu yüzden aslında tam disk kurulumundan farksızdır ve yalnızca diskte boş alan bulunmasını gerektirir.

## Windows'ta Yer Açma

Windows'un yanına kurmak için başlat menüsüne `disk management` yazın ve **Sabit disk bölümleri oluştur ve biçimlendir** seçeneğini seçin.

 ![dual-boot-1](images/dual-boot-1.webp)

Uygun bölümü bulun, sağ tıklayın ve **Birimi Küçült** seçeneğini seçin.

![dual-boot-2](images/dual-boot-2.webp)

 Birimi ne kadar küçültmek istediğinizi girin. Bunun, önyükleme bölümü dahil olmak üzere gelecekteki Omarchy kurulumunuzun boyutu olacağını unutmayın.

 ![dual-boot-3](images/dual-boot-3.webp)

İşiniz bittiğinde buna benzer bir şey görmelisiniz; bu örnekte 50GB'lık bölüm Omarchy'yi kuracağımız yerdir.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy'yi Kurma

Omarchy kurulum süreci aslında normal kurulumla aynıdır. Diskinizi seçtikten sonra size **Boş alana kurulum** seçeneği sunulacaktır. Tam diskin silinmesini önlemek için bu seçeneği seçin.

 ![dual-boot-5](images/dual-boot-5.webp)

Her şeyin doğru göründüğünü onaylayın ve kurulumun normal şekilde bitmesini bekleyin.
 ![dual-boot-6](images/dual-boot-6.webp)

## Diğer Kurulumları Önyükleyiciye Ekleme

Omarchy kurulumunuzu bitirdiğinizde, artık varsayılan önyükleyicinin Limine olduğunu fark edeceksiniz. Bununla birlikte, Windows gibi diğer kurulumlarınız için de Limine'a seçenekler ekleyebilirsiniz.

Diğer işletim sistemlerini eklemek için `limine-scan` komutunu çalıştırın ve istediğiniz girdileri Limine yapılandırmanıza eklemek için istemleri izleyin. Önyükleme menüsü varsayılan olarak gizli kalır ve bir saniye sonra Omarchy'yi başlatır. Windows'u veya başka bir girdiyi seçmek için Limine başlar başlamaz herhangi bir tuşa basın; menü göründüğünde bir girdi seçmek için ok tuşlarını kullanın ve Enter tuşuna basın. Siz bir tuşa basmadan Omarchy başlarsa, yeniden başlatıp tekrar deneyin.

## Bitlocker

Bu kurulum yönteminin Bitlocker ile uyumlu olmadığını unutmayın, çünkü Bitlocker yalnızca bölümü değil, tüm diski şifreler. Bitlocker'ın etkin olduğunu belirten bir hatayla karşılaşırsanız, Windows'u başlatın, **Ayarlar -> Gizlilik ve güvenlik -> Cihaz şifrelemesi** bölümüne gidin ve Bitlocker'ı kapatın. Diskin şifresinin çözülmesi biraz zaman alabilir.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows'u Yeniden Kurma

Bu bilgisayar Windows ile birlikte geldiyse, ürün anahtarı ürün yazılımında saklanır. Anahtarı yazdırmak için `omarchy windows key` komutunu çalıştırın; böylece Windows'u bu makineye yeniden kurarsanız tekrar etkinleştirebilirsiniz.
