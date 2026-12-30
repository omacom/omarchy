# Web Uygulamaları

Bir web uygulaması, kendi çerçevesiz penceresinde açılan, Omarchy menüsünde ve uygulamalar ızgarasında kendi girişi olan ve isterseniz kendi kısayolu da olan bir web sitesidir. Uygulama gibi hissettirir ama altında tarayıcınız çalışır. Omarchy bir dizi web uygulamasıyla birlikte gelir ve siz de herhangi bir siteyi ekleyebilirsiniz.

## Kendi web uygulamanızı ekleme

Omarchy menüsünde (`Super + Space`) _Install > Web App_ seçeneğini kullanarak bir web uygulaması ekleyin. Uygulama adını, uygulama URL'sini ve site ikonu kendisi alamazsa ikon URL'sini soracaktır. Birçok popüler web uygulaması için harika PNG ikonlarını [Dashboard Icons](https://dashboardicons.com) adresinde bulabilirsiniz.

Ardından Omarchy menüsü (`Super + Space`) üzerinden erişilebilir olacaktır. Ona bir kısayol vermek veya mevcut kısayollardan birini değiştirmek için _Setup > Keyboard > Keybindings_ bölümüne gidin.

Bir web uygulamasını kaldırmak isterseniz, Omarchy menüsünde _Remove > Web App_ bölümüne gitmeniz yeterlidir.

Bilmeniz gereken iki şey:

- Tüm hesaplarınıza web uygulamalarını kullanmadan önce normal bir tarayıcıda giriş yapmanız en iyisidir. Çerçevesiz pencere 1Password ile iyi çalışmaz, bu yüzden önceden giriş yapmış olmak daha kolaydır.
- Bir web uygulamasındayken, `Alt + Shift + L` kısayolunu kullanarak geçerli URL'yi panoya kopyalayabilirsiniz.

## Önceden kurulu gelen web uygulamaları

| Web uygulaması | Kısayol | Nedir |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` yeni bir e-posta için) | Gmail, Outlook veya Apple Mail'den bıkmış kişiler için harika bir alternatif olan bir e-posta hizmeti. Omarchy'nin ortaya çıktığı yer olan [37signals](https://37signals.com/) tarafından yapılmıştır |
| HEY Calendar | `Super + Shift + C` | HEY ile birlikte gelen takvim |
| [Basecamp](https://basecamp.com/) | Omarchy menüsü | Küçük ekiplerin, Trello, Slack, Asana, Notion veya her neyse onun karmakarışık hali yerine her şeyi tek bir yerde toplayarak daha hızlı hareket etmesine yardımcı olan bir proje yönetimi hizmeti. Bu da 37signals tarafından yapılmıştır |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Dünyanın en popüler AI sohbet botu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI'nin sohbet botu |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Dünyanın en popüler mesajlaşma hizmetlerinden biri. Omarchy'nin WhatsApp Slim uzantısıyla açılır; bu uzantı, temanıza uymasını sağlar ve pencere dar olduğunda sohbet listesini daraltır |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` yeni bir gönderi için) | Haberlerin ilk çıktığı yer |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Dünyanın en popüler video platformu |
| [Netflix](https://www.netflix.com/) | Omarchy menüsü | Yeni kurulumlara dahildir |
| [Zoom](https://zoom.us/) | Omarchy menüsü | ABD'de kullanılan en popüler görüntülü sohbet sistemi. Omarchy, Zoom'un web istemcisini sarar ve Zoom toplantı bağlantıları doğrudan orada açılır. Ücretli bir hesap olmadan 40 dakikalık toplantılar yapılabilir |
| [Discord](https://discord.com/) | Omarchy menüsü | Çoğu oyun ve açık kaynak topluluğunun takıldığı yer; [Omarchy'nin kendi topluluğu](https://discord.gg/tXFUdasqhY) da dahil |

[Spotify](22-commercial-apps-services.md#spotify) da `Super + Shift + M` kısayoluyla bir web uygulamasıdır. Çin sürümü, Çin anakarasında çalışmayan hizmetleri yerel olanlarla değiştirir; bkz. [uygulamaları başlatma](10-hotkeys.md#launching-apps).

## Google uygulamaları

Yeni kurulumlar, Omarchy menüsünde bir _Google Services_ başlatıcısıyla birlikte gelir. Onu açtığınızda yerini aşağıdaki web uygulamaları alır.

Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets ve Slides'ı web uygulamaları olarak eklemek için _Install > Service > Google_ seçeneğini seçin. Paketi _Remove > Service > Google_ ile kaldırın veya tek tek uygulamaları _Remove > Web App_ ile kaldırın. _Remove > Preinstalls_ paketi yerinde bırakır.

İkisinin kısayolu vardır ve bu kısayollar, paketi kurmuş olsanız da olmasanız da siteyi açar: Messages için `Super + Shift + Ctrl + G` ve Photos için `Super + Shift + P`.

## Microsoft uygulamaları

Outlook, Word, Excel, PowerPoint, Teams ve OneDrive'ı web uygulamaları olarak eklemek için _Install > Service > Microsoft_ seçeneğini seçin. Her uygulamanın kendi başlatıcısı vardır ve ticari Microsoft 365 URL'lerini ve mevcut tarayıcı profilinizi kullanarak doğrudan açılır. Omarchy'nin diğer web uygulamalarıyla aynı çerçevesiz pencerelerde açılırlar; ayrı Teams for Linux istemcisini kurmazlar.

Paketi _Remove > Service > Microsoft_ ile kaldırın veya tek tek uygulamaları _Remove > Web App_ ile kaldırın. İstediğiniz uygulamaları yalnızca _Install > Web App_ üzerinden de kurabilirsiniz.

### Diğer Microsoft bulutları ve iş profilleri

Bir devlet veya egemen bulut için, `~/.local/share/applications/` altındaki ilgili başlatıcıda, örneğin `Microsoft Teams.desktop` dosyasında, `Exec=` satırındaki URL'yi, kuruluşunuz tarafından sağlanan URL'yi kullanarak düzenleyin. O satırdaki herhangi bir gerçek `%` karakterini `%%` olarak yazın. Değişiklikler bir sonraki başlatmada geçerli olur. Paket kurucusunu tekrar çalıştırmak, başlatıcılarını varsayılan URL'lerle değiştirir.

İş oturumlarını ayrı tutmak için, her başlatıcının `Exec=` satırına bir tarayıcı veri dizini ekleyin:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Örnek dizini, seçtiğiniz mutlak bir yolla değiştirin ve iş oturumlarını aralarında paylaşmak için altı başlatıcının tümünde aynı yolu kullanın. Web uygulamaları, Omarchy'nin seçtiği desteklenen tarayıcıyı kullanır; varsayılan tarayıcı desteklenmiyorsa önce Chrome'a, sonra Chromium'a geri döner.
