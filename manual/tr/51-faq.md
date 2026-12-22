# SSS

İlk haftalarınızda soracağınız sorulara kısa cevaplar ve hikâyenin tamamını anlatan bölüme bir bağlantı. Bir şey bilinmiyor değil de bozuksa, bkz. [Sorun Giderme](50-troubleshooting.md).

## İlk gün

### Menüyü nasıl açarım veya bir uygulamayı nasıl başlatırım?

`Super + Space` tuşlarına basın. Bu, aynı zamanda uygulama başlatıcı olan Omarchy menüsünü açar: bir uygulamanın adını yazmaya başlayın ve `Enter` tuşuna basın. `Super + Alt + Space`, her uygulamayı bir ızgara olarak gösterir. Bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Bir pencereyi nasıl kapatırım?

`Super + W`. Taşıma, yeniden boyutlandırma ve geri kalanı için bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Tüm kısayol tuşlarını nasıl görebilirim?

`Super + K`, başlıcalarının hepsini ekranda gösterir. Tam başvuru için bkz. [kısayol tuşları](10-hotkeys.md).

### Bir uygulamayı nasıl kurarım?

Omarchy menüsünde _Kur > Paket_ seçeneğini seçin ve adını yazın. Orada yoksa _Kur > AUR_ seçeneğini deneyin. Bkz. [yazılım kurma ve kaldırma](17-other-packages.md).

### Tüm o ekstra yazılımlardan nasıl kurtulurum?

Obsidian veya LibreOffice gibi programları ya da önceden kurulmuş diğer şeylerin hiçbirini istemiyorsanız, bunları çok kolay kaldırabilirsiniz:

- **Her seferinde bir paket:** Kurulu her paketi görmek için _Kaldır > Paket_ seçeneğini çalıştırın. Kaldırmak istediklerinizi `Tab` ile seçin, ardından seçtiklerinizin hepsini `Return` ile kaldırın.
- **Web uygulamaları:** İstemediğiniz önceden kurulmuş web uygulamalarından herhangi birini kaldırmak için _Kaldır > Web Uygulaması_ seçeneğini kullanın.
- **Hepsi birden:** Tüm önceden kurulmuş ekstraları (web uygulamaları, TUI'lar ve isteğe bağlı uygulamalar) tek seferde süpürmek için _Kaldır > Önceden Kurulanlar_ seçeneğini çalıştırın. Onları başlatan kısayol tuşları da onlarla birlikte gider; böylece size _Ayarlar > Klavye > Tuş Atamaları_ altında kendinizinkilerle dolduracağınız, bağlamalardan arınmış temiz bir sayfa kalır.

### Ters giden bir güncellemeyi nasıl geri alırım?

Omarchy'nin güncellemeden önce aldığı anlık görüntüye geri önyükleme yapın. Bkz. [sistem anlık görüntüleri](48-system-snapshots.md).

### Parolamı nasıl değiştiririm?

Omarchy menüsündeki _Güncelle > Parola_, oturum açma parolanızı ve disk parolasını birlikte değiştirir. Bkz. [güvenlik](49-security.md#changing-your-passwords).

### Omarchy'yi Windows'un yanında nasıl çalıştırırım?

Bkz. [Windows ile çift önyükleme](04-dual-boot-install.md). Bunun yerine Windows'u Omarchy'nin içinde çalıştırmak için bkz. [Windows VM](24-windows-vm.md).

## Klavye, saat ve bölge

### Klavye düzenleri arasında nasıl geçiş yaparım?

Omarchy menüsünde _Ayarlar > Klavye > Klavye Girdileri_ altında istediğiniz düzenleri seçin, sonra aralarında gezinmek için `Super + I`, geriye gitmek için `Super + Shift + I` tuşlarına basın. Birden fazla düzeniniz olduğunda üst çubuk geçerli düzeninizi gösterir ve geçiş yapmak için üzerine de tıklayabilirsiniz. Bkz. [Klavye, Fare, Trackpad](35-keyboard-mouse-trackpad.md).

### Saat biçimini 12 saat olarak nasıl değiştiririm?

12 saat biçimleri dahil yaygın biçimler arasında geçiş yapmak için üst çubuktaki saate sağ tıklayın. Biçimi doğrudan da ayarlayabilirsiniz:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu, Pazar 10:55 AM olarak görüntüleyecektir.

### Saat dilimimi nasıl değiştiririm?

Omarchy menüsünde _Ayarlar > Bölge > Saat Dilimi_ seçeneğini çalıştırın ve listeden seçin. Saat dilimi doğru ama saatin kendisi kaymışsa, _Güncelle > Saat_ saat senkronizasyonunu sizin için yeniden başlatır.

## Ağ ve diskler

### DNS'imi nasıl değiştiririm, Wi-Fi'ımı nasıl paylaşırım veya bağlantı hızımı nasıl kontrol ederim?

DNS, _Ayarlar > Ağ > DNS_ altındadır; _Ayarlar > Ağ > QR Kodu_, bir telefonun Wi-Fi'ınıza katılmak için tarayabileceği bir kod gösterir ve _Tetikle > Hız Testi > Ağ Hızı Testi_ bağlantınızı ölçer. Bkz. [ağ](36-networking.md).

### Diskimin ne kadar hızlı olduğunu nasıl kontrol ederim?

_Tetikle > Hız Testi > Disk Hızı Testi_, sürücünüzdeki canlı okuma ve yazma hızını ölçer veya terminalden `omarchy disk speedtest` komutunu çalıştırabilirsiniz.

## Yazıcılar ve ekranlar

### Bir yazıcıyı nasıl eklerim?

Yazdırma, kutudan çıkar çıkmaz ayarlı ve çalışır durumdadır, ancak ağdaki yazıcılar kendiliğinden görünmez; bu yüzden her birini kendiniz eklersiniz:

1. Uygulama ızgarasından (`Super + Alt + Space`) _Yazdırma Ayarları_ uygulamasını açın.
2. _Ekle_ seçeneğini seçin ve araması için biraz zaman tanıyın. USB üzerinden takılmış bir yazıcı ve çoğu ağ yazıcısı sizin için bulunur.
3. Sizinki listede yoksa _Ağ Yazıcısı > Internet Printing Protocol (ipp)_ seçeneğini seçin ve adresini girin. Yazıcının kendi ekranı veya web sayfası bunun ne olduğunu size söyler; genellikle `192.168.1.50` gibi bir adres ve `ipp/print` kuyruğu olur.
4. _İleri_ seçeneğini seçin ve bir sürücü belirleyin. Modern bir yazıcı en iyi sürücüsüz _IPP Everywhere_ profiliyle çalışır, daha eski bir yazıcı ise modelin kendi sürücüsünü ister.

Bir yazıcıya sağ tıklayın ve uygulamalarınızın ilk hangisine ulaşacağını seçmek için _Varsayılan Olarak Ayarla_, kağıt boyutunu, çift taraflı baskıyı ve kaliteyi ayarlamak için de _Özellikler_ seçeneğini seçin.

PDF dosyasına yazdırmak, hiç yazıcı olmadan da çalışır.

### Apple Studio Display'de hoparlörleri + web kamerasını nasıl çalıştırırım?

USB-C'yi takmanızın her şeyi çalıştırmaya yeteceğini düşünürsünüz, ama maalesef durum öyle değil. Güvenilir şekilde çalışmasını sağlamak için bulduğum çözüm, [WJESOG DisplayPort + USB-A => USB-C kablosu](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) kullanmak. Ondan sonra hoparlörler ve web kamerası tıkır tıkır çalışıyor.

Apple ekranları (hem Studio hem XDR) için parlaklık denetimi yerleşiktir ve normal klavye parlaklık tuşlarıyla çalışır. Bkz. [monitörler](34-monitors.md#apple-displays).

## Dosyalar

### Ekran görüntülerinin veya ekran kayıtlarının kaydedildiği yeri nasıl değiştiririm?

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` konumuna gider. Başka bir dizin kullanmak için bunu `~/.config/uwsm/env.d/` altındaki bir dosyaya (örneğin `~/.config/uwsm/env.d/capture`) ekleyin:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Aynısını ekran kayıtları için `OMARCHY_SCREENRECORD_DIR` kullanarak da yapabilirsiniz.

Ekran görüntüsü aracı Omasnap, ekran görüntüsü dizinini otomatik olarak oluşturur. Ekran kaydı dizinini kendiniz oluşturun, ardından her iki değişikliğin de etkili olması için Omarchy'yi yeniden başlatın.
