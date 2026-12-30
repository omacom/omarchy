# Kısayol Tuşları

Bu, Omarchy'nin ayarladığı her kısayol tuşu için başvuru kaynağıdır. Ezberlemenize gerek yok: `Super + K` tüm ana kısayol tuşlarını ekranda gösterir (Tmux olanlar için `Super + Alt + K` ve Herdr olanlar için `Super + Ctrl + K`). Yeni başlıyorsanız, önce [pencereler ve çalışma alanları](08-navigation.md) bölümünü okuyun.

Super, PC klavyesindeki Windows tuşu, Mac klavyesindeki Command tuşudur.

## Kısayol tuşları nasıl düzenlenir

Her kısayol tuşu, değiştiricileri tarafından belirlenen bir düzlemde yer alır ve her düzlemin tek bir işi vardır. Kısayol tuşlarının birbirine karışmasını engelleyen budur ve bu sayede bir şeyin nerede olduğunu genellikle tahmin edebilirsiniz.

| Düzlem | Orada ne bulunur | Örnekler |
| --- | --- | --- |
| `Super + key` | Sistem: pencereler, çalışma alanları, düzenler ve temel menüler | `Super + Space` Omarchy menüsü, `Super + W` pencereyi kapat, `Super + F` tam ekran |
| `Super + Shift + key` | Uygulamalar | `Super + Shift + B` tarayıcı, `Super + Shift + E` e-posta, `Super + Shift + N` düzenleyici |
| `Super + Ctrl + key` | Paneller ve sistem menüleri | `Super + Ctrl + A` ses, `Super + Ctrl + N` ağ, `Super + Ctrl + C` yakalama menüsü |
| `Super + Ctrl + Alt + key` | Hızlı eylemler ve uyarılar | `Super + Ctrl + Alt + T` saati göster, `Super + Ctrl + Alt + B` pil, `Super + Ctrl + Alt + C` ekran görüntüsü |

Bir kısayol tuşuna `Alt` eklemek size aynı şeyin bir varyantını verir, asla ilgisiz bir şey vermez:

- `Super + Shift + B` tarayıcıyı açar; `Super + Shift + Alt + B` gizli bir pencere açar
- `Super + Shift + E` e-postayı açar; `Super + Shift + Alt + E` yeni bir tane başlatır
- `Super + F` tam ekrana geçer; `Super + Alt + F` tam genişliğe geçer
- `Super + Ctrl + C` yakalama menüsünü açar; `Super + Ctrl + Alt + C` menüyü atlar ve ekran görüntüsü alır

Kısayol tuşu eklerken:

1. Yaptığı işe göre düzlemi seçin, sonra tuşu seçin.
2. Yer açmak için mevcut bir kısayol tuşunu taşımayın. Doğru düzlemde boş bir tuş bulun.
3. `Alt` tuşunu yalnızca onsuz kısayol tuşunun bir varyantı için kullanın.

Birkaç kısayol tuşu kullanışlı oldukları için bu kuralları çiğner. Ok veya `Tab` ile `Shift`, uygulama açmak yerine taşır veya tersine çevirir ve `Print`, medya tuşları, `Alt + Tab` ve `Ctrl + Alt + Del` her yerde olduğu gibi çalışır. Bunlar istisnadır, kopyalanacak kalıplar değildir.

Bir varsayılan size uymuyorsa (örneğin Windows'taki gibi ekran görüntüleri için `Super + Shift + S` istiyorsanız), Omarchy menüsünde _Setup > Keyboard > Keybindings_ altında yeniden bağlayın.

## Gezinme

Bunların anlatımı için [pencereler ve çalışma alanları](08-navigation.md) bölümüne bakın.

### Menüler ve yardım

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Space` | Omarchy menüsü (uygulamalar ve diğer her şey) |
| `Super + Alt + Space` | Uygulamalar ızgarası |
| `Super + D` | Omi ile konuşmayı başlat veya durdur (bitirmek için "stop" deyin) |
| `Super + Escape` | Sistem menüsü (askıya al, yeniden başlat vb.) |
| `Super + Ctrl + L` | Bilgisayarı kilitle |
| `Super + K` | Tüm kısayol tuşlarını göster |
| `Super + Alt + K` | tmux kısayol tuşlarını göster |
| `Super + Ctrl + K` | herdr kısayol tuşlarını göster |
| `Super + I` | Girdi dilini değiştir (birden fazla düzen veya girdi yöntemi varken) |
| `Super + Shift + I` | Girdi dilini geri değiştir |

### Pencereler ve odak

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + W` veya `Super + Q` | Pencereyi kapat |
| `Ctrl + Alt + Del` | Tüm pencereleri kapat |
| `Super + M` | Pencereyi dock'a küçült |
| `Super + T` | Pencereyi döşeme/yüzen arasında değiştir |
| `Super + J` | Pencere konumunu değiştir (yatay/dikey) |
| `Super + O` | Pencereyi sticky'n'floating'e çıkarmayı aç/kapat |
| `Super + F` | Tam ekrana geç |
| `Super + Alt + F` | Tam genişliğe geç |
| `Super + Ctrl + F` | Pencere içinde tam ekrana geç |
| `Super + Arrow` | Odağı ok yönündeki pencereye taşı, ekran kenarında o taraftaki monitöre geçerek |
| `Super + Shift + Arrow` | Pencereyi ok yönündeki başka bir pencereyle takas et, o taraftaki monitördeki pencere dahil |
| `Super + Left Mouse` | Pencereyi sürükle |
| `Super + Right Mouse` | Pencereyi yeniden boyutlandır |
| `Alt + Tab` | Etkin çalışma alanındaki pencereler arasında ileri doğru gezin |
| `Alt + Shift + Tab` | Etkin çalışma alanındaki pencereler arasında geri doğru gezin |

### Düzenler

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + L` | dwindle, floating ve scrolling düzenleri arasında gezin |
| `Super + Alt + L` | Düzenler arasında ters yönde gezin |

### Çalışma Alanları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + 1…9/0` | Odaklanılan monitörde belirli çalışma alanına atla (0, 10'dur) |
| `Super + Tab` | Odaklanılan monitörde sonraki çalışma alanına atla |
| `Super + Shift + Tab` | Odaklanılan monitörde önceki çalışma alanına atla |
| `Super + Ctrl + Tab` | Odaklanılan monitörde eski çalışma alanına atla |
| `Super + Shift + 1…9/0` | Pencereyi odaklanılan monitördeki çalışma alanına taşı |
| `Super + Shift + Alt + 1…9/0` | Pencereyi peşinden gitmeden odaklanılan monitördeki çalışma alanına taşı |
| `Super + Scroll Wheel` | Odaklanılan monitördeki çalışma alanları arasında kaydır |
| `Super + S` | Tam scratchpad'i aç/kapat |
| `Super + Alt + S` | Pencereyi tam scratchpad'e taşı |
| `Super + U` | Ajanların gözünüzün önünde olmadan çalıştığı ajan çalışma alanını göster veya gizle |
| `Super + the key above Tab` (ABD düzenlerinde grave) | Quake konsolunu aç/kapat |
| `Super + Shift + the key above Tab` (ABD düzenlerinde grave) | Pencereyi Quake konsoluna taşı |

Dokunmatik yüzeyde, üç ve dört parmakla kaydırmalar çalışma alanlarını değiştirir, pencereleri taşır ve menüyü ve Quake konsolunu açar; hareketler için [klavye, fare ve dokunmatik yüzey](35-keyboard-mouse-trackpad.md) bölümüne bakın.

### Monitörler ve yakınlaştırma

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pencereyi o yöndeki monitöre taşı |
| `Super + Shift + Alt + Arrows` | Çalışma alanını o yöndeki monitöre taşı |
| `Ctrl + Alt + Tab`| Monitörler arasında odağı ileri doğru gezin |
| `Ctrl + Alt + Shift + Tab`| Monitörler arasında odağı geri doğru gezin |
| `Super + /` | Monitör ölçekleme seçeneklerinde ileri adım at |
| `Super + Alt + /` | Monitör ölçekleme seçeneklerinde geri adım at |
| `Super + Ctrl + Z` | Ekrana yakınlaş (daha fazla yakınlaşma için tekrarla) |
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

Yeniden boyutlandırma, klavyeniz üzerlerine ne yazarsa yazsın 0'ın sağındaki iki tuşu kullanır: ABD klavyelerinde `-` ve `=`, Danca ve İsveççede `+` ve `´`, Norveççede `+` ve `\`, Almancada `ß` ve `´`, İspanyolcada `'` ve `¡` ve Japoncada (JIS) `-` ve `^`. `Super + K` bunları klavyenizin yazdığı gibi listeler. JIS'de, `Super + ^`, `Super + Equal` iken, `Super + Shift + -` (`=` yazar) `Super + Shift + Minus` olur. Monitör ölçekleme ve parola yöneticisi `/` kullanır; çoğu Avrupa düzeninde olduğu gibi `/` yalnızca Shift ile yazan düzenlerde, bunun yerine sağ Shift'in solundaki tuşu kullanırlar (Danca ve Almancada `-`).

### Pencere grupları

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + G` | Pencere gruplandırmayı aç/kapat |
| `Super + Alt + G` | Pencereyi gruplandırmadan çıkar |
| `Super + Alt + Tab` | Gruplandırmadaki pencereler arasında gezin |
| `Super + Alt + Shift + Tab` | Gruplandırmadaki pencereler arasında geri doğru gezin |
| `Super + Alt + Scroll Wheel` | Gruplandırmadaki pencereler arasında gezin |
| `Super + Alt + 1/2/3/4/5` | Gruplandırmadaki belirli pencereye atla |
| `Super + Alt + Arrow` | Pencereyi ok yönünde gruplandırmaya taşı, o taraftaki monitördeki pencere dahil |
| `Super + Ctrl + Left/Right` | Döşeme grubu içindeki pencereler arasında gezin |

## Sistem kontrolleri

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ses paneli    |
| `Super + Ctrl + B`           | Bluetooth paneli    |
| `Super + Ctrl + N`           | Wifi/ağ paneli    |
| `Super + Ctrl + D`           | Ekran paneli    |
| `Super + Ctrl + P`           | Güç paneli    |
| `Super + Ctrl + X`           | Ajanlar paneli    |
| `Super + Ctrl + Alt + D`           | Takvim paneli    |
| `Super + Ctrl + Alt + E`           | Dünya saati paneli    |
| `Super + Ctrl + 1-9`           | Çubuk panelini konumuna göre aç/kapat    |
| `Super + Ctrl + S` | Paylaşım menüsü (LocalSend aracılığıyla) |
| `Super + Ctrl + C` | Yakalama menüsü (ekran görüntüsü, kayıt, renk seçici) |
| `Super + Ctrl + O` | Aç/kapat menüsü |
| `Super + Ctrl + H` | Donanım menüsü |
| `Super + Ctrl + E` | Emoji seçici |
| `Super + Ctrl + .` | Medyayı dönüştür |
| `Super + Shift + Ctrl + A` | Varsayılan ajanınızı başlatın |
| `Power` key | Sistem menüsü |
| `Super + Shift + Copilot` key | Omarchy menüsü |

## Ayarlamalar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimum ekran parlaklığı |
| `Shift + Brightness Down` | Minimum ekran parlaklığı |
| `Alt + Brightness Up/Down` | Hassas 1% parlaklık değişiklikleri |
| `Alt + Volume Up/Down` | Hassas 1% ses değişiklikleri |
| `Keyboard Brightness Up/Down` | Klavye arka ışığı daha parlak/daha loş |
| `Keyboard Backlight` | Klavye arka ışık seviyeleri arasında gezin |
| `Ctrl + Brightness Up/Down` | Kendi tuşları olmayan klavyelerde klavye arka ışığı daha parlak/daha loş |
| `Mic Mute` | Mikrofonu sessize al |
| `Shift + Mute` | Ses çıkışını değiştir |
| `Touchpad Toggle` | Dokunmatik yüzeyi aç veya kapat |
| `Display` key | Çalışma alanı düzeni arasında gezin |
| `Alt + Play` | Sonraki parça |
| `Alt + Shift + Play` | Önceki parça |

## Uygulamaları başlatma

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (ajan yöneticisi) |
| `Super + Shift + Return` veya `Super + Shift + B`  | Tarayıcı    |
| `Super + Shift + Alt + B`           | Tarayıcı (gizli/incognito)    |
| `Super + Shift + F`           | Dosya yöneticisi    |
| `Super + Shift + Alt + F`           | Terminalin cwd'sindeki dosya yöneticisi    |
| `Super + Shift + M`           | Müzik (Spotify)    |
| `Super + Shift + Alt + M`           | Müzik (cliamp)    |
| `Super + Shift + /`           | Parola yöneticisi (1password)    |
| `Super + Shift + Q` veya `Calculator` key  | Hesap Makinesi (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kurulduktan sonra)    |
| `Super + Shift + T`           | Etkinlik (btop)    |
| `Super + Shift + N`           | Düzenleyici (Plain veya seçtiğiniz varsayılan)  |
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
| `Super + Shift + W`           | Yazma (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (yeni gönderi) |
| `Super + Shift + Y`           | YouTube |

Kısayol tuşlarını _Setup > Keyboard > Keybindings_ altında değiştirin veya ekleyin.

Çin sürümünde, Çin anakarasında çalışmayan hizmetlerin kısayol tuşları yerel karşılıklarına gider: `Super + Shift + A` DeepSeek'i açar, `Super + Shift + Alt + A` Qwen'i, `Super + Shift + Y` Bilibili'yi, `Super + Shift + S` Amap'i ve `Super + Shift + X` Weibo'yu. Spotify, Signal, HEY, WhatsApp, Google Messages ve Google Photos kısayol tuşları orada atanmamıştır.

## Evrensel pano

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` destekleyen uygulamalarda tümünü seç    |
| `Super + C`           | Kopyala    |
| `Super + X`           | Kes (terminalde değil)    |
| `Super + V`           | Yapıştır    |
| `Super + Ctrl + V`           | Pano yöneticisi    |

Bunlar terminal dahil her yerde çalışır. [pano](11-unified-clipboard-history.md) bölümüne bakın.

## Yakalama

| Kısayol Tuşu              | İşlev                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ekran görüntüsü                      |
| `Super + Ctrl + Alt + C`            | Ekran görüntüsü (aynı çekim, Print Screen tuşu olmayan klavyeler için) |
| `Super + Ctrl + C` | Yakalama menüsü |
| `Alt + Print Screen`            | Ekran kaydı                     |
| `Super + Shift + Ctrl + Alt + C` | Sessiz ekran kaydı, menüyü atlayarak (durdurmak için tekrar basın) |
| `Super + Print Screen` | Renk seçici |
| `Super + Ctrl + Print Screen` | Panoya metin çıkarma |
| `Super + Alt + [` | Kayıt sırasında web kamerası katmanını küçült |
| `Super + Alt + ]` | Kayıt sırasında web kamerası katmanını büyüt |
| `Alt + Shift + L` | Web uygulamasından veya tarayıcıdan geçerli URL'yi kopyala |
| `Alt + Shift + D` | Geçerli sayfadaki videoyu `~/Videos` konumuna indir |
| `Alt + Space` | Dikteyi başlat/durdur (_Setup > Dictation > Engine_ gerekir) |
| `Right Alt` | Dikte etmek için basılı tut (_Setup > Dictation > Engine_ gerekir) |

Ekran kayıtlarında, kısayol tuşu önce hangi sesi istediğinizi sorar, sonra kaydı başlatır. Durdurmak için tekrar basın. Ayrıntılar için [ekran görüntüleri ve kayıt](14-screenshots-recording.md) bölümüne bakın.

Tüm yakalama seçeneklerine Omarchy menüsündeki (`Super + Space`) _Trigger > Capture_ altından da erişilebilir.

## Bildirimler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + ,` | En son bildirim üzerinde işlem yap: aç veya tek düğmesine bas, seçeneklerinden seç veya hiç yoksa kapat  |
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
| `Super + Ctrl + Backspace` | Tek pencere kare en-boy oranını aç/kapat |

Omarchy menüsündeki _Appearance > Background > Install_ ile kendi arka plan görsellerinizi ekleyin.

Tüm stil seçeneklerine Omarchy menüsündeki (`Super + Space`) _Appearance_ altından da erişilebilir.

## Aç/Kapat

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Boştayken kilitlemeyi aç/kapat |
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
| `Super + Ctrl + Alt + W` | Havayı bildirim olarak göstermeyi aç/kapat  |

## Tmux

Çoğu Tmux kısayol tuşu önek tuşuyla başlar: basın, bırakın, sonra sonraki tuşa basın. Önek `Ctrl + Space` tuşudur (`Ctrl + B` de çalışır). Bu kısayol tuşlarını `~/.config/tmux/tmux.conf` içinde değiştirebilirsiniz. Tmux'un ne olduğu için [terminal](25-terminal.md#tmux) bölümüne bakın.

### Bölmeler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + v` | Bölmeyi yana böl (dikey) |
| `Prefix + h` | Bölmeyi aşağı böl (yatay) |
| `Prefix + x` | Bölmeyi kapat |
| `Prefix + z` | Bölme yakınlaştırmasını aç/kapat (tam ekran) |
| `Alt + Return` | Bölmeyi aşağı böl (önek yok) |
| `Alt + Shift + Return` | Bölmeyi yana böl (önek yok) |
| `Alt + Escape` | Bölmeyi kapat (önek yok) |
| `Ctrl + Alt + Arrows` | Bölmeler arasında gezin |
| `Ctrl + Alt + Shift + Arrows` | Bölmeleri yeniden boyutlandır |

### Pencereler

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + c` | Yeni pencere |
| `Prefix + k` | Pencereyi kapat |
| `Prefix + r` | Pencereyi yeniden adlandır |
| `Alt + 1-9` | Belirli pencereye git |
| `Alt + Arrow Left/Right` | Pencereler arasında gezin |
| `Alt + Shift + Arrow Left/Right` | Pencereyi sola/sağa taşı |

### Oturumlar

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + C` | Yeni oturum |
| `Prefix + K` | Oturumu kapat |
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
| `v` | Seçimi başlat (kopyalama modunda) |
| `y` | Seçimi kopyala (kopyalama modunda) |

### Genel

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Prefix + q` | Yapılandırmayı yeniden yükle |
| `Prefix + ?` | Tmux kısayol tuşlarını göster |
| `Prefix + :` | Komut istemi |

### Tmux düzen işlevleri

Bu işlevler bir Tmux oturumu içinde çalıştırılmalıdır. Her birinin nasıl göründüğü için [Tmux düzen işlevleri](25-terminal.md#tmux-layout-functions) bölümüne bakın.

| Komut | İşlev |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Düzenleyici, AI ve terminal ile geliştirme düzeni oluştur |
| `tdlm <ai> [<second_ai>]` | Alt dizin başına geliştirme düzeni oluştur |
| `tds` | Düzenleyici, diff izleyici, terminal ve opencode ile geliştirme karesi oluştur |
| `tsl <count> <command>` | Çok bölmeli swarm düzeni oluştur |

## Ghostty Terminal

Ghostty, Omarchy menüsündeki _Install > Terminal_ ile kurabileceğiniz [terminallerden](25-terminal.md) biridir.

| Kısayol Tuşu                  | İşlev              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Aşağı yeni bölme |
| `Ctrl + Shift + O` | Yana yeni bölme |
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
| `Space`               | Dosyayı önizle (oklar gezinir) |
| `Alt + Up`       | Üst klasöre çık        |

## Neovim (w/ lazyvim)

### Gezinme

| Kısayol Tuşu                   | İşlev                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Komut seçeneklerini göster            |
| `Space Space`              | Bulanık aramayla dosya aç      |
| `Space E`                  | Kenar çubuğunu aç/kapat                  |
| `Space G G`                | git kontrollerini göster               |
| `Space S G`                | Dosya içeriğini ara             |
| `Ctrl + W W`               | Kenar çubuğu ile düzenleyici arasında atla |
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

Seçiminizi içinde olduğunuz uygulamaya doğrudan yazan eksiksiz bir emoji seçici göstermek için `Super + Ctrl + E` kullanabilir veya bu hızlı erişim seçeneklerini kullanabilirsiniz. `Shift + CapsLock` tuşuna basın, bırakın, sonra devamındaki iki tuşu yazın.

| Kısayol Tuşu       | EM | İpucu       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | gülümse      |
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
| `Shift + CapsLock M D` | 🤤 | ağzı sulanma      |
| `Shift + CapsLock M M` | 💰 | para      |
| `Shift + CapsLock M X` | 🎉 | kutlama |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | kadeh kaldırma      |
| `Shift + CapsLock M O` |👌 | tamam |
| `Shift + CapsLock M G` |👋 | selamlama |
| `Shift + CapsLock M A` |💪 | kol |
| `Shift + CapsLock M B` |🤯 | patlama |

## Hızlı Tamamlamalar

| Kısayol Tuşu       | Tamamlama       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (uzun tire)   |
| `Shift + CapsLock Space N` | Adınız (kurulumda girildiği gibi)  |
| `Shift + CapsLock Space E` | E-postanız (kurulumda girildiği gibi)  |

`~/.XCompose` dosyasını düzenleyerek kendinizinkilerden daha fazlasını ekleyebilir, sonra değişikliklerin alınması için terminalde `omarchy restart xcompose` çalıştırabilirsiniz.
