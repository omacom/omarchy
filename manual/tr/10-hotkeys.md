# Kısayol Tuşları

Bu, Omarchy'nin ayarladığı her kısayol tuşu için başvuru kaynağıdır. Ezberlemeniz gerekmiyor: `Super + K` tüm ana kısayol tuşlarını ekranda gösterir (`Super + Alt + K` Tmux kısayolları için ve `Super + Ctrl + K` Herdr kısayolları için). Yeni başlıyorsanız, önce [pencereler ve çalışma alanları](08-navigation.md) bölümünü okuyun.

Super, PC klavyesindeki Windows tuşu, Mac klavyesindeki Command tuşudur.

## Kısayol tuşları nasıl düzenlenir

Her kısayol tuşu, değiştiricileri tarafından belirlenen bir düzlemde yer alır ve her düzlemin tek bir işi vardır. Kısayol tuşlarının birbirine karışmasını engelleyen de budur ve bu sayede genellikle bir şeyin nerede olduğunu tahmin edebilirsiniz.

| Düzlem | Orada ne var | Örnekler |
| --- | --- | --- |
| `Super + key` | Sistem: pencereler, çalışma alanları, düzenler ve temel menüler | `Super + Space` Omarchy menüsü, `Super + W` pencereyi kapat, `Super + F` tam ekran |
| `Super + Shift + key` | Uygulamalar | `Super + Shift + B` tarayıcı, `Super + Shift + E` e-posta, `Super + Shift + N` düzenleyici |
| `Super + Ctrl + key` | Paneller ve sistem menüleri | `Super + Ctrl + A` ses, `Super + Ctrl + N` ağ, `Super + Ctrl + C` yakalama menüsü |
| `Super + Ctrl + Alt + key` | Hızlı eylemler ve bildirimler | `Super + Ctrl + Alt + T` saati göster, `Super + Ctrl + Alt + B` pil, `Super + Ctrl + Alt + C` ekran görüntüsü |

Bir kısayol tuşuna `Alt` eklemek size aynı şeyin bir varyantını verir, asla alakasız bir şeyi vermez:

- `Super + Shift + B` tarayıcıyı açar; `Super + Shift + Alt + B` gizli bir pencere açar
- `Super + Shift + E` e-postayı açar; `Super + Shift + Alt + E` yeni bir e-posta başlatır
- `Super + F` tam ekrana geçer; `Super + Alt + F` tam genişliğe geçer
- `Super + Ctrl + C` yakalama menüsünü açar; `Super + Ctrl + Alt + C` menüyü atlar ve ekran görüntüsü alır

Bir kısayol tuşu eklerken:

1. Ne yaptığına göre düzlemi seçin, sonra tuşu seçin.
2. Yer açmak için mevcut bir kısayol tuşunu taşımayın. Doğru düzlemde boş bir tuş bulun.
3. `Alt` tuşunu yalnızca onsuz hâlinin bir varyantı için kullanın.

Birkaç kısayol tuşu kullanışlı oldukları için bu kuralları çiğner. Bir ok tuşu veya `Tab` ile birlikte `Shift` bir uygulama açmak yerine taşır veya yönü tersine çevirir ve `Print`, medya tuşları, `Alt + Tab` ve `Ctrl + Alt + Del` her yerde olduğu gibi çalışır. Bunlar istisnadır, kopyalanacak kalıplar değildir.

Varsayılan bir ayar size uymuyorsa (örneğin Windows'taki gibi ekran görüntüleri için `Super + Shift + S` istiyorsanız), Omarchy menüsünde _Setup > Keyboard > Keybindings_ altında yeniden atayın.

## Gezinme

Bunların anlatımı için bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Menüler ve yardım

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Space` | Omarchy menüsü (uygulamalar ve diğer her şey) |
| `Super + Alt + Space` | Uygulamalar ızgarası |
| `Super + D` | Omavoice ile konuşmayı başlat veya durdur (bitirmek için "stop" de) |
| `Super + Escape` | Sistem menüsü (askıya al, yeniden başlat vb.) |
| `Super + Ctrl + L` | Bilgisayarı kilitle |
| `Super + K` | Tüm kısayol tuşlarını göster |
| `Super + Alt + K` | tmux kısayol tuşlarını göster |
| `Super + Ctrl + K` | herdr kısayol tuşlarını göster |
| `Super + I` | Giriş dilini değiştir (birden fazla düzen veya giriş yöntemi varken) |
| `Super + Shift + I` | Giriş dilini geri değiştir |

### Pencereler ve odak

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + W` or `Super + Q` | Pencereyi kapat |
| `Ctrl + Alt + Del` | Tüm pencereleri kapat |
| `Super + M` | Pencereyi dock'a küçült |
| `Super + T` | Pencereyi döşeme/yüzen arasında değiştir |
| `Super + J` | Pencere konumunu değiştir (yatay/dikey) |
| `Super + O` | Pencereyi yapışkan ve yüzen hâle getirmeyi değiştir |
| `Super + F` | Tam ekrana geç |
| `Super + Alt + F` | Tam genişliğe geç |
| `Super + Ctrl + F` | Pencere içinde tam ekrana geç |
| `Super + Arrow` | Odağı ok yönündeki pencereye taşı, ekran kenarında o taraftaki monitöre geçerek |
| `Super + Shift + Arrow` | Pencereyi ok yönündeki başka bir pencereyle takas et, o taraftaki monitördeki pencere dahil |
| `Super + Left Mouse` | Pencereyi sürükle |
| `Super + Right Mouse` | Pencereyi yeniden boyutlandır |
| `Alt + Tab` | Etkin çalışma alanındaki pencereler arasında ileriye doğru geçiş yap |
| `Alt + Shift + Tab` | Etkin çalışma alanındaki pencereler arasında geriye doğru geçiş yap |

### Düzenler

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + L` | dwindle, floating ve scrolling düzenleri arasında geçiş yap |
| `Super + Alt + L` | Düzenler arasında ters yönde geçiş yap |

### Çalışma Alanları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + 1…9/0` | Odaklanılan monitörde belirli çalışma alanına atla (0, 10'dur) |
| `Super + Tab` | Odaklanılan monitörde sonraki çalışma alanına atla |
| `Super + Shift + Tab` | Odaklanılan monitörde önceki çalışma alanına atla |
| `Super + Ctrl + Tab` | Odaklanılan monitörde daha önce kullanılan çalışma alanına atla |
| `Super + Shift + 1…9/0` | Pencereyi odaklanılan monitördeki çalışma alanına taşı |
| `Super + Shift + Alt + 1…9/0` | Pencereyi odaklanılan monitördeki çalışma alanına, peşinden gitmeden taşı |
| `Super + Scroll Wheel` | Odaklanılan monitörde çalışma alanları arasında kaydır |
| `Super + S` | Tam scratchpad'i aç/kapat |
| `Super + Alt + S` | Pencereyi tam scratchpad'e taşı |
| `Super + U` | Ajan çalışma alanını göster veya gizle, ajanların yolunuza çıkmadan çalıştığı yer |
| `Super + the key above Tab` (ABD düzenlerinde grave) | Quake konsolunu aç/kapat |
| `Super + Shift + the key above Tab` (ABD düzenlerinde grave) | Pencereyi Quake konsoluna taşı |

Dokunmatik yüzeyde, üç ve dört parmakla kaydırma hareketleri çalışma alanlarını değiştirir, pencereleri taşır ve menüyü ve Quake konsolunu açar; hareketler için bkz. [klavye, fare ve dokunmatik yüzey](35-keyboard-mouse-trackpad.md).

### Monitörler ve yakınlaştırma

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pencereyi o yöndeki monitöre taşı |
| `Super + Shift + Alt + Arrows` | Çalışma alanını o yöndeki monitöre taşı |
| `Ctrl + Alt + Tab`| Monitörler arasında odağı ileriye doğru dolaştır |
| `Ctrl + Alt + Shift + Tab`| Monitörler arasında odağı geriye doğru dolaştır |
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
| `Super + Alt + Minus/Equal` | Aynı yeniden boyutlandırma, daha küçük adımlarla |
| `Super + Ctrl + Minus/Equal` | Aynı yeniden boyutlandırma, daha büyük adımlarla |
| `Super + Alt + Home` | Pencere genişliğini kaydet |
| `Super + Home` | Kaydedilen pencere genişliğini geri yükle |

Yeniden boyutlandırma, 0'ın sağındaki iki tuşu kullanır, klavyeniz üzerlerine ne basmış olursa olsun: ABD klavyelerinde `-` ve `=`, Danimarka ve İsveç klavyelerinde `+` ve `´`, Norveç klavyelerinde `+` ve `\`, Alman klavyelerinde `ß` ve `´`, İspanyol klavyelerinde `'` ve `¡` ve Japon (JIS) klavyelerinde `-` ve `^`. `Super + K` bunları klavyenizin bastığı gibi listeler. JIS'te `Super + ^`, `Super + Equal` demektir, `Super + Shift + -` (ki `=` yazar) ise `Super + Shift + Minus` demektir. Monitör ölçeklendirme ve parola yöneticisi `/` kullanır; çoğu Avrupa düzeni gibi `/` karakterini yalnızca Shift ile yazan düzenlerde, bunun yerine sağ Shift'in solundaki tuşu kullanırlar (Danimarka ve Alman klavyelerinde `-`).

### Pencere grupları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + G` | Pencere gruplandırmayı aç/kapat |
| `Super + Alt + G` | Pencereyi gruplandırmanın dışına taşı |
| `Super + Alt + Tab` | Gruplandırmadaki pencereler arasında geçiş yap |
| `Super + Alt + Shift + Tab` | Gruplandırmadaki pencereler arasında geriye doğru geçiş yap |
| `Super + Alt + Scroll Wheel` | Gruplandırmadaki pencereler arasında geçiş yap |
| `Super + Alt + 1/2/3/4/5` | Gruplandırmada belirli pencereye atla |
| `Super + Alt + Arrow` | Pencereyi ok yönünde gruplandırmanın içine taşı, o taraftaki monitördeki pencere dahil |
| `Super + Ctrl + Left/Right` | Döşeme grubu içindeki pencereler arasında geçiş yap |

## Sistem denetimleri

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ses paneli    |
| `Super + Ctrl + B`           | Bluetooth paneli    |
| `Super + Ctrl + N`           | Wi-Fi/ağ paneli    |
| `Super + Ctrl + D`           | Ekran paneli    |
| `Super + Ctrl + P`           | Güç paneli    |
| `Super + Ctrl + X`           | Ajanlar paneli    |
| `Super + Ctrl + Alt + D`           | Takvim paneli    |
| `Super + Ctrl + Alt + E`           | Dünya saati paneli    |
| `Super + Ctrl + 1-9`           | Çubuk panelini konuma göre aç/kapat    |
| `Super + Ctrl + S` | Paylaşım menüsü (LocalSend aracılığıyla) |
| `Super + Ctrl + C` | Yakalama menüsü (ekran görüntüsü, kayıt, renk seçici) |
| `Super + Ctrl + O` | Aç/kapat menüsü |
| `Super + Ctrl + H` | Donanım menüsü |
| `Super + Ctrl + E` | Emoji seçici |
| `Super + Ctrl + .` | Medyayı dönüştür |
| `Super + Shift + Ctrl + A` | Varsayılan ajanını başlat |
| `Power` tuşu | Sistem menüsü |
| `Super + Shift + Copilot` tuşu | Omarchy menüsü |

## Ayarlamalar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimum ekran parlaklığı |
| `Shift + Brightness Down` | Minimum ekran parlaklığı |
| `Alt + Brightness Up/Down` | Hassas %1 parlaklık değişiklikleri |
| `Alt + Volume Up/Down` | Hassas %1 ses düzeyi değişiklikleri |
| `Keyboard Brightness Up/Down` | Klavye arka ışığı daha parlak/daha loş |
| `Keyboard Backlight` | Klavye arka ışık düzeyleri arasında geçiş yap |
| `Ctrl + Brightness Up/Down` | Klavye arka ışığı daha parlak/daha loş, kendi tuşları olmayan klavyelerde |
| `Mic Mute` | Mikrofonu sessize al |
| `Shift + Mute` | Ses çıkışını değiştir |
| `Touchpad Toggle` | Dokunmatik yüzeyi aç veya kapat |
| `Display` tuşu | Çalışma alanı düzeninde geçiş yap |
| `Alt + Play` | Sonraki parça |
| `Alt + Shift + Play` | Önceki parça |

## Uygulamaları başlatma

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminali |
| `Super + Ctrl + Return` | Herdr (ajan yöneticisi) |
| `Super + Shift + Return` or `Super + Shift + B`  | Tarayıcı    |
| `Super + Shift + Alt + B`           | Tarayıcı (gizli)    |
| `Super + Shift + F`           | Dosya yöneticisi    |
| `Super + Shift + Alt + F`           | Terminalin cwd'sinde dosya yöneticisi    |
| `Super + Shift + M`           | Müzik (Spotify)    |
| `Super + Shift + Alt + M`           | Müzik (cliamp)    |
| `Super + Shift + /`           | Parola yöneticisi (1password)    |
| `Super + Shift + Q` or `Calculator` tuşu  | Hesap Makinesi (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kurulduktan sonra)    |
| `Super + Shift + T`           | Etkinlik (btop)    |
| `Super + Shift + N`           | Düzenleyici (Plain veya seçtiğin varsayılan)  |
| `Super + Shift + C`           | Takvim ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-posta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Yeni e-posta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | Yapay zekâ (ChatGPT)  |
| `Super + Shift + Alt + A`           | Yapay zekâ (Grok)  |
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

Kısayol tuşlarını _Setup > Keyboard > Keybindings_ altında değiştirin veya ekleyin.

Çin sürümünde, ana kara Çin'de çalışmayan hizmetlerin kısayol tuşları yerel karşılıklarına gider: `Super + Shift + A` DeepSeek'i açar, `Super + Shift + Alt + A` Qwen'i, `Super + Shift + Y` Bilibili'yi, `Super + Shift + S` Amap'i ve `Super + Shift + X` Weibo'yu. Spotify, Signal, HEY, WhatsApp, Google Messages ve Google Photos kısayol tuşları orada atanmamış olarak bırakılır.

## Evrensel pano

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` kısayolunu destekleyen uygulamalarda tümünü seç    |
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
| `Super + Shift + Ctrl + Alt + C` | Sessiz ekran kaydı, menüyü atlayarak (durdurmak için tekrar basın) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Metin çıkarmayı panoya |
| `Super + Alt + [` | Kayıt sırasında web kamerası katmanını küçült |
| `Super + Alt + ]` | Kayıt sırasında web kamerası katmanını büyüt |
| `Alt + Shift + L` | Web uygulamasından veya tarayıcıdan geçerli URL'yi kopyala |
| `Alt + Shift + D` | Geçerli sayfadaki videoyu `~/Videos` dizinine indir |
| `Alt + Space` | Dikteyi başlat/durdur (_Setup > Defaults > Dictation_ gerektirir) |
| `Right Alt` | Dikte etmek için basılı tut (_Setup > Defaults > Dictation_ gerektirir) |

Ekran kayıtlarında, kısayol tuşu önce hangi sesi istediğinizi sorar, sonra kaydı başlatır. Durdurmak için tekrar basın. Ayrıntılar için bkz. [ekran görüntüleri ve kayıt](14-screenshots-recording.md).

Tüm yakalama seçeneklerine Omarchy menüsünde (`Super + Space`) _Trigger > Capture_ altında da erişilebilir.

## Bildirimler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + ,` | En son bildirim üzerinde işlem yap: onu aç veya tek düğmesine bas, seçeneklerinden birini seç veya hiç seçeneği yoksa kapat  |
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

Omarchy menüsünde _Install > Style > Background_ ile kendi arka plan görüntülerinizi ekleyin.

Tüm stil seçeneklerine Omarchy menüsünde (`Super + Space`) _Appearance_ altında da erişilebilir.

## Aç/kapat

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Boştayken kilitlemeyi aç/kapat |
| `Super + Ctrl + Delete` | Dizüstü bilgisayar ekranını aç/kapat |
| `Super + Ctrl + Alt + Delete` | Dizüstü bilgisayar ekran yansıtmayı aç/kapat |
| `Super + Shift + Space` | Üst çubuğu aç/kapat  |
| `Shift + Play` | Sonraki medya kaynağına geç |
| `Super + Shift + Backspace` | Pencere boşluklarını aç/kapat |
| `Super + Ctrl + Alt + F` | Tam ekran masaüstünü aç/kapat (üst çubuk + pencere boşlukları) |

## Hatırlatıcılar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Hatırlatıcı ayarla  |
| `Super + Ctrl + Alt + R` | Tüm hatırlatıcıları gör  |
| `Super + Ctrl + Shift + R` | Tüm hatırlatıcıları temizle  |

## Bilgilendirmeler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Saati bildirim olarak göster  |
| `Super + Ctrl + Alt + B` | Pili bildirim olarak göster  |
| `Super + Ctrl + Alt + W` | Hava durumunu bildirim olarak göstermeyi aç/kapat  |

## Tmux

Çoğu Tmux kısayol tuşu prefix tuşuyla başlar: ona basın, bırakın, sonra sonraki tuşa basın. Prefix `Ctrl + Space` tuşudur (`Ctrl + B` de çalışır). Bu kısayol tuşlarını `~/.config/tmux/tmux.conf` içinde değiştirebilirsiniz. Tmux'un ne olduğu için bkz. [terminal](25-terminal.md#tmux).

### Bölmeler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + v` | Bölmeyi yanına böl (dikey) |
| `Prefix + h` | Bölmeyi altına böl (yatay) |
| `Prefix + x` | Bölmeyi sonlandır |
| `Prefix + z` | Bölme yakınlaştırmayı aç/kapat (tam ekran) |
| `Alt + Return` | Bölmeyi altına böl (prefix yok) |
| `Alt + Shift + Return` | Bölmeyi yanına böl (prefix yok) |
| `Alt + Escape` | Bölmeyi sonlandır (prefix yok) |
| `Ctrl + Alt + Arrows` | Bölmeler arasında geçiş yap |
| `Ctrl + Alt + Shift + Arrows` | Bölmeleri yeniden boyutlandır |

### Pencereler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + c` | Yeni pencere |
| `Prefix + k` | Pencereyi sonlandır |
| `Prefix + r` | Pencereyi yeniden adlandır |
| `Alt + 1-9` | Belirli pencereye git |
| `Alt + Arrow Left/Right` | Pencereler arasında geçiş yap |
| `Alt + Shift + Arrow Left/Right` | Pencereyi sola/sağa taşı |

### Oturumlar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + C` | Yeni oturum |
| `Prefix + K` | Oturumu sonlandır |
| `Prefix + R` | Oturumu yeniden adlandır |
| `Prefix + N` | Sonraki oturum |
| `Prefix + P` | Önceki oturum |
| `Alt + Arrow Up/Down` | Oturumlar arasında geçiş yap |
| `Prefix + s` | Oturumları listele |
| `Prefix + d` | Oturumdan ayrıl |

### Kopyalama modu (vi tarzı)

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopyalama moduna gir |
| `v` | Seçimi başlat (kopyalama modunda) |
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
| `tdl <ai> [<second_ai>]` | Düzenleyici, yapay zekâ ve terminal ile geliştirme düzeni oluştur |
| `tdlm <ai> [<second_ai>]` | Alt dizin başına geliştirme düzeni oluştur |
| `tds` | Düzenleyici, diff izleyicisi, terminal ve opencode ile geliştirme karesi oluştur |
| `tsl <count> <command>` | Çok bölmeli swarm düzeni oluştur |

## Ghostty Terminal

Ghostty, Omarchy menüsünde _Install > Terminal_ kullanarak kurabileceğiniz [terminallerden](25-terminal.md) biridir.

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Aşağıya yeni bölme |
| `Ctrl + Shift + O` | Yanına yeni bölme |
| `Ctrl + Alt + Arrows` | Bölmeler arasında geçiş yap |
| `Super + Ctrl + Shift + Arrows` | Bölmeyi 10 satır yeniden boyutlandır |
| `Super + Ctrl + Shift + Alt + Arrows` | Bölmeyi 100 satır yeniden boyutlandır |
| `Ctrl + Shift + T` | Yeni sekme  |
| `Ctrl + Shift + Arrows` | Sekmeler arasında geçiş yap |
| `Alt + Numbers` | Belirli sekmeye git |
| `Shift + Pg Up/Down` | Geçmişi kaydır |
| `Ctrl + Left mouse` | Bağlantıyı tarayıcıda aç |

## Dosya Yöneticisi

| Kısayol Tuşu              | İşlev                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Yola git                     |
| `Space`               | Dosyayı önizle (oklar gezinir) |
| `Alt + Up`       | Üst klasöre çık        |

## Neovim (w/ lazyvim)

### Gezinme

| Kısayol Tuşu                   | İşlev                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Komut seçeneklerini göster            |
| `Space Space`              | Bulanık aramayla dosya aç      |
| `Space E`                  | Kenar çubuğunu aç/kapat                  |
| `Space G G`                | git denetimlerini göster               |
| `Space S G`                | Dosya içeriğini ara             |
| `Ctrl + W W`               | Kenar çubuğu ve düzenleyici arasında atla |
| `Ctrl + Left/right arrow`  | Kenar çubuğunun boyutunu değiştir          |
| `Shift + H`                      | Sol dosya sekmesine git             |
| `Shift + L`                      | Sağ dosya sekmesine git            |
| `Space B D`                | Dosya sekmesini kapat                  |

### Kenar çubuğundayken

| Kısayol Tuşu                   | İşlev                        |
| ------------------------ | ------------------------------- |
| `A`                        | Üst dizine yeni dosya ekle      |
| `Shift + A`                | Üst dizine yeni alt dizin ekle    |
| `D`                        | Vurgulanan dosya/dizini sil     |
| `M`                        | Vurgulanan dosya/dizini taşı       |
| `R`                        | Vurgulanan dosya/dizini yeniden adlandır     |
| `?`                        | Tüm komutlar için yardımı göster      |

[LazyVim tarafından yapılandırılan tüm Neovim kısayol tuşlarına bakın](https://www.lazyvim.org/keymaps).

## Hızlı Emojiler

Seçiminizi içinde olduğunuz uygulamaya doğrudan yazan eksiksiz bir emoji seçiciyi göstermek için `Super + Ctrl + E` kısayolunu kullanabilirsiniz veya bu hızlı erişim seçeneklerini kullanabilirsiniz. `Shift + CapsLock` tuşlarına basın, bırakın, sonra izleyen iki tuşu yazın.

| Kısayol Tuşu       | EM | İpucu       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | gülümseme      |
| `Shift + CapsLock M C` | 😂 | ağla        |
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
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | %100       |
| `Shift + CapsLock M T` | 🥂 | kadeh kaldırma      |
| `Shift + CapsLock M O` |👌 | tamam |
| `Shift + CapsLock M G` |👋 | selamlama |
| `Shift + CapsLock M A` |💪 | kol |
| `Shift + CapsLock M B` |🤯 | patlıyor |

## Hızlı Tamamlamalar

| Kısayol Tuşu       | Tamamlama       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (uzun tire)   |
| `Shift + CapsLock Space N` | Adın (kurulumda girdiğin gibi)  |
| `Shift + CapsLock Space E` | E-postan (kurulumda girdiğin gibi)  |

`~/.XCompose` dosyasını düzenleyerek kendinizinkilerden daha fazlasını ekleyebilir, sonra değişikliklerin algılanması için terminalde `omarchy restart xcompose` komutunu çalıştırabilirsiniz.
