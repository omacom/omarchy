# Kendi Temanızı Yapma

Bir tema, `~/.config/omarchy/themes` içinde yer alan bir klasördür. Kalbinde, Omarchy'nin temalandırdığı her uygulama için eşleşen yapılandırmalara dönüştürdüğü tek bir renk dosyası, `colors.toml` vardır. Temanız o klasörün içinde kaldığı sürece tema seçim menüsüne dahil edilir.

Tema yapmanın üç yolu vardır:

- **Bir agent ile.** agents panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın ya da `omarchy studio theme` komutunu çalıştırın; ardından bir görünümü, bir ruh halini ya da bir yeri tarif edin. agent'ınız üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, dilediğiniz rengi ya da duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın. Bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _A full theme_ seçeneğini işaretleyin: açık ve koyu mod, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _In this theme_, bir temanın neler içerdiğini gösterir ve eksiklerini ekler; böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` dizinine bakın), sonra keyfinize göre ince ayar yapın.
- **Aether ile.** Dahili Aether uygulaması, renklerle oynamak ve arka planlar aramak için kullanabileceğiniz güzel bir GUI ile yeni bir tema oluşturmanızı sağlar. Uygulamayı, uygulamalar ızgarasından `Super + Alt + Space` ile başlatın.

### colors.toml neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Bu dosya, şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız `colors.toml` dosyanızın en üstüne `mode = "light"` satırını ekleyin. Böylece tema, tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın kök dizinine `light.mode` adında boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ile giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengini kullanır, yanlış parola için de `red` kullanılır. Bunlar için göndermeniz gereken fazladan bir şey yoktur, ama bir tema şunları da yapabilir: bir `splash/unlock.png` dosyası logonun yerini alır ve bir `splash/shutdown.png` dosyası kapatma ekranının simgesinin yerini alır. 320'ye 200 piksele kadar olan küçük resimler piksel sanatı olarak kabul edilir ve tam katlar halinde büyütülür; daha büyük resimler tam çözünürlükte yumuşak biçimde oluşturulur (kilidi açma için en fazla 1920'ye 1200, kapatma için en fazla 960'a 540). `colors.toml` dosyasının yanındaki bir `unlock.png` ya da `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın kök dizinine yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` ya da `startup.wav` dosyası ekleyin; iki buçuk saniyeden sonrası kesilir. Başlangıç sesleri, _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; bu bölüm ayrıca mevcut temanın sesini çalar, böylece sesi duyabilirsiniz. Sesi tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçebilir ve bunların her birinin kendine ait sürümünü getirebilir. Bunlar temanız etkin olduğu sürece görünür; insanların kendilerinin seçtiği şeyler de bir sonraki temayla geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü halinde oynayan bir `screensaver.mp4` dosyasını ya da grafik kartının çizmesi için bir `screensaver.frag` shader'ını barındırır.
- `fonts/`, çubuk, menüler ve bildirimler için yazı tiplerini barındırır. Bunlardan birini, yazı tipinin adı olan `family` ve klasördeki dosyası olan `file` seçer: `colors.toml` dosyası olan bir tema için `shell.toml` içindeki `[font]` altında ya da tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyası olan tema için `[shell.font]` altında. Bir `theme.toml` dosyasının `[terminal]` altında bir `font` değeri olmadığı sürece terminal, insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede yer almayan bir uygulama kullanıyorsanız Omarchy'ye onu nasıl temalandıracağını bir şablonla kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını taşıyan ve sonuna `.tpl` uzantısı eklenmiş bir dosya bırakın; yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası değerler ve paletin geri kalanıyla yazın. Tema her değiştirdiğinizde dosya, o temanın renkleriyle yeniden üretilir.

Bu klasörde kopyalamanız için tamamen açıklamalı bir `alacritty.toml.tpl.sample` dosyası vardır. Dosya, kullanabileceğiniz her değişkeni ve renklerini `#` olmadan ya da ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir; dolayısıyla bunu, yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar, Omarchy menüsündeki (_Super + Space_) _Appearance > Theme > Install_ seçeneğini ve o URL'yi kullanarak temayı kurabilir.

Repoyu `omarchy-[themename]-theme` olarak adlandırın; böylece tema, kurulumdan sonra tema seçim menüsünde doğru biçimde yalnızca `[themename]` olarak görünür. Bu `[themename]`, temanın dizin adı olur; dolayısıyla onun için kurallar vardır:

- Bir harf, bir rakam ya da bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti ya da İngilizce dışı bir karakter gibi başka her şey kurulum sırasında reddedilir.

Bu nedenle `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` örneklerinin tümü sorunsuz kurulur.

Temanızın [ek temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlamak için [omarchy-site reposuna](https://github.com/omacom-io/omarchy-site) bir pull request gönderebilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Bu nedenle Omarchy iki tema türüne farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy bunların tümünü uygular.
- `omarchy theme install` ile **başka birinin reposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan atılanlar ve nedenleri:

| Dosya | Neden atılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın giriş yaptığınızda çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temada bir `theme.toml` dosyası olmadığı sürece diğer her şey, tema yazarının yazdığı gibi aynen çalışmaya devam eder: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve tüm simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca atılanlar, makinenizde `colors.toml` dosyasından yeniden üretilir. Dolayısıyla bir tema dağıtıyorsanız temayı bu dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` dosyasına koyun; böylece temayı kuran herkes için çalışırlar.

Omarchy, iki türü temanın içinde kendi git reposu olup olmadığına göre ayırt eder; `omarchy theme install` klonlama yaptığında geride bıraktığı şey de budur.

## Tüm tema için tek dosya

Bir `theme.toml` dosyası her şeyi barındırabilir: renkleri, terminallerin ne kadar saydam olduğunu, pencerelerin düzenini, boşlukları, köşeleri, gölgeleri, animasyonları, başlık çubuklarını ve resim çerçevelerini, çubuğu, menüyü ve panelleri, fare imleçlerini ve About bölümündeki logoyu. Ayrıca çubuğu, dock'u ve masaüstündeki simgeleri düzenleyebilir; başka bir temaya geçtiğinizde sizinkiler geri gelir. O zaman yanında yalnızca resimler yer alır ve eski dosyalar yok sayılır. Temanın bir açık ve bir koyu sürümünü de barındırabilir:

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

Aralarında `omarchy theme mode light` ve `omarchy theme mode dark` komutlarıyla geçiş yapın. [Tüm ayarlar burada listeleniyor](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
