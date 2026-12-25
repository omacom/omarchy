# Bildirimler ve Uyarılar

Uygulamalardan ve Omarchy'nin kendisinden gelen bildirimler, odaklanılan ekranın sağ üst köşesine gelir. Uyarılar, bir kısayolla istediğiniz bildirimlerdir: tarih ve saat, pil durumu ve güncel hava durumu.

## Bildirimler

Aynı uygulamadan veya siteden gelen bildirimler bir destede üst üste yığılır, böylece geveze bir Slack kanalı derleme hatanızı ekranın dışına itmez. Bir destenin üzerine gelin, yelpaze gibi açılsın; siz okurken işaretçinizin altına yeni bir şey kaymaz. Geldiği yere atlamak için bir karta tıklayın. Kapatmak için sağ tıklayın, orta tıklayın veya ✕ işaretine basın.

Kartlar, taşıdıkları şeyi sunar: doğrulama kodları için _Kodu kopyala_ ([pano geçmişi](11-unified-clipboard-history.md) dışında tutulur ve bir dakika sonra temizlenir), ayrıca uygulamanın sağladığı düğmeler. Bir bildirimin metnindeki bağlantılar tıklandığında açılır.

### Bildirim kısayolları

| Kısayol | İşlev |
| --- | --- |
| `Super + ,` | En yeni bildirimi kapatın veya sunduğunda işaret ettiği şeyi açın |
| `Super + Alt + ,` | Yalnızca sonuncusunu kapatın |
| `Super + Shift + ,` | Hepsini kapatın |
| `Super + Shift + Alt + ,` | Geçmişi açın |
| `Super + Ctrl + ,` | Bildirimleri klavyeyle kontrol edin |
| `Super + Ctrl + Alt + ,` | Bildirimleri sessize alın veya sessize almayı durdurun |

`Super + Ctrl + ,`, bildirimleri fare olmadan kullanmanızı sağlar. En yeni bildirim seçilir ve düğmeleri numaralandırılır: birini kullanmak için bir sayıya basın, bildirime tıklamak için `Return`, bildirimler arasında hareket etmek için `↑` ve `↓`, birini kapatmak için `Delete` ve klavyeyi geri vermek için `Esc`. Birkaç saniye boşta kaldıktan sonra kendi kendine de bırakır.

### Bildirimleri sessize alma

`Super + Ctrl + Alt + ,` bildirimleri sessize alır (rahatsız etmeyin). Açıkken hiçbir şey belirmez ve üst çubukta üzeri çizili zil göstergesi oturarak masaüstünün neden sessizleştiğini hatırlatır. Bu, Omarchy menüsünde _Trigger > Toggle_ altında, diğer [geçişlerle](16-toggles-idle-screensaver.md) birlikte de bulunur.

Üç tür mesaj yine de geçer: az önce yaptığınız bir şey için Omarchy'nin kendi onayları ("Tema değişti", "Ekran görüntüsü kaydedildi"), komut satırından gönderilen kritik uyarılar ve doğrulama kodları. Kendilerini önünüze zorla çıkarmak için her şeyi kritik olarak işaretleyen sohbet uygulamaları buna hak kazanmaz.

Bildirimler, o ekranda bir pencere tam ekrandayken de aynı şekilde tutulur, böylece bir oyun veya video kesintiye uğramaz.

Yine de hiçbir şey kaybolmaz. Tutulmuş olsun veya olmasın, son birkaçını `Super + Shift + Alt + ,` ile ekrana geri getirin. Geçmiş bir gün saklanır.

## Kısayol uyarıları

### Tarih ve Saat

`Super + Ctrl + Alt + T`

![Günü, saati, tarihi ve hafta numarasını gösteren bir uyarı](images/notice-datetime.webp)

### Hava Durumu

`Super + Ctrl + Alt + W`

![Güncel sıcaklığı, rüzgarı, nemi ve üç günlük tahmini içeren bir hava durumu uyarısı](images/notice-weather.webp)

Konum, IP adresinizden tespit edilir; bu genellikle yeterince yakındır, ancak her zaman değil. `omarchy weather location --set Malibu` ile sabitleyebilir veya koordinat ekleyerek tam belirleyebilirsiniz: `omarchy weather location --set Malibu 34.0259,-118.7798`. Nerede olduğunuzu düşündüğünü görmek için `omarchy weather location` komutunu tek başına çalıştırın ve otomatik tespite geri dönmek için `--clear` kullanın.

Birimler (°C veya °F), kaydedilmiş bir yer olduğunda sabitlenen yerin ülkesini izler ve bir arama önerisi seçmek, ülkesini sizin için kaydeder. Terminalden, iki harfli bir ülke kodu geçirin: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU`, sistem diliniz US English olsa bile Melbourne'u °C olarak tutar. Kaydedilmiş bir ülke olmadan, birimler hava durumu servisinin bildirdiği ülkeyi, ardından sisteminizin dilini ve biçimlerini izler.

### Pil

`Super + Ctrl + Alt + B`

![Pil yüzdesini, tam dolmaya kalan süreyi ve güç tüketimini gösteren bir uyarı](images/notice-battery.webp)
