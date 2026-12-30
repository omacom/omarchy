# Ekran Görüntüleri ve Kayıt

Ekrandan kapabileceğiniz her şey `Print Screen` tuşuna bağlı. Tek başına tek tuş bir resim çeker, değiştiriciler de bir kayıt alır, bir renk seçer ya da bir bölgenin içindeki metni alır. Klavyenizde `Print Screen` tuşu hiç yoksa `Super + Ctrl + Alt + C` aynı ekran görüntüsünü çeker, `Super + Ctrl + C` de tüm seti bir menü olarak açar.

| Kısayol | İşlev |
| ------ | -------- |
| `Print Screen` | Ekran görüntüsü |
| `Super + Ctrl + Alt + C` | Ekran görüntüsü |
| `Alt + Print Screen` | Ekran kaydı (ya da çalışmakta olanı durdur) |
| `Super + Shift + Ctrl + Alt + C` | Menüyü atlayarak sessiz ekran kaydı (durdurmak için tekrar basın) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Bir bölgeden metin çıkar |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Super + Ctrl + .` | Bir resmi ya da videoyu dönüştür |

## Ekran Görüntüleri

`Print Screen` tuşuna (ya da `Super + Ctrl + Alt + C` tuşlarına) basın; Omarchy'nin ekran görüntüsü aracı Omasnap, kendi katmanı belirmeden önce odaklanılan monitörü yakalar, böylece siz nişan alırken altınızda hiçbir şey kaymaz. Serbest biçimli bir bölge sürükleyin, yakalamak için bir pencereye tıklayın ya da tüm monitörü yakalamak için boş alana tıklayın. Kaydırmalı bir bölge yakalamak için çizmeden önce `S` tuşuna basın. Fikrinizi mi değiştirdiniz? Omasnap'i kapatmak için aynı tuşa tekrar basın.

Bir alan seçtikten sonra Omasnap yakalamayı kaydeder, panoya kopyalar ve kaydedilmiş bir ekran kaydının yaptığı gibi küçük resmiyle birlikte bir bildirim gösterir. Kaydedilen çekimi resim görüntüleyicinizde görmek için Aç'ı, üzerine açıklama eklemek için Düzenle'yi seçin.

Açıklama düzenleyicisi oklar, çizgiler, şekiller, vurgular, numaralı işaretler, metin ve güvenli sansürler çizebilir. Ayrıca resmi kırpabilir ya da bir kısmını kesebilir, metnini çıkarabilir ve bir arka plan ekleyebilir. Düzenleyicide bitmiş PNG'yi kopyalayıp kaydetmek için `Return` tuşuna, kaydetmeden kopyalamak için `Ctrl + C` tuşlarına ya da kopyalamadan kaydetmek için `Ctrl + S` tuşlarına basın.

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` klasörüne, `screenshot-2026-08-13_14-22-05-firefox.png` gibi bir adla düşer. Başka bir dizin kullanmak için `OMASNAP_SCREENSHOT_DIR` ortam değişkenini ayarlayın. Ortam değişkenlerinin nereye konulacağı için [SSS](51-faq.md) bölümüne bakın. Omasnap ilk çekimi kaydederken dizini oluşturur. Otomatik kaydetmeyi devre dışı bırakmak için `~/.config/omasnap/omasnap.conf` dosyasında `[output] autosave = false` ayarını yapın; yakalamalar o zaman yalnızca kopyalanır ve 7 saniye boyunca bir önizlemede gösterilir, bunu da sabitleme düğmesiyle ya da `Ctrl + P` tuşlarıyla ekranda tutabilirsiniz.

Terminalden `omarchy screenshot` aynı katmanı açar ve başlangıç modunu seçebilirsiniz: `omarchy capture screenshot region`, `windows`, `fullscreen` ya da `scroll`. `copy` ya da `save` şeklindeki ikinci bir argüman, çekimi doğrudan o hedefe gönderir. Çıktıdan önce düzenlemek için tam ekran bir düzenleyici için `omarchy screenshot --editor=overlay`, ayrı bir pencere için `omarchy screenshot --editor=window` komutunu kullanın.

### Seçiciyi klavyeden kullanmak

Seçim açıkken mouse'u hiç kullanmanız gerekmez:

| Tuş | İşlev |
| --- | -------- |
| `S` | Kaydırmalı bölge modunu aç/kapat |
| `Super + Arrow keys` | Window modunda pencereler arasında gez |
| `Return` | Vurgulanan pencereyi yakala |
| `Ctrl + A` | Odaklanılan monitörün tamamını yakala |
| `R` | Bu oturumda çizilen son bölgeyi geri getir |
| `Esc` | Omasnap'i kapat |

Bu bağlamalar yalnızca Omasnap açıkken vardır, bu yüzden kendi yapılandırmanızdaki hiçbir şeyle çakışamazlar.

## Ekran kaydı

`Alt + Print Screen`, film müziğinde ne istediğinizi soran _Trigger > Capture > Screenrecord_ yolunu açar: ses yok, masaüstü sesi, masaüstü artı mikrofon ya da masaüstü artı mikrofon artı web kamerası. Sonuncusu yalnızca gerçekten takılı bir kameranız varsa görünür. Birini seçin; Omarchy'nin kayıt seçicisi bir bölge sürüklemenize ya da bir pencereye veya monitöre tıklamanıza izin verir. Menüyü atlayıp hemen sessiz kayda başlamak için `Super + Shift + Ctrl + Alt + C` tuşlarına basın.

Sonuç, `~/Videos` içinde `screenrecording-2026-08-13_14-22-05.mp4` adında bir MP4 olur. Bunu değiştirmek için `OMARCHY_SCREENRECORD_DIR` değişkenini ayarlayın, ama ekran görüntüsü dizininden farklı olarak bu dizinin önceden var olması gerektiğini, yoksa kaydın başlamayı reddedeceğini unutmayın.

Kayıt, GPU üzerinde 60fps hızında kodlama yapan ve gerekirse CPU'ya geri dönen gpu-screen-recorder üzerinde çalışır. 4K'dan büyük her şey 4K olarak kaydedilir, böylece dosya her yerde oynar. Desteklemediği GPU'larda, örneğin Apple Silicon'dakilerde, Omarchy bunun yerine wf-recorder ile kayıt yapar.

Kayıt yaparken üst çubukta küçük bir gösterge belirir. Durdurmak için ona tıklayın. `Alt + Print Screen` tuşlarına tekrar basarak ya da yalnızca bir şey gerçekten kayıt yaparken görünen _Trigger > Capture > Screenrecord_ altındaki _Stop Screenrecording_ girişini kullanarak da durdurabilirsiniz.

Durdurmak, dosyayı size vermeden önce biraz düzenleme yapar: ilk kare kırpılır ve ses varsa ses yüksekliği eşitlenir (-14 LUFS değerine) ve en baştaki patlama sesi susturulur. Ardından kayıttan bir küçük resimle birlikte bir bildirim belirir. Dosyayı Omaview içinde oynatmak için _Open_ seçeneğini, Omacut içinde kırpmak için _Cut_ seçeneğini seçin.

### Web kamerası yerleşimi

Web kamerasıyla kayıt yaptığınızda kamera, kaydettiğiniz şeyin sağ alt köşesinde sabitlenmiş, kırpılmış bir portre penceresi olarak belirir. İhtiyacınız olan bir şeyin üstünde duruyorsa anında yeniden boyutlandırın:

| Kısayol | İşlev |
| ------ | -------- |
| `Super + Alt + [` | Web kamerası yerleşimini küçült |
| `Super + Alt + ]` | Web kamerası yerleşimini büyüt |

Üç boyut vardır (küçük, orta ve büyük) ve kısayollar bunlar arasında adım adım geçiş yapar. Orta varsayılandır. Kayda orantılıdırlar, bu yüzden ister 1080p bir monitörü ister 6K bir monitörü kaydedin, kamera karenin aynı payını kaplar. Ve bir görüntünün tamamı yerine bir bölge kaydettiyseniz yerleşim monitörün köşesi yerine o bölgenin köşesine demirler, böylece çekimin içinde kalır.

Bunu doğrudan `omarchy capture webcam resize small` ile ya da ortaya geri dönmek için `reset` ile de çağırabilirsiniz.

## Ekranınızı bir görüşmede paylaşma

Bir video görüşmesinde paylaş düğmesine bastığınızda, bu ister tarayıcıda ister bir web uygulaması olarak Google Meet, Zoom, Teams ya da Slack olsun, Omarchy kendi seçicisini açar ve diğer tarafın ne göreceğini sorar. Temanızı takip eder ve her seçimin bir önizlemesini gösterir.

1. Görüşmeden paylaşımı başlatın, başka herhangi bir sistemde yapacağınız gibi.
2. Ne paylaşacağınızı seçin: ekranlarınızdan biri (seçicinin açıldığı sekme budur), tek bir pencere ya da sürükleyerek oluşturduğunuz bir bölge.
3. Önizlemeye tıklayın. Tek tıklama yeterlidir.

Paylaşımı görüşmenin kendisinden durdurun.

Aynı seçici, ekranınızı yakalamak isteyen başka herhangi bir uygulama için de karşınıza çıkar.

## Metin, QR kodları ve renkler

`Super + Ctrl + Print Screen` bir bölge seçer ve içindeki metni panoya koyar. Bu, [metin çıkarma](15-text-extraction-dictation.md#text-extraction) bölümünde anlatılmıştır.

_Trigger > Capture > QR Code_ aynı numarayı QR kodları için yapar. İçinde kod olan bölgeyi seçin, çözülen değer panoya gider. Yalnızca QR kodlarına bakar, başka barkodlara bakmaz.

Çözülen değer panoya gider ve başka hiçbir yere gitmez. Yazdırılmaz, bildirimde yer almaz ve [pano geçmişi](11-unified-clipboard-history.md#clipboard-history) içinde kalmaz. QR kodları rutin olarak iki faktörlü kimlik doğrulama için kurulum kodu gibi sırlar taşır ve bunu bir günlükte istemezsiniz. Yapıştırma yine sorunsuz çalışır.

`Super + Print Screen` (ya da _Trigger > Capture > Color_) imleci bir damlalığa dönüştürür. Ekrandaki herhangi bir şeye tıklayın, renk panoya düşsün. Seçmeden geri çıkmak için kısayola tekrar basın.

## Paylaşmadan önce kod dönüştürme

4K bir ekran kaydı ya da telefonunuzdan ham bir HEIC, genellikle gönderilemeyecek kadar büyüktür. `Super + Ctrl + .` (ya da _Trigger > Transcode_) bunu düzeltir. Size `~/Pictures` ve `~/Videos` üzerinde bulanık bir dosya seçici sunar, ardından bir format ve bir boyut sorar.

Resimler, genişliği 3160, 2160 ve 1080 piksel ile sınırlayan yüksek, orta ya da düşük kalitede jpg ya da png olur. Videolar 4k, 1080p ya da 720p kalitesinde mp4 ya da animasyonlu bir gif olur. Dönüştürülen dosya, adında çözünürlükle birlikte orijinalin yanına yazılır (`demo-1080p.mp4`) ve yol, bir dosya URI'si olarak panoya kopyalanır, böylece onu dosya bırakmayı kabul eden bir uygulamaya doğrudan yapıştırabilirsiniz.

Ne istediğinizi zaten biliyorsanız terminalden de çalışır: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Bir resmi ASCII sanatına dönüştüren `omarchy transcode ascii` de vardır. O çoğunlukla [markalama](42-branding.md) içindir.

## Bir yere gönderme

Dosyayı aldıktan sonra `Super + Ctrl + S`, Share menüsünü açar ve LocalSend aracılığıyla ağınızdaki başka bir cihaza gönderir. Bunun için [LocalSend](20-guis.md#localsend) bölümüne bakın.
