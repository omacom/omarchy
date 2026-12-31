# Metin Çıkarma ve Dikte

Klavyede yazmadan metin elde etmenin iki yolu: ekrandaki herhangi bir şeyden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapmanız gereken tek şey yapıştırmak için `Super + V` tuşlarına basmak. Bu özellik, diğer [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Tetikleyici > Yakala_ altında da yer alır.

Bu, görsel altbilgilerindeki adresleri ya da web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; dikte ettiğiniz metin odaklanılan giriş alanında belirir. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına basın, durdurmak için tekrar basın.

İki dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayol tuşları ikisiyle de çalışır. Omarchy menüsünde _Kurulum > Dikte > Motor_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; `Alt + Space` tuşlarına ilk kez basmak onu kurar (65MB indirme). Çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut ya da yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamcada yeni kurulumlarda varsayılandır ve bunlardan hangisini konuştuğunuzu kendisi anlar. Tamamen makinenizde çalışır; hesap ya da arka plan hizmeti yoktur. 430MB indirme, artı Intel Panther Lake üzerinde NPU üzerinde çalıştığı için yaklaşık 440MB daha. "um"ları ve hatalı başlangıçları da çıkarır | Kurulacak hiçbir şey yok. Durdurduğunuzda hepsini bir kerede yazar ya da _Kurulum > Dikte > Canlı_ ile siz konuşurken yazar. Dikte ettiğiniz penceredeki adlar doğru çıkar, çünkü siz konuşurken hiçbir şey saklamadan ya da göndermeden pencereyi okur. Yanlış anladığı diğer adları ve terimleri _Kurulum > Dikte > Sözcükler_ altında, satır başına bir tane olacak şekilde listeleyin. Dinlerken müzik ve videolar duraklatılır, üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmı boyunca sesinizi bir parıltı takip eder |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` komutunu çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayollar için `Left Alt` tuşunu kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız düzenlerden biri böyle bir düzen olduğunda da dahil, dikte etmek için tuşu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr yine de karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi açma/kapama kısayolunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper kendine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde herhangi bir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` ya da dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` tuşlarını kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere _Kurulum > Klavye > Tuş Atamaları_ altındaki eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` komutlarını kullanın. Seçili arka uç kaydı ve transkripsiyonu gerçekleştirir.

### Başka bir arka uç ekleme

Ek arka uçlar Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen dönen ve başarısızlık durumunda sıfırdan farklı bir durumla dönen, `omarchy-dictation-<backend>` adlı bir çalıştırılabilir dosya sağlayın. Sağlayıcı boşta ya da kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` komutunu çağırır; bu komut önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla `setup.dictation.engine` altına bir menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
