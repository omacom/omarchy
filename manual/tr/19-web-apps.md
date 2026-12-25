# Web Uygulamaları

Bir web uygulaması, kendi çerçevesiz penceresinde açılan bir web sitesidir; Omarchy menüsünde ve uygulamalar ızgarasında kendi girişi vardır ve isterseniz kendi kısayol tuşu da olur. Bir uygulama gibi hissettirir, ama altında tarayıcınız vardır. Omarchy bir dizi web uygulamasıyla birlikte gelir ve siz de herhangi bir siteyi ekleyebilirsiniz.

## Kendi web uygulamanızı ekleme

Omarchy menüsünde (`Super + Space`) _Yükle > Web Uygulaması_ yolunu kullanarak bir web uygulaması ekleyin. Sizden uygulama adını, uygulama URL'sini ve site kendisi ikonu alamazsa ikon URL'sini isteyecektir. Birçok popüler web uygulaması için harika PNG ikonlarını [Dashboard Icons](https://dashboardicons.com) sitesinde bulabilirsiniz.

Ardından Omarchy menüsü (`Super + Space`) üzerinden erişilebilir olacaktır. Ona bir kısayol tuşu vermek veya mevcut kısayol tuşlarından birini değiştirmek için _Ayarlar > Klavye > Tuş Atamaları_ yoluna gidin.

Bir web uygulamasını kaldırmak isterseniz, Omarchy menüsünde _Kaldır > Web Uygulaması_ yoluna gitmeniz yeterlidir.

Bilmeniz gereken iki şey:

- Tüm hesaplarınızda, web uygulamalarını kullanmadan önce normal bir tarayıcıyla oturum açmanız en iyisidir. Çerçevesiz pencere 1Password ile iyi çalışmaz, bu yüzden önceden oturum açmış olmak daha kolaydır.
- Bir web uygulamasındayken, `Alt + Shift + L` ile geçerli URL'yi panoya kopyalayabilirsiniz.

## Kurulu gelen web uygulamaları

| Web uygulaması | Kısayol tuşu | Nedir |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` yeni bir e-posta için) | Gmail, Outlook veya Apple Mail'den bıkmış kişiler için harika bir alternatif olan bir e-posta hizmeti. Omarchy'nin ortaya çıktığı [37signals](https://37signals.com/) tarafından yapılmıştır |
| HEY Calendar | `Super + Shift + C` | HEY ile birlikte gelen takvim |
| [Basecamp](https://basecamp.com/) | Omarchy menüsü | Küçük ekiplerin, her şeyi Trello, Slack, Asana, Notion veya her neyse onun karmakarışık hâli yerine tek bir yerde toplayarak daha hızlı ilerlemesine yardımcı olan bir proje yönetimi hizmeti. Bu da 37signals tarafından yapılmıştır |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Dünyanın en popüler yapay zekâ sohbet botu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI'nin sohbet botu |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Dünyanın en popüler mesajlaşma hizmetlerinden biri. Omarchy'nin WhatsApp Slim uzantısıyla açılır; bu uzantı, temanıza uymasını sağlar ve pencere dar olduğunda sohbet listesini daraltır |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menüsü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` yeni bir gönderi için) | Haberlerin ilk çıktığı yer |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Dünyanın en popüler video platformu |
| [Netflix](https://www.netflix.com/) | Omarchy menüsü | Yeni kurulumlara dahildir |
| [Zoom](https://zoom.us/) | Omarchy menüsü | ABD'de kullanılan en popüler görüntülü sohbet sistemi. Omarchy, Zoom'un web istemcisini sarar ve Zoom toplantı bağlantıları doğrudan orada açılır. Ücretli bir hesap olmadan 40 dakikalık toplantılar yapılabilir |
| [Discord](https://discord.com/) | Omarchy menüsü | [Omarchy'nin kendi topluluğu](https://discord.gg/tXFUdasqhY) da dahil olmak üzere çoğu oyun ve açık kaynak topluluğunun takıldığı yer |

[Spotify](22-commercial-apps-services.md#spotify) da bir web uygulamasıdır, `Super + Shift + M` tuşundadır. Çin sürümü, Çin anakarasında çalışmayan hizmetleri yerel olanlarla değiştirir; bkz. [uygulamaları başlatma](10-hotkeys.md#launching-apps).

## Microsoft uygulamaları

Outlook, Word, Excel, PowerPoint, Teams ve OneDrive'ı web uygulamaları olarak eklemek için _Yükle > Hizmet > Microsoft_ yolunu seçin. Her uygulamanın kendi başlatıcısı vardır ve ticari Microsoft 365 URL'lerini ve mevcut tarayıcı profilinizi kullanarak doğrudan açılır. Omarchy'nin diğer web uygulamaları gibi aynı çerçevesiz pencerelerde açılırlar; ayrı Teams for Linux istemcisini kurmazlar.

Paketi _Kaldır > Hizmet > Microsoft_ ile kaldırın veya tek tek uygulamaları _Kaldır > Web Uygulaması_ ile kaldırın. Yalnızca istediğiniz uygulamaları _Yükle > Web Uygulaması_ yoluyla da kurabilirsiniz.

### Diğer Microsoft bulutları ve iş profilleri

Bir devlet bulutu veya egemen bulut için, kuruluşunuz tarafından sağlanan URL'yi kullanarak `~/.local/share/applications/` altındaki ilgili başlatıcıda, örneğin `Microsoft Teams.desktop` dosyasında, `Exec=` satırındaki URL'yi düzenleyin. Bu satırdaki herhangi bir gerçek `%` karakterini `%%` olarak yazın. Değişiklikler bir sonraki başlatmada geçerli olur. Paket yükleyicisini tekrar çalıştırmak, başlatıcılarını varsayılan URL'lerle değiştirir.

İş oturum açmalarını ayrı tutmak için, her başlatıcının `Exec=` satırına bir tarayıcı veri dizini ekleyin:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Örnek dizini seçtiğiniz mutlak bir yolla değiştirin ve iş oturum açmalarını aralarında paylaşmak için altı başlatıcının tamamında aynı yolu kullanın. Web uygulamaları Omarchy'nin seçili desteklenen tarayıcısını kullanır; varsayılan tarayıcı desteklenmiyorsa önce Chrome'a, ardından Chromium'a geri döner.
