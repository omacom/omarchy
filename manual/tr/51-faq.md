# SSS

İnsanların ilk haftalarında sorduğu sorulara kısa yanıtlar ve hikâyenin tamamını anlatan bölüme bağlantı. Bir şey bilinmediği için değil de bozuk olduğu için sorun çıkarıyorsa bkz. [Sorun Giderme](50-troubleshooting.md).

## İlk gün

### Menüyü nasıl açarım veya bir uygulamayı nasıl başlatırım?

`Super + Space` tuşuna basın. Bu, aynı zamanda uygulama başlatıcı olan Omarchy menüsünü açar: bir uygulamanın adını yazmaya başlayın ve `Enter` tuşuna basın. `Super + Alt + Space` tüm uygulamaları ızgara hâlinde gösterir. Bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Bir pencereyi nasıl kapatırım?

`Super + W`. Taşıma, yeniden boyutlandırma ve geri kalanı için bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Tüm kısayol tuşlarını nasıl görürüm?

`Super + K`, başlıca kısayol tuşlarının tümünü ekranda gösterir. Tam başvuru için bkz. [kısayol tuşları](10-hotkeys.md).

### Bir uygulamayı nasıl kurarım?

Omarchy menüsünde _Install > Package_ seçeneğini seçin ve adını yazın. Orada yoksa _Install > AUR_ seçeneğini deneyin. Bkz. [yazılım kurma ve kaldırma](17-other-packages.md).

### Fazladan yazılımların hepsinden nasıl kurtulurum?

Obsidian veya LibreOffice gibi programları ya da önceden kurulmuş diğer şeyleri istemiyorsanız bunları çok kolay kaldırabilirsiniz:

- **Her seferinde bir paket:** Kurulu her paketi görmek için _Remove > Package_ komutunu çalıştırın. Kaldırmak istediklerinizi `Tab` ile seçin, sonra seçtiklerinizin tümünü `Return` ile kaldırın.
- **Web uygulamaları:** İstemediğiniz önceden kurulmuş web uygulamalarından herhangi birini kaldırmak için _Remove > Web App_ seçeneğini kullanın.
- **Hepsi birden:** Önceden kurulmuş tüm ekstraları (web uygulamaları, TUI'ler ve isteğe bağlı uygulamalar) tek seferde süpürmek için _Remove > Preinstalls_ komutunu çalıştırın. Onları başlatan kısayol tuşları da onlarla birlikte gider, böylece _Setup > Keyboard > Keybindings_ altında kendi kısayollarınızla dolduracağınız temiz bir bağlama sayfası kalır.

### Ters giden bir güncellemeyi nasıl geri alırım?

Omarchy'nin güncellemeden önce aldığı anlık görüntüye geri dönerek başlatın. Bkz. [sistem anlık görüntüleri](48-system-snapshots.md).

### Parolamı nasıl değiştiririm?

Omarchy menüsündeki _Update > Password_, oturum açma parolanızı ve disk parolanızı birlikte değiştirir. Bkz. [güvenlik](49-security.md#changing-your-passwords).

### Omarchy'yi Windows'un yanında nasıl çalıştırırım?

Bkz. [Windows ile çift önyükleme](04-dual-boot-install.md). Windows'u bunun yerine Omarchy içinde çalıştırmak için bkz. [Windows VM](24-windows-vm.md).

## Klavye, saat ve bölge

### Klavye düzenleri arasında nasıl geçiş yaparım?

İstediğiniz düzenleri Omarchy menüsünde _Setup > Keyboard > Layouts_ altında seçin, sonra aralarında geçiş yapmak için `Super + I` tuşuna, geri gitmek için `Super + Shift + I` tuşuna basın. Birden fazla düzeniniz olduğunda üst çubuk geçerli düzeninizi gösterir ve tıklayarak da geçiş yapabilirsiniz. Bkz. [Klavye, Fare, Trackpad](35-keyboard-mouse-trackpad.md).

### Saat biçimini 12 saat olarak nasıl değiştiririm?

Üst çubuktaki saate sağ tıklayarak 12 saatlik biçimler de dâhil olmak üzere yaygın biçimler arasında geçiş yapın. Biçimi doğrudan da ayarlayabilirsiniz:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu, Pazar 10:55 AM olarak görüntülenir.

### Saat dilimimi nasıl değiştiririm?

Omarchy menüsünde _Setup > Region > Timezone_ komutunu çalıştırın ve listeden seçin. Seyahat ettiğinizde Omarchy, yerel saatin farklı olduğunu fark eder ve geçiş yapmayı önerir. Saat dilimi doğru ancak saatin kendisi kaymışsa _Update > Time_, saat eşzamanlamasını sizin için yeniden başlatır.

## Ağ ve diskler

### DNS'imi nasıl değiştiririm, Wi-Fi ağımı nasıl paylaşırım veya bağlantı hızımı nasıl kontrol ederim?

DNS, _Setup > Network > DNS_ altındadır; _Setup > Network > QR Code_, bir telefonun Wi-Fi ağınıza katılmak için tarayabileceği bir kod gösterir ve _Trigger > Speed Test > Network_ bağlantınızı ölçer. Bkz. [ağ](36-networking.md).

### Diskimin ne kadar hızlı olduğunu nasıl kontrol ederim?

_Trigger > Speed Test > Disk_, sürücünüzdeki canlı okuma ve yazma hızını ölçer ya da terminalden `omarchy disk speedtest` komutunu kullanabilirsiniz.

## Yazıcılar ve ekranlar

### Bir yazıcıyı nasıl eklerim?

Yazdırma, kutudan çıkar çıkmaz kuruludur ve çalışır ancak ağdaki yazıcılar kendi kendilerine görünmez, bu yüzden her birini kendiniz eklersiniz:

1. Uygulamalar ızgarasından (`Super + Alt + Space`) _Print Settings_ uygulamasını açın.
2. _Add_ seçeneğini seçin ve araması için bir an verin. USB üzerinden takılmış bir yazıcı ve çoğu ağ yazıcısı sizin için bulunur.
3. Sizinki listede yoksa _Network Printer > Internet Printing Protocol (ipp)_ seçeneğini seçin ve adresini girin. Yazıcının kendi ekranı veya web sayfası bunun ne olduğunu söyler; genellikle `ipp/print` kuyruğuyla birlikte `192.168.1.50` gibi bir şeydir.
4. _Forward_ seçeneğini seçin ve bir sürücü seçin. Modern bir yazıcı, sürücüsüz _IPP Everywhere_ profilinde en iyi çalışır ve daha eski bir yazıcı, modelin kendi sürücüsünü ister.

Uygulamalarınızın ilk başvuracağı yazıcıyı seçmek için bir yazıcıya sağ tıklayın ve _Set as Default_ seçeneğini seçin; kâğıt boyutunu, çift taraflı yazdırmayı ve kaliteyi ayarlamak için _Properties_ seçeneğini seçin.

PDF dosyasına yazdırmak, hiç yazıcı olmadan da çalışır.

### Apple Studio Display'imde hoparlörlerin + web kamerasının çalışmasını nasıl sağlarım?

Sadece USB-C takarak her şeyin çalışması gerektiğini düşünürsünüz ancak ne yazık ki durum böyle değil. Güvenilir şekilde çalışmasını sağlamak için bulduğum çözüm, [WJESOG DisplayPort + USB-A => USB-C kablosunu](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) kullanmak. O zaman hoparlörler ve web kamerası sorunsuz çalışıyor.

Apple ekranları (hem Studio hem de XDR) için parlaklık denetimi yerleşiktir ve normal klavye parlaklık tuşlarındadır. Bkz. [monitörler](34-monitors.md#apple-displays).

## Dosyalar

### Ekran görüntülerinin veya ekran kayıtlarının kaydedildiği yeri nasıl değiştiririm?

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` klasörüne gider. Başka bir dizin kullanmak için bunu `~/.config/uwsm/env.d/` altında bir dosyaya (örneğin `~/.config/uwsm/env.d/capture`) ekleyin:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Aynı şeyi ekran kayıtları için `OMARCHY_SCREENRECORD_DIR` kullanarak yapabilirsiniz.

Ekran görüntüsü aracı Omasnap, ekran görüntüsü dizinini otomatik olarak oluşturur. Ekran kaydı dizinini kendiniz oluşturun, ardından her iki değişikliğin de geçerli olması için Omarchy'yi yeniden başlatın.
