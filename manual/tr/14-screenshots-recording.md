# Ekran Görüntüleri ve Kayıt

Ekran üzerinden kapabileceğin her şey `Print Screen` tuşuna bağlıdır. Tek başına bu tuş bir resim çeker ve değiştiriciler bir kayıt, bir renk veya bir bölgenin içindeki metni alır. Klavyende hiç `Print Screen` tuşu yoksa, `Super + Ctrl + Alt + C` aynı ekran görüntüsünü alır ve `Super + Ctrl + C` tüm seti bir menü olarak açar.

| Kısayol | İşlev |
| ------ | -------- |
| `Print Screen` | Ekran görüntüsü |
| `Super + Ctrl + Alt + C` | Ekran görüntüsü |
| `Alt + Print Screen` | Ekran kaydı (veya çalışan kaydı durdur) |
| `Super + Shift + Ctrl + Alt + C` | Menüyü atlayarak sessiz ekran kaydı (durdurmak için tekrar bas) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Bir bölgeden metin çıkar |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Super + Ctrl + .` | Bir resmi veya videoyu dönüştür |

## Ekran Görüntüleri

`Print Screen` (veya `Super + Ctrl + Alt + C`) tuşuna bas; Omarchy'nin ekran görüntüsü aracı olan Omasnap, arayüzü belirmeden önce odaklanılan monitörü yakalar, böylece sen nişan alırken altında hiçbir şey kaymaz. Serbest biçimli bir bölge sürükle, yakalamak için bir pencereye tıkla veya tüm monitörü yakalamak için boş alana tıkla. Kaydırmalı bir bölge yakalamak için çizmeden önce `S` tuşuna bas. Fikrini mi değiştirdin? Omasnap'i kapatmak için aynı tuşa tekrar bas.

Bir alan seçtikten sonra, Omasnap yakalamayı kaydeder, panoya kopyalar ve küçük resmiyle birlikte bir bildirim gösterir, tıpkı kaydedilmiş bir ekran kaydının yaptığı gibi. Kaydedilen görüntüyü resim görüntüleyicinde açmak için Aç'ı, üzerine not eklemek için Düzenle'yi seç.

Not ekleme düzenleyicisi oklar, çizgiler, şekiller, vurgular, numaralı işaretler, metin ve güvenli sansürler çizebilir. Ayrıca görüntünün bir bölümünü kırpabilir veya kesebilir, metnini çıkarabilir ve bir arka plan ekleyebilir. Düzenleyicide, bitmiş PNG'yi kopyalayıp kaydetmek için `Return` tuşuna, kaydetmeden kopyalamak için `Ctrl + C` tuşuna veya kopyalamadan kaydetmek için `Ctrl + S` tuşuna bas.

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` klasörüne, `screenshot-2026-08-13_14-22-05-firefox.png` gibi bir adla düşer. Başka bir dizin kullanmak için `OMASNAP_SCREENSHOT_DIR` ortam değişkenini ayarla. Ortam değişkenlerini nereye koyacağını görmek için [SSS](51-faq.md) sayfasına bak. Omasnap ilk görüntüyü kaydettiğinde dizini oluşturur. Otomatik kaydetmeyi devre dışı bırakmak için `~/.config/omasnap/omasnap.conf` içinde `[output] autosave = false` ayarla; yakalamalar o zaman yalnızca kopyalanır ve 7 saniye boyunca bir önizlemede gösterilir; bu önizlemeyi sabitleme düğmesiyle veya `Ctrl + P` ile ekranda tutabilirsin.

Terminalden, `omarchy screenshot` aynı arayüzü açar ve başlangıç modunu seçebilirsin: `omarchy capture screenshot region`, `windows`, `fullscreen` veya `scroll`. İkinci bir `copy` veya `save` argümanı görüntüyü doğrudan o hedefe gönderir. Çıktıdan önce düzenlemek için, tam ekran düzenleyici için `omarchy screenshot --editor=overlay` veya ayrı bir pencere için `omarchy screenshot --editor=window` kullan.

### Seçiciyi klavyeden kullanmak

Seçim açıkken fareyi hiç kullanmak zorunda değilsin:

| Tuş | İşlev |
| --- | -------- |
| `S` | Kaydırmalı bölge modunu aç/kapat |
| `Super + Arrow keys` | Pencere modunda pencereler arasında gezin |
| `Return` | Vurgulanan pencereyi yakala |
| `Ctrl + A` | Odaklanılan monitörün tamamını yakala |
| `R` | Bu oturumda çizilen son bölgeyi geri getir |
| `Esc` | Omasnap'i kapat |

Bu bağlamalar yalnızca Omasnap açıkken vardır, bu yüzden kendi yapılandırmanındaki hiçbir şeyle çakışamazlar.

## Ekran kaydı

`Alt + Print Screen`, ses bandında ne istediğini soran _Tetikleyici > Yakala > Ekran Kaydı_ menüsünü açar: ses yok, masaüstü sesi, masaüstü artı mikrofon veya masaüstü artı mikrofon artı web kamerası. Sonuncusu yalnızca gerçekten takılı bir kameran varsa görünür. Birini seç; Omarchy'nin kayıt seçicisi bir bölge sürüklemene veya bir pencereye ya da monitöre tıklamana izin verir. Menüyü atlayıp hemen sessiz kaydetmek için `Super + Shift + Ctrl + Alt + C` tuşlarına bas.

Sonuç, `~/Videos` içinde `screenrecording-2026-08-13_14-22-05.mp4` adında bir MP4 olur. Bunu değiştirmek için `OMARCHY_SCREENRECORD_DIR` ayarla, ama şunu unutma: ekran görüntüsü dizininden farklı olarak, bu dizinin zaten var olması gerekir, yoksa kayıt başlamayı reddeder.

Kayıt, gpu-screen-recorder üzerinde çalışır; bu araç GPU üzerinde 60fps hızında kodlama yapar ve gerekirse CPU'ya döner. 4K'dan büyük her şey 4K olarak kaydedilir, böylece dosya her yerde oynatılır. Desteklemediği GPU'larda, örneğin Apple Silicon'dakilerde, Omarchy bunun yerine wf-recorder ile kaydeder.

Kaydederken üst çubukta küçük bir gösterge belirir. Durdurmak için ona tıkla. Ayrıca `Alt + Print Screen` tuşuna tekrar basarak veya _Tetikleyici > Yakala > Ekran Kaydı_ altındaki _Ekran Kaydını Durdur_ öğesiyle de durdurabilirsin; bu öğe yalnızca gerçekten bir şey kaydedilirken görünür.

Durdurmak, dosyayı sana vermeden önce biraz toparlama yapar: ilk kare kırpılır ve ses varsa, ses düzeyi eşitlenir (-14 LUFS'ye) ve en baştaki patlama sesi kısılır. Ardından kayıttan bir küçük resimle birlikte bir bildirim belirir. Dosyayı Omaview içinde oynatmak için _Aç_, Omacut içinde kırpmak için _Kes_ seçeneğini seç.

### Görünür kısayollar

Ekran yayını mı yapıyorsun? _Tetikleyici > Aç/Kapat > Görünür Kısayolları Aç_ seçeneğini aç (veya `omarchy toggle visible-hotkeys` çalıştır); bastığın her kısayol ekranda bir tuş sırası olarak görünür. Yalnızca `Super`, `Ctrl` veya `Alt` içeren kombinasyonlar gösterilir, yazdıkların asla gösterilmez, böylece bir parola kayda girmez. Aynı yerdeki _Görünür Kısayolları Kapat_ bunu tekrar kapatır.

### Web kamerası katmanı

Web kamerasıyla kayıt yaptığında, kamera kaydettiğin şeyin sağ alt köşesinde sabitlenmiş, kırpılmış bir portre penceresi olarak görünür. İhtiyacın olan bir şeyin üzerinde duruyorsa, anında yeniden boyutlandır:

| Kısayol | İşlev |
| ------ | -------- |
| `Super + Alt + [` | Web kamerası katmanını küçült |
| `Super + Alt + ]` | Web kamerası katmanını büyüt |

Üç boyut vardır (küçük, orta ve büyük) ve kısayollar bunlar arasında geçiş yapar. Orta varsayılandır. Boyutlar kayda orantılıdır, bu yüzden kamera 1080p bir monitörü de 6K bir monitörü de kaydetsen karede aynı payı kaplar. Ve tüm ekran yerine bir bölge kaydettiysen, katman monitörün köşesi yerine o bölgenin köşesine sabitlenir, böylece çekimin içinde kalır.

Bunu doğrudan `omarchy capture webcam resize small` ile de çağırabilirsin veya ortaya dönmek için `reset` kullanabilirsin.

## Görüşmede ekranını paylaşma

Bir video görüşmesinde paylaş düğmesine bastığında, ister tarayıcıda ister web uygulaması olarak Google Meet, Zoom, Teams veya Slack içinde ol, Omarchy kendi seçicisini açar ve karşı tarafın ne görmesi gerektiğini sorar. Temanı takip eder ve her seçeneğin bir önizlemesini gösterir.

1. Paylaşımı görüşmeden başlat, diğer sistemlerde yapacağın gibi.
2. Ne paylaşacağını seç: ekranlarından biri (seçici o sekmede açılır), tek bir pencere veya sürükleyerek belirlediğin bir bölge.
3. Önizlemeye tıkla. Tek tıklama yeterlidir.

Paylaşımı görüşmenin kendisinden durdur.

Aynı seçici, ekranını yakalamak isteyen diğer uygulamalar için de açılır.

## Metin, QR kodları ve renkler

`Super + Ctrl + Print Screen` bir bölge seçer ve içindeki metni panoya koyar. Bu, [metin çıkarma](15-text-extraction-dictation.md#text-extraction) bölümünde anlatılıyor.

_Tetikleyici > Yakala > QR Kodu_ aynı numarayı QR kodları için yapar. Kodun bulunduğu bölgeyi seç, çözülen değer panoya gider. Yalnızca QR kodlarına bakar, diğer barkodlara bakmaz.

Çözülen değer panoya gider, başka hiçbir yere gitmez. Yazdırılmaz, bildirimde yer almaz ve [pano geçmişi](11-unified-clipboard-history.md#clipboard-history) içinde kalmaz. QR kodları rutin olarak sırlar taşır, örneğin iki faktörlü kimlik doğrulama için kurulum kodu gibi, ve bunu bir günlükte istemezsin. Yapıştırma yine sorunsuz çalışır.

`Super + Print Screen` (veya _Tetikleyici > Yakala > Renk_) imleci bir damlalığa dönüştürür. Ekranda herhangi bir şeye tıkla, renk panoya düşer. Seçmeden geri çıkmak için kısayola tekrar bas.

## Paylaşmadan önce dönüştürme

4K bir ekran kaydı veya telefonundan gelen ham bir HEIC genellikle öylece göndermek için çok büyüktür. `Super + Ctrl + .` (veya _Tetikleyici > Dönüştür_) bunu çözer. Sana `~/Pictures` ve `~/Videos` üzerinde bulanık aramalı bir dosya seçici sunar, ardından bir biçim ve bir boyut sorar.

Resimler yüksek, orta veya düşük kalitede jpg veya png'ye gider; bunlar genişliği 3160, 2160 ve 1080 pikselle sınırlar. Videolar 4k, 1080p veya 720p olarak mp4 veya animasyonlu gif'e gider. Dönüştürülen dosya, adında çözünürlükle birlikte orijinalin yanına yazılır (`demo-1080p.mp4`) ve yol, dosya URI'si olarak panoya kopyalanır, böylece dosya bırakmayı kabul eden bir uygulamaya doğrudan yapıştırabilirsin.

Ne istediğini zaten biliyorsan terminalden de çalışır: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ayrıca bir görüntüyü ASCII sanatına dönüştüren `omarchy transcode ascii` de vardır. O çoğunlukla [markalaşma](42-branding.md) içindir.

### Büyütme ve yazıya dökme

İki komut daha [yerel modeller](32-ai.md#local-models) kullanır, böylece hiçbir şey makineni terk etmez:

- `omarchy media upscale photo.png --5k` bir resmi büyütür ve orijinalin yanına kaydeder. Modeli önce `omarchy models use best upscale` ile kur.
- `omarchy media transcribe meeting.m4a` bir kayıtta veya videoda söylenenleri yazdırır ve `omarchy media transcribe talk.mp4 -o talk.srt` altyazı oluşturur. Modeli önce `omarchy models use best voice` ile kur.

## Bir yere gönderme

Dosyayı aldıktan sonra, `Super + Ctrl + S` Paylaş menüsünü açar ve LocalSend aracılığıyla ağındaki başka bir cihaza gönderir. Bunun için [LocalSend](20-guis.md#localsend) bölümüne bak.
