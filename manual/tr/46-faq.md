# SSS

### Klavye düzenleri arasında nasıl geçiş yaparım?

Omarchy menüsünde _Kurulum > Klavye > Klavye Girişleri_ altında istediğiniz düzenleri seçin, ardından aralarında geçiş yapmak için `Super + I` tuşlarına, geriye gitmek için `Super + Shift + I` tuşlarına basın. Birden fazla düzeniniz olduğunda çubuk geçerli düzeninizi gösterir ve tıklayarak da geçiş yapabilirsiniz. Daha fazlası için [Klavye, Fare, İzleme Paneli](34-keyboard-mouse-trackpad.md) bölümüne bakın.

### Saat biçimini 12 saat olarak nasıl değiştiririm?

12 saat biçimleri de dahil olmak üzere yaygın biçimler arasında geçiş yapmak için çubuktaki saate sağ tıklayın. Biçimi doğrudan da ayarlayabilirsiniz:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu, Pazar 10:55 AM olarak görüntülenir.

### Saat dilimimi nasıl değiştiririm?

Omarchy menüsünde _Kurulum > Bölge > Saat Dilimi_ öğesini çalıştırın ve listeden seçin. Saat dilimi doğru ama saatin kendisi kaymışsa, _Güncelle > Saat_ saat senkronizasyonunu sizin için yeniden başlatır.

### DNS'imi nasıl değiştiririm, Wi-Fi'ımı nasıl paylaşırım veya bağlantı hızımı nasıl kontrol ederim?

Bunların hepsi [ağ bağlantısı](35-networking.md) bölümünde yer alır.

### Diskimin ne kadar hızlı olduğunu nasıl kontrol ederim?

_Tetikleyici > Hız Testi > Disk Hız Testi_ sürücünüzde canlı okuma ve yazma hızını ölçer, ya da terminalden `omarchy disk speedtest`.

### Yazıcı nasıl eklerim?

Yazdırma kutudan çıkar çıkmaz kuruludur ve çalışır; her yazıcıyı uygulama başlatıcıdaki (`Super + Alt + Space`) _Yazdırma Ayarları_ bölümünden kendiniz eklersiniz.

_Ekle_ öğesini seçin ve araması için biraz zaman tanıyın: USB üzerinden bağlanmış bir yazıcı ve çoğu ağ yazıcısı sizin için bulunur. Sizinki listede yoksa, _Ağ Yazıcısı > Internet Printing Protocol (ipp)_ öğesini seçin ve adresini girin — yazıcının kendi ekranı veya web sayfası bunun ne olduğunu size söyler; genellikle kuyruğu `ipp/print` olan `192.168.1.50` gibi bir şeydir. Ardından _İleri_ bir sürücü sunar; burada modern bir yazıcı sürücüsüz _IPP Everywhere_ profiliyle en iyi şekilde çalışır, daha eski bir yazıcı ise modelin kendi sürücüsünü ister.

Bir yazıcıya sağ tıklayın ve uygulamalarınızın önce hangisine ulaşacağını seçmek için _Varsayılan Olarak Ayarla_ öğesini, kağıt boyutu, çift taraflı ve kaliteyi ayarlamak için _Özellikler_ öğesini seçin.

Ağdaki yazıcıların eklenmeden göründüğü otomatik keşif, yeniden çalışılırken geçici olarak kapatıldı; bu yüzden yukarıdaki ilk adım otomatik değil sizin adımınızdır. Herhangi bir yazıcı olmadan bir PDF dosyasına yazdırmak çalışır.

### Ekran görüntülerinin veya ekran kayıtlarının kaydedildiği yeri nasıl değiştiririm?

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` konumuna gider. Başka bir dizin kullanmak için, `~/.config/uwsm/env.d/` altında bir dosyaya (örneğin `~/.config/uwsm/env.d/capture`) şunu ekleyin:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Aynısını ekran kayıtları için `OMARCHY_SCREENRECORD_DIR` kullanarak da yapabilirsiniz.

Omasnap ekran görüntüsü dizinini otomatik olarak oluşturur. Ekran kaydı dizinini kendiniz oluşturun, ardından her iki ortam değişikliğinin de etkili olması için Omarchy'yi yeniden başlatın.

### Apple Studio Display'de hoparlörleri + web kamerasını nasıl çalıştırırım?

Hepsinin sadece USB C takınca çalışacağını düşünürsünüz ama maalesef durum öyle değil. Güvenilir şekilde çalışmasını sağlamak için bulduğum çözüm [WJESOG DisplayPort + USB-A => USB-C kablosunu](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) kullanmaktır. Sonra hoparlörler ve web kamerası sorunsuz çalışır.

Omarchy'de Apple Ekranlar (hem Studio hem de XDR) için normal klavye parlaklık düğmelerini kullanarak yerleşik parlaklık kontrolünüz olduğunu unutmayın.

### Tüm ekstra yazılımlardan nasıl kurtulurum?

Obsidian veya LibreOffice gibi programları ya da önceden kurulmuş diğer şeyleri istemiyorsanız, bunları çok kolay kaldırabilirsiniz.

Kurulu her paketi görmek için _Kaldır > Paket_ öğesini çalıştırın. Ardından tab ile kaldırmak istediğiniz herhangi bir paketi seçebilir ve return ile seçtiğiniz her şeyi kaldırmaya başlayabilirsiniz.

Ve istemediğiniz önceden kurulmuş web uygulamalarını kaldırmak için Omarchy menüsünden _Kaldır > Web Uygulaması_ öğesini kullanabilirsiniz.

Veya önceden kurulmuş tüm ekstraları — web uygulamaları, TUI'ler ve isteğe bağlı uygulamalar — tek seferde süpürmek için _Kaldır > Önceden Kurulanlar_ öğesini çalıştırın. Onları başlatan kısayol tuşları da onlarla birlikte gider, böylece `~/.config/hypr/bindings.lua` içinde kendi kısayollarınızla dolduracağınız temiz bir sayfa kalır.

---

Hatalar ve bozuk parçalar için [Sorun Giderme bölümüne](45-troubleshooting.md) bakın.
