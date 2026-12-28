# Kendi Temanızı Yapmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyasıdır: `colors.toml`. Temanız o klasörün içinde olduğu sürece tema seçim menüsünde yer alır.

Bir tema yapmanın üç yolu var:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Tema_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın ya da `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Ajanınız üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, istediğiniz rengi ya da duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Temayı uygula_ düğmesine basın. Bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _Tam bir tema_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _Bu temada_ bir temanın neleri olduğunu gösterir ve eksik olanları ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), sonra gönlünüzce ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırıyor

Değiştirmeniz gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Omarchy kabuğunun tamamı (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcılar
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız `colors.toml` dosyanızın en üstüne `mode = "light"` satırını ekleyin. O zaman tüm uygulamalar için otomatik olarak açık modla eşleşecektir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyükleme sırasında sürücü parolasını soran ekran ile giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için fazladan bir şey sunmanıza gerek yok, ama bir tema şunları yapabilir: bir `splash/unlock.png` logonun yerini alır ve bir `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. Bunları en fazla 320'ye 200 piksel ve 16 renk olacak şekilde piksel sanatı olarak çizin. Daha büyük olanlar o boyuta küçültülür. `colors.toml` dosyasının yanındaki bir `unlock.png` ya da `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema sizi giriş yaptığınızda bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` ya da `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Görünüm > Sesler > Başlangıç_ altından açana kadar kapalıdır; burası aynı zamanda geçerli temanın sesini çalar, böylece onu duyabilirsiniz. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçip bunların her birinden kendininkini getirebilir. Temanız açıkken bunlar görünür ve insanların kendilerinin seçmiş olduğu şeyler bir sonraki temayla geri gelir:

- `icons/` uygulama simgelerini barındırır, [bir simge seti](39-themes.md) gibi düzenlenir.
- `cursors/` fare imleçlerini barındırır, bir imleç seti gibi düzenlenir.
- `screensaver/` döngü halinde oynayan bir `screensaver.mp4` ya da grafik kartının çizeceği bir `screensaver.frag` shader'ını barındırır.
- `fonts/` çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası, birini seçer: `colors.toml` dosyası olan bir tema için `shell.toml` içinde `[font]` altında ya da tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyası olan bir tema için `[shell.font]` altında. Bir `theme.toml` içinde `[terminal]` altında bir `font` yoksa terminal insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız bir şablonla Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını ve bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası ve paletin geri kalanını yer tutucu olarak kullanarak yazın. Temayı her değiştirdiğinizde dosya o temanın renkleriyle yeniden üretilir.

O klasörde kopyalayabileceğiniz, tamamen yorumlarla açıklanmış bir `alacritty.toml.tpl.sample` var. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan ya da ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarından önceliklidir, bu yüzden bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu Omarchy menüsünde (`Super + Space`) _Görünüm > Tema > Kur_ seçeneğini kullanarak o URL ile kurabilir.

Depoyu `omarchy-[themename]-theme` olarak adlandırın; tema kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]` temanın dizin adı olur, bu yüzden onun için kurallar var:

- Bir harf, bir rakam ya da bir alt çizgiyle başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Bir boşluk, bir tırnak işareti ya da İngilizce olmayan bir karakter gibi başka her şey kurulum sırasında reddedilir.

Böylece `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` temalarının hepsi sorunsuz kurulur.

[omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulan bir tema neleri içerebilir

Başkasının temasını kurmak masaüstünüzün nasıl göründüğünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Bu yüzden Omarchy iki tür temaya farklı davranır:

- **`~/.config/omarchy/themes` içinde kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- **`omarchy theme install` ile başkasının deposundan kurulan bir tema** renkle ilgili her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan nelerin kaldırıldığı ve neden:

| Dosya | Neden kaldırılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, dizgicinizin oturum açarken çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temanın bir `theme.toml` dosyası yoksa geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve varsa simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca kaldırılanlar makinenizde `colors.toml` dosyasından yeniden üretilir. Bu yüzden bir tema dağıtıyorsanız onu o dosyalar üzerine kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` içine koyun; böylece onu kuran herkes için çalışırlar.

Omarchy iki türü, temanın içinde kendi git deposu olup olmadığına göre ayırt eder; `omarchy theme install` klonladığında geride bıraktığı şey budur.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler, animasyonlar, başlık çubukları ve resim çerçeveleri, çubuk, menü ve paneller, fare imleçleri ve Hakkında bölümündeki logo. O zaman yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Temanın açık ve koyu bir sürümünü de barındırabilir:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Onlar arasında `omarchy theme mode light` ve `omarchy theme mode dark` ile geçiş yapın. [Her ayar burada listeleniyor](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
