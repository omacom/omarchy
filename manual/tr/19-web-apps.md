# Web Uygulamaları

Bir web uygulaması, kendi çerçevesiz penceresinde açılan bir web sitesidir; Omarchy menüsünde ve uygulamalar ızgarasında kendi girişi ve isterseniz kendi kısayol tuşu vardır. Bir uygulama gibi hissettirir, ama altında tarayıcınız vardır. Omarchy bir dizi web uygulamasıyla birlikte gelir ve herhangi bir siteyi ekleyebilirsiniz.

## Kendi web uygulamalarınızı ekleme

Omarchy menüsünde (`Super + Space`) _Yükle > Web Uygulaması_ yolunu kullanarak bir web uygulaması ekleyin. Simgeyi sitenin kendisinden alamıyorsa sizden uygulama adını, uygulama URL'sini ve simge URL'sini ister. Birçok popüler web uygulaması için harika PNG simgelerini [Dashboard Icons](https://dashboardicons.com) adresinde bulabilirsiniz.

Daha sonra Omarchy menüsü (`Super + Space`) üzerinden erişilebilir. Ona bir kısayol tuşu vermek veya mevcut olanlardan birini değiştirmek için _Ayarlar > Klavye > Tuş Atamaları_ yoluna gidin.

Bir web uygulamasını kaldırmak isterseniz Omarchy menüsünde _Kaldır > Web Uygulaması_ yoluna gitmeniz yeterlidir.

Bilmeniz gereken iki şey:

- Web uygulamalarını kullanmadan önce tüm hesaplarınıza normal bir tarayıcı kullanarak giriş yapmanız en iyisidir. Çerçevesiz pencere 1Password ile iyi çalışmaz, bu yüzden önceden giriş yapmış olmak daha kolaydır.
- Bir web uygulamasındayken, geçerli URL'yi `Alt + Shift + L` kullanarak panoya kopyalayabilirsiniz.

## Kurulu olarak gelen web uygulamaları

| Web uygulaması | Kısayol tuşu | Nedir |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-posta | `Super + Shift + E` (yeni bir e-posta için `Super + Shift + Alt + E`) | Gmail, Outlook veya Apple Mail'den bıkmış kişiler için harika bir alternatif olan bir e-posta hizmeti. Omarchy'nin ortaya çıktığı yer olan [37signals](https://37signals.com/) tarafından yapılmıştır |
| HEY Calendar | `Super + Shift + C` | HEY ile birlikte gelen takvim |
| [Basecamp](https://basecamp.com/) | Omarchy menüsü | Küçük ekiplerin daha hızlı hareket etmesine yardımcı olan, Trello, Slack, Asana, Notion veya her neyse onun karmakarışık hâli yerine her şeyi tek bir yerde toplayan bir proje yönetimi hizmeti. O da 37signals tarafından yapılmıştır |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Dünyanın en popüler AI sohbet botu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI'nin sohbet botu |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Dünyanın en popüler mesajlaşma hizmetlerinden biri. Omarchy'nin WhatsApp Slim uzantısıyla açılır; bu uzantı temanıza uymasını sağlar ve pencere dar olduğunda sohbet listesini daraltır |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menüsü | |
| X | `Super + Shift + X` (yeni bir gönderi için `Super + Shift + Alt + X`) | Haberlerin patladığı yer |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Dünyanın en popüler video platformu |
| [Netflix](https://www.netflix.com/) | Omarchy menüsü | Yeni kurulumlara dahildir |
| [Zoom](https://zoom.us/) | Omarchy menüsü | ABD'de kullanılan en popüler görüntülü sohbet sistemi. Omarchy, Zoom'un web istemcisini sarar ve Zoom toplantı bağlantıları doğrudan onun içinde açılır. Ücretli bir hesap olmadan 40 dakikalık toplantılar yapılabilir |
| [Discord](https://discord.com/) | Omarchy menüsü | [Omarchy'nin kendi topluluğu](https://discord.gg/tXFUdasqhY) dahil, çoğu oyun ve açık kaynak topluluğunun takıldığı yer |

[Spotify](22-commercial-apps-services.md#spotify) da bir web uygulamasıdır, `Super + Shift + M` tuşuyla açılır. Çin sürümü, Çin anakarasında çalışmayan hizmetleri yerel olanlarla değiştirir; bkz. [uygulamaları başlatma](10-hotkeys.md#launching-apps).

## Microsoft uygulamaları

Outlook, Word, Excel, PowerPoint, Teams ve OneDrive'ı web uygulamaları olarak eklemek için _Yükle > Hizmet > Microsoft_ yolunu seçin. Her uygulamanın kendi başlatıcısı vardır ve ticari Microsoft 365 URL'lerini ve mevcut tarayıcı profilinizi kullanarak doğrudan açılır. Omarchy'nin diğer web uygulamalarıyla aynı çerçevesiz pencerelerde açılırlar; ayrı Teams for Linux istemcisini kurmazlar.

Paketi _Kaldır > Hizmetler > Microsoft_ ile kaldırın veya tek tek uygulamaları _Kaldır > Web Uygulaması_ ile kaldırın. Yalnızca istediğiniz uygulamaları _Yükle > Web Uygulaması_ yoluyla da kurabilirsiniz.

### Diğer Microsoft bulutları ve iş profilleri

Bir kamu veya egemen bulut için, kuruluşunuz tarafından sağlanan URL'yi kullanarak `~/.local/share/applications/` altındaki ilgili başlatıcıda, örneğin `Microsoft Teams.desktop` dosyasında, `Exec=` satırındaki URL'yi düzenleyin. O satırdaki gerçek `%` karakterlerini `%%` olarak yazın. Değişiklikler bir sonraki başlatmada geçerli olur. Paket yükleyicisini tekrar çalıştırmak, başlatıcıları varsayılan URL'lerle değiştirir.

İş oturumlarını ayrı tutmak için her başlatıcının `Exec=` satırına bir tarayıcı veri dizini ekleyin:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Örnek dizini, seçtiğiniz mutlak bir yolla değiştirin ve iş oturumlarını aralarında paylaşmak için aynı yolu altı başlatıcının tamamında kullanın. Web uygulamaları, Omarchy'nin seçtiği desteklenen tarayıcıyı kullanır; varsayılan tarayıcı desteklenmediğinde önce Chrome'a, ardından Chromium'a geri döner.
