# Ekran Görüntüleri ve Kayıt

Ekrandan yakalayabileceğiniz her şey Print Screen tuşuna bağlıdır. Tuş tek başına bir fotoğraf çeker ve değiştiriciler bir kayıt, bir renk ya da bir bölgenin içindeki metni alır. Klavyenizde hiç Print Screen tuşu yoksa, `Super + Ctrl + Alt + C` aynı ekran görüntüsünü alır ve `Super + Ctrl + C` tüm seti bir menü olarak açar.

| Kısayol | İşlev |
| ------ | -------- |
| `Print Screen` | Ekran görüntüsü |
| `Super + Ctrl + Alt + C` | Ekran görüntüsü |
| `Alt + Print Screen` | Ekran kaydı (veya çalışanı durdur) |
| `Super + Shift + Ctrl + Alt + C` | Menüyü atlayarak sessiz ekran kaydı (durdurmak için tekrar basın) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Bir bölgeden metin çıkar |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Super + Ctrl + .` | Bir resmi veya videoyu dönüştür |

## Ekran Görüntüleri

`Print Screen` (veya `Super + Ctrl + Alt + C`) tuşuna basın; Omasnap, kaplaması görünmeden önce odaklanılan monitörü yakalar, böylece siz nişan alırken hiçbir şey altınızda kaymaz. Serbest biçimli bir bölge sürükleyin, yakalamak için bir pencereye tıklayın veya tüm monitörü yakalamak için boş alana tıklayın. Kaydırmalı bir bölge yakalamak için çizmeden önce `S` tuşuna basın. Fikrinizi mi değiştirdiniz? Omasnap'i kapatmak için aynı tuşa tekrar basın.

Bir alan seçtikten sonra Omasnap yakalamayı kaydeder, panoya kopyalar ve küçük resmiyle birlikte bir bildirim gösterir, tıpkı kaydedilmiş bir ekran kaydının yaptığı gibi. Kaydedilen görüntüyü resim görüntüleyicinizde görmek için Open'ı, üzerine not eklemek için Edit'i seçin.

Not ekleme düzenleyicisi oklar, çizgiler, şekiller, vurgular, numaralı işaretler, metin ve güvenli sansürler çizebilir; görüntünün bir kısmını kırpabilir veya kesebilir; metnini OCR ile çıkarabilir; ve bir arka plan ekleyebilir. Düzenleyicide, bitmiş PNG'yi kopyalayıp kaydetmek için `Enter`, kaydetmeden kopyalamak için `Ctrl + C` veya kopyalamadan kaydetmek için `Ctrl + S` tuşuna basın.

Kaydedilen ekran görüntüleri varsayılan olarak `~/Pictures/Screenshots` içine, `screenshot-2026-08-13_14-22-05-firefox.png` gibi bir adla düşer. Başka bir dizin kullanmak için `OMASNAP_SCREENSHOT_DIR` değişkenini ayarlayın — oturum ortam değişkenlerini nereye koyacağınız için [SSS'ye](46-faq.md) bakın. Omasnap ilk görüntüyü kaydederken dizini oluşturur. Otomatik kaydetmeyi devre dışı bırakmak için `~/.config/omasnap/omasnap.conf` içinde `[output] autosave = false` ayarını yapın; yakalamalar o zaman yalnızca kopyalanır ve 7 saniye boyunca bir önizlemede gösterilir, bunu sabitleme düğmesiyle veya `Ctrl + P` ile ekranda tutabilirsiniz.

Terminalden, `omarchy screenshot` aynı kaplamayı açar ve başlangıç modunu seçebilirsiniz: `omarchy capture screenshot region`, `windows`, `fullscreen` veya `scroll`. `copy` veya `save` şeklindeki ikinci bir argüman görüntüyü doğrudan o hedefe gönderir. Çıktıdan önce düzenlemek için tam ekran düzenleyici için `omarchy screenshot --editor=overlay` veya ayrı bir pencere için `omarchy screenshot --editor=window` kullanın.

### Seçiciyi klavyeden kullanmak

Seçim açıkken mouse kullanmak zorunda değilsiniz:

| Tuş | İşlev |
| --- | -------- |
| `S` | Kaydırmalı bölge modunu aç/kapat |
| `Super + Arrow keys` | Pencere modunda pencereler arasında gezin |
| `Return` | Vurgulanan pencereyi yakala |
| `Ctrl + A` | Odaklanılan monitörün tamamını yakala |
| `R` | Bu oturumda çizilen son bölgeyi geri getir |
| `Esc` | Omasnap'i kapat |

Bu bağlamalar yalnızca Omasnap açıkken vardır, bu yüzden kendi yapılandırmanızdaki hiçbir şeyle çakışamazlar.

## Ekran kaydı

`Alt + Print Screen`, ses bandında ne istediğinizi soran _Trigger > Capture > Screenrecord_'u açar: ses yok, masaüstü sesi, masaüstü artı mikrofon veya masaüstü artı mikrofon artı webcam. Sonuncusu yalnızca gerçekten takılı bir kameranız varsa görünür. Birini seçin; Omarchy'nin kayıt seçicisi bir bölge sürüklemenize veya bir pencereye ya da monitöre tıklamanıza izin verir. Menüyü atlayıp hemen sessiz kaydetmek için `Super + Shift + Ctrl + Alt + C` tuşlarına basın.

Kayıt, GPU üzerinde 60fps'de kodlayan ve gerekirse CPU'ya düşen gpu-screen-recorder üzerinde çalışır. 4K'dan büyük her şey 4K'da kaydedilir, böylece dosya her yerde oynatılır. Desteklemediği GPU'larda, Apple Silicon'inki gibi, Omarchy onun yerine wf-recorder ile kaydeder. Sonuç, `screenrecording-2026-08-13_14-22-05.mp4` adında, `~/Videos` içinde bir MP4 olur. Bunu değiştirmek için `OMARCHY_SCREENRECORD_DIR` değişkenini ayarlayın — ancak ekran görüntüsü dizininin aksine, bunun önceden var olması gerektiğini unutmayın, yoksa kayıt başlamayı reddeder.

Kaydederken barda küçük bir gösterge belirir. Durdurmak için tıklayın. Ayrıca `Alt + Print Screen` tuşlarına tekrar basarak veya yalnızca bir şey gerçekten kaydedilirken görünen _Trigger > Capture > Screenrecord_ altındaki _Stop Screenrecording_ girdisiyle de durdurabilirsiniz.

Durdurmak, dosyayı size vermeden önce biraz temizlik yapar: ilk kare kırpılır ve ses varsa -14 LUFS'ye normalize edilir, en baştaki PipeWire yakalama patlaması sessize alınır. Sonra kayıttan bir küçük resimle birlikte bir bildirim belirir. Dosyayı Omaview'da oynatmak için _Open_'ı, Omacut'ta kırpmak için _Cut_'ı seçin.

### Webcam kaplaması

Webcam ile kaydettiğinizde kamera, kaydettiğiniz şeyin sağ alt köşesinde sabitlenmiş, kırpılmış bir portre penceresi olarak görünür. İhtiyacınız olan bir şeyin üzerinde duruyorsa, anında yeniden boyutlandırın:

| Kısayol | İşlev |
| ------ | -------- |
| `Super + Alt + [` | Webcam kaplamasını küçült |
| `Super + Alt + ]` | Webcam kaplamasını büyüt |

Üç boyut vardır — küçük, orta ve büyük — ve kısayollar aralarında adım adım gezinir. Orta varsayılandır. Kayda orantılıdırlar, bu yüzden 1080p bir monitör de 6K bir monitör de kaydetseniz kamera karenin aynı payını kaplar. Ve bir görüntünün tamamı yerine bir bölge kaydettiyseniz kaplama monitörün köşesine değil o bölgenin köşesine sabitlenir, böylece çekimin içinde kalır.

Bunu doğrudan `omarchy-capture-webcam-resize small` ile veya ortaya dönmek için `reset` ile de çağırabilirsiniz.

## Metin, QR kodları ve renkler

`Super + Ctrl + Print Screen` bir bölge seçer ve onu OCR ile panoya aktarır. Bu, [Metin Çıkarma ve Dikte](11-text-extraction-dictation.md) bölümünde düzgünce anlatılmıştır.

_Trigger > Capture > QR Code_ aynı numarayı QR kodları için yapar. Kodun içinde olduğu bölgeyi seçin, çözülen değer panoya gider. Yalnızca QR kodlarına bakar — yoğun ekran içeriğinin aksi halde barkod gibi yanlış algılanma alışkanlığı vardır. Bilmekte fayda var: çözülen değer panoya gider ve başka hiçbir yere gitmez. Yazdırılmaz, bildirimde yer almaz ve hassas olarak işaretlenir, böylece [pano geçmişinde](08-unified-clipboard-history.md) kalmaz. QR kodları rutin olarak sırlar taşır — örneğin bir 2FA kurulum kodunun arkasındaki `otpauth://` URI'si — ve bunu bir günlükte istemezsiniz. Yapıştırma yine de sorunsuz çalışır.

`Super + Print Screen` (veya _Trigger > Capture > Color_) imleci bir damlalığa dönüştürür. Ekrandaki herhangi bir şeye tıklayın, renk panoya düşsün. Seçmeden geri çıkmak için kısayola tekrar basın.

## Paylaşmadan önce dönüştürme

4K bir ekran kaydı veya telefonunuzdan çıkmış ham bir HEIC çoğu zaman öylece gönderilemeyecek kadar büyüktür. `Super + Ctrl + .` (veya _Trigger > Transcode_) bunu düzeltir. Size `~/Pictures` ve `~/Videos` üzerinde bulanık bir dosya seçici sunar, sonra bir format ve bir boyut sorar.

Resimler yüksek, orta veya düşük kalitede jpg veya png'ye gider; bunlar genişliği 3160, 2160 ve 1080 pikselde sınırlar. Videolar 4k, 1080p veya 720p'de mp4'ye veya animasyonlu bir gif'e gider. Dönüştürülen dosya, adında çözünürlükle birlikte orijinalin yanına yazılır — `demo-1080p.mp4` — ve yolu bir dosya URI'si olarak panoya kopyalanır, böylece dosya bırakmayı kabul eden bir uygulamaya doğrudan yapıştırabilirsiniz.

Terminalden de çalışır, ne istediğinizi zaten biliyorsanız: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ayrıca bir resmi ASCII sanatına dönüştüren `omarchy transcode ascii` de vardır — o daha çok [markalama](41-branding.md) içindir.

## Bir yere gönderme

Dosyayı aldıktan sonra `Super + Ctrl + S`, Share menüsünü açar ve onu LocalSend aracılığıyla ağınızdaki başka bir cihaza gönderir. Bunun için [GUI'ler](22-guis.md) bölümüne bakın.
