# SSS

İnsanların ilk haftalarında sorduğu soruların kısa cevapları, hikâyenin tamamını anlatan bölüme bir bağlantıyla birlikte. Bir şey bilinmiyor değil de bozuksa, bkz. [Sorun Giderme](50-troubleshooting.md).

## İlk gün

### Menüyü nasıl açarım veya bir uygulamayı nasıl başlatırım?

`Super + Space` tuşlarına basın. Bu, aynı zamanda uygulama başlatıcısı olan Omarchy menüsünü açar: bir uygulamanın adını yazmaya başlayın ve `Enter` tuşuna basın. `Super + Alt + Space` tüm uygulamaları bir ızgara olarak gösterir. Bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Bir pencereyi nasıl kapatırım?

`Super + W`. Taşıma, yeniden boyutlandırma ve geri kalanı için bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Tüm kısayolları nasıl görebilirim?

`Super + K` başlıca kısayolların tümünü ekranda gösterir. Tam başvuru için bkz. [kısayollar](10-hotkeys.md).

### Bir uygulamayı nasıl kurarım?

Omarchy menüsünde _Kur > Paket_ seçeneğini seçin ve adını yazın. Orada yoksa _Kur > AUR_ seçeneğini deneyin. Bkz. [yazılım kurma ve kaldırma](17-other-packages.md).

### Tüm ekstra yazılımlardan nasıl kurtulurum?

Obsidian veya LibreOffice gibi programları ya da önceden kurulu diğer şeylerden herhangi birini istemiyorsanız, bunları çok kolay kaldırabilirsiniz:

- **Tek seferde bir paket:** kurulu her paketi görmek için _Kaldır > Paket_ seçeneğini çalıştırın. Kaldırmak istediklerinizi `Tab` ile seçin, ardından seçtiklerinizin tümünü `Return` ile kaldırın.
- **Web uygulamaları:** istemediğiniz önceden kurulu web uygulamalarından herhangi birini kaldırmak için _Kaldır > Web Uygulaması_ seçeneğini kullanın.
- **Her şey birden:** önceden kurulu tüm ekstraları (web uygulamaları, TUI'ler ve isteğe bağlı uygulamalar) tek seferde süpürmek için _Kaldır > Önceden Kurulanlar_ seçeneğini çalıştırın. Onları başlatan kısayollar da onlarla birlikte ortadan kalkar, böylece _Kurulum > Klavye > Tuş Atamaları_ altında kendinizinkilerle doldurabileceğiniz temiz bir tuş atamaları sayfasına sahip olursunuz.

### Ters giden bir güncellemeyi nasıl geri alırım?

Omarchy'nin güncelleme öncesinde aldığı anlık görüntüye geri önyükleme yapın. Bkz. [sistem anlık görüntüleri](48-system-snapshots.md).

### Parolamı nasıl değiştiririm?

Omarchy menüsündeki _Güncelle > Parola_, oturum açma parolanızı ve disk parolasını birlikte değiştirir. Bkz. [güvenlik](49-security.md#changing-your-passwords).

### Omarchy'yi Windows'un yanında nasıl çalıştırırım?

Bkz. [Windows ile çift önyükleme](04-dual-boot-install.md). Windows'u bunun yerine Omarchy'nin içinde çalıştırmak için bkz. [Windows VM](24-windows-vm.md).

## Klavye, saat ve bölge

### Klavye düzenleri arasında nasıl geçiş yaparım?

Omarchy menüsünde _Kurulum > Klavye > Düzenler_ altında istediğiniz düzenleri seçin, ardından bunlar arasında geçiş yapmak için `Super + I` tuşlarına, geri gitmek için `Super + Shift + I` tuşlarına basın. Birden fazla düzeniniz olduğunda üst çubuk geçerli düzeninizi gösterir ve geçiş yapmak için üzerine de tıklayabilirsiniz. Bkz. [Klavye, Fare, Dokunmatik Yüzey](35-keyboard-mouse-trackpad.md).

### Saat biçimini 12 saatlik biçime nasıl değiştiririm?

12 saatlik biçimler de dahil olmak üzere yaygın biçimler arasında geçiş yapmak için üst çubuktaki saate sağ tıklayın. Biçimi doğrudan da ayarlayabilirsiniz:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu, Pazar 10:55 AM şeklinde görüntülenecektir.

### Saat dilimimi nasıl değiştiririm?

Omarchy menüsünde _Kurulum > Bölge > Saat Dilimi_ seçeneğini çalıştırın ve listeden seçim yapın. Saat dilimi doğruysa ama saatin kendisi kaymışsa, _Güncelle > Saat_ zaman senkronizasyonunu sizin için yeniden başlatır.

## Ağ ve diskler

### DNS'imi nasıl değiştiririm, Wi-Fi'ımı nasıl paylaşırım veya bağlantı hızımı nasıl kontrol ederim?

DNS, _Kurulum > Ağ > DNS_ altındadır, _Kurulum > Ağ > QR Code_ bir telefonun Wi-Fi'ınıza katılmak için tarayabileceği bir kod gösterir ve _Tetikle > Hız Testi > Ağ_ bağlantınızı ölçer. Bkz. [ağ](36-networking.md).

### Diskimin ne kadar hızlı olduğunu nasıl kontrol ederim?

_Tetikle > Hız Testi > Disk_, sürücünüzdeki canlı okuma ve yazma hızını ölçer, ya da terminalden `omarchy disk speedtest` komutunu kullanın.

## Yazıcılar ve ekranlar

### Bir yazıcıyı nasıl eklerim?

Yazdırma kutudan çıkar çıkmaz kuruludur ve çalışır, ancak ağdaki yazıcılar kendiliğinden görünmez, bu yüzden her birini kendiniz eklersiniz:

1. Uygulamalar ızgarasından (`Super + Alt + Space`) _Print Settings_ uygulamasını açın.
2. _Add_ seçeneğini seçin ve araması için bir an verin. USB üzerinden takılmış bir yazıcı ve çoğu ağ yazıcısı sizin için bulunur.
3. Sizinki listede değilse, _Network Printer > Internet Printing Protocol (ipp)_ seçeneğini seçin ve adresini girin. Yazıcının kendi ekranı veya web sayfası size bunun ne olduğunu söyleyecektir, genellikle `ipp/print` kuyruğuyla birlikte `192.168.1.50` gibi bir şeydir.
4. _Forward_ seçeneğini seçin ve bir sürücü seçin. Modern bir yazıcı en iyi sürücüsüz _IPP Everywhere_ profiliyle çalışır, daha eski bir yazıcı ise modelin kendi sürücüsünü ister.

Hangi yazıcıya uygulamalarınızın ilk önce ulaşacağını seçmek için bir yazıcıya sağ tıklayın ve _Set as Default_ seçeneğini seçin; kâğıt boyutunu, çift taraflı yazdırmayı ve kaliteyi ayarlamak için de _Properties_ seçeneğini seçin.

Bir PDF dosyasına yazdırmak, hiç yazıcı olmadan da çalışır.

### Apple Studio Display'imde hoparlörleri + web kamerasını nasıl çalıştırırım?

USB-C'yi takmanızın her şeyi çalıştırması gerektiğini düşünürsünüz, ama ne yazık ki durum böyle değil. Güvenilir şekilde çalışmasını sağlamak için bulduğum çözüm, [WJESOG DisplayPort + USB-A => USB-C kablosunu](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) kullanmaktır. O zaman hoparlörler ve web kamerası sorunsuz çalışır.

Apple ekranları (hem Studio hem de XDR) için parlaklık denetimi, normal klavye parlaklık tuşlarında yerleşik olarak bulunur. Bkz. [monitörler](34-monitors.md#apple-displays).

## Dosyalar

### Ekran görüntülerinin veya ekran kayıtlarının kaydedildiği yeri nasıl değiştiririm?

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` konumuna gider. Başka bir dizin kullanmak için bunu `~/.config/uwsm/env.d/` altındaki bir dosyaya (örneğin `~/.config/uwsm/env.d/capture`) ekleyin:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Aynısını ekran kayıtları için `OMARCHY_SCREENRECORD_DIR` kullanarak da yapabilirsiniz.

Ekran görüntüsü aracı Omasnap, ekran görüntüsü dizinini otomatik olarak oluşturur. Ekran kaydı dizinini kendiniz oluşturun, ardından her iki değişikliğin de etkili olması için Omarchy'yi yeniden başlatın.
