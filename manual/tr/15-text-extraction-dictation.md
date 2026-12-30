# Metin Çıkarma ve Dikte

Yazmadan metin elde etmenin iki yolu var: ekrandaki herhangi bir şeyden çekip çıkarmak ya da konuşmak.

### Metin Çıkarma

Metin çıkarmak için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşlarına basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapıştırmanız için `Super + V` tuşlarına basmanız yeter. Bu özellik, diğer [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Trigger > Capture_ altında da yer alır.

Bu, görsel altbilgilerindeki adresleri ya da web sitesi başlıklarına gömülmüş telefon numaralarını almak için çok faydalıdır.

![Seçimdeki metnin panoya kopyalandığını doğrulayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; dikte edilen metin odaklanılan giriş alanında görünür. Ya da dikteyi başlatmak için `Alt + Space` tuşlarına, durdurmak için tekrar aynı tuşlara basın.

Dört dikte arka ucu (metne dönüştürme işini yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Setup > Defaults > Dictation_ üzerinden birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Diğer tüm dillerde yeni kurulumlarda varsayılandır; çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Bulut ya da yerel işlemi seçtiğiniz kendi ayarlar penceresi. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arapça, Çince, Felemenkçe, İngilizce, Fransızca, Almanca, Yunanca, İtalyanca, Japonca, Korece, Lehçe, Portekizce, İspanyolca ve Vietnamca dillerinde yeni kurulumlarda varsayılandır ve hangisini konuştuğunuzu kendiliğinden anlar. Tamamen makinenizde çalışır; hesap ya da arka plan hizmeti gerekmez. 430MB'lık bir indirme, ayrıca NPU'da çalıştığı Intel Panther Lake'de yaklaşık 440MB daha. Ayrıca "um"ları ve yarım kalmış başlangıçları da çıkarır | Kurulacak bir şey yok. Durdurduğunuzda hepsini birden yazar ya da `omarchy dictation live on` ile siz konuşurken yazar. Dinlerken müzik ve videolar duraklatılır, üst barda bir mikrofon simgesi görünür ve pencerenin alt kısmında sesinizi bir parıltı takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile, diğer ayarları ise `~/.config/voxtype/config.toml` içinde değiştirin |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst bardaki tepsi simgesinden açın ya da `hex` çalıştırın |

Hangisinin seçili olduğunu görmek için `omarchy default dictation` komutunu çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır; bu yüzden Alt gerektiren kısayollar için `Left Alt` tuşunu kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız bir düzenin böyle olması durumu da dahil, dikte etmek için onu tek başına bir süre basılı tutun. AltGr başka bir tuşla birlikte basıldığında yine de karakterini yazar.
- Superwhisper'ı seçmek, onun kendi basılı tutma kısayolunu devre dışı bırakır ve kendi geçiş tuşunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı tutulur. Superwhisper, kendisine ait en az bir kayıt kısayolu gerektirir ve iptal kısayolu kullanılabilir durumda kalır. `~/.config/hypr/` içinde Superwhisper yapılandırmasına gerek yoktur.
- Dikteyi `Alt + Space` varsayılan olmadan önce kurduysanız, bas-konuş için hâlâ `F9` ya da dikteyi açıp kapatmak için `Super + Ctrl + X` tuşlarına sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` tuşlarını kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere, _Setup > Keyboard > Keybindings_ altında eski dikte atamalarını kaldırın.

Kendi kısayollarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` komutlarını kullanın. Seçili arka uç kaydı ve metne dönüştürmeyi halleder.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` kabul eden, hemen geri dönen ve hata durumunda sıfırdan farklı bir durumla çıkan `omarchy-dictation-<backend>` adlı bir çalıştırılabilir dosya sağlayın. `stop`, sağlayıcı boşta ya da kullanılamaz olduğunda başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumdan sonra önceki arka ucu durduran ve seçimi kaydeden `omarchy-dictation-use <backend>` komutunu çağırır.
- Arka uç adlarında küçük harfler, rakamlar ve kısa çizgiler kullanılır.
- Bu seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Defaults menü girdisi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
