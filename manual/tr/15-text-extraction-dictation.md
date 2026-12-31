# Metin Çıkarma ve Dikte Etme

Metni yazmadan elde etmenin iki yolu: ekrandaki herhangi bir şeyin içinden çekip almak ya da konuşarak yazdırmak.

### Metin Çıkarma

Metin çıkarmak için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için `Super + V` tuşlarına basmanız yeterlidir. Bu özellik, Omarchy menüsünde, [yakalama araçları](14-screenshots-recording.md) ile birlikte _Trigger > Capture_ altında da yer alır.

Bu, görsel altbilgilerindeki adresleri ya da web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok faydalıdır.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte Etme

`Right Alt` tuşunu basılı tutun ve konuşun; dikte ettiğiniz metin odaklanan giriş alanında görünür. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına, durdurmak için de tekrar aynı tuşlara basın.

Dört dikte arka ucu (metne dönüştürme işini yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Setup > Dictation > Engine_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; `Alt + Space` tuşlarına ilk kez basmak onu kurar (65MB'lık bir indirme). Çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut ya da yerel işlemi seçtiğiniz kendi ayarlar penceresi. `omarchy update` ile güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamca dillerinde yeni kurulumlarda varsayılandır ve hangisini konuştuğunuzu kendiliğinden anlar. Tamamen makinenizde çalışır; hesap ya da arka plan hizmeti gerekmez. 430MB'lık bir indirme; ayrıca Intel Panther Lake üzerinde, NPU üzerinde çalıştığı yerde yaklaşık 440MB daha. "um"ları ve yarım kalmış başlangıçları da çıkarır | Kurulacak bir şey yok. Durdurduğunuzda hepsini bir seferde yazar; ya da _Setup > Dictation > Live_ ile siz konuşurken yazar. Dikte ettiğiniz penceredeki adlar doğru çıkar, çünkü siz konuşurken pencereyi okur ve hiçbir şeyi saklamaz ya da göndermez. Yanlış anladığı diğer adları ve terimleri _Setup > Dictation > Words_ altında, her satıra bir tane olacak şekilde listeleyin. Dinlerken müzik ve videolar duraklatılır, üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmında bir parlama sesinizi takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları ise `~/.config/voxtype/config.toml` içinde değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki sistem tepsisi simgesinden açın ya da `hex` komutunu çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` komutunu çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştirici tuşla birlikte kullanıldığında da dikteyi başlatır, bu yüzden Alt gerektiren kısayol tuşları için `Left Alt` tuşunu kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, böyle bir düzen geçiş yaptığınız düzenlerden biri olduğunda da, dikte etmek için onu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr, yine de kendi karakterini yazar.
- Superwhisper'ı seçmek, onun kendi basılı tutma kısayol tuşunu devre dışı bırakır ve kendi açma/kapama kısayolunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper, kendisine ait en az bir kayıt kısayol tuşu gerektirir ve iptal kısayol tuşu kullanılabilir durumda kalır. `~/.config/hypr/` içinde herhangi bir Superwhisper yapılandırması gerekmez.
- Dikteyi, `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için `F9` ya da dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarınız hâlâ olabilir. Ajanlar paneli de `Super + Ctrl + X` tuşlarını kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere, eski dikte bağlamalarını _Setup > Keyboard > Keybindings_ altından kaldırın.

Kendi kısayol tuşlarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` komutlarını kullanın. Kayıt ve metne dönüştürme işlemini seçili arka uç yürütür.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` komutlarını kabul eden, hemen geri dönen ve başarısızlık durumunda sıfırdan farklı bir durumla çıkan `omarchy-dictation-<backend>` adlı bir çalıştırılabilir dosya sağlayın. Sağlayıcı boşta ya da kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Bu, sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra `omarchy-dictation-use <backend>` komutunu çağırır; bu komut önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adları küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menu uzantısı üzerinden `setup.dictation.engine` altına bir menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
