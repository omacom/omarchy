# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak veya konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmak için `Super + V` tuşlarına basmanız yeterli. Bu, Omarchy menüsünde _Trigger > Capture_ altında, [yakalama araçlarının](14-screenshots-recording.md) geri kalanıyla birlikte de bulunur.

Bu, görsel altbilgilerindeki adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını onaylayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; dikte edilen metin odaklanılan giriş alanında belirir. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına basın ve durdurmak için tekrar basın.

Dört dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ yoluyla birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; çevrimdışı model indirmeleri olmadan bulut işleme kullanır | Bulut veya yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamca dillerinde yeni kurulumlarda varsayılandır ve hangisini konuştuğunuzu kendisi anlar. Tamamen makinenizde çalışır; hesap veya arka plan hizmeti yoktur. 430MB indirme, ayrıca Intel Panther Lake üzerinde NPU'da çalıştığı için yaklaşık 440MB daha. "um"ları ve yarım kalmış başlangıçları da çıkarır | Kurulacak bir şey yok. Siz konuşurken yazar veya `omarchy dictation live off` ile durdurduğunuzda hepsini birden yazar. Dinlerken müzik ve videolar duraklatılır, üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kenarı boyunca sesinizi bir parlama takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları `~/.config/voxtype/config.toml` içinde değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın veya `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayol tuşları için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız bir düzen de buna dahil, dikte etmek için onu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr, hâlâ karakterini yazar.
- Superwhisper seçmek, onun kendi basılı tutma kısayol tuşunu devre dışı bırakır ve kendi geçiş tuşunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı tutulur. Superwhisper kendi kayıt kısayol tuşlarından en az birine ihtiyaç duyar ve iptal kısayol tuşu kullanılabilir durumda kalır. `~/.config/hypr/` içinde Superwhisper yapılandırması gerekmez.
- Dikteyi, `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere, _Setup > Keyboard > Keybindings_ altında eski dikte atamalarını kaldırın.

Kendi kısayol tuşlarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Seçili arka uç kaydı ve transkripsiyonu gerçekleştirir.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlıkta sıfırdan farklı bir durumla dönen, `omarchy-dictation-<backend>` adlı çalıştırılabilir bir dosya sağlayın. Sağlayıcı boşta veya kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` çağırır; bu, önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Defaults menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yaşayabilir.
