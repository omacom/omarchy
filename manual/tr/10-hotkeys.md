# Kısayol Tuşları

Bu, Omarchy'nin kurduğu her kısayol tuşu için başvuru kaynağıdır. Ezberlemenize gerek yok: `Super + K` ana kısayol tuşlarının hepsini ekranda gösterir (`Super + Alt + K` Tmux kısayolları için ve `Super + Ctrl + K` Herdr kısayolları için). Yeni başlıyorsanız önce [pencereler ve çalışma alanları](08-navigation.md) bölümünü okuyun.

Super, PC klavyesindeki Windows tuşu ve Mac klavyesindeki Command tuşudur.

## Kısayol tuşları nasıl düzenleniyor

Her kısayol tuşu, değiştiricileri tarafından belirlenen bir düzlemde yer alır ve her düzlemin tek bir işi vardır. Kısayol tuşlarının birbirine karışmasını engelleyen şey budur ve bu sayede genellikle bir şeyin nerede olduğunu tahmin edebilirsiniz.

| Düzlem | Orada ne var | Örnekler |
| --- | --- | --- |
| `Super + key` | Sistem: pencereler, çalışma alanları, düzenler ve temel menüler | `Super + Space` Omarchy menüsü, `Super + W` pencereyi kapat, `Super + F` tam ekran |
| `Super + Shift + key` | Uygulamalar | `Super + Shift + B` tarayıcı, `Super + Shift + E` e-posta, `Super + Shift + N` düzenleyici |
| `Super + Ctrl + key` | Paneller ve sistem menüleri | `Super + Ctrl + A` ses, `Super + Ctrl + N` ağ, `Super + Ctrl + C` yakalama menüsü |
| `Super + Ctrl + Alt + key` | Hızlı eylemler ve bildirimler | `Super + Ctrl + Alt + T` saati göster, `Super + Ctrl + Alt + B` pil, `Super + Ctrl + Alt + C` ekran görüntüsü |

Bir kısayol tuşuna `Alt` eklemek size aynı şeyin bir varyantını verir, asla ilgisiz bir şeyi vermez:

- `Super + Shift + B` tarayıcıyı açar; `Super + Shift + Alt + B` gizli bir pencere açar
- `Super + Shift + E` e-postayı açar; `Super + Shift + Alt + E` yeni bir tane başlatır
- `Super + F` tam ekrana geçer; `Super + Alt + F` tam genişliğe geçer
- `Super + Ctrl + C` yakalama menüsünü açar; `Super + Ctrl + Alt + C` menüyü atlar ve bir ekran görüntüsü alır

Bir kısayol tuşu eklerken:

1. Ne yaptığına göre düzlemi seçin, ardından tuşu seçin.
2. Yer açmak için mevcut bir kısayol tuşunu taşımayın. Doğru düzlemde boş bir tuş bulun.
3. `Alt` tuşunu yalnızca onsuz kısayol tuşunun bir varyantı için kullanın.

Birkaç kısayol tuşu kullanışlı oldukları için bu kuralları bozar. Bir ok tuşu veya `Tab` ile birlikte `Shift`, bir uygulama açmak yerine taşır veya tersine çevirir ve `Print`, medya tuşları, `Alt + Tab` ve `Ctrl + Alt + Del` her yerde olduğu gibi çalışır. Bunlar istisnadır, kopyalanacak kalıplar değildir.

Varsayılan bir ayar size uymuyorsa (diyelim ki Windows'taki gibi ekran görüntüleri için `Super + Shift + S` istiyorsunuz), Omarchy menüsünde _Kurulum > Klavye > Tuş Atamaları_ altında yeniden atayın.

## Gezinme

Bunları adım adım anlatan açıklama için bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Menüler ve yardım

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Space` | Omarchy menüsü (uygulamalar ve diğer her şey) |
| `Super + Alt + Space` | Uygulamalar ızgarası |
| `Super + D` | Omi ile konuşmaya başla veya konuşmayı durdur (bitirmek için "stop" de) |
| `Super + Escape` | Sistem menüsü (askıya al, yeniden başlat vb.) |
| `Super + Ctrl + L` | Bilgisayarı kilitle |
| `Super + K` | Tüm kısayol tuşlarını göster |
| `Super + Alt + K` | Tmux kısayol tuşlarını göster |
| `Super + Ctrl + K` | Herdr kısayol tuşlarını göster |
| `Super + I` | Giriş dilini değiştir (birden fazla düzen veya giriş yöntemi ile) |
| `Super + Shift + I` | Giriş dilini geri değiştir |

### Pencereler ve odak

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + W` or `Super + Q` | Pencereyi kapat |
| `Ctrl + Alt + Del` | Tüm pencereleri kapat |
| `Super + M` | Pencereyi dock'a simge durumuna küçült |
| `Super + T` | Pencereyi döşeme/yüzer arasında değiştir |
| `Super + J` | Pencere konumunu değiştir (yatay/dikey) |
| `Super + O` | Pencereyi sticky'n'floating durumuna getirmeyi aç/kapat |
| `Super + F` | Tam ekrana geç |
| `Super + Alt + F` | Tam genişliğe geç |
| `Super + Ctrl + F` | Pencere içinde tam ekrana geç |
| `Super + Arrow` | Odağı ok yönündeki pencereye taşı, ekranın kenarında o taraftaki monitöre geç |
| `Super + Shift + Arrow` | Pencereyi ok yönündeki başka bir pencereyle değiştir, o taraftaki monitördeki bir pencere dahil |
| `Super + Left Mouse` | Pencereyi sürükle |
| `Super + Right Mouse` | Pencereyi yeniden boyutlandır |
| `Alt + Tab` | Etkin çalışma alanındaki pencereler arasında ileriye doğru döngü yap |
| `Alt + Shift + Tab` | Etkin çalışma alanındaki pencereler arasında geriye doğru döngü yap |

### Düzenler

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + L` | Dwindle, yüzer ve kayan düzenler arasında döngü yap |
| `Super + Alt + L` | Düzenler arasında ters yönde döngü yap |

### Çalışma alanları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + 1…9/0` | Odaklanılan monitörde belirli çalışma alanına git (0, 10'dur) |
| `Super + Tab` | Odaklanılan monitörde sonraki çalışma alanına git |
| `Super + Shift + Tab` | Odaklanılan monitörde önceki çalışma alanına git |
| `Super + Ctrl + Tab` | Odaklanılan monitörde eski çalışma alanına git |
| `Super + Shift + 1…9/0` | Pencereyi odaklanılan monitördeki çalışma alanına taşı |
| `Super + Shift + Alt + 1…9/0` | Pencereyi takip etmeden odaklanılan monitördeki çalışma alanına taşı |
| `Super + Scroll Wheel` | Odaklanılan monitördeki çalışma alanları arasında kaydır |
| `Super + S` | Tam scratchpad'i aç/kapat |
| `Super + Alt + S` | Pencereyi tam scratchpad'e taşı |
| `Super + U` | Aracıların yolunuzdan çekilerek çalıştığı aracı çalışma alanını göster veya gizle |
| `Super + the key above Tab` (grave on US layouts) | Quake konsolunu aç/kapat |
| `Super + Shift + the key above Tab` (grave on US layouts) | Pencereyi Quake konsoluna taşı |

Dokunmatik yüzeyde, üç ve dört parmakla kaydırma hareketleri çalışma alanlarını değiştirir, pencereleri taşır ve menüyü ve Quake konsolunu açar; hareketler için bkz. [klavye, fare ve dokunmatik yüzey](35-keyboard-mouse-trackpad.md).

### Monitörler ve yakınlaştırma

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pencereyi o yöndeki monitöre taşı |
| `Super + Shift + Alt + Arrows` | Çalışma alanını o yöndeki monitöre taşı |
| `Ctrl + Alt + Tab`| Odağı monitörler arasında ileriye doğru döngüyle taşı |
| `Ctrl + Alt + Shift + Tab`| Odağı monitörler arasında geriye doğru döngüyle taşı |
| `Super + /` | Monitör ölçeklendirme seçeneklerinde ileriye doğru adım at |
| `Super + Alt + /` | Monitör ölçeklendirme seçeneklerinde geriye doğru adım at |
| `Super + Ctrl + Z` | Ekrana yakınlaş (daha fazla yakınlaşmak için tekrarla) |
| `Super + Ctrl + Alt + Z` | Ekrandan tamamen uzaklaş |

### Pencereleri yeniden boyutlandırma

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Minus` | Pencereyi sola genişlet |
| `Super + Equal` | Pencereyi sola küçült |
| `Super + Shift + Minus` | Pencereyi yukarı küçült |
| `Super + Shift + Equal` | Pencereyi aşağı genişlet |
| `Super + Alt + Minus/Equal` | Aynı yeniden boyutlandırma daha küçük adımlarla |
| `Super + Ctrl + Minus/Equal` | Aynı yeniden boyutlandırma daha büyük adımlarla |
| `Super + Alt + Home` | Pencere genişliğini kaydet |
| `Super + Home` | Kaydedilen pencere genişliğini geri yükle |

Yeniden boyutlandırma, klavyenizde üzerlerinde ne yazarsa yazsın, 0'ın sağındaki iki tuşu kullanır: ABD klavyelerinde `-` ve `=`, Danca ve İsveççede `+` ve `´`, Norveççede `+` ve `\`, Almancada `ß` ve `´`, İspanyolcada `'` ve `¡` ve Japoncada (JIS) `-` ve `^`. `Super + K` bunları klavyenizin üzerinde yazdığı gibi listeler. JIS'de `Super + ^`, `Super + Equal` demektir, oysa `Super + Shift + -` (ki `=` yazar) `Super + Shift + Minus` demektir. Monitör ölçeklendirme ve parola yöneticisi `/` kullanır; çoğu Avrupa düzeni gibi `/` tuşunu yalnızca Shift ile yazan düzenlerde, bunun yerine sağ Shift'in solundaki tuşu kullanırlar (Danca ve Almancada `-`).

### Pencere grupları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + G` | Pencere gruplandırmayı aç/kapat |
| `Super + Alt + G` | Pencereyi gruplandırmanın dışına taşı |
| `Super + Alt + Tab` | Gruplandırmadaki pencereler arasında döngü yap |
| `Super + Alt + Shift + Tab` | Gruplandırmadaki pencereler arasında geriye doğru döngü yap |
| `Super + Alt + Scroll Wheel` | Gruplandırmadaki pencereler arasında döngü yap |
| `Super + Alt + 1/2/3/4/5` | Gruplandırmadaki belirli pencereye git |
| `Super + Alt + Arrow` | Pencereyi ok yönünde gruplandırmanın içine taşı, o taraftaki monitördeki bir pencere dahil |
| `Super + Ctrl + Left/Right` | Döşeme grubu içindeki pencereler arasında gezin |

## Sistem denetimleri

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ses paneli    |
| `Super + Ctrl + B`           | Bluetooth paneli    |
| `Super + Ctrl + N`           | Wi-Fi/ağ paneli    |
| `Super + Ctrl + D`           | Ekran paneli    |
| `Super + Ctrl + P`           | Güç paneli    |
| `Super + Ctrl + X`           | Aracılar paneli    |
| `Super + Ctrl + Alt + D`           | Takvim paneli    |
| `Super + Ctrl + Alt + E`           | Dünya saati paneli    |
| `Super + Ctrl + 1-9`           | Konuma göre çubuk panelini aç/kapat    |
| `Super + Ctrl + S` | Paylaşım menüsü (LocalSend aracılığıyla) |
| `Super + Ctrl + C` | Yakalama menüsü (ekran görüntüsü, kayıt, renk seçici) |
| `Super + Ctrl + O` | Geçiş menüsü |
| `Super + Ctrl + H` | Donanım menüsü |
| `Super + Ctrl + E` | Emoji seçici |
| `Super + Ctrl + .` | Medyayı dönüştür |
| `Super + Shift + Ctrl + A` | Varsayılan aracınızı başlatın |
| `Power` key | Sistem menüsü |
| `Copilot` key | Omi ile konuşmaya başla veya konuşmayı durdur |

## Ayarlamalar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimum ekran parlaklığı |
| `Shift + Brightness Down` | Minimum ekran parlaklığı |
| `Alt + Brightness Up/Down` | Hassas %1 parlaklık değişiklikleri |
| `Alt + Volume Up/Down` | Hassas %1 ses düzeyi değişiklikleri |
| `Keyboard Brightness Up/Down` | Klavye arka ışığı daha parlak/daha loş |
| `Keyboard Backlight` | Klavye arka ışık düzeyleri arasında döngü yap |
| `Ctrl + Brightness Up/Down` | Klavye arka ışığı daha parlak/daha loş, kendi tuşları olmayan klavyelerde |
| `Mic Mute` | Mikrofonu sessize al |
| `Shift + Mute` | Ses çıkışını değiştir |
| `Touchpad Toggle` | Dokunmatik yüzeyi aç veya kapat |
| `Display` key | Çalışma alanı düzeninde döngü yap |
| `Alt + Play` | Sonraki parça |
| `Alt + Shift + Play` | Önceki parça |

## Uygulamaları başlatma

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminali |
| `Super + Ctrl + Return` | Herdr (aracı yöneticisi) |
| `Super + Shift + Return` or `Super + Shift + B`  | Tarayıcı    |
| `Super + Shift + Alt + B`           | Tarayıcı (gizli/incognito)    |
| `Super + Shift + F`           | Dosya yöneticisi    |
| `Super + Shift + Alt + F`           | Terminalin cwd'sinde dosya yöneticisi    |
| `Super + Shift + M`           | Müzik (Spotify)    |
| `Super + Shift + Alt + M`           | Müzik (cliamp)    |
| `Super + Shift + /`           | Parola yöneticisi (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Hesap Makinesi (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kurulduktan sonra)    |
| `Super + Shift + T`           | Etkinlik (btop)    |
| `Super + Shift + N`           | Düzenleyici (Plain veya seçtiğiniz varsayılan)  |
| `Super + Shift + C`           | Takvim ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-posta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Yeni e-posta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | Yapay Zekâ (ChatGPT)  |
| `Super + Shift + Alt + A`           | Yapay Zekâ (Grok)  |
| `Super + Shift + G`           | Mesajlaşma (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Mesajlaşma (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Mesajlaşma (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Yazma (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (yeni gönderi) |
| `Super + Shift + Y`           | YouTube |

Kısayol tuşlarını _Kurulum > Klavye > Tuş Atamaları_ altında değiştirin veya ekleyin.

Çin sürümünde, Çin anakarasında çalışmayan hizmetlerin kısayol tuşları yerel muadillerine gider: `Super + Shift + A` DeepSeek'i açar, `Super + Shift + Alt + A` Qwen'i, `Super + Shift + Y` Bilibili'yi, `Super + Shift + S` Amap'i ve `Super + Shift + X` Weibo'yu. Spotify, Signal, HEY, WhatsApp, Google Messages ve Google Photos kısayol tuşları orada atanmamış olarak bırakılır.

## Evrensel pano

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` destekleyen uygulamalarda tümünü seç    |
| `Super + C`           | Kopyala    |
| `Super + X`           | Kes (terminalde değil)    |
| `Super + V`           | Yapıştır    |
| `Super + Ctrl + V`           | Pano yöneticisi    |

Bunlar terminal dahil her yerde çalışır. Bkz. [pano](11-unified-clipboard-history.md).

## Yakalama

| Kısayol Tuşu              | İşlev                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ekran görüntüsü                      |
| `Super + Ctrl + Alt + C`            | Ekran görüntüsü (Print Screen tuşu olmayan klavyeler için aynı çekim) |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Alt + Print Screen`            | Ekran kaydı                     |
| `Super + Shift + Ctrl + Alt + C` | Menüyü atlayarak sessiz ekran kaydı (durdurmak için tekrar basın) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Panoya metin çıkarma |
| `Super + Alt + [` | Kayıt sırasında web kamerası katmanını küçült |
| `Super + Alt + ]` | Kayıt sırasında web kamerası katmanını büyüt |
| `Alt + Shift + L` | Web uygulamasından veya tarayıcıdan geçerli URL'yi kopyala |
| `Alt + Shift + D` | Geçerli sayfadaki videoyu `~/Videos` konumuna indir |
| `Alt + Space` | Dikteyi başlat/durdur (_Kurulum > Dikte > Altyapı_ gerektirir) |
| `Right Alt` | Dikte etmek için basılı tut (_Kurulum > Dikte > Altyapı_ gerektirir) |

Ekran kayıtlarında, kısayol tuşu önce hangi sesi istediğinizi sorar, ardından kaydı başlatır. Durdurmak için tekrar basın. Ayrıntılar için bkz. [ekran görüntüleri ve kayıt](14-screenshots-recording.md).

Tüm yakalama seçeneklerine Omarchy menüsünde (`Super + Space`) _Tetikleyici > Yakalama_ altında da erişilebilir.

## Bildirimler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + ,` | En son bildirimde eylem gerçekleştir: onu aç veya tek düğmesine bas, seçenekleri arasından seçim yap veya hiçbiri olmadığında onu kapat  |
| `Super + Shift + ,` | Tüm bildirimleri kapat |
| `Super + Ctrl + ,` | Bildirimleri klavyeyle denetle  |
| `Super + Alt + ,` | En son bildirimi kapat  |
| `Super + Shift + Alt + ,` | Bildirim geçmişini aç  |
| `Super + Ctrl + Alt + ,` | Bildirimleri sessize almayı aç/kapat  |

## Stil

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Yeni bir tema seç (ayrıca `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Tema arka planını seç (ayrıca `Super + Ctrl + Space`) |
| `Super + Backspace` | Bir pencerede şeffaflığı aç/kapat |
| `Super + Ctrl + Backspace` | Tek pencere kare en-boy oranını aç/kapat |

Omarchy menüsünde _Görünüm > Arka Plan > Kur_ ile kendi arka plan görüntülerinizi ekleyin.

Tüm stil seçeneklerine Omarchy menüsünde (`Super + Space`) _Görünüm_ altında da erişilebilir.

## Geçişler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Boştayken kilitlemeyi aç/kapat |
| `Super + Ctrl + Delete` | Dizüstü bilgisayar ekranını aç/kapat |
| `Super + Ctrl + Alt + Delete` | Dizüstü bilgisayar ekranı yansıtmayı aç/kapat |
| `Super + Shift + Space` | Üst çubuğu aç/kapat  |
| `Shift + Play` | Sonraki medya kaynağına geç |
| `Super + Shift + Backspace` | Pencere boşluklarını aç/kapat |
| `Super + Ctrl + Alt + F` | Tam ekran masaüstünü aç/kapat (üst çubuk + pencere boşlukları) |

## Anımsatıcılar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Bir anımsatıcı ayarla  |
| `Super + Ctrl + Alt + R` | Tüm anımsatıcıları gör  |
| `Super + Ctrl + Shift + R` | Tüm anımsatıcıları temizle  |

## Duyurular

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Saati bildirim olarak göster  |
| `Super + Ctrl + Alt + B` | Pili bildirim olarak göster  |
| `Super + Ctrl + Alt + W` | Hava durumunu bildirim olarak aç/kapat  |

## Tmux

Çoğu Tmux kısayol tuşu önek tuşuyla başlar: ona basın, bırakın, ardından sonraki tuşa basın. Önek `Ctrl + Space` tuşudur (`Ctrl + B` de çalışır). Bu kısayol tuşlarını `~/.config/tmux/tmux.conf` içinde değiştirebilirsiniz. Tmux'un ne olduğu için bkz. [terminal](25-terminal.md#tmux).

### Bölmeler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + v` | Bölmeyi yan yana böl (dikey) |
| `Prefix + h` | Bölmeyi aşağı böl (yatay) |
| `Prefix + x` | Bölmeyi öldür |
| `Prefix + z` | Bölme yakınlaştırmayı aç/kapat (tam ekran) |
| `Alt + Return` | Bölmeyi aşağı böl (önek yok) |
| `Alt + Shift + Return` | Bölmeyi yan yana böl (önek yok) |
| `Alt + Escape` | Bölmeyi öldür (önek yok) |
| `Ctrl + Alt + Arrows` | Bölmeler arasında gezin |
| `Ctrl + Alt + Shift + Arrows` | Bölmeleri yeniden boyutlandır |

### Pencereler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + c` | Yeni pencere |
| `Prefix + k` | Pencereyi öldür |
| `Prefix + r` | Pencereyi yeniden adlandır |
| `Alt + 1-9` | Belirli pencereye git |
| `Alt + Arrow Left/Right` | Pencereler arasında gezin |
| `Alt + Shift + Arrow Left/Right` | Pencereyi sola/sağa taşı |

### Oturumlar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + C` | Yeni oturum |
| `Prefix + K` | Oturumu öldür |
| `Prefix + R` | Oturumu yeniden adlandır |
| `Prefix + N` | Sonraki oturum |
| `Prefix + P` | Önceki oturum |
| `Alt + Arrow Up/Down` | Oturumlar arasında gezin |
| `Prefix + s` | Oturumları listele |
| `Prefix + d` | Oturumdan ayrıl |

### Kopyalama modu (vi tarzı)

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopyalama moduna gir |
| `v` | Seçime başla (kopyalama modunda) |
| `y` | Seçimi kopyala (kopyalama modunda) |

### Genel

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + q` | Yapılandırmayı yeniden yükle |
| `Prefix + ?` | Tmux kısayol tuşlarını göster |
| `Prefix + :` | Komut istemi |

### Tmux düzen işlevleri

Bu işlevler bir Tmux oturumu içinde çalıştırılmalıdır. Her birinin nasıl göründüğü için bkz. [Tmux düzen işlevleri](25-terminal.md#tmux-layout-functions).

| Komut | İşlev |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Düzenleyici, Yapay Zekâ ve terminal ile geliştirme düzeni oluştur |
| `tdlm <ai> [<second_ai>]` | Alt dizin başına geliştirme düzeni oluştur |
| `tds` | Düzenleyici, fark izleyici, terminal ve opencode ile geliştirme karesi oluştur |
| `tsl <count> <command>` | Çok bölmeli swarm düzeni oluştur |

## Ghostty Terminal

Ghostty, Omarchy menüsünde _Kur > Terminal_ kullanarak kurabileceğiniz [terminallerden](25-terminal.md) biridir.

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Aşağı yeni bölme |
| `Ctrl + Shift + O` | Yan yana yeni bölme |
| `Ctrl + Alt + Arrows` | Bölmeler arasında gezin |
| `Super + Ctrl + Shift + Arrows` | Bölmeyi 10 satır yeniden boyutlandır |
| `Super + Ctrl + Shift + Alt + Arrows` | Bölmeyi 100 satır yeniden boyutlandır |
| `Ctrl + Shift + T` | Yeni sekme  |
| `Ctrl + Shift + Arrows` | Sekmeler arasında gezin |
| `Alt + Numbers` | Belirli sekmeye git |
| `Shift + Pg Up/Down` | Geçmişi kaydır |
| `Ctrl + Left mouse` | Bağlantıyı tarayıcıda aç |

## Dosya Yöneticisi

| Kısayol Tuşu              | İşlev                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Yola git                     |
| `Space`               | Dosyayı önizle (oklar gezdirir) |
| `Alt + Up`       | Üst klasöre git        |

## Neovim (w/ lazyvim)

### Gezinme

| Kısayol Tuşu                   | İşlev                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Komut seçeneklerini göster            |
| `Space Space`              | Bulanık aramayla dosya aç      |
| `Space E`                  | Kenar çubuğunu aç/kapat                  |
| `Space G G`                | Git denetimlerini göster               |
| `Space S G`                | Dosya içeriğini ara             |
| `Ctrl + W W`               | Kenar çubuğu ve düzenleyici arasında atla |
| `Ctrl + Left/right arrow`  | Kenar çubuğunun boyutunu değiştir          |
| `Shift + H`                      | Sol dosya sekmesine git             |
| `Shift + L`                      | Sağ dosya sekmesine git            |
| `Space B D`                | Dosya sekmesini kapat                  |

### Kenar çubuğundayken

| Kısayol Tuşu                   | İşlev                        |
| ------------------------ | ------------------------------- |
| `A`                        | Üst dizinde yeni dosya ekle      |
| `Shift + A`                | Üst dizinde yeni alt dizin ekle    |
| `D`                        | Vurgulanan dosyayı/dizini sil     |
| `M`                        | Vurgulanan dosyayı/dizini taşı       |
| `R`                        | Vurgulanan dosyayı/dizini yeniden adlandır     |
| `?`                        | Tüm komutlar için yardımı göster      |

[LazyVim tarafından yapılandırılan tüm Neovim kısayol tuşlarına bakın](https://www.lazyvim.org/keymaps).

## Hızlı Emojiler

`Super + Ctrl + E` tuşlarını kullanarak, seçiminizi doğrudan içinde bulunduğunuz uygulamaya yazan eksiksiz bir emoji seçici gösterebilir ya da bu hızlı erişim seçeneklerini kullanabilirsiniz. `Shift + CapsLock` tuşlarına basın, bırakın, ardından takip eden iki tuşu yazın.

| Kısayol Tuşu       | EM | İpucu       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | gülümseme      |
| `Shift + CapsLock M C` | 😂 | ağlama        |
| `Shift + CapsLock M L` | 😍 | aşk       |
| `Shift + CapsLock M V` | ✌️ | zafer    |
| `Shift + CapsLock M H` | ❤️ | kalp      |
| `Shift + CapsLock M Y` | 👍 | evet        |
| `Shift + CapsLock M N` | 👎 | hayır         |
| `Shift + CapsLock M F` | 🖕 | siktir       |
| `Shift + CapsLock M W` | 🤞 | dilek       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | öpücük       |
| `Shift + CapsLock M E` | 🙄 | göz devirme    |
| `Shift + CapsLock M I` | 😉 | göz kırpma       |
| `Shift + CapsLock M P` | 🙏 | dua |
| `Shift + CapsLock M D` | 🤤 | salya      |
| `Shift + CapsLock M M` | 💰 | para      |
| `Shift + CapsLock M X` | 🎉 | kutlama |
| `Shift + CapsLock M 1` | 💯 | %100       |
| `Shift + CapsLock M T` | 🥂 | kadeh kaldırma      |
| `Shift + CapsLock M O` |👌 | tamam |
| `Shift + CapsLock M G` |👋 | selamlama |
| `Shift + CapsLock M A` |💪 | kol |
| `Shift + CapsLock M B` |🤯 | patlama |

## Hızlı Tamamlamalar

| Kısayol Tuşu       | Tamamlama       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (uzun tire)   |
| `Shift + CapsLock Space N` | Adınız (kurulumda girdiğiniz gibi)  |
| `Shift + CapsLock Space E` | E-postanız (kurulumda girdiğiniz gibi)  |

`~/.XCompose` dosyasını düzenleyerek kendinizinkilerden daha fazlasını ekleyebilir, ardından değişikliklerin algılanması için terminalde `omarchy restart xcompose` çalıştırabilirsiniz.
