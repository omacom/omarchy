# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için `Super + V` tuşlarına basmanız yeter. Bu, Omarchy menüsünde _Tetikleyici > Yakalama_ altında, [yakalama araçlarının](14-screenshots-recording.md) geri kalanıyla birlikte de bulunur.

Bu, resim altbilgilerindeki adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok faydalıdır.

![Seçimdeki metnin panoya kopyalandığını onaylayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutup konuşun; bıraktığınızda dikte edilen metin odaklanılan giriş alanında belirir. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına basın ve durdurmak için tekrar basın.

Dört dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayollar hepsiyle çalışır. Omarchy menüsünde _Kurulum > Varsayılanlar > Dikte_ yoluyla birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yeni kurulumlarda varsayılan; çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut mu yoksa yerel işleme mi seçeceğiniz kendi ayarlar penceresi. `omarchy update` ile güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Tamamen makinenizde çalışır, hesap veya arka plan hizmeti gerekmez. 420MB'lık bir indirme. Ayrıca yalnızca İngilizcede "um"ları ve hatalı başlangıçları da çıkarır | Kuracak bir şey yok. Dinlerken üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmında sesinizi bir parlama takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile değiştirin, diğer ayarlar ise `~/.config/voxtype/config.toml` içinde |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın veya `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde — geçiş yaptığınız düzenlerden birisi böyle bir düzense de dahil — dikte etmek için tuşu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr yine de karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi açma/kapama kısayolunu `Ctrl + Alt + Space` olarak ayarlar; böylece onu Omarchy'nin kayıt tuşlarından ayrı tutar. Superwhisper kendine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak için _Kurulum > Klavye > Tuş Atamaları_ altındaki eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Kayıt ve transkripsiyonu seçilen arka uç halleder.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlıkta sıfırdan farklı bir durumla çıkan `omarchy-dictation-<backend>` adlı bir çalıştırılabilir dosya sağlayın. Sağlayıcı boşta veya kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` bunu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` çağırır; bu da önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- O seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Varsayılanlar menü girişi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
