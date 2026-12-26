# Klavye, Fare, Trackpad

Klavye düzenleri ve giriş dilleri, Omarchy menüsünden (`Super + Space`), _Setup > Keyboard_ altında seçilir. Tuş yineleme hızı, işaretçi hassasiyeti, doğal kaydırma ve trackpad hareketleri gibi daha ince olan her şey, giriş ayarlarınızı düzenleyicinizde açan _Setup > Hardware > Input_ altında ayarlanır. Orada ayarladığınız her şey Omarchy'nin varsayılanlarının yerini alır.

## Klavye düzenleri

Yazdığınız düzenleri, örneğin İngilizce ve Fransızca gibi, _Setup > Keyboard > Layouts_ altında seçin. Seçenekler, kurulum programının sunduklarının aynısıdır. Birden fazla düzen olduğunda, aralarında gezinmek için `Super + I` tuşlarına ve geri gitmek için `Super + Shift + I` tuşlarına basın ya da üst çubuğun sağında görünen klavye göstergesini kullanın.

## Klavye, fare ve trackpad ayarlama

Hyprland tüm girişlerinizi büyük ayrıntıyla yapılandırmanıza olanak tanır. Klavye yinelemesini süpersonik derecede hızlı yapabilir ya da trackpad'in doğal kaydırmayı kullanmasını sağlayabilirsiniz. _Setup > Hardware > Input_ altına ne koyabileceğinize dair bir örnek şöyle:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Hyprland wiki'sinde [tüm giriş seçeneklerini görebilirsiniz](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Compose tuşu

CapsLock normal bir Caps Lock olarak çalışır ve `Shift + CapsLock`, [hızlı emojileri](10-hotkeys.md#quick-emojis) ve [diğer tamamlamaları](10-hotkeys.md#quick-completions) başlatan tuş olan compose tuşudur. Compose tuşunun başka bir yerde olmasını isterseniz, `kb_options` içindeki `omarchy:shift_caps_compose` ifadesini değiştirin. Örneğin, bu compose tuşunu Right Alt tuşuna taşır:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt tuşunu Super olarak kullanma

Bazı klavyelerde Windows ya da Cmd tuşunu Super olarak kullanmak kullanışlı değildir. Bu değişikliği kullanarak onu Alt ile takas edebilirsiniz:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Fonksiyon tuşları

Bir dizüstü bilgisayar klavyesinin üst satırı varsayılan olarak medya tuşlarını (ses düzeyi, parlaklık ve benzeri) gönderir ve `Fn` tuşunu basılı tutmak F1-F12 tuşlarını verir. `Fn + Esc` bunu, siz yeniden basana kadar ters yönde kilitler.

Çoğu klavye bu kilidi kendisi hatırlar. ASUS dizüstü bilgisayarlar ve Apple tarzı klavyeler bunu Linux'a bırakır ve Linux da bunları her önyüklemede medya tuşlarıyla başlatır. Bunun yerine F1-F12 ile başlamalarını sağlamak için `omarchy device keyboard toprow fnkeys` komutunu çalıştırın (geri dönmek için `omarchy device keyboard toprow mediakeys`). Bazı dizüstü bilgisayarlarda yeniden başlatmanın ardından etkili olur. Apple Silicon Mac'ler kendi ayarlarını korur.

## Trackpad hareketleri

Masaüstünde gezinmek için trackpad üzerinde kaydırın:

| Hareket | Eylem |
| --- | --- |
| Üç parmak sola / sağa | Boş olanlar da dahil, önceki / sonraki çalışma alanı |
| Üç parmak yukarı | AI konsolunu aç/kapat |
| Üç parmak aşağı | Omarchy menüsünü aç |
| Dört parmak sola / sağa | Etkin pencereyi önceki / sonraki çalışma alanına taşı |
| Dört parmak aşağı | Tam ekranı aç/kapat |

Birini değiştirmek için, kendi [touchpad hareketinizi](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) eklemeden önce onu _Setup > Hardware > Input_ altında kaldırın; çünkü Hyprland aynı parmaklar ve yön için iki hareketi kabul etmez:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy'nin tüm hareketlerini kapatmak için, Omarchy'nin varsayılanları yüklenmeden önce, `~/.config/hypr/hyprland.lua` dosyasının üst kısmına yakın bir yere `omarchy_default_gestures = false` ayarını koyun.

Dokunsal touchpad'e sahip Dell XPS dizüstü bilgisayarlarda, tıklama gücünü _Trigger > Hardware > Touchpad Haptics_ altında düşük, orta ya da yüksek olarak da ayarlayabilirsiniz.

## Çince, Japonca ve Korece yazma

Bu diller bir giriş yöntemiyle yazılır: normal bir klavyede sesler ya da vuruşlar yazarsınız ve giriş yöntemi bunları karakterlere dönüştürür. Omarchy sizin için bir tane kurar ve her dile aynı geçiş kısayol tuşlarını verir.

### Kurulumu

Kurulumda, kurulum programı klavyenizi sorduğunda Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) ya da Hong Kong (Cangjie) seçimini yapın. Omarchy, çevrimdışı ilk önyükleme kurulumu sırasında da dahil olmak üzere, klavyeyi ve eşleşen giriş yöntemini otomatik olarak yapılandırır.

| Kurulum programı seçimi | Giriş yöntemi |
| --- | --- |
| Japonca | Mozc |
| Japonca (US klavye) | US klavye düzeniyle Mozc |
| Korece | Standart iki set Hangul |
| Çince (Basitleştirilmiş, Pinyin) | Pinyin |
| Tayvan (Zhuyin) | Chewing, standart Zhuyin düzeninde |
| Hong Kong (Cangjie) | Hong Kong karakter biçimleriyle Cangjie |

Kurulumdan sonra, giriş yöntemlerini _Setup > Keyboard > Input Methods_ altında ekleyin ya da kaldırın. _Layouts_ gibi, seçici de geçerli seçimleriniz işaretli olarak Omarchy menüsünün içinde açılır. Bir seçimi açıp kapatmak için tıklayın ya da `Enter` tuşuna basın ve her değişiklik anında uygulanır. Bir giriş yönteminin seçimini kaldırmak, onu kaldırmadan döngüden çıkarır ve klavye düzeni kullanılabilir durumda kalır.

Bir giriş dili seçmek masaüstü dilini değiştirmez. Tersi yönde, _Setup > Region > Language_ altında Japonca, Korece ya da Çince seçmek, henüz hiç yoksa onun giriş yöntemini ekler.

### Yazarken geçiş yapma

Yazma Latin modunda başlar.

| Tuş | Ne yapar |
| --- | --- |
| `Super + I` | Sonraki giriş yöntemine ya da klavye düzenine geçer |
| `Super + Shift + I` | Geriye doğru geçer; böylece üç tane yapılandırıldığında iki komşu arasında hareket edebilirsiniz |
| `Shift` tuşuna tek başına dokunma | Sogou, Microsoft Pinyin ve macOS'un çalıştığı şekilde, Pinyin gibi bir giriş yönteminden Latin harflerine çıkar ve bir sonraki dokunuşta geri döner. `Shift` ile birlikte bir harf yine de büyük harf yazar. |
| 全角/半角 (Japon klavyeleri) | Japonca girişi açar/kapatır |
| 変換 / 無変換 (Japon klavyeleri) | Japonca girişi açar / kapatır |
| 한/영 (Korece) | Hangul'u açar ve kapatır |
| 한자 (Korece) | Hanja'ya dönüştürür |

Korece ile 한/영 ve 한자, klavyenizde özel tuşlar bulunsa da, birçok dizüstü bilgisayarın yaptığı gibi onlar için Right Alt ve Right Ctrl gönderse de çalışır. Dolayısıyla Right Alt ve Right Ctrl orada düz değiştiriciler değildir ve dikte bunun yerine `Alt + Space` ile açılıp kapanır.

Klavye göstergesi, birden fazla klavye düzeniniz ya da giriş yönteminiz olduğunda üst çubuğun sağında görünür. Giriş dillerini değiştirmek için ona tıklayın; Japonca, hiragana için あ gösterir. Birden fazla klavye düzeniniz de varsa, bunlar arasında gezinmek için göstergeye sağ tıklayın.

Japonca karakter seçenekleri arasında seçim yapmak için Japonca'ya geçin, `nihongo` gibi bir sözcük yazın, ardından iki kez `Space` tuşuna basın. Seçiminizi kabul etmek için `Enter` tuşuna basın.

### Bilmekte fayda var

- Hangul, Zhuyin ve Cangjie tuşları, Latin harflerini Dvorak, Colemak ya da AZERTY ile yazsanız bile standart konumlarında kalır. Sizinkiler kalmıyorsa, bunun nedeni Hangul ya da Chewing'i Omarchy'nin eski bir sürümünde eklemiş olmanızdır; tuşlarını oraya taşımak için _Setup > Keyboard > Input Methods_ altında seçimini kaldırıp yeniden seçin. Omarchy, zaten yazdığınız bir motoru rahat bırakır.
- `Ctrl + Space`, Tmux ve Herdr için kullanılabilir durumda kalır ve `Shift + CapsLock` compose tuşu olarak kalır.
- `Super + I`, zaten kullandığınız tüm Fcitx geçiş tuşlarıyla birlikte çalışır ve özel geçiş tuşlarınız korunur. Kısayol tuşunu _Setup > Keyboard > Keybindings_ altında geçersiz kılabilirsiniz.
- Quick, Boshiamy ve Array, Cangjie ile aynı pakette gelir ve _Input Methods_ seçicisinde görünür.
- Giriş yöntemleri ve compose tuşunun ikisi de her oturumda zaten çalışan [Fcitx5](https://fcitx-im.org/) hizmeti üzerinde çalışır. Alternatif motor düzenleri ya da tuşları için, ayar aracını `omarchy pkg add fcitx5-configtool` ile kurun ve bir terminalden başlatın.

### Terminalden

`omarchy setup keyboard` ve `omarchy setup input`, menüdeki seçicilerin aynısını açar. Bir dili doğrudan eklemek için `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ya da `cangjie5` kullanın.
