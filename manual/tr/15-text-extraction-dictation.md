# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için bir ekran bölgesi seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için sadece `Super + V` tuşlarına basmanız yeter. Bu özellik, diğer [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Trigger > Capture_ altında da bulunur.

Bu özellik, görsel altbilgilerindeki adresleri ya da web sitesi başlıklarına gömülmüş telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını onaylayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; dikte edilen metin odaklanılan giriş alanında belirir. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına, durdurmak için de tekrar aynı tuşlara basın.

Dört dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayol tuşları hepsinde çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ yoluyla bir tane seçin. Bir arka uç seçmek, gerekiyorsa onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; çevrimdışı model indirmeleri olmadan bulut işleme kullanır | Bulut ya da yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamca dillerinde yeni kurulumlarda varsayılandır ve bunlardan hangisini konuştuğunuzu kendi kendine anlar. Hiçbir hesap ya da arka plan hizmeti olmadan tamamen makinenizde çalışır. 430MB indirme, ayrıca NPU üzerinde çalıştığı Intel Panther Lake'de yaklaşık 440MB daha. Ayrıca "um"ları ve yarım kalmış başlangıçları da atar | Kurulacak hiçbir şey yok. Konuşurken her duraklamanızda yazar. Dinlerken müzik ve videolar duraklatılır, üst çubukta bir mikrofon simgesi görünür ve pencerenin altında sesinizi bir parlama takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları da `~/.config/voxtype/config.toml` içinde değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Kurulum sırasında konuşma modelini indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın ya da `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız bir düzen de böyle bir düzeyse, dikte etmek için tuşu tek başına bir an basılı tutun. AltGr başka bir tuşla birlikte basıldığında yine karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi geçiş kısayolunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper kendi kayıt kısayollarından en az birini gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde hiçbir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` ya da dikte geçişi için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Agent paneli de `Super + Ctrl + X` tuşlarını kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere _Setup > Keyboard > Keybindings_ altındaki eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Kaydı ve transkripsiyonu seçilen arka uç yapar.

### Başka bir arka uç ekleme

Ek arka uçlar Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve hata durumunda sıfırdan farklı bir durumla dönen, `omarchy-dictation-<backend>` adında bir çalıştırılabilir sağlayın. Sağlayıcı boştayken ya da kullanılamazken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` bunu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` çağırır; bu da önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adlarında küçük harfler, rakamlar ve tireler kullanılır.
- Bu seçiciyi çağırmak için bir Omarchy menu uzantısı yoluyla bir Defaults menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yaşayabilir.
