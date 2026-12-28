# Metin Çıkarma ve Dikte

Yazmadan metin almanın iki yolu var: ekrandaki herhangi bir şeyin içinden çekip almak ya da konuşmak.

### Metin Çıkarma

Metin çıkarma için ekranda bir bölge seçmek üzere `Super + Ctrl + Print Screen` tuşuna basın. Açık kaynaklı bir OCR (metin tanıma) motoru olan Tesseract, bu seçimi hızla metne dönüştürür ve panoya yerleştirir. Sonra yapmanız gereken tek şey `Super + V` ile yapıştırmak. Bu özellik, diğer [yakalama araçları](14-screenshots-recording.md) ile birlikte Omarchy menüsünde _Tetikleyici > Yakala_ altında da bulunur.

Bu, resim altbilgilerindeki adresleri ya da web sitesi manşetlerine gömülmüş telefon numaralarını kapmak için çok işe yarar.

![Seçimdeki metnin panoya kopyalandığını onaylayan bir bildirim](images/text-extraction.webp)

### Dikte

`Right Alt` tuşunu basılı tutun ve konuşun; bıraktığınızda dikte ettiğiniz metin, odaklanılan giriş alanında belirir. Ya da dikteyi başlatmak için `Alt + Space` tuşuna basın, durdurmak için tekrar basın.

Dört dikte arka ucu (metne dönüştürme işini yapan programlar) desteklenir ve aynı kısayol tuşları hepsiyle çalışır. Omarchy menüsünde _Kurulum > Varsayılanlar > Dikte_ yolunu izleyerek birini seçin. Bir arka uç seçmek, gerekirse onu kurar ve dikte için varsayılan yapar.

| Arka uç | Nasıl çalışır | Ayarlar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Taze kurulumlarda varsayılan; çevrimdışı model indirmeleri olmadan bulut işlemeyi kullanır | Kendi ayarlar penceresi; burada bulut ya da yerel işleme arasında seçim yaparsınız. `omarchy update` tarafından güncel tutulur |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Tamamen makinenizde çalışır; hesap ya da arka plan hizmeti yoktur. 430MB'lık bir indirme ve Intel Panther Lake üzerinde, NPU'da çalıştığı için yaklaşık 440MB ek alan kullanır. "um"ları ve yanlış başlangıçları da çıkarır | Kurulacak bir şey yok. Dinlerken müzik ve videolar duraklatılır, üst barda bir mikrofon simgesi görünür ve pencerenin alt kenarı boyunca sesinizi bir parlama takip eder |
| [Voxtype](https://voxtype.io/) | Makinenizde çalışır. 150MB yer kaplayan temel bir İngilizce model yükler | Modeli `voxtype setup model` ile değiştirin; diğer ayarlar `~/.config/voxtype/config.toml` içindedir |
| [Hex](https://anoma.ly/hex/) | Makinenizde çalışır. Konuşma modelini kurulum sırasında indirir ve `hex.service` kullanıcı hizmeti olarak çalışır | Modeli ve diğer ayarları değiştirmek için penceresini üst bardaki tepsi simgesinden açın ya da `hex` komutunu çalıştırın |

Hangi arka ucun seçili olduğunu görmek için `omarchy default dictation` komutunu çalıştırın.

Tuşlar hakkında bilinmesi gereken birkaç şey:

- `Right Alt`, başka bir değiştiriciyle birlikte kullanıldığında da dikteyi başlatır; bu yüzden Alt gerektiren kısayol tuşları için `Left Alt` kullanın.
- `Right Alt` tuşunun AltGr olduğu klavye düzenlerinde, geçiş yaptığınız düzenlerden biri böyle bir düzeyse de buna dahildir, dikte etmek için tuşu tek başına bir an basılı tutun. AltGr başka bir tuşla birlikte basıldığında yine kendi karakterini yazar.
- Superwhisper'ı seçmek, kendi basılı tutma kısayol tuşunu devre dışı bırakır ve kendi açma/kapama tuşunu `Ctrl + Alt + Space` olarak ayarlar; böylece Omarchy'nin kayıt tuşlarından ayrı kalır. Superwhisper, kendi kayıt kısayol tuşlarından en az birini gerektirir ve iptal kısayol tuşu kullanılabilir durumda kalır. `~/.config/hypr/` içinde hiçbir Superwhisper yapılandırması gerekmez.
- Dikteyi `Alt + Space` varsayılan hâline gelmeden önce kurduysanız, bas-konuş için hâlâ `F9` tuşuna ya da dikteyi açıp kapatmak için `Super + Ctrl + X` tuşuna sahip olabilirsiniz. Ajanlar paneli de `Super + Ctrl + X` tuşunu kullanır. Bu tuşları uygulamalar ve panel için serbest bırakmak üzere, eski dikte atamalarını _Kurulum > Klavye > Tuş Atamaları_ altında kaldırın.

Kendi kısayol tuşlarınız ve betikleriniz için `omarchy dictation start`, `omarchy dictation stop` ve `omarchy dictation toggle` komutlarını kullanın. Kayıt ve metne dönüştürme işini seçili arka uç halleder.

### Başka bir arka uç ekleme

Ek arka uçlar, Omarchy'yi değiştirmeden entegre olabilir:

- `PATH` üzerinde, `start`, `stop` ve `toggle` komutlarını kabul eden, hemen geri dönen ve hata durumunda sıfırdan farklı bir durum koduyla çıkan `omarchy-dictation-<backend>` adlı bir yürütülebilir dosya sağlayın. Sağlayıcı boşta ya da kullanılamaz durumdayken `stop` başarılı olmalıdır.
- Kurulum için `omarchy-install-dictation-<backend>` sağlayın; `omarchy default dictation <backend>` onu başlatır. Sağlayıcıyı yapılandırır ve başarılı kurulumun ardından `omarchy-dictation-use <backend>` çağrısını yapar; bu da önceki arka ucu durdurur ve seçimi kaydeder.
- Arka uç adlarında küçük harfler, rakamlar ve tireler kullanılır.
- O seçiciyi çağırmak için bir Omarchy menü uzantısı aracılığıyla bir Varsayılanlar menü girişi ekleyin.
- İsteğe bağlı masaüstü entegrasyonu `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` içinde yer alabilir.
