# Kendi Temanızı Oluşturmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, renklerden oluşan tek bir dosyadır, `colors.toml`; Omarchy bunu temalandırdığı her uygulama için uyumlu yapılandırmalara dönüştürür. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema yapmanın üç yolu vardır:

- **Bir agent ile.** Agent panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` çalıştırın ve bir görünümü, bir ruh halini veya bir yeri tarif edin. Theme Studio, agent'ınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Görünümü pencereler, menü ve paneller ile yalnızca duvar kâğıdı arasında değiştirin, herhangi bir rengi veya duvar kâğıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın. Bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _Full theme_ seçeneğini seçin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, şeffaf terminaller, menüler, imleçler ve logolar. _Add to this theme_, bir temada eksik olanları ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` dizinine bakın), sonra gönlünüzce ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırıyor

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmakta kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını ekleyin. Böylece tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adında boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` renginde, yanlış parola ise `red` rengindedir. Bunlar için fazladan göndermeniz gereken bir şey yoktur, ama bir tema şunları sağlayabilir: bir `splash/unlock.png` logonun yerini alır ve bir `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. 320'ye 200 piksele kadar olan küçük resimler piksel sanatı olarak değerlendirilir ve tam katlarla büyütülür; daha büyük resimler tam çözünürlükte (kilit açma için 1920'ye 1200'e ve kapatma için 960'a 540'a kadar) yumuşak bir şekilde işlenir. Birini hareketlendirmek için, sonraki karelerini yanına `unlock-2.png`, `unlock-3.png` vb. olarak (veya `shutdown-2.png`), aynı boyutta en fazla 16 kareye kadar ekleyin: kilit açma resmi sürücünün kilidi açılırken oynar, kapatma resmi de makine kapanana kadar oynar. `colors.toml` yanındaki bir `unlock.png` veya `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, oturum açtığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; burası ayrıca duyabilmeniz için geçerli temanın sesini çalar. Tekrar duymak için `omarchy theme startup sound play` çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçip bunların her birinden kendi sürümünü getirebilir. Bunlar temanız etkin olduğu sürece görünür ve insanların kendilerinin seçtikleri, bir sonraki temayla geri gelir:

- `icons/` uygulama simgelerini barındırır ve [bir simge seti](39-themes.md) gibi düzenlenir. Omarchy'nin zaten sahip olduğu bir seti kullanmak için, bunun yerine `theme.toml` içinde adını verin: `[icons]` altında `name = "Cutout"`. İkisi de varsa, sizin simgeleriniz o setin üzerine gelir.
- `cursors/` fare imleçlerini barındırır ve bir imleç seti gibi düzenlenir.
- `screensaver/` döngü yapan bir `screensaver.mp4` veya ekran kartının çizmesi için bir `screensaver.frag` shader'ı barındırır.
- `fonts/` çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası birini seçer: `colors.toml` içeren bir tema için `shell.toml` içindeki `[font]` altında veya tüm temayı barındıran ve `colors.toml` yerine geçen bir `theme.toml` içeren tema için `[shell.font]` altında. Bir `theme.toml`, `[terminal]` altında bir `font` içermedikçe terminal insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu kendiniz temalandırmayı öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını ve artı bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasındaki renkler ve paletin geri kalanıyla yer tutucu olarak yazın. Temaları her değiştirdiğinizde, dosya o temanın renkleriyle yeniden oluşturulur.

O klasörde kopyalayabileceğiniz, tamamen açıklamalı bir `alacritty.toml.tpl.sample` vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar onu Omarchy menüsündeki (`Super + Space`) _Appearance > Theme > Install_ seçeneğini kullanarak o URL ile kurabilir.

Repoyu `omarchy-[themename]-theme` olarak adlandırın; tema kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, dolayısıyla onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe çevrilir.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi diğer her şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` sorunsuz kurulur.

Bir pull request'i [omarchy-site reposuna](https://github.com/omacom-io/omarchy-site) göndererek temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Başkasının temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmeli, ne çalıştırdığını asla değiştirmemelidir. Bu yüzden Omarchy iki tema türüne farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- `omarchy theme install` ile **başkasının reposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan çıkarılanlar ve nedenleri:

| Dosya | Neden çıkarılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın oturum açtığınızda çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode eklentisini adlandırır |

Temada bir `theme.toml` olmadığı sürece, geri kalan her şey tema yazarının yazdığı gibi çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve tüm simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca çıkarılanlar makinenizde `colors.toml` dosyasından yeniden oluşturulur. Dolayısıyla bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` içine koyun; böylece kuran herkes için çalışır.

Omarchy, iki türü temanın içinde kendi git reposu olup olmadığına bakarak ayırt eder; `omarchy theme install` klonladığında geride bıraktığı şey budur.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkleri, terminallerin ne kadar şeffaf olduğunu, pencerelerin düzenini, boşlukları, köşeleri, gölgeleri, animasyonları, başlık çubuklarını ve resim çerçevelerini, çubuğu, menüyü ve panelleri, fare imleçlerini ve Hakkında bölümündeki logoyu. Ayrıca çubuğu, dock'u ve masaüstündeki simgeleri düzenleyebilir ve başka bir temaya geçtiğinizde sizinkiler geri gelir. O zaman yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Bir temanın açık ve koyu bir sürümünü de barındırabilir:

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

Aralarında `omarchy theme mode light` ve `omarchy theme mode dark` ile geçiş yapın. [Her ayar burada listeleniyor](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
