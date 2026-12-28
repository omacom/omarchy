# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak veya konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, o seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmak için `Super + V` tuşlarına basmanız yeterli. Bu, Omarchy menüsünde, [yakalama araçları](14-screenshots-recording.md) ile birlikte _Trigger > Capture_ altında da bulunur.

Bu, görsel altbilgilerindeki adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok yararlıdır.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; bıraktığınızda dikte edilen metin odaklanılan giriş alanında belirir. Veya dikteye başlamak için `Alt + Space` tuşlarına basın ve durdurmak için tekrar basın.

Dört dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayollar hepsiyle çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yeni kurulumlarda varsayılan, çevrimdışı model indirmeleri olmadan bulut işleme kullanır | Bulut veya yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Tamamen makinenizde çalışır, hesap veya arka plan hizmeti yoktur. 420MB'lik bir indirme. Ayrıca yalnızca İngilizcede "um"ları ve yanlış başlangıçları çıkarır | Kurulacak bir şey yok. Dinlerken üst çubukta bir mikrofon simgesi görünür |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları `~/.config/voxtype/config.toml` içinde değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Kurulum sırasında konuşma modelini indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın veya `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız düzenin böyle bir düzen olması da buna dahil, dikte etmek için onu tek başına bir süre basılı tutun. Başka bir tuşla birlikte basılan AltGr yine de karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi açma/kapama tuşunu `Ctrl + Alt + Space` olarak ayarlar, böylece onu Omarchy'nin kayıt tuşlarından ayrı tutar. Superwhisper kendi kayıt kısayollarından en az birini gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde hiçbir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak için _Setup > Keyboard > Keybindings_ altındaki eski dikte bağlamalarının hepsini kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Seçili arka uç kaydı ve transkripsiyonu halleder.

### Başka bir arka uç ekleme

Ek arka uçlar Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlık durumunda sıfır olmayan bir durumla dönen `omarchy-dictation-<backend>` adlı bir yürütülebilir dosya sağlayın. Sağlayıcı boşta veya kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra, önceki arka ucu durduran ve seçimi kaydeden `omarchy-dictation-use <backend>` komutunu çağırır.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- O seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Defaults menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yaşayabilir.
