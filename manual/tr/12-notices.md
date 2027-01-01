# Bildirimler ve Hatırlatmalar

Uygulamalardan ve Omarchy'nin kendisinden gelen bildirimler, temanız onları başka bir yere koymadıkça, odaklanılan ekranın sağ üst köşesine gelir. Hatırlatmalar, bir kısayolla istediğiniz bildirimlerdir: tarih ve saat, pil durumu ve güncel hava durumu.

## Bildirimler

Aynı uygulamadan veya siteden gelen bildirimler bir deste hâlinde üst üste yığılır, böylece geveze bir Slack kanalı derleme hatanızı ekranın dışına itmez. Desteyi yelpaze gibi açmak için üzerine gelin; siz okurken imlecinizin altında yeni bir şey kayarak girmez. Kartın geldiği yere gitmek için karta tıklayın. Kapatmak için sağ tıklayın, orta tıklayın veya ✕ işaretine basın.

Kartlar, taşıdıklarını sunar: doğrulama kodları için _Kodu kopyala_ ([pano geçmişinin](11-unified-clipboard-history.md) dışında tutulur ve bir dakika sonra temizlenir), artı uygulamanın sağladığı tüm düğmeler. Bildirim metnindeki bağlantılar tıklandığında açılır.

### Bildirim kısayolları

| Kısayol | İşlev |
| --- | --- |
| `Super + ,` | En yeni bildirimi kapatın veya sunuyorsa işaret ettiği şeyi açın |
| `Super + Alt + ,` | Yalnızca sonuncuyu kapatın |
| `Super + Shift + ,` | Hepsini kapatın |
| `Super + Shift + Alt + ,` | Geçmişi açın |
| `Super + Ctrl + ,` | Bildirimleri klavyeyle kontrol edin |
| `Super + Ctrl + Alt + ,` | Bildirimleri sessize alın veya sessize almayı durdurun |

`Super + Ctrl + ,`, bildirimleri fare olmadan kullanmanızı sağlar. En yeni bildirim seçilir ve düğmeleri numaralandırılır: birini kullanmak için bir sayıya basın, bildirime tıklamak için `Return` tuşuna basın, bildirimler arasında hareket etmek için `↑` ve `↓` tuşlarını kullanın, birini kapatmak için `Delete` tuşuna basın ve klavyeyi geri vermek için `Esc` tuşuna basın. Birkaç saniye boşta kaldıktan sonra da kendi kendine bırakır.

### Bildirimleri sessize alma

`Super + Ctrl + Alt + ,`, bildirimleri sessize alır (rahatsız etmeyin). Açıkken hiçbir şey açılmaz ve üstü çizili zil göstergesi, masaüstünün neden sessizliğe gömüldüğünü hatırlatmak için üst çubukta durur. Diğer [açma/kapama düğmeleriyle](16-toggles-idle-screensaver.md) birlikte Omarchy menüsünde _Trigger > Toggle_ altında da bulunur.

Üç tür mesaj yine de geçer: az önce yaptığınız bir şey için Omarchy'nin kendi onayları ("Theme changed", "Screenshot saved"), komut satırından gönderilen kritik uyarılar ve doğrulama kodları. Önünüze çıkmak için her şeyi kritik olarak işaretleyen sohbet uygulamaları buna hak kazanmaz.

Bir pencere o ekranda tam ekran olduğunda da bildirimler aynı şekilde geri tutulur, böylece bir oyun veya video bölünmez.

Yine de hiçbir şey kaybolmaz. Geri tutulmuş olsun ya da olmasın, son birkaçını `Super + Shift + Alt + ,` ile tekrar ekrana getirin. Geçmiş bir gün boyunca saklanır.

## Kısayol hatırlatmaları

### Tarih ve Saat

`Super + Ctrl + Alt + T`

![Günü, saati, tarihi ve hafta numarasını gösteren bir hatırlatma](images/notice-datetime.webp)

### Hava Durumu

`Super + Ctrl + Alt + W`

![Güncel sıcaklığı, rüzgârı, nemi ve üç günlük hava tahminini gösteren bir hava durumu hatırlatması](images/notice-weather.webp)

Konum IP adresinizden tespit edilir; bu genellikle yeterince yakındır ama her zaman değil. `omarchy weather location --set Malibu` ile sabitleyebilir veya koordinatlar ekleyerek tam olarak belirtebilirsiniz: `omarchy weather location --set Malibu 34.0259,-118.7798`. Nerede olduğunuzu düşündüğünü görmek için `omarchy weather location` komutunu tek başına çalıştırın ve otomatik tespite geri dönmek için `--clear` kullanın.

Birimler (°C veya °F), kayıtlı bir yer olduğunda sabitlenmiş yerin ülkesini izler ve bir arama önerisi seçmek de ülkesini sizin için kaydeder. Terminalden iki harfli bir ülke kodu geçirin: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU`, sistem diliniz ABD İngilizcesi olsa bile Melbourne'u °C olarak tutar. Kayıtlı bir ülke olmadan birimler, hava durumu servisinin bildirdiği ülkeyi, ardından sisteminizin dilini ve biçimlerini izler.

### Pil

`Super + Ctrl + Alt + B`

![Pil yüzdesini, tam doluma kalan süreyi ve güç tüketimini gösteren bir hatırlatma](images/notice-battery.webp)
