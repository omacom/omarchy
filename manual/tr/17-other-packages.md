# Yazılım Kurma ve Kaldırma

Omarchy, Arch üzerine kuruludur; Arch'ta kurulmaya hazır paketlenmiş inanılmaz zenginlikte yazılım vardır. İki kaynak vardır: resmi Arch depoları ve topluluğun geri kalan neredeyse her şeyi paketlediği Arch User Repository (AUR).

Her şey Omarchy menüsünden (`Super + Space`) geçer:

| İstediğin | Menü | Terminal |
| --- | --- | --- |
| Resmi bir paket kurmak | _Install > Package_ | `omarchy pkg add [package]` |
| AUR'den kurmak | _Install > AUR_ | |
| Bir paket kaldırmak | _Remove > Package_ | `omarchy pkg drop [package]` |

Her menü öğesi bir paket listesi açar ve sen yazarken bulanık filtreleme yapar. Uygulamalar ızgarasında görebildiğin bir uygulamayı kaldırmanın daha hızlı bir yolu var: bkz. [bir uygulamayı kaldırma](#uninstalling-an-app). Bir paketi kaldırmak, onun kurduğu sistem genelindeki yapılandırma dosyalarını ve başka hiçbir paketin ihtiyaç duymadığı, otomatik kurulmuş bağımlılıkları da kaldırır. Ev dizinindeki, ona ait kendi ayarların kalır.

Sadece AUR'nin Arch ekibi tarafından denetlenmediğini unutma. RubyGems ya da npm gibidir. Herkes yükleyebilir.

_Install_ menüsünde ayrıca yaygın seçimler için Omarchy'ye uyacak şekilde ayarlanmış tek tıkla kurulumlar da vardır: bkz. [tarayıcılar](18-browsers.md), [geliştirme araçları](31-development-tools.md), [AI](32-ai.md), [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md), [web uygulamaları](19-web-apps.md) ve [oyun](23-gaming.md). Omarchy ile birlikte gelen yazılımları temizlemek için bkz. [SSS](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy, Flatpak'i kutudan çıkar çıkmaz kurmaz, çünkü neredeyse her şey zaten bir Arch ya da AUR paketidir ve bunlar sistemin geri kalanıyla aynı güncellemeyle güncel tutulur. Ama bazı uygulamalar yalnızca Flatpak olarak gelir ve onu eklemek tek komut sürer:

```
omarchy install flatpak
```

Bundan sonra, `flatpak install` her yerde olduğu gibi çalışır ve uygulamalar Omarchy menüsünde ve uygulamalar ızgarasında diğer her şeyin yanında görünür. Omarchy'nin kendi güncellemeleri bunlara dokunmaz, bu yüzden ara sıra kendin `flatpak update` çalıştır. NVIDIA GeForce NOW, _Install > Gaming_ altında, Flatpak olarak gelir ve bunu senin için kurar.

## AppImages

Bir AppImage, uygulamanın tamamı olan tek bir dosyadır. Kurulacak hiçbir şey yoktur: çalıştırılabilir yap ve çalıştır.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

FUSE hakkında şikayet ederse, `--appimage-extract-and-run` eklenmiş olarak çalıştır ya da eksik olduğu parçayı `omarchy pkg add fuse2` ile kur.

Omarchy menüsünde ya da uygulamalar ızgarasında olmayacaktır ve kendini ya günceller ya da hiç güncellemez. Aynı uygulama AUR'de varsa, genellikle daha iyi yol odur.

## Bir Uygulamayı Kaldırma

Bir uygulamayı kaldırmanın en hızlı yolu uygulamalar ızgarasındandır (`Super + Alt + Space`): uygulamaya sağ tıkla ya da onu seçip `Delete` tuşuna bas. Bu, bir paketten mi, bir Flatpak'ten mi geldiği ya da [web uygulamalarından](19-web-apps.md) biri olup olmadığı fark etmeksizin çalışır.

_Install_ menüsünden kurduğun şeylerin çoğunun _Remove_ altında eşleşen bir öğesi vardır ve _Remove > Package_ geri kalan her şeyi halleder. Bir uygulamayı kaldırmak parolanı ister ve gittiğinde sana söyler.
