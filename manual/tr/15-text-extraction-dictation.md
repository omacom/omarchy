# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapmanız gereken tek şey yapıştırmak için `Super + V` tuşlarına basmak. Bu özellik, diğer [ekran yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Trigger > Capture_ altında da bulunur.

Bu, resim altbilgilerindeki adresleri ya da web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok faydalıdır.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; bıraktığınızda dikte edilen metin odaklanılan giriş alanında görünür. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına, durdurmak için tekrar aynı tuşlara basın.

Üç dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yeni kurulumlarda varsayılan; çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut ya da yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları `~/.config/voxtype/config.toml` içinden değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın ya da `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız düzenlerden biri böyle olduğunda da, dikte etmek için tuşu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr yine de karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi geçiş kısayolunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper kendi kayıt kısayollarından en az birini gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde herhangi bir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` ya da dikteyi açıp kapatmak için `Super + Ctrl + X` atanmış olabilir. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak için _Setup > Keyboard > Keybindings_ altındaki eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Kaydı ve transkripsiyonu seçili arka uç gerçekleştirir.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve hata durumunda sıfırdan farklı bir durumla çıkan `omarchy-dictation-<backend>` adında bir çalıştırılabilir dosya sağlayın. Sağlayıcı boşta ya da kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` bunu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra, önceki arka ucu durduran ve seçimi kaydeden `omarchy-dictation-use <backend>` komutunu çağırır.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Defaults menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
