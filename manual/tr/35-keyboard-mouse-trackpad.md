# Klavye, Fare, Trackpad

Klavye düzenleri ve giriş dilleri, Omarchy menüsünden (`Super + Space`), _Setup > Keyboard_ altından seçilir. Tuş tekrar hızı, işaretçi hassasiyeti, doğal kaydırma ve trackpad hareketleri gibi daha ince olan her şey, giriş ayarlarınızı düzenleyicinizde açan _Setup > Input_ altında ayarlanır. Orada ayarladığınız her şey Omarchy'nin varsayılanlarının yerini alır.

## Klavye düzenleri

İngilizce ve Fransızca gibi, yazarken kullandığınız düzenleri _Setup > Keyboard > Layouts_ altından seçin. Seçenekler, kurulum programının sunduklarıyla aynıdır. Birden fazla düzen varsa aralarında geçiş yapmak için `Super + I` tuşlarına, geri gitmek için `Super + Shift + I` tuşlarına basın ya da üst çubuğun sağ tarafında görünen klavye göstergesini kullanın.

## Klavye, fare ve trackpad ayarı

Hyprland, tüm girişlerinizi büyük ayrıntıyla yapılandırmanıza olanak tanır. Klavye tekrarını süpersonik derecede hızlı yapabilir ya da trackpad'in doğal kaydırmayı kullanmasını sağlayabilirsiniz. _Setup > Input_ altına ne koyacağınıza dair bir örnek:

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

CapsLock normal bir Caps Lock gibi çalışır ve `Shift + CapsLock`, [hızlı emojileri](10-hotkeys.md#quick-emojis) ve [diğer tamamlamaları](10-hotkeys.md#quick-completions) başlatan tuş olan compose tuşudur. Compose tuşunun başka bir yerde olmasını tercih ederseniz `kb_options` içindeki `omarchy:shift_caps_compose` ifadesini değiştirin. Örneğin, bu, compose tuşunu Right Alt tuşuna taşır:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt'ı Super olarak kullanma

Bazı klavyelerde Windows ya da Cmd tuşunu Super olarak kullanmak pratik değildir. Şu değişiklikle onu Alt ile takas edebilirsiniz:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Fonksiyon tuşları

Bir dizüstü bilgisayar klavyesinin üst sırası varsayılan olarak medya tuşlarını (ses seviyesi, parlaklık vb.) gönderir ve `Fn` tuşunu basılı tutmak F1-F12 tuşlarını verir. `Fn + Esc`, siz yeniden basana kadar bunu ters yönde kilitler.

Çoğu klavye bu kilidi kendisi hatırlar. ASUS dizüstü bilgisayarlar ve Apple tarzı klavyeler bunu Linux'a bırakır; Linux da onları her açılışta medya tuşlarıyla başlatır. Bunun yerine F1-F12 ile başlamaları için `omarchy device keyboard toprow fnkeys` komutunu çalıştırın (geri dönmek için `omarchy device keyboard toprow mediakeys`). Bazı dizüstü bilgisayarlarda bu, yeniden başlatmanın ardından etkili olur. Apple Silicon Mac'ler kendi ayarlarını korur.

## Trackpad hareketleri

Masaüstünde gezmek için trackpad üzerinde kaydırın:

| Hareket | Eylem |
| --- | --- |
| Üç parmak sola / sağa | Önceki / sonraki çalışma alanı, boş olanlar dahil |
| Üç parmak yukarı | AI konsolunu aç/kapat |
| Üç parmak aşağı | Omarchy menüsünü aç |
| Dört parmak sola / sağa | Etkin pencereyi önceki / sonraki çalışma alanına taşı |
| Dört parmak aşağı | Tam ekranı aç/kapat |

Birini değiştirmek için, kendi [touchpad hareketinizi](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) eklemeden önce onu _Setup > Input_ altında kaldırın; çünkü Hyprland aynı parmaklar ve aynı yön için iki hareket kabul etmez:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy'nin tüm hareketlerini kapatmak için, Omarchy'nin varsayılanları yüklenmeden önce `~/.config/hypr/hyprland.lua` dosyasının üst kısımlarına yakın bir yere `omarchy_default_gestures = false` ayarını ekleyin.

Dokunsal trackpad'e sahip Dell XPS dizüstü bilgisayarlarda, tıklama gücünü _Trigger > Hardware > Touchpad Haptics_ altında low, mid ya da high olarak da ayarlayabilirsiniz.

## Çince, Japonca ve Korece yazma

Bu diller bir giriş yöntemiyle yazılır: normal bir klavyede sesleri ya da vuruşları yazarsınız, giriş yöntemi de onları karakterlere dönüştürür. Omarchy sizin için bir tane kurar ve her dile aynı geçiş kısayollarını verir.

### Kurulumu

Kurulum sırasında, kurulum programı klavyenizi sorduğunda Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) ya da Hong Kong (Cangjie) seçeneklerinden birini seçin. Omarchy, klavyeyi ve eşleşen giriş yöntemini, çevrimdışı ilk açılış kurulumu sırasında da dahil olmak üzere otomatik olarak yapılandırır.

| Kurulum programı seçimi | Giriş yöntemi |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | US klavye düzenine sahip Mozc |
| Korean | Standart iki setli Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, standart Zhuyin düzeninde |
| Hong Kong (Cangjie) | Cangjie, Hong Kong karakter biçimleriyle |

Kurulumdan sonra, _Setup > Keyboard > Input Methods_ altında giriş yöntemleri ekleyin ya da kaldırın. _Layouts_ gibi, seçici de Omarchy menüsünün içinde, mevcut seçimleriniz işaretlenmiş olarak açılır. Bir seçimi açıp kapatmak için tıklayın ya da `Enter` tuşuna basın; her değişiklik anında uygulanır. Bir giriş yönteminin seçimini kaldırmak, onu sistemden kaldırmadan döngüden çıkarır ve klavye düzeni kullanılabilir durumda kalır.

Bir giriş dili seçmek masaüstü dilini değiştirmez. Tersi yönde, _Setup > Region > Language_ altında Japanese, Korean ya da Chinese seçmek, henüz hiç giriş yönteminiz yoksa onun giriş yöntemini ekler.

### Yazarken geçiş yapma

Yazmaya Latin modunda başlanır.

| Tuş | Ne yapar |
| --- | --- |
| `Super + I` | Sonraki giriş yöntemine ya da klavye düzenine geçer |
| `Super + Shift + I` | Geri doğru geçer; böylece üç tane yapılandırılmışsa iki komşu arasında gidip gelebilirsiniz |
| `Shift` tuşuna tek başına dokunmak | Pinyin gibi bir giriş yönteminden Latin harflerine çıkar ve bir sonraki dokunuşta geri döner; Sogou, Microsoft Pinyin ve macOS bu şekilde çalışır. `Shift` ile bir harf yine büyük harf yazar. |
| 全角/半角 (Japon klavyeleri) | Japonca girişi açıp kapatır |
| 変換 / 無変換 (Japon klavyeleri) | Japonca girişi açar / kapatır |
| 한/영 (Korece) | Hangul'u açıp kapatır |
| 한자 (Korece) | Hanja'ya dönüştürür |

Koreceyle, 한/영 ve 한자, klavyenizde özel tuşlar olsa da, birçok dizüstü bilgisayarda olduğu gibi bunlar için Right Alt ve Right Ctrl gönderilse de çalışır. Bu yüzden Right Alt ve Right Ctrl orada sıradan değiştirici tuşlar değildir ve dikte bunun yerine `Alt + Space` ile açılıp kapatılır.

Birden fazla klavye düzeniniz ya da giriş yönteminiz olduğu anda klavye göstergesi üst çubuğun sağ tarafında görünür. Giriş dilleri arasında geçiş yapmak için ona tıklayın; Japanese, hiragana için あ gösterir. Birden fazla klavye düzeniniz de varsa, bunlar arasında geçiş yapmak için göstergeye sağ tıklayın.

Japonca karakter seçenekleri arasından seçim yapmak için Japanese'e geçin, `nihongo` gibi bir sözcük yazın, ardından `Space` tuşuna iki kez basın. Seçiminizi kabul etmek için `Enter` tuşuna basın.

### Bilmekte fayda var

- Hangul, Zhuyin ve Cangjie tuşları, Latin harflerini Dvorak, Colemak ya da AZERTY ile yazsanız bile standart konumlarında kalır. Sizinkiler kalmıyorsa, çünkü Hangul ya da Chewing'i Omarchy'nin eski bir sürümünde eklediniz, tuşlarını oraya taşımak için _Setup > Keyboard > Input Methods_ altında seçimini kaldırıp yeniden seçin. Omarchy, zaten yazarken kullandığınız bir motoru rahat bırakır.
- `Ctrl + Space`, Tmux ve Herdr için kullanılabilir durumda kalır ve `Shift + CapsLock` compose tuşu olmaya devam eder.
- `Super + I`, zaten kullandığınız tüm Fcitx geçiş tuşlarıyla birlikte çalışır ve özel geçiş tuşlarınız korunur. Kısayolu _Setup > Keyboard > Keybindings_ altında geçersiz kılabilirsiniz.
- Quick, Boshiamy ve Array, Cangjie ile aynı pakette gelir ve _Input Methods_ seçicisinde görünür.
- Giriş yöntemleri ve compose tuşunun ikisi de her oturumda zaten çalışan [Fcitx5](https://fcitx-im.org/) hizmeti üzerinde çalışır. Alternatif motor düzenleri ya da tuşları için, ayar aracını `omarchy pkg add fcitx5-configtool` ile kurun ve bir terminalden başlatın.

### Terminalden

`omarchy setup keyboard` ve `omarchy setup input`, menüdeki seçicilerin aynısını açar. Bir dili doğrudan eklemek için `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ya da `cangjie5` kullanın.
