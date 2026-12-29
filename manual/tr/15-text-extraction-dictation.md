# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip çıkarmak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapmanız gereken tek şey yapıştırmak için `Super + V` tuşlarına basmak. Bu özellik, [yakalama araçlarının](14-screenshots-recording.md) geri kalanıyla birlikte Omarchy menüsünde _Trigger > Capture_ altında da bulunur.

Bu, görsel altbilgilerindeki adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutup konuşun; bıraktığınızda dikte edilen metin odaklanılan giriş alanında belirir. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına basın, durdurmak için tekrar basın.

Dört dikte arka ucu (konuşmayı yazıya döken programlar) desteklenir ve aynı kısayol tuşları hepsinde çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; çevrimdışı model indirmeleri olmadan bulut işleme kullanır | Bulut veya yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamcada yeni kurulumlarda varsayılandır ve hangisini konuştuğunuzu kendisi anlar. Tamamen makinenizde çalışır; hesap veya arka plan hizmeti gerekmez. 430MB'lık bir indirme, ayrıca NPU üzerinde çalıştığı Intel Panther Lake'te yaklaşık 440MB daha. "um"ları ve yanlış başlangıçları da çıkarır | Kurulacak bir şey yok. Dinlerken müzik ve videolar duraklatılır, üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmı boyunca sesinizi bir parlama takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile değiştirin; diğer ayarlar `~/.config/voxtype/config.toml` içinde bulunur |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Kurulum sırasında konuşma modelini indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın ya da `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` komutunu çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız düzenlerden biri böyle bir düzen olduğunda da dahil, dikte etmek için tuşu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr yine karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi geçiş tuşunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper, kendi kayıt kısayollarından en az birini gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde hiçbir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak için _Setup > Keyboard > Keybindings_ altındaki eski dikte bağlamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Seçili arka uç, kaydı ve yazıya dökmeyi halleder.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlıkta sıfırdan farklı bir durumla çıkan `omarchy-dictation-<backend>` adlı bir çalıştırılabilir dosya sağlayın. Sağlayıcı boşta veya kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` çağırır; bu da önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- O seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Defaults menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` konumunda bulunabilir.
