# Ekran Görüntüleri ve Kayıt

Ekrandan alabileceğiniz her şey `Print Screen` tuşuna bağlıdır. Tuş tek başına bir görüntü çeker, değiştiriciler ise bir kaydı, bir rengi ya da bir bölgenin içindeki metni alır. Klavyenizde hiç `Print Screen` tuşu yoksa `Super + Ctrl + Alt + C` aynı ekran görüntüsünü çeker, `Super + Ctrl + C` ise tüm seti bir menü olarak açar.

| Kısayol Tuşu | İşlev |
| ------ | -------- |
| `Print Screen` | Ekran görüntüsü |
| `Super + Ctrl + Alt + C` | Ekran görüntüsü |
| `Alt + Print Screen` | Ekran kaydı (ya da çalışan kaydı durdur) |
| `Super + Shift + Ctrl + Alt + C` | Menüyü atlayarak sessiz ekran kaydı (durdurmak için tekrar basın) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Bir bölgeden metin çıkar |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Super + Ctrl + .` | Bir resmi ya da videoyu dönüştür |

## Ekran Görüntüleri

`Print Screen` (ya da `Super + Ctrl + Alt + C`) tuşuna basın; Omarchy'nin ekran görüntüsü aracı Omasnap, katmanı görünmeden önce odaklanılan monitörü yakalar, böylece siz nişan alırken altınızda hiçbir şey kaymaz. Serbest biçimli bir bölgeyi sürükleyin, yakalamak için bir pencereye tıklayın ya da tüm monitörü yakalamak için boş alana tıklayın. Kayan bir bölge yakalamak için çizmeden önce `S` tuşuna basın. Fikrinizi mi değiştirdiniz? Omasnap'i kapatmak için aynı tuşa tekrar basın.

Bir alan seçtikten sonra Omasnap yakalamayı kaydeder, panoya kopyalar ve kaydedilmiş bir ekran kaydının yaptığı gibi küçük resmiyle birlikte bir bildirim gösterir. Kaydedilmiş çekimi resim görüntüleyicinizde görmek için Aç'ı, açıklama eklemek için Düzenle'yi seçin.

Açıklama düzenleyicisi oklar, çizgiler, şekiller, vurgular, numaralı işaretçiler, metin ve güvenli redaksiyonlar çizebilir. Ayrıca görüntünün bir bölümünü kırpabilir ya da kesebilir, metnini çıkarabilir ve bir arka plan ekleyebilir. Düzenleyicide, bitmiş PNG'yi kopyalayıp kaydetmek için `Return`, kaydetmeden kopyalamak için `Ctrl + C`, kopyalamadan kaydetmek için `Ctrl + S` tuşuna basın.

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` dizinine, `screenshot-2026-08-13_14-22-05-firefox.png` gibi bir adla düşer. Başka bir dizin kullanmak için `OMASNAP_SCREENSHOT_DIR` ortam değişkenini ayarlayın. Ortam değişkenlerinin nereye konulacağını öğrenmek için [SSS](51-faq.md) sayfasına bakın. Omasnap, ilk çekimi kaydettiğinde dizini oluşturur. Otomatik kaydetmeyi devre dışı bırakmak için `~/.config/omasnap/omasnap.conf` içinde `[output] autosave = false` ayarını yapın; yakalamalar o zaman yalnızca kopyalanır ve sabitleme düğmesiyle ya da `Ctrl + P` ile ekranda tutabileceğiniz, 7 saniye boyunca gösterilen bir önizlemede gösterilir.

Terminalden `omarchy screenshot` aynı katmanı açar ve başlangıç modunu seçebilirsiniz: `omarchy capture screenshot region`, `windows`, `fullscreen` ya da `scroll`. `copy` ya da `save` şeklindeki ikinci bir bağımsız değişken, çekimi doğrudan o hedefe gönderir. Çıktıdan önce düzenlemek için tam ekran bir düzenleyici için `omarchy screenshot --editor=overlay`, ayrı bir pencere için `omarchy screenshot --editor=window` komutunu kullanın.

### Seçiciyi klavyeden kullanmak

Seçim açıkken fareyi hiç kullanmanız gerekmez:

| Tuş | İşlev |
| --- | -------- |
| `S` | Kayan bölge modunu aç/kapat |
| `Super + Arrow keys` | Pencere modunda pencereler arasında gezin |
| `Return` | Vurgulanan pencereyi yakala |
| `Ctrl + A` | Odaklanılan monitörün tamamını yakala |
| `R` | Bu oturumda çizilen son bölgeyi geri getir |
| `Esc` | Omasnap'i kapat |

Bu bağlamalar yalnızca Omasnap açıkken vardır, bu yüzden kendi yapılandırmanızdaki hiçbir şeyle çakışamazlar.

## Ekran kaydı

`Alt + Print Screen`, film müziğinde ne istediğinizi soran _Tetikleyici > Yakala > Ekran Kaydı_ menüsünü açar: ses yok, masaüstü sesi, masaüstü artı mikrofon ya da masaüstü artı mikrofon artı web kamerası. Sonuncusu yalnızca gerçekten takılı bir kameranız varsa görünür. Birini seçin; Omarchy'nin kayıt seçicisi bir bölge sürüklemenize ya da bir pencereye veya monitöre tıklamanıza izin verir. Menüyü atlayıp hemen sessiz kayıt yapmak için `Super + Shift + Ctrl + Alt + C` tuşlarına basın.

Sonuç, `~/Videos` içinde `screenrecording-2026-08-13_14-22-05.mp4` adında bir MP4 olur. Bunu değiştirmek için `OMARCHY_SCREENRECORD_DIR` değişkenini ayarlayın, ancak ekran görüntüsü dizininden farklı olarak bu dizinin önceden var olması gerektiğini, yoksa kaydın başlamayı reddedeceğini unutmayın.

Kayıt gpu-screen-recorder üzerinde çalışır; GPU üzerinde 60fps hızında kodlama yapar ve gerekirse CPU'ya geri döner. 4K'dan büyük her şey 4K olarak kaydedilir, böylece dosya her yerde oynatılır. Apple Silicon'ınki gibi desteklemediği GPU'larda Omarchy bunun yerine wf-recorder ile kayıt yapar.

Kayıt yaparken üst çubukta küçük bir gösterge görünür. Durdurmak için ona tıklayın. Ayrıca `Alt + Print Screen` tuşuna tekrar basarak ya da yalnızca gerçekten bir şey kaydedilirken görünen _Tetikleyici > Yakala > Ekran Kaydı_ altındaki _Ekran Kaydını Durdur_ girdisiyle de durdurabilirsiniz.

Durdurma, dosyayı size vermeden önce biraz temizlik yapar: ilk kare kırpılır ve ses varsa ses yüksekliği eşitlenir (-14 LUFS değerine) ve en baştaki patlama sesi susturulur. Ardından kayıttan bir küçük resim içeren bir bildirim görünür. Dosyayı Omaview içinde oynatmak için _Aç_, Omacut içinde kırpmak için _Kes_ seçeneğini seçin.

### Görünür kısayol tuşları

Bir ekran yayını mı yapıyorsunuz? _Tetikleyici > Aç/Kapat > Görünür Kısayol Tuşlarını Aç_ seçeneğini açın (ya da `omarchy toggle visible-hotkeys` komutunu çalıştırın); bastığınız her kısayol tuşu ekranda bir tuş satırı olarak görünür. Yalnızca `Super`, `Ctrl` ya da `Alt` içeren kombinasyonlar gösterilir, yazdıklarınız asla gösterilmez, böylece bir parola kayda girmez. Aynı yerdeki _Görünür Kısayol Tuşlarını Kapat_ seçeneği bunu tekrar kapatır.

### Web kamerası katmanı

Bir web kamerasıyla kayıt yaptığınızda kamera, kaydettiğiniz şeyin sağ alt köşesinde sabitlenmiş, kırpılmış bir portre penceresi olarak görünür. İhtiyacınız olan bir şeyin üzerinde duruyorsa anında yeniden boyutlandırın:

| Kısayol Tuşu | İşlev |
| ------ | -------- |
| `Super + Alt + [` | Web kamerası katmanını küçült |
| `Super + Alt + ]` | Web kamerası katmanını büyüt |

Üç boyut vardır (küçük, orta ve büyük) ve kısayol tuşları bunlar arasında adım adım geçiş yapar. Orta varsayılandır. Kayda orantılıdırlar, bu yüzden 1080p bir monitörü de 6K bir monitörü de kaydetseniz kamera karenin aynı payını kaplar. Tüm bir ekran yerine bir bölge kaydettiyseniz katman, monitörün köşesi yerine o bölgenin köşesine sabitlenir, böylece çekimin içinde kalır.

Bunu doğrudan `omarchy capture webcam resize small` ile ya da orta boyuta geri dönmek için `reset` ile de çağırabilirsiniz.

## Bir görüşmede ekranınızı paylaşma

Google Meet, Zoom, Teams ya da Slack içinde, tarayıcıda ya da bir web uygulaması olarak bir video görüşmesinde paylaş düğmesine bastığınızda Omarchy kendi seçicisini açar ve diğer tarafın ne görmesi gerektiğini sorar. Temanızı izler ve her seçimin bir önizlemesini gösterir.

1. Görüşmeden paylaşmaya başlayın, başka herhangi bir sistemde yapacağınız gibi.
2. Paylaşılacak öğeyi seçin: ekranlarınızdan biri (seçicinin açıldığı sekme budur), tek bir pencere ya da sürükleyerek belirlediğiniz bir bölge.
3. Önizlemeye tıklayın. Tek tıklama yeterlidir.

Paylaşmayı görüşmenin kendisinden durdurun.

Aynı seçici, ekranınızı yakalamak isteyen başka herhangi bir uygulama için de görünür.

## Metin, QR kodları ve renkler

`Super + Ctrl + Print Screen` bir bölge seçer ve içindeki metni panoya koyar. Bu, [metin çıkarma](15-text-extraction-dictation.md#text-extraction) bölümünde anlatılır.

_Tetikleyici > Yakala > QR Kodu_ QR kodları için aynı numarayı yapar. Kodu içeren bölgeyi seçin; çözülen değer panoya gider. Yalnızca QR kodlarına bakar, başka barkodlara bakmaz.

Çözülen değer panoya gider, başka hiçbir yere gitmez. Yazdırılmaz, bildirimde yer almaz ve [pano geçmişinde](11-unified-clipboard-history.md#clipboard-history) kalmaz. QR kodları rutin olarak iki faktörlü kimlik doğrulama kurulum kodu gibi sırlar taşır ve bunun bir günlüğe girmesini istemezsiniz. Yapıştırma yine de sorunsuz çalışır.

`Super + Print Screen` (ya da _Tetikleyici > Yakala > Renk_) imleci bir damlalığa dönüştürür. Ekrandaki herhangi bir şeye tıklayın; renk panoya düşer. Seçmeden geri çıkmak için kısayol tuşuna tekrar basın.

## Paylaşmadan önce dönüştürme

4K bir ekran kaydı ya da telefonunuzdan ham bir HEIC genellikle öylece göndermek için fazla büyüktür. `Super + Ctrl + .` (ya da _Tetikleyici > Dönüştür_) bunu düzeltir. `~/Pictures` ve `~/Videos` üzerinde bulanık bir dosya seçicisi sunar, ardından bir biçim ve bir boyut sorar.

Resimler yüksek, orta ya da düşük kalitede jpg ya da png olur; bunlar genişliği 3160, 2160 ve 1080 pikselde sınırlar. Videolar 4k, 1080p ya da 720p kalitesinde mp4 ya da hareketli bir gif olur. Dönüştürülen dosya, adında çözünürlükle birlikte (`demo-1080p.mp4`) orijinalin yanına yazılır ve yol, dosya bırakmayı kabul eden bir uygulamaya doğrudan yapıştırabilmeniz için bir dosya URI'si olarak panoya kopyalanır.

Ne istediğinizi zaten biliyorsanız terminalden de çalışır: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ayrıca bir resmi ASCII sanatına dönüştüren `omarchy transcode ascii` de vardır. O çoğunlukla [markalama](42-branding.md) içindir.

## Bir yere gönderme

Dosyayı aldıktan sonra `Super + Ctrl + S` Paylaş menüsünü açar ve dosyayı LocalSend aracılığıyla ağınızdaki başka bir cihaza gönderir. Bunun için [LocalSend](20-guis.md#localsend) sayfasına bakın.
