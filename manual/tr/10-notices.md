# Bildirimler

Bildirimler odaklanılan ekranın sağ üst köşesinde belirir. Kısayol bildirimlerini kullanarak tarih ve saate, pil durumuna ve güncel hava durumuna da hızla erişebilirsiniz.

## Bildirimler

Aynı uygulamadan veya siteden gelen bildirimler bir destede üst üste yığılır, böylece geveze bir Slack kanalı derleme hatanızı ekranın dışına itmez. Açmak için imleci bir destenin üzerine getirin; siz okurken imlecinizin altına yeni bir şey kaymaz. Geldiği yere atlamak için bir karta tıklayın, kapatmak için sağ tıklayın, orta tıklayın veya ✕ işaretine basın.

Kartlar taşıdıklarını sunar: doğrulama kodları için _Kodu kopyala_ ([pano geçmişi](08-unified-clipboard-history.md) dışında tutulur ve bir dakika sonra temizlenir), artı uygulamanın sağladığı tüm düğmeler. Bir bildirimin metnindeki bağlantılar tıklandığında açılır.

`Super + ,` en yeni bildirimi kapatır veya sunduğunda işaret ettiği şeyi açar, `Super + Alt + ,` yalnızca sonuncuyu kapatır, `Super + Shift + ,` hepsini kapatır ve `Super + Shift + Alt + ,` geçmişi açar. Bunları fare olmadan kullanmak için `Super + Ctrl + ,` tuşlarına basın. En yeni bildirim seçilir ve düğmeleri numaralandırılır: birini kullanmak için bir sayıya basın, bildirime tıklamak için `Enter`a, bildirimler arasında hareket etmek için `↑` ve `↓` tuşlarına, birini kapatmak için `Delete`e ve klavyeyi geri vermek için `Esc`ye basın. Birkaç saniye boşta kaldıktan sonra da kendiliğinden bırakır.

Bildirimleri sessize almak, az önce istediğiniz Omarchy'nin kendi onayları, acil durum uyarıları ve doğrulama kodları dışında onları geride tutar. Bildirimler, bir pencere o ekranda tam ekran olduğunda da aynı şekilde geride tutulur, böylece bir oyun veya video bölünmez. Geride tutulmuş olsun ya da olmasın, son birkaçını `Super + Shift + Alt + ,` ile ekrana geri getirin. Geçmiş bir gün boyunca saklanır.

## Kısayol bildirimleri

### Tarih ve Saat

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Hava Durumu

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Konum IP adresinizden tespit edilir, bu genellikle yeterince yakındır ama her zaman değil. `omarchy weather location --set Malibu` ile sabitleyebilir veya koordinatları ekleyerek tam olarak belirtebilirsiniz: `omarchy weather location --set Malibu 34.0259,-118.7798`. Nerede olduğunuzu düşündüğünü görmek için `omarchy weather location` komutunu tek başına çalıştırın, otomatik tespite geri dönmek için `--clear` kullanın.

Birimler, kaydedilmiş biri olduğunda sabitlenen yerin ülkesini izler ve bir arama önerisi seçmek onun ülkesini sizin için kaydeder. CLI'dan iki harfli bir kod geçin: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU`, wttr.in kullanılamadığında bile bir `en_US` oturumunda Melbourne'u °C cinsinden tutar. Kaydedilmiş bir ülke olmadan birimler wttr.in'in bildirdiği ülkeyi, ardından oturumun yerel ayarını izler.

### Pil

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
