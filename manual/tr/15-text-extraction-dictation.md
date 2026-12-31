# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapmanız gereken tek şey yapıştırmak için `Super + V` tuşlarına basmaktır. Bu özellik, diğer [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Tetikleyici > Yakala_ altında da bulunur.

Bu, görsel altbilgilerindeki adresleri veya web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok faydalıdır.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; dikte edilen metin odaklanılan giriş alanında belirir. Ya da dikteye başlamak için `Alt + Space` tuşlarına basın, durdurmak için tekrar basın.

Üç dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Kurulum > Dikte > Motor_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; `Alt + Space` tuşlarına ilk kez basmak onu kurar (65MB indirme). Çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut veya yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamca dillerinde yeni kurulumlarda varsayılandır ve bunlardan hangisini konuştuğunuzu kendisi anlar. Hesap veya arka plan hizmeti olmadan tamamen makinenizde çalışır. 430MB indirme, artı NPU üzerinde çalıştığı Intel Panther Lake üzerinde yaklaşık 440MB daha. Ayrıca "um"ları ve yarım kalmış başlangıçları da çıkarır | Kurulacak hiçbir şey yok. Durdurduğunuzda hepsini bir kerede yazar ya da _Kurulum > Dikte > Canlı_ ile siz konuşurken yazar. Dikte ettiğiniz penceredeki isimler doğru çıkar, çünkü siz konuşurken hiçbir şeyi saklamadan veya göndermeden pencereyi okur. Yanlış anladığı diğer isimleri ve terimleri _Kurulum > Dikte > Kelimeler_ altına her satıra bir tane olacak şekilde yazın. Dinlerken müzik ve videolar duraklatılır, üst barda bir mikrofon simgesi görünür ve pencerenin alt kısmı boyunca sesinizi bir parıltı takip eder |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Kurulum sırasında konuşma modelini indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst bardaki tepsi simgesinden açın veya `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız bir düzen de buna dahil, dikte etmek için onu bir an tek başına basılı tutun. Başka bir tuşla birlikte basılan AltGr, yine de karakterini yazar.
- Superwhisper'ı seçmek, onun kendi basılı tutma kısayolunu devre dışı bırakır ve kendi geçişini `Ctrl + Alt + Space` olarak ayarlar, böylece onu Omarchy'nin kayıt tuşlarından ayrı tutar. Superwhisper, kendisine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde hiçbir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` veya dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajan paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere _Kurulum > Klavye > Tuş Atamaları_ altındaki eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Seçili arka uç kaydı ve transkripsiyonu üstlenir.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlıkta sıfır olmayan bir durumla dönen `omarchy-dictation-<backend>` adlı bir çalıştırılabilir sağlayın. Sağlayıcı boşta veya kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra, önceki arka ucu durduran ve seçimi kaydeden `omarchy-dictation-use <backend>` çağrısını yapar.
- Arka uç isimleri küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla `setup.dictation.engine` altına bir menü girişi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde olabilir.
