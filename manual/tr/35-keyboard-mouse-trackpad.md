# Klavye, Fare, Dokunmatik Yüzey

Klavye düzenleri ve giriş dilleri, Omarchy menüsünden (`Super + Space`), _Kurulum > Klavye_ altında seçilir. Tuş tekrar hızı, işaretçi hassasiyeti, doğal kaydırma ve dokunmatik yüzey hareketleri gibi daha ince olan her şey, giriş ayarlarınızı düzenleyicinizde açan _Kurulum > Girdi_ altında ayarlanır. Orada ayarladığınız her şey Omarchy'nin varsayılanlarının yerini alır.

## Klavye düzenleri

İngilizce ve Fransızca gibi, yazı yazdığınız düzenleri _Kurulum > Klavye > Klavye Girişleri_ altında seçin. Seçenekler, kurulum programının sunduklarıyla aynıdır. Birden fazla düzen varsa, aralarında gezinmek için `Super + I` tuşlarına ve geri gitmek için `Super + Shift + I` tuşlarına basın veya üst çubuğun sağında görünen klavye göstergesini kullanın.

## Klavye, fare ve dokunmatik yüzeyi ince ayarlama

Hyprland, tüm girişlerinizi büyük ayrıntıyla yapılandırmanıza olanak tanır. Klavye tekrarını süpersonik derecede hızlı yapabilir veya dokunmatik yüzeyin doğal kaydırma kullanmasını sağlayabilirsiniz. _Kurulum > Girdi_ altına ne koyacağınıza dair bir örnek şöyledir:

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

### Birleştirme tuşu

CapsLock, normal bir Caps Lock olarak çalışır ve `Shift + CapsLock`, [hızlı emojileri](10-hotkeys.md#quick-emojis) ve [diğer tamamlamaları](10-hotkeys.md#quick-completions) başlatan tuş olan birleştirme tuşudur. Birleştirme tuşunun başka bir yerde olmasını tercih ederseniz, `kb_options` içindeki `omarchy:shift_caps_compose` ifadesini değiştirin. Örneğin, bu, birleştirme tuşunu Right Alt tuşuna taşır:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt tuşunu Super olarak kullanma

Bazı klavyelerde Windows veya Cmd tuşunu Super olarak kullanmak kullanışlı değildir. Bu değişiklikle onu Alt ile takas edebilirsiniz:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### İşlev tuşları

Bir dizüstü bilgisayar klavyesinin üst satırı varsayılan olarak medya tuşlarını (ses seviyesi, parlaklık vb.) gönderir ve `Fn` tuşunu basılı tutmak F1-F12 tuşlarını verir. `Fn + Esc`, siz tekrar basana kadar bunu tersine kilitler.

Çoğu klavye bu kilidi kendisi hatırlar. ASUS dizüstü bilgisayarlar ve Apple tarzı klavyeler bunu Linux'a bırakır; Linux da onları her önyüklemede medya tuşlarıyla başlatır. Bunun yerine F1-F12 ile başlamalarını sağlamak için `omarchy device keyboard toprow fnkeys` komutunu çalıştırın (geri dönmek için `omarchy device keyboard toprow mediakeys`). Bazı dizüstü bilgisayarlarda bu, yeniden başlatmanın ardından etkili olur. Apple Silicon Mac'ler kendi ayarlarını korur.

## Dokunmatik yüzey hareketleri

Masaüstünde gezinmek için dokunmatik yüzeyde kaydırın:

| Hareket | Eylem |
| --- | --- |
| Üç parmak sola / sağa | Boş olanlar dahil, önceki / sonraki çalışma alanı |
| Üç parmak yukarı | AI konsolunu aç/kapat |
| Üç parmak aşağı | Omarchy menüsünü aç |
| Dört parmak sola / sağa | Etkin pencereyi önceki / sonraki çalışma alanına taşı |
| Dört parmak aşağı | Tam ekranı aç/kapat |

Birini değiştirmek için, kendi [dokunmatik yüzey hareketinizi](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) eklemeden önce onu _Kurulum > Girdi_ altında kaldırın; çünkü Hyprland aynı parmaklar ve yön için iki hareketi kabul etmez:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy'nin tüm hareketlerini kapatmak için, Omarchy'nin varsayılanları yüklenmeden önce `~/.config/hypr/hyprland.lua` dosyasının üst kısmına yakın bir yere `omarchy_default_gestures = false` ayarını ekleyin.

Dokunsal geri bildirimli dokunmatik yüzeye sahip Dell XPS dizüstü bilgisayarlarda, tıklama kuvvetini _Tetikleyici > Donanım > Dokunmatik Yüzey Dokunsallığı_ altında düşük, orta veya yüksek olarak da ayarlayabilirsiniz.

## Çince, Japonca ve Korece yazma

Bu diller bir giriş yöntemi aracılığıyla yazılır: normal bir klavyede sesler veya vuruşlar yazarsınız ve giriş yöntemi bunları karakterlere dönüştürür. Omarchy sizin için bir tane kurar ve her dile aynı geçiş kısayol tuşlarını verir.

### Kurulumu

Kurulum sırasında, kurulum programı klavyenizi sorduğunda Japonca, Korece, Çince (Basitleştirilmiş, Pinyin), Tayvan (Zhuyin) veya Hong Kong (Cangjie) seçeneğini seçin. Omarchy, çevrimdışı ilk önyükleme kurulumu sırasında da dahil olmak üzere, klavyeyi ve eşleşen giriş yöntemini otomatik olarak yapılandırır.

| Kurulum programı seçimi | Giriş yöntemi |
| --- | --- |
| Japonca | Mozc |
| Japonca (US klavyesi) | US klavye düzeniyle Mozc |
| Korece | Standart iki kümeli Hangul |
| Çince (Basitleştirilmiş, Pinyin) | Pinyin |
| Tayvan (Zhuyin) | Standart Zhuyin düzeninde Chewing |
| Hong Kong (Cangjie) | Hong Kong karakter biçimleriyle Cangjie |

Kurulumdan sonra, _Kurulum > Klavye > Giriş Yöntemleri_ altında giriş yöntemleri ekleyin veya kaldırın. _Klavye Girişleri_ gibi, seçici de mevcut seçimleriniz işaretli olarak Omarchy menüsünün içinde açılır. Bir seçimi açıp kapatmak için tıklayın veya `Enter` tuşuna basın; her değişiklik anında uygulanır. Bir giriş yönteminin seçimini kaldırmak, onu sistemden kaldırmadan döngüden çıkarır ve klavye düzeni kullanılabilir durumda kalır.

Bir giriş dili seçmek masaüstü dilini değiştirmez. Tersi yönde, _Kurulum > Bölge > Dil_ altında Japonca, Korece veya Çince seçmek, henüz hiç giriş yönteminiz yoksa onun giriş yöntemini ekler.

### Yazarken geçiş yapma

Yazma, Latin modunda başlar.

| Tuş | Ne yapar |
| --- | --- |
| `Super + I` | Sonraki giriş yöntemine veya klavye düzenine geçer |
| `Super + Shift + I` | Geri doğru geçer; böylece üç tane yapılandırılmışsa iki komşu arasında gidip gelebilirsiniz |
| `Shift` tuşuna tek başına dokunma | Sogou, Microsoft Pinyin ve macOS'un çalıştığı şekilde, Pinyin gibi bir giriş yönteminden Latin harflerine çıkar ve bir sonraki dokunuşta geri döner. `Shift` artı bir harf yine de büyük harf yazar. |
| 全角/半角 (Japonca klavyeler) | Japonca girişi açıp kapatır |
| 変換 / 無変換 (Japonca klavyeler) | Japonca girişi açar / kapatır |
| 한/영 (Korece) | Hangul'u açıp kapatır |
| 한자 (Korece) | Hanja'ya dönüştürür |

Korece ile, klavyenizde özel tuşlar bulunsa da, birçok dizüstü bilgisayarda olduğu gibi bunlar için Right Alt ve Right Ctrl gönderilse de 한/영 ve 한자 çalışır. Bu nedenle Right Alt ve Right Ctrl orada düz değiştiriciler değildir ve dikte bunun yerine `Alt + Space` ile açılıp kapatılır.

Birden fazla klavye düzeniniz veya giriş yönteminiz olduğunda klavye göstergesi üst çubuğun sağında görünür. Giriş dillerini değiştirmek için ona tıklayın; Japonca, hiragana için あ gösterir. Birden fazla klavye düzeniniz de varsa, bunlar arasında gezinmek için göstergeye sağ tıklayın.

Japonca karakter seçenekleri arasında seçim yapmak için Japonca'ya geçin, `nihongo` gibi bir sözcük yazın, ardından iki kez `Space` tuşuna basın. Seçiminizi kabul etmek için `Enter` tuşuna basın.

### Bilmekte fayda var

- Hangul, Zhuyin ve Cangjie tuşları, Latin harflerini Dvorak, Colemak veya AZERTY ile yazsanız bile standart konumlarında kalır. Sizinkiler kalmıyorsa, çünkü Hangul veya Chewing'i Omarchy'nin daha eski bir sürümünde eklediniz, tuşlarını oraya taşımak için _Kurulum > Klavye > Giriş Yöntemleri_ altında seçimini kaldırıp yeniden seçin. Omarchy, zaten yazı yazdığınız bir motoru kendi haline bırakır.
- `Ctrl + Space`, Tmux ve Herdr için kullanılabilir durumda kalır ve `Shift + CapsLock` birleştirme tuşu olarak kalır.
- `Super + I`, zaten kullandığınız tüm Fcitx geçiş tuşlarıyla birlikte çalışır ve özel geçiş tuşlarınız korunur. Kısayol tuşunu _Kurulum > Klavye > Tuş Atamaları_ altında geçersiz kılabilirsiniz.
- Quick, Boshiamy ve Array, Cangjie ile aynı pakette gelir ve _Giriş Yöntemleri_ seçicisinde görünür.
- Giriş yöntemleri ve birleştirme tuşunun ikisi de her oturumda zaten çalışan [Fcitx5](https://fcitx-im.org/) hizmeti üzerinde çalışır. Alternatif motor düzenleri veya tuşları için, ayar aracını `omarchy pkg add fcitx5-configtool` ile kurun ve bir terminalden başlatın.

### Terminalden

`omarchy setup keyboard` ve `omarchy setup input`, menüyle aynı seçicileri açar. Bir dili doğrudan eklemek için `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` veya `cangjie5` kullanın.
