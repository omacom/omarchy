# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu var: ekrandaki herhangi bir şeyden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için `Super + V` tuşlarına basmanız yeter. Bu özellik, geri kalan [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Trigger > Capture_ altında da yer alır.

Bu, resim altbilgilerindeki adresleri ya da web sitesi başlıklarına gömülü telefon numaralarını kapmak için çok faydalıdır.

![Seçimdeki metnin panoya kopyalandığını onaylayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; dikte edilen metin, odaklanılan giriş alanında belirir. Ya da dikteye başlamak için `Alt + Space` tuşlarına basın, durdurmak için tekrar basın.

Dört dikte arka ucu (transkripsiyonu yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Birini Omarchy menüsünde _Setup > Dictation > Engine_ üzerinden seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka Uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılan; çevrimdışı model indirmeleri olmadan bulut işleme kullanır | Bulut ya da yerel işlemeyi seçtiğiniz kendi ayarlar penceresi. `omarchy update` ile güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamca dillerinde yeni kurulumlarda varsayılan; bunlardan hangisini konuştuğunuzu kendisi anlar. Hiçbir hesap ya da arka plan hizmeti olmadan tamamen makinenizde çalışır. 430MB'lık bir indirme; artı Intel Panther Lake üzerinde NPU'da çalıştığı için yaklaşık 440MB daha. Ayrıca "ııı"ları ve yarım kalmış başlangıçları da çıkarır | Kuracak bir şey yok. Durdurduğunuzda hepsini birden yazar ya da _Setup > Dictation > Live_ ile siz konuştukça yazar. Dikte ettiğiniz penceredeki isimler doğru çıkar çünkü siz konuşurken pencereyi okur; hiçbir şeyi saklamaz ya da göndermez. Yanlış çıkardığı diğer isimleri ve terimleri _Setup > Dictation > Words_ altına satır başına bir tane olacak şekilde listeleyin. Dinlerken müzik ve videolar durur, üst çubukta bir mikrofon simgesi görünür ve pencerenin alt kısmında bir parıltı sesinizi takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları `~/.config/voxtype/config.toml` içinde değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst çubuktaki tepsi simgesinden açın ya da `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır; bu yüzden Alt gerektiren kısayollar için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde — siz geçtiğinizde böyle bir düzen de dahil — dikte etmek için onu tek başına bir an basılı tutun. Başka bir tuşla birlikte basılan AltGr, yine de karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayolunu devre dışı bırakır ve kendi açma/kapama kısayolunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper, kendisine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde hiçbir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` ya da dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarınız olabilir. Ajanlar paneli de `Super + Ctrl + X` kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere _Setup > Keyboard > Keybindings_ altında eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` kullanın. Kayıt ve transkripsiyonu seçili arka uç gerçekleştirir.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `start`, `stop` ve `toggle` kabul eden, hemen dönen ve hata durumunda sıfırdan farklı bir durumla dönen, `PATH` üzerinde `omarchy-dictation-<backend>` adlı bir çalıştırılabilir sağlayın. Sağlayıcı boşta ya da kullanılamaz olduğunda `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve kurulum başarılı olduktan sonra `omarchy-dictation-use <backend>` çağırır; bu, önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç isimleri küçük harfler, rakamlar ve tireler kullanır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı üzerinden `setup.dictation.engine` altına bir menü girişi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yaşayabilir.
