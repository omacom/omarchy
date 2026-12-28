# Metin Çıkarma ve Dikte

Yazmadan metin almanın iki yolu: ekrandaki herhangi bir şeyden çekip çıkarmak ya da konuşmak.

### Metin Çıkarma

Metin çıkarmak için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşuna basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için `Super + V` tuşuna basmanız yeterlidir. Bu özelliğe Omarchy menüsünde _Trigger > Capture_ altında, diğer [yakalama araçlarıyla](14-screenshots-recording.md) birlikte de ulaşabilirsiniz.

Bu, görsellerin alt bilgilerine gömülü adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutarak konuşun; bıraktığınızda dikte edilen metin odaklanılan giriş alanında belirecektir. Ya da dikteye başlamak için `Alt + Space` tuşuna basın, durdurmak için tekrar basın.

Dört dikte arka ucu (metne dönüştürme işini yapan programlar) desteklenir ve aynı kısayol tuşları hepsinde çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ yolunu izleyerek birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yeni kurulumlardaki varsayılandır; çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut veya yerel işlemeyi seçebileceğiniz kendi ayarlar penceresi. `omarchy update` ile güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Tamamen makinenizde çalışır; hesap veya arka plan hizmeti gerektirmez. 430MB boyutunda bir indirme, ayrıca NPU üzerinde çalıştığı Intel Panther Lake sistemlerinde yaklaşık 440MB daha. Ayrıca "um"ları ve yanlış başlangıçları çıkarır | Kuracak bir şey yoktur. Dinlerken üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmında sesinizi takip eden bir parlama olur |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile değiştirin; diğer ayarlar `~/.config/voxtype/config.toml` içindedir |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın ya da `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` komutunu çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikte başlatır; bu nedenle Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde (geçiş yaptığınız düzenlerden biri böyle bir düzen olsa bile), dikte etmek için tuşu tek başına bir süre basılı tutun. AltGr başka bir tuşla birlikte basıldığında yine kendi karakterini yazar.
- Superwhisper seçildiğinde, kendi basılı tutma kısayolu devre dışı bırakılır ve kendi aç/kapat kısayolu `Ctrl + Alt + Space` olarak ayarlanır; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper, kendisine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce ayarladıysanız, bas-konuş için `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` hâlâ atanmış olabilir. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere _Setup > Keyboard > Keybindings_ altında eski dikte bağlamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` komutlarını kullanın. Kaydı ve metne dönüştürmeyi seçili arka uç üstlenir.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen geri dönen ve başarısızlıkta sıfır olmayan bir durumla çıkan `omarchy-dictation-<backend>` adlı bir çalıştırılabilir sağlayın. `stop`, sağlayıcı boşta veya kullanılamaz durumdayken de başarıyla sonuçlanmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` bunu başlatır. Bu, sağlayıcıyı yapılandırır ve başarılı kurulumun ardından `omarchy-dictation-use <backend>` çağırır; bu da önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adlarında küçük harfler, rakamlar ve kısa çizgiler kullanılır.
- Bu seçiciyi çağıracak bir Defaults menü girdisini bir Omarchy menü uzantısı aracılığıyla ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
