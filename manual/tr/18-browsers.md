# Tarayıcılar

Omarchy, varsayılan tarayıcı olarak [Google Chrome](https://www.google.com/chrome/) ile gelir. `Super + Shift + Return` (veya `Super + Shift + B`) onu açar ve `Super + Shift + Alt + B` gizli bir pencere açar. Sisteminizin geri kalanıyla uyumlu olacak şekilde temalandırılmıştır ve her [web uygulaması](19-web-apps.md) onun içinde çalışır.

![Omarchy temasıyla omarchy.org'u gösteren Google Chrome](images/browsers-chrome.webp)

Chrome doğrudan bir tarayıcı penceresine açılır: karşılama ekranı veya oturum açma istemi yoktur, kullanım istatistikleri ve çökme raporları Google'a gönderilmez ve reklam gizliliği istemleri kapatılmıştır. Senkronizasyonu istediğinizde profil düğmesinden Google hesabınızda yine de oturum açabilirsiniz.

Chrome zevkinize göre değilse ona mahkûm değilsiniz. Omarchy menüsünde _Yükle > Tarayıcı_ altında [Chromium](https://www.chromium.org/) (Chrome'un kendisinden yapıldığı sade, açık kaynaklı sürüm), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) ve [Ladybird](https://ladybird.org/) bulacaksınız (Edge yalnızca x86 makinelerde). Birini seçin; Omarchy onu kurar, mantıklı varsayılanlarla ayarlar ve geçerli temanızı ona uygular.

## Birini varsayılan yapmak

Bir tarayıcı kurmak onu varsayılan yapmaz. Değiştirmek için _Ayarlar > Varsayılanlar > Tarayıcı_ yoluna gidin ve birini seçin. Geçerli varsayılan bir onay işaretiyle işaretlenmiştir ve henüz sahip olmadığınız bir tarayıcıyı seçmek önce onu kurar.

Terminalden şöyle yapılır:

```bash
omarchy default browser firefox
```

Argümansız çalıştırırsanız size geçerli varsayılanı söyler. Bu, varsayılanı tüm sistem için ayarlar, yani buna uyan yalnızca Omarchy'nin kısayol tuşları değildir. Bir sohbet uygulamasından bir terminal komutuna kadar bağlantı açan her şey, seçtiğiniz tarayıcıya gider.

## URL Kopyalama ve Video İndirme

Chromium ailesi tarayıcılar (Chromium'un kendisi, Chrome, Edge, Brave ve Brave Origin), üç Omarchy uzantısıyla gelir: ikisi tarayıcının dışına, sisteminizin geri kalanına ulaşır ve biri WhatsApp'ı toparlar.

**Copy URL**, geçerli sekmenin adresini `Alt + Shift + L` ile panonuza koyar. Bu, adres çubuğuna tıklayıp kopyalamaktan daha hızlıdır ve tarayıcınınki yerine sistem panosu üzerinden gittiği için bir Omarchy bildirim ile onay alırsınız ve URL, [pano geçmişinde](11-unified-clipboard-history.md) ve diğer her uygulamada hemen kullanılabilir olur. Tercih ederseniz tıklamak için bir araç çubuğu düğmesi de vardır.

**Download Video**, baktığınız sayfada oynayan videoyu `Alt + Shift + D` ile alır. URL'yi [yt-dlp](https://github.com/yt-dlp/yt-dlp) aracına verir, bu yüzden YouTube'dan çok daha fazlasında çalışır ve indirme `~/Videos` içine düşer. İlerleme, ses ve parlaklığın kullandığı aynı ekran üstü göstergede görünür; bildirimleri üst üste yığmak yerine yerinde güncellenir. Dosyaların başka bir yere gitmesini isterseniz `OMARCHY_YTDLP_DIR` ayarlayın. Ortam değişkenlerini nereye koyacağınız için [SSS](51-faq.md) bölümüne bakın.

Her iki uzantı da tarayıcıyla birlikte sizin için kurulan küçük bir yardımcı aracılığıyla Omarchy ile konuşur. Bir web sayfasındaki videonun ana dizininize düşmesini ve bir URL'nin pano geçmişinize düşmesini sağlayan parça budur; normal bir uzantı bunu kendi başına yapamaz.

**WhatsApp Slim**, WhatsApp Web'in sistem temanızı izlemesini sağlar ve pencere dar olduğunda sohbet listesini daraltır.

Bunlar yalnızca Chromium ailesine özeldir. Firefox ve Zen bunları almaz.

## Firefox ve Zen

Firefox ve Zen farklı bir ailedir, bu yüzden farklı muamele görürler: Omarchy onları mantıklı varsayılanlarla kurar ve yerel Wayland moduna geçirir (Wayland, Omarchy'nin üzerinde çalıştığı görüntü sistemidir); bunu kesirli ölçekleme ve akıcı dokunmatik yüzey kaydırma için istersiniz.

Yukarıdaki Chromium uzantılarını almazlar ve Omarchy tarafından temalandırılmazlar, bu yüzden deneyimin o kısımlarını ayarlamak size kalır.

## Ladybird

Ladybird, Chromium'un veya Firefox'un motoru yerine kendi motoruyla sıfırdan yazılmış bir tarayıcıdır. Hâlâ alfa aşamasındadır, bu yüzden henüz çalışmayan siteler bekleyin ve Omarchy onu geldiği gibi kurar: uzantı yok, tema yok, politika yok. Gizli penceresi de yoktur, bu yüzden `Super + Shift + Alt + B` onu, kapattığınızda silinen geçici bir profille açar. [Web uygulamaları](19-web-apps.md) Chrome veya Chromium içinde çalışmaya devam eder.

## Birini tekrar kaldırmak

Bu tarayıcıların herhangi biri, Chrome dahil, _Kaldır > Tarayıcı_ altından tekrar kaldırılabilir. Bağlantılar daha sonra, diğeri hâlâ kuruluysa Chrome veya Chromium'a gider.
