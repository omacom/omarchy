# Metin Çıkarma ve Dikte

Metni yazmadan elde etmenin iki yolu var: ekrandaki herhangi bir şeyden çekip çıkarmak ya da konuşmak.

### Metin Çıkarma

Metin çıkarmak için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için `Super + V` tuşlarına basmanız yeter. Bu özellik, diğer [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Tetikleyici > Yakalama_ altında da bulunur.

Bu, görsel altbilgilerindeki adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını onaylayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutup konuşun, dikte ettiğiniz metin odaklanılan giriş alanında belirir. Ya da dikteye başlamak için `Alt + Space` tuşlarına basın, durdurmak için tekrar basın.

Dört dikte arka ucu (metne dönüştürme işini yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Kurulum > Dikte > Motor_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer her dilde yeni kurulumlarda varsayılan, çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Kendi ayarlar penceresi, burada bulut veya yerel işleme arasında seçim yaparsınız. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamcada yeni kurulumlarda varsayılan, hangisini konuştuğunuzu kendiliğinden anlar. Tamamen makinenizde çalışır, hesap veya arka plan hizmeti gerekmez. 430MB'lık bir indirme, artı Intel Panther Lake üzerinde NPU üzerinde çalıştığı için yaklaşık 440MB daha. Ayrıca "ııı"ları ve yarım kalmış başlangıçları da çıkarır | Ayarlanacak bir şey yok. Durdurduğunuzda hepsini birden yazar ya da _Kurulum > Dikte > Canlı_ ile siz konuşurken yazar. Yanlış anladığı adları ve terimleri _Kurulum > Dikte > Kelimeler_ altında, her satıra bir tane gelecek şekilde listeleyin. Dinlerken müzik ve videolar duraklatılır, üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmında bir parıltı sesinizi takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile değiştirin, diğer ayarlar `~/.config/voxtype/config.toml` içinde |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden veya `hex` çalıştırarak açın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilmeniz gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız düzenlerden biri böyle bir düzen olduğunda da dahil, dikte etmek için tuşu tek başına bir süre basılı tutun. Başka bir tuşla birlikte basılan AltGr yine kendi karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi açma/kapama kısayolunu `Ctrl + Alt + Space` olarak ayarlar, böylece Omarchy'nin kayıt tuşlarından ayrı tutar. Superwhisper kendine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde herhangi bir Superwhisper yapılandırması gerekmez.
- Dikteyi, `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Aracı paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için boşaltmak için _Kurulum > Klavye > Tuş Atamaları_ altındaki eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Kaydı ve metne dönüştürmeyi seçili arka uç halleder.

### Başka bir arka uç ekleme

Ek arka uçlar Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlıkta sıfırdan farklı bir durumla çıkan `omarchy-dictation-<backend>` adlı bir çalıştırılabilir dosya sağlayın. Sağlayıcı boşta veya kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` bunu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` çağırır, bu da önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla `setup.dictation.engine` altında bir menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
