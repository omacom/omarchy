# Tarayıcılar

Omarchy, varsayılan tarayıcı olarak [Google Chrome](https://www.google.com/chrome/) ile birlikte gelir. `Super + Shift + Return` (veya `Super + Shift + B`) onu açar ve `Super + Shift + Alt + B` gizli bir pencere açar. Sisteminin geri kalanıyla uyumlu bir temaya sahiptir ve her [web uygulaması](19-web-apps.md) bunun içinde çalışır.

![Omarchy temasıyla omarchy.org'u gösteren Google Chrome](images/browsers-chrome.webp)

Chrome doğrudan bir tarayıcı penceresine açılır: karşılama ekranı veya oturum açma istemi yoktur, kullanım istatistikleri ve çökme raporları Google'a gönderilmez ve reklam gizliliği istemleri kapatılmıştır. Senkronizasyon istediğinde profil düğmesinden Google hesabında yine de oturum açabilirsin.

Chrome zevkine uygun değilse, ona mahkûm değilsin. Omarchy menüsünde _Install > Browser_ altında [Chromium](https://www.chromium.org/) (Chrome'un türetildiği sade açık kaynaklı sürüm), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) ve [Ladybird](https://ladybird.org/) bulacaksın (Edge yalnızca x86 makinelerde). Birini seç; Omarchy onu kurar, mantıklı varsayılanlarla ayarlar ve mevcut temanı ona uygular.

## Birini varsayılan yapma

Bir tarayıcı kurmak onu terfi ettirmez. Değiştirmek için _Setup > Defaults > Browser_ yoluna git ve birini seç. Geçerli varsayılan bir onay işaretiyle işaretlidir ve henüz sahip olmadığın bir tarayıcıyı seçmek önce onu kurar.

Terminalden şöyle:

```bash
omarchy default browser firefox
```

Argümansız çalıştırırsan geçerli varsayılanı söyler. Bu, tüm sistem için varsayılanı ayarlar, yani yalnızca Omarchy'nin kısayol tuşları buna uymaz. Bir sohbet uygulamasından bir terminal komutuna kadar bir bağlantıyı açan her şey, seçtiğin tarayıcıya gider.

## URL'yi Kopyalama ve Video İndirme

Chromium ailesi tarayıcılar (Chromium'un kendisi, Chrome, Edge, Brave ve Brave Origin) üç Omarchy uzantısıyla birlikte gelir: ikisi tarayıcının dışına, sisteminin geri kalanına ulaşır ve biri WhatsApp'ı toparlar.

**Copy URL**, geçerli sekmenin adresini `Alt + Shift + L` ile panona kopyalar. Bu, adres çubuğuna tıklayıp kopyalamaktan daha hızlıdır ve tarayıcının panosu yerine sistem panosu üzerinden gittiği için, bunu onaylayan bir Omarchy bildirimi alırsın ve URL anında [pano geçmişinde](11-unified-clipboard-history.md) ve diğer her uygulamada kullanılabilir olur. İstersen tıklamayı tercih etmen için bir araç çubuğu düğmesi de vardır.

**Download Video**, baktığın sayfada oynayan videoyu `Alt + Shift + D` ile alır. URL'yi [yt-dlp](https://github.com/yt-dlp/yt-dlp) aracına verir, bu yüzden YouTube'dan çok daha fazlasında çalışır ve indirme `~/Videos` içine iner. Bir bildirim, indirmeyi adıyla ve boyutuyla takip eder ve sonunda tıkladığında videoyu oynatır. İndirme başarısız olursa, nedenini söyler ve tekrar denemeyi teklif eder. Dosyaların başka bir yere gitmesini tercih edersen `OMARCHY_YTDLP_DIR` değişkenini ayarla. Ortam değişkenlerini nereye koyacağını görmek için [SSS](51-faq.md) bölümüne bak.

Her iki uzantı da tarayıcıyla birlikte senin için kurulan küçük bir yardımcı aracılığıyla Omarchy ile konuşur. Bir web sayfasının videosunun ev dizininde ve bir URL'nin pano geçmişinde son bulmasını sağlayan parça budur; normal bir uzantı bunu kendi başına yapamaz.

**WhatsApp Slim**, WhatsApp Web'in sistem temanı takip etmesini sağlar ve pencere dar olduğunda sohbet listesini daraltır.

Bunlar yalnızca Chromium ailesi içindir. Firefox ve Zen bunları almaz.

## Firefox ve Zen

Firefox ve Zen farklı bir ailedir, bu yüzden farklı muamele görürler: Omarchy onları mantıklı varsayılanlarla ayarlar ve yerel Wayland moduna geçirir (Wayland, Omarchy'nin üzerinde çalıştığı görüntü sistemidir); kesirli ölçeklendirme ve akıcı dokunmatik yüzey kaydırma için bunu istersin.

Yukarıdaki Chromium uzantılarını almazlar ve Omarchy tarafından temalandırılmazlar, bu yüzden deneyimin o kısımlarını ayarlamak sana kalır.

## Ladybird

Ladybird, Chromium'un veya Firefox'un motoru yerine kendi motoruna sahip, sıfırdan yazılmış bir tarayıcıdır. Hâlâ alfa aşamasındadır, bu yüzden henüz çalışmayan siteler bekle ve Omarchy onu geldiği gibi kurar: uzantı yok, tema yok, politika yok. Gizli penceresi de yoktur, bu yüzden `Super + Shift + Alt + B` onu kapattığında silinen geçici bir profille açar. [Web uygulamaları](19-web-apps.md) Chrome veya Chromium içinde çalışmaya devam eder.

## Birini tekrar kaldırma

Chrome dâhil bu tarayıcıların herhangi biri _Remove > Browser_ altında tekrar kaldırılabilir. Bağlantılar daha sonra, diğeri hâlâ kuruluysa Chrome veya Chromium'a gider.
