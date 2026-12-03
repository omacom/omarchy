# Bildirimler

Bildirimler, odaklanılan ekranın sağ üst köşesinde belirir. Kısayol bildirimlerini kullanarak tarih ve saate, pil durumuna ve güncel hava durumuna da hızlıca erişebilirsin.

## Bildirimler

Aynı uygulamadan veya siteden gelen bildirimler bir deste halinde üst üste yığılır, böylece geveze bir Slack kanalı derleme hatanı ekranın dışına itmez. Bir destenin üzerine gelince yelpaze gibi açılır; sen okurken imlecinin altında yeni bir şey kayarak belirmez. Bir karta tıklarsan geldiği yere atlarsın; kapatmak için sağ tıkla, orta tıkla veya ✕ işaretine bas.

Kartlar taşıdıklarını sunar: doğrulama kodları için _Kodu kopyala_ ( [pano geçmişi](08-unified-clipboard-history.md) dışında tutulur ve bir dakika sonra temizlenir), artı uygulamanın sağladığı tüm düğmeler. Bir bildirimin metnindeki bağlantılar tıklanınca açılır.

`Super + ,` en yeni bildirimi kapatır veya işaret ettiği şeyi sunduğunda onu açar, `Super + Alt + ,` yalnızca sonuncuyu kapatır, `Super + Shift + ,` hepsini kapatır ve `Super + Shift + Alt + ,` geçmişi açar. Bunları fare olmadan kullanmak için `Super + Ctrl + ,` tuşuna bas. En yeni bildirim seçilir ve düğmeleri numaralandırılır: birini kullanmak için bir sayıya bas, bildirime tıklamak için `Enter` tuşuna, bildirimler arasında gezinmek için `↑` ve `↓` tuşlarına, birini kapatmak için `Delete` tuşuna ve klavyeyi geri vermek için `Esc` tuşuna bas. Birkaç saniye boşta kaldıktan sonra kendiliğinden de bırakır.

Bildirimleri sessize almak onları geride tutar; Omarchy'nin kendi onayları, acil durum uyarıları ve az önce istediğin doğrulama kodları hariç. Geride tutulmuş olsunlar ya da olmasınlar, son birkaçını `Super + Shift + Alt + ,` ile tekrar ekrana getir. Geçmiş bir gün boyunca saklanır.

## Kısayol bildirimleri

### Tarih ve Saat

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Hava Durumu

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Konum, IP adresinden tespit edilir; bu genellikle yeterince yakındır ama her zaman değil. `omarchy weather location --set Malibu` ile sabitleyebilir veya koordinatlar ekleyerek tam olarak belirtebilirsin: `omarchy weather location --set Malibu 34.0259,-118.7798`. Nerede olduğunu düşündüğünü görmek için `omarchy weather location` komutunu tek başına çalıştır, otomatik tespite geri dönmek için `--clear` kullan.

Birimler, kayıtlı bir yer olduğunda sabitlenmiş yerin ülkesini izler ve bir arama önerisi seçmek, onun ülkesini senin için kaydeder. CLI üzerinden iki harfli bir kod geçir: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` komutu, wttr.in kullanılamasa bile bir `en_US` oturumunda Melbourne'u °C olarak tutar. Kayıtlı bir ülke olmadan birimler, wttr.in'in bildirdiği ülkeyi, ardından oturumun yerel ayarını izler.

### Pil

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
