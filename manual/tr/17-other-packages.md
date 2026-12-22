# Yazılım Kurma ve Kaldırma

Omarchy, Arch üzerine kuruludur ve Arch'te paketlenmiş, kurulmaya hazır inanılmaz bir yazılım zenginliği vardır. İki kaynak vardır: resmi Arch depoları ve topluluğun neredeyse diğer her şeyi paketlediği Arch User Repository (AUR).

Her şey Omarchy menüsünden (`Super + Space`) geçer:

| Yapmak istediğin | Menü | Terminal |
| --- | --- | --- |
| Resmi bir paket kurmak | _Kur > Paket_ | `omarchy pkg add [package]` |
| AUR'dan kurmak | _Kur > AUR_ | |
| Bir paket kaldırmak | _Kaldır > Paket_ | `omarchy pkg drop [package]` |

Her menü girdisi bir paket listesi açar ve yazdıkça bulanık filtreleme yapar. Uygulamalar ızgarasında görebildiğin bir uygulamayı kaldırmak için daha hızlı bir yol vardır: bkz. [bir uygulamayı kaldırma](#uninstalling-an-app). Bir paketi kaldırmak, onun kurduğu sistem genelindeki yapılandırma dosyalarını ve başka hiçbir paketin ihtiyaç duymadığı, otomatik olarak kurulmuş bağımlılıkları da kaldırır. Ev dizinindeki, ona ait kendi ayarların kalır.

AUR'un Arch ekibi tarafından denetlenmediğini unutma. RubyGems ya da npm gibidir. Herkes yükleyebilir.

_Kur_ menüsünde ayrıca yaygın tercihler için, Omarchy'ye uyacak şekilde ayarlanmış tek tıkla kurulum araçları vardır: bkz. [tarayıcılar](18-browsers.md), [geliştirme araçları](31-development-tools.md), [AI](32-ai.md), [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md), [web uygulamaları](19-web-apps.md) ve [oyun](23-gaming.md). Omarchy ile birlikte gelen yazılımları temizlemek için bkz. [SSS](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy, Flatpak'i kutudan çıktığı haliyle kurmaz, çünkü neredeyse her şey zaten bir Arch ya da AUR paketidir ve bunlar sistemin geri kalanıyla aynı güncelleme tarafından güncel tutulur. Ama bazı uygulamalar yalnızca Flatpak olarak gelir ve onu eklemek tek komut sürer:

```
omarchy install flatpak
```

Bundan sonra `flatpak install` her yerde olduğu gibi çalışır ve uygulamalar Omarchy menüsünde ve uygulamalar ızgarasında diğer her şeyin yanında görünür. Omarchy'nin kendi güncellemeleri bunlara dokunmaz, bu yüzden arada bir `flatpak update` komutunu kendin çalıştır. _Kur > Oyun_ altındaki NVIDIA GeForce NOW, Flatpak olarak gelir ve bunu senin için kurar.

## AppImages

AppImage, tüm uygulamayı içeren tek bir dosyadır. Kurulacak hiçbir şey yoktur: çalıştırılabilir yap ve çalıştır.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

FUSE hakkında şikayet ederse, `--appimage-extract-and-run` ekleyerek çalıştır ya da eksik olduğu parçayı `omarchy pkg add fuse2` ile kur.

Omarchy menüsünde ya da uygulamalar ızgarasında olmayacaktır ve kendini ya günceller ya da hiç güncellemez. Aynı uygulama AUR'da varsa, bu genellikle daha iyi yoldur.

## Bir Uygulamayı Kaldırma

Bir uygulamayı kaldırmanın en hızlı yolu uygulamalar ızgarasındandır (`Super + Alt + Space`): uygulamaya sağ tıkla ya da seçip `Delete` tuşuna bas. Bu, uygulama bir paketten, bir Flatpak'ten gelmiş ya da [web uygulamalarından](19-web-apps.md) biri olmuş fark etmeksizin çalışır.

_Kur_ menüsünden kurduğun şeylerin çoğunun _Kaldır_ altında eşleşen bir girdisi vardır ve geri kalan her şeyi _Kaldır > Paket_ halleder.
