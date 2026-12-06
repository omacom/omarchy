# Kısayol Tuşları

Bu, Omarchy'nin kurduğu her kısayol tuşunun referansıdır. Ezberlemene gerek yok: `Super + K` ana kısayol tuşlarının tümünü ekranda gösterir (`Super + Alt + K` Tmux kısayolları için ve `Super + Ctrl + K` Herdr kısayolları için). Yeni başlıyorsan önce [pencereler ve çalışma alanları](08-navigation.md) bölümünü oku.

Super, PC klavyesindeki Windows tuşu, Mac klavyesindeki Command tuşudur.

## Kısayol tuşları nasıl düzenlenir

Her kısayol tuşu, değiştiricileriyle belirlenen bir düzlemde yer alır ve her düzlemin tek bir işi vardır. Kısayol tuşlarının birbirine karışmasını engelleyen de budur; genelde bir şeyin nerede olduğunu tahmin edebilirsin.

| Düzlem | Orada ne var | Örnekler |
| --- | --- | --- |
| `Super + key` | Sistem: pencereler, çalışma alanları, düzenler ve temel menüler | `Super + Space` Omarchy menüsü, `Super + W` pencereyi kapat, `Super + F` tam ekran |
| `Super + Shift + key` | Uygulamalar | `Super + Shift + B` tarayıcı, `Super + Shift + E` e-posta, `Super + Shift + N` düzenleyici |
| `Super + Ctrl + key` | Paneller ve sistem menüleri | `Super + Ctrl + A` ses, `Super + Ctrl + N` ağ, `Super + Ctrl + C` yakalama menüsü |
| `Super + Ctrl + Alt + key` | Hızlı eylemler ve bildirimler | `Super + Ctrl + Alt + T` saati göster, `Super + Ctrl + Alt + B` pil, `Super + Ctrl + Alt + C` ekran görüntüsü |

Bir kısayol tuşuna `Alt` eklemek, sana aynı şeyin bir varyantını verir; asla alakasız bir şeyi vermez:

- `Super + Shift + B` tarayıcıyı açar; `Super + Shift + Alt + B` gizli bir pencere açar
- `Super + Shift + E` e-postayı açar; `Super + Shift + Alt + E` yeni bir e-posta başlatır
- `Super + F` tam ekrana geçer; `Super + Alt + F` tam genişliğe geçer
- `Super + Ctrl + C` yakalama menüsünü açar; `Super + Ctrl + Alt + C` menüyü atlar ve ekran görüntüsü alır

Bir kısayol tuşu eklerken:

1. Yaptığı işe göre düzlemi seç, sonra tuşu seç.
2. Yer açmak için mevcut bir kısayol tuşunu taşıma. Doğru düzlemde boş bir tuş bul.
3. `Alt` tuşunu yalnızca, onsuz hâlinin bir varyantı için kullan.

Birkaç kısayol tuşu kullanışlı oldukları için bu kuralları çiğner. Bir ok tuşu veya `Tab` ile birlikte `Shift`, bir uygulama açmak yerine taşır veya yönü tersine çevirir; `Print`, medya tuşları, `Alt + Tab` ve `Ctrl + Alt + Del` her yerde olduğu gibi çalışır. Bunlar kopyalanacak kalıplar değil, istisnalardır.

Bir varsayılan sana uymuyorsa (diyelim ki Windows'taki gibi ekran görüntüleri için `Super + Shift + S` istiyorsun), Omarchy menüsünde _Setup > Keyboard > Keybindings_ altında yeniden bağla.

## Gezinme

Bunların üzerinden geçen bir anlatım için bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Menüler ve yardım

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Space` | Omarchy menüsü (uygulamalar ve diğer her şey) |
| `Super + Alt + Space` | Uygulamalar ızgarası |
| `Super + Escape` | Sistem menüsü (askıya al, yeniden başlat vb.) |
| `Super + Ctrl + L` | Bilgisayarı kilitle |
| `Super + K` | Tüm kısayol tuşlarını göster |
| `Super + Alt + K` | tmux kısayol tuşlarını göster |
| `Super + Ctrl + K` | herdr kısayol tuşlarını göster |
| `Super + I` | Girdi dilini değiştir (birden fazla düzen veya girdi yöntemi varsa) |
| `Super + Shift + I` | Girdi dilini geri değiştir |

### Pencereler ve odak

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + W` or `Super + Q` | Pencereyi kapat |
| `Ctrl + Alt + Del` | Tüm pencereleri kapat |
| `Super + M` | Pencereyi dock'a simge durumuna küçült |
| `Super + T` | Pencereyi döşeli/yüzer arasında değiştir |
| `Super + J` | Pencere konumunu değiştir (yatay/dikey) |
| `Super + O` | Pencereyi sticky'n'floating moduna al/çıkar |
| `Super + F` | Tam ekrana geç |
| `Super + Alt + F` | Tam genişliğe geç |
| `Super + Ctrl + F` | Pencere içinde tam ekrana geç |
| `Super + Arrow` | Odağı ok yönündeki pencereye taşı; ekran kenarında o taraftaki monitöre geçerek |
| `Super + Shift + Arrow` | Pencereyi ok yönündeki başka bir pencereyle değiştir; o taraftaki monitördeki biri dahil |
| `Super + Left Mouse` | Pencereyi sürükle |
| `Super + Right Mouse` | Pencereyi yeniden boyutlandır |
| `Alt + Tab` | Etkin çalışma alanındaki pencereler arasında ileri doğru geçiş yap |
| `Alt + Shift + Tab` | Etkin çalışma alanındaki pencereler arasında geri doğru geçiş yap |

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
| `Super + Ctrl + Tab` | Odaklanılan monitörde daha önceki çalışma alanına atla |
| `Super + Shift + 1…9/0` | Pencereyi odaklanılan monitördeki çalışma alanına taşı |
| `Super + Shift + Alt + 1…9/0` | Pencereyi odaklanılan monitördeki çalışma alanına, peşinden gitmeden taşı |
| `Super + Scroll Wheel` | Odaklanılan monitörde çalışma alanları arasında kaydır |
| `Super + S` | Tam scratchpad'i aç/kapat |
| `Super + Alt + S` | Pencereyi tam scratchpad'e taşı |
| `Super + the key above Tab` (ABD düzenlerinde grave) | Quake konsolunu aç/kapat |
| `Super + Shift + the key above Tab` (ABD düzenlerinde grave) | Pencereyi Quake konsoluna taşı |

Dokunmatik yüzeyde üç ve dört parmakla kaydırma hareketleri çalışma alanlarını değiştirir, pencereleri taşır, menüyü ve Quake konsolunu açar; hareketler için bkz. [klavye, fare ve dokunmatik yüzey](35-keyboard-mouse-trackpad.md).

### Monitörler ve yakınlaştırma

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pencereyi o yöndeki monitöre taşı |
| `Super + Shift + Alt + Arrows` | Çalışma alanını o yöndeki monitöre taşı |
| `Ctrl + Alt + Tab`| Monitörler arasında odağı ileri doğru değiştir |
| `Ctrl + Alt + Shift + Tab`| Monitörler arasında odağı geri doğru değiştir |
| `Super + /` | Monitör ölçeklendirme seçeneklerinde ileri adım at |
| `Super + Alt + /` | Monitör ölçeklendirme seçeneklerinde geri adım at |
| `Super + Ctrl + Z` | Ekrana yakınlaştır (daha fazla yakınlaştırma için tekrarla) |
| `Super + Ctrl + Alt + Z` | Ekrandan tamamen uzaklaştır |

### Pencereleri yeniden boyutlandırma

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Minus` | Pencereyi sola genişlet |
| `Super + Equal` | Pencereyi soldan küçült |
| `Super + Shift + Minus` | Pencereyi yukarıdan küçült |
| `Super + Shift + Equal` | Pencereyi aşağı genişlet |
| `Super + Alt + Minus/Equal` | Aynı yeniden boyutlandırma, daha küçük adımlarla |
| `Super + Ctrl + Minus/Equal` | Aynı yeniden boyutlandırma, daha büyük adımlarla |
| `Super + Alt + Home` | Pencere genişliğini kaydet |
| `Super + Home` | Kaydedilen pencere genişliğini geri yükle |

Yeniden boyutlandırma, 0'ın hemen sağındaki iki tuşu kullanır; klavyen üzerlerinde ne gösterirse göstersin: ABD klavyelerinde `-` ve `=`, Danca ve İsveççe'de `+` ve `´`, Norveççe'de `+` ve `\`, Almanca'da `ß` ve `´`, İspanyolca'da `'` ve `¡`, Japonca'da (JIS) `-` ve `^`. `Super + K` bunları klavyenin gösterdiği gibi listeler. JIS'te `Super + ^`, `Super + Equal` demektir; `=` yazan `Super + Shift + -` ise `Super + Shift + Minus` demektir. Monitör ölçeklendirmesi ve parola yöneticisi `/` kullanır; çoğu Avrupa düzeninde olduğu gibi `/` tuşuna yalnızca Shift ile yazdıran düzenlerde bunun yerine sağ Shift'in solundaki tuş kullanılır (Danca ve Almanca'da `-`).

### Pencere grupları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + G` | Pencere gruplamayı aç/kapat |
| `Super + Alt + G` | Pencereyi grubun dışına taşı |
| `Super + Alt + Tab` | Grup içindeki pencereler arasında geçiş yap |
| `Super + Alt + Shift + Tab` | Grup içindeki pencereler arasında geri doğru geçiş yap |
| `Super + Alt + Scroll Wheel` | Grup içindeki pencereler arasında geçiş yap |
| `Super + Alt + 1/2/3/4/5` | Grupta belirli pencereye atla |
| `Super + Alt + Arrow` | Pencereyi ok yönünde gruba taşı; o taraftaki monitördeki biri dahil |
| `Super + Ctrl + Left/Right` | Döşeli bir grup içindeki pencereler arasında geçiş yap |

## Sistem kontrolleri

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
| `Super + Ctrl + S` | Paylaşım menüsü (LocalSend ile) |
| `Super + Ctrl + C` | Yakalama menüsü (ekran görüntüsü, kayıt, renk seçici) |
| `Super + Ctrl + O` | Aç/kapat menüsü |
| `Super + Ctrl + H` | Donanım menüsü |
| `Super + Ctrl + E` | Emoji seçici |
| `Super + Ctrl + .` | Medyayı dönüştür |
| `Super + Shift + Ctrl + A` | Varsayılan ajanını başlat |
| `Power` key | Sistem menüsü |
| `Super + Shift + Copilot` key | Omarchy menüsü |

## Ayarlamalar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimum ekran parlaklığı |
| `Shift + Brightness Down` | Minimum ekran parlaklığı |
| `Alt + Brightness Up/Down` | Hassas %1 parlaklık değişiklikleri |
| `Alt + Volume Up/Down` | Hassas %1 ses seviyesi değişiklikleri |
| `Keyboard Brightness Up/Down` | Klavye arka ışığını artır/azalt |
| `Keyboard Backlight` | Klavye arka ışık seviyeleri arasında geçiş yap |
| `Ctrl + Brightness Up/Down` | Kendi tuşları olmayan klavyelerde klavye arka ışığını artır/azalt |
| `Mic Mute` | Mikrofonu sessize al |
| `Shift + Mute` | Ses çıkışını değiştir |
| `Touchpad Toggle` | Dokunmatik yüzeyi aç veya kapat |
| `Display` key | Çalışma alanı düzeninde geçiş yap |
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
| `Super + Shift + Alt + F`           | Dosya yöneticisi, terminalin cwd'sinde    |
| `Super + Shift + M`           | Müzik (Spotify)    |
| `Super + Shift + Alt + M`           | Müzik (cliamp)    |
| `Super + Shift + /`           | Parola yöneticisi (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Hesap Makinesi (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kurulduktan sonra)    |
| `Super + Shift + T`           | Etkinlik (btop)    |
| `Super + Shift + N`           | Düzenleyici (Plain veya seçtiğin varsayılan)  |
| `Super + Shift + C`           | Takvim ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-posta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Yeni e-posta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Mesajlaşma (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Mesajlaşma (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Mesajlaşma (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Yazı (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (yeni gönderi) |
| `Super + Shift + Y`           | YouTube |

Kısayol tuşlarını _Setup > Keyboard > Keybindings_ altında değiştir veya ekle.

Çin sürümünde, ana kara Çin'de çalışmayan hizmetlerin kısayol tuşları yerel muadillerine gider: `Super + Shift + A` DeepSeek'i açar, `Super + Shift + Alt + A` Qwen'i, `Super + Shift + Y` Bilibili'yi, `Super + Shift + S` Amap'i ve `Super + Shift + X` Weibo'yu. Spotify, Signal, HEY, WhatsApp, Google Messages ve Google Photos kısayol tuşları orada atanmadan bırakılır.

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
| `Super + Ctrl + Alt + C`            | Ekran görüntüsü (aynı çekim, Print Screen tuşu olmayan klavyeler için) |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Alt + Print Screen`            | Ekran kaydı                     |
| `Super + Shift + Ctrl + Alt + C` | Sessiz ekran kaydı, menüyü atlayarak (durdurmak için tekrar bas) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Metni çıkarıp panoya kopyala |
| `Super + Alt + [` | Kayıt sırasında web kamerası katmanını küçült |
| `Super + Alt + ]` | Kayıt sırasında web kamerası katmanını büyüt |
| `Alt + Shift + L` | Geçerli URL'yi web uygulamasından veya tarayıcıdan kopyala |
| `Alt + Shift + D` | Geçerli sayfadaki videoyu `~/Videos` klasörüne indir |
| `Alt + Space` | Dikteyi başlat/durdur (_Setup > Defaults > Dictation_ gerekir) |
| `Right Alt` | Dikte etmek için basılı tut (_Setup > Defaults > Dictation_ gerekir) |

Ekran kayıtlarında, kısayol tuşu önce hangi sesi istediğini sorar, sonra kaydı başlatır. Durdurmak için tekrar bas. Ayrıntılar için bkz. [ekran görüntüleri ve kayıt](14-screenshots-recording.md).

Tüm yakalama seçeneklerine Omarchy menüsünde (`Super + Space`) _Trigger > Capture_ altından da erişilebilir.

## Bildirimler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + ,` | En son bildirim üzerinde işlem yap: aç veya tek düğmesine bas, seçeneklerinden birini seç veya hiçbiri yoksa kapat  |
| `Super + Shift + ,` | Tüm bildirimleri kapat |
| `Super + Ctrl + ,` | Bildirimleri klavyeyle kontrol et  |
| `Super + Alt + ,` | En son bildirimi kapat  |
| `Super + Shift + Alt + ,` | Bildirim geçmişini aç  |
| `Super + Ctrl + Alt + ,` | Bildirimleri sessize almayı aç/kapat  |

## Stil

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Yeni bir tema seç (ayrıca `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Tema arka planını seç (ayrıca `Super + Ctrl + Space`) |
| `Super + Backspace` | Bir pencerede şeffaflığı aç/kapat |
| `Super + Ctrl + Backspace` | Tek pencerede kare en-boy oranını aç/kapat |

Kendi arka plan görüntülerini Omarchy menüsünde _Install > Style > Background_ ile ekle.

Tüm stil seçeneklerine Omarchy menüsünde (`Super + Space`) _Appearance_ altından da erişilebilir.

## Açma/Kapama

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Boşta kilitlemeyi aç/kapat |
| `Super + Ctrl + Delete` | Dizüstü ekranını aç/kapat |
| `Super + Ctrl + Alt + Delete` | Dizüstü ekran yansıtmayı aç/kapat |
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

## Uyarılar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Saati bildirim olarak göster  |
| `Super + Ctrl + Alt + B` | Pili bildirim olarak göster  |
| `Super + Ctrl + Alt + W` | Hava durumunu bildirim olarak aç/kapat  |

## Tmux

Tmux kısayol tuşlarının çoğu prefix tuşuyla başlar: bas, bırak, sonra sonraki tuşa bas. Prefix, `Ctrl + Space` tuşudur (`Ctrl + B` de çalışır). Bu kısayol tuşlarını `~/.config/tmux/tmux.conf` içinde değiştirebilirsin. Tmux'ın ne olduğu için bkz. [terminal](25-terminal.md#tmux).

### Bölmeler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + v` | Bölmeyi yan yana böl (dikey) |
| `Prefix + h` | Bölmeyi aşağı böl (yatay) |
| `Prefix + x` | Bölmeyi sonlandır |
| `Prefix + z` | Bölme yakınlaştırmasını aç/kapat (tam ekran) |
| `Alt + Return` | Bölmeyi aşağı böl (prefix yok) |
| `Alt + Shift + Return` | Bölmeyi yan yana böl (prefix yok) |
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
| `tdl <ai> [<second_ai>]` | Düzenleyici, AI ve terminal ile geliştirme düzeni oluştur |
| `tdlm <ai> [<second_ai>]` | Alt dizin başına geliştirme düzeni oluştur |
| `tds` | Düzenleyici, diff izleyici, terminal ve opencode ile geliştirme karesi oluştur |
| `tsl <count> <command>` | Çok bölmeli sürü düzeni oluştur |

## Ghostty Terminal

Ghostty, Omarchy menüsünde _Install > Terminal_ kullanarak kurabileceğin [terminallerden](25-terminal.md) biridir.

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Aşağıya yeni bölme |
| `Ctrl + Shift + O` | Yan yana yeni bölme |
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
| `Space`               | Dosyayı önizle (oklarla gezin) |
| `Alt + Up`       | Üst klasöre çık        |

## Neovim (w/ lazyvim)

### Gezinme

| Kısayol Tuşu                   | İşlev                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Komut seçeneklerini göster            |
| `Space Space`              | Bulanık arama ile dosya aç      |
| `Space E`                  | Kenar çubuğunu aç/kapat                  |
| `Space G G`                | git kontrollerini göster               |
| `Space S G`                | Dosya içeriğini ara             |
| `Ctrl + W W`               | Kenar çubuğu ile düzenleyici arasında geçiş yap |
| `Ctrl + Left/right arrow`  | Kenar çubuğunun boyutunu değiştir          |
| `Shift + H`                      | Soldaki dosya sekmesine git             |
| `Shift + L`                      | Sağdaki dosya sekmesine git            |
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

[LazyVim tarafından yapılandırılan tüm Neovim kısayol tuşlarına bak](https://www.lazyvim.org/keymaps).

## Hızlı Emojiler

Seçtiğini içinde bulunduğun uygulamaya doğrudan yazan eksiksiz bir emoji seçiciyi göstermek için `Super + Ctrl + E` kullanabilirsin ya da bu hızlı erişim seçeneklerini kullanabilirsin. `Shift + CapsLock` tuşuna bas, bırak, sonra ardından gelen iki tuşu yaz.

| Kısayol Tuşu       | EM | İpucu       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | gülümse      |
| `Shift + CapsLock M C` | 😂 | ağla        |
| `Shift + CapsLock M L` | 😍 | aşk       |
| `Shift + CapsLock M V` | ✌️ | zafer    |
| `Shift + CapsLock M H` | ❤️ | kalp      |
| `Shift + CapsLock M Y` | 👍 | evet        |
| `Shift + CapsLock M N` | 👎 | hayır         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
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
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Adın (kurulumda girdiğin gibi)  |
| `Shift + CapsLock Space E` | E-postan (kurulumda girdiğin gibi)  |

`~/.XCompose` dosyasını düzenleyerek kendine ait daha fazlasını ekleyebilir, ardından değişikliklerin alınması için terminalde `omarchy restart xcompose` komutunu çalıştırabilirsin.
