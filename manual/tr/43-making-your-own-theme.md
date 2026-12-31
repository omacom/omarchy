# Kendi Temanızı Oluşturma

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin tema uyguladığı her uygulamaya uygun yapılandırmalara dönüştürdüğü tek bir renk dosyası olan `colors.toml` dosyasıdır. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema oluşturmanın üç yolu vardır:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Tema_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Ajanınız tema üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, tekrar tıklayarak yalnızca duvar kağıdını görün, herhangi bir rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Temayı uygula_ düğmesine basın. Bir temanın içerebileceği her şeye sahip bir tema elde etmek için _Tam bir tema_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, yarı saydam terminaller, menüler, imleçler ve logolar. _Bu temada_ bir temanın neye sahip olduğunu gösterir ve eksik olanları ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` konumuna bakın), ardından keyfinize göre ince ayar yapın.
- **Aether ile.** Dahil edilen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanıza olanak tanır. Onu `Super + Alt + Space` üzerindeki uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

Değiştirmeniz gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmak üzere kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını ekleyin. Ardından tüm uygulamalar için otomatik olarak açık modla eşleştirilecektir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için göndermeniz gereken ekstra bir şey yoktur, ancak bir tema şunları yapabilir: bir `splash/unlock.png` logonun yerini alır ve bir `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. 320'ye 200 piksele kadar olan küçük resimler piksel sanatı olarak kabul edilir ve tam katlar halinde büyütülür; daha büyük resimler tam çözünürlükte sorunsuz bir şekilde işlenir (kilit açma için 1920'ye 1200'e ve kapatma için 960'a 540'a kadar). Bir resmin hareket etmesini sağlamak için sonraki karelerini yanına `unlock-2.png`, `unlock-3.png` vb. (veya `shutdown-2.png`) olarak ekleyin, aynı boyutta en fazla 16 kareye kadar: kilit açma resmi sürücünün kilidi açılırken oynatılır ve kapatma resmi makine kapanana kadar oynatılır. `colors.toml` dosyasının yanındaki bir `unlock.png` veya `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Görünüm > Sesler > Başlangıç_ altında açana kadar kapalıdır; burası aynı zamanda mevcut temanın sesini de çalar, böylece onu duyabilirsiniz. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçebilir ve bunların her birinden kendi öğelerini getirebilir. Bunlar temanız etkin olduğu sürece görünür ve insanların kendilerinin seçmiş olduğu öğeler bir sonraki temayla geri gelir:

- `icons/` uygulama simgelerini barındırır, [bir simge seti](39-themes.md) gibi düzenlenir. Omarchy'nin zaten sahip olduğu bir seti kullanmak için bunun yerine `theme.toml` içinde adını belirtin: `[icons]` altında `name = "Cutout"`. İkisi birden varsa, simgeleriniz o setin üzerine gelir.
- `cursors/` fare imleçlerini barındırır, bir imleç seti gibi düzenlenir.
- `screensaver/` döngü halinde oynayan bir `screensaver.mp4` veya grafik kartının çizeceği bir `screensaver.frag` shader'ı barındırır.
- `fonts/` çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası birini seçer: `colors.toml` dosyası olan bir tema için `shell.toml` içinde `[font]` altında veya tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyası olan bir tema için `[shell.font]` altında. Terminal, insanların seçtiği yazı tipini korur; ancak bir `theme.toml` dosyası `[terminal]` altında bir `font` içeriyorsa bu geçerli değildir.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu nasıl temalandıracağını kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını taşıyan ve üzerine `.tpl` uzantısı eklenmiş bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasındaki değerler ve paletin geri kalanıyla yer tutucu olarak yazın. Temaları her değiştirdiğinizde, dosya o temanın renkleriyle yeniden oluşturulur.

O klasörde kopyalamanız için tamamen açıklamalı bir `alacritty.toml.tpl.sample` vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar onu Omarchy menüsünde (`Super + Space`) _Görünüm > Tema > Kur_ seçeneğini kullanarak o URL ile kurabilirler.

Repoyu `omarchy-[themename]-theme` olarak adlandırın; tema, kurulumdan sonra tema seçim menüsünde doğru bir şekilde yalnızca `[themename]` olarak görünür. O `[themename]` temanın dizin adı olur, dolayısıyla onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` sorunsuz bir şekilde kurulur.

[omarchy-site reposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek temanızın [ek temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak masaüstünüzün görünümünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Bu yüzden Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendinizin yazdığı bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy bunların tamamını uygular.
- `omarchy theme install` ile **başkasının reposundan kurulan bir tema** renkle ilgili olan her şeyi korur ve makinenizde kod çalıştıracak olan birkaç dosyayı kaybeder.

Kurulu bir temadan kaldırılanlar ve nedenleri:

| Dosya | Neden kaldırılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, dizgicinizin girişte çalıştırdığı Lua kodudur |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temanın bir `theme.toml` dosyası yoksa, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve tüm simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca kaldırılanlar makinenizde `colors.toml` dosyasından yeniden oluşturulur. Dolayısıyla bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın. Bunun yerine aynı görünümleri bir `theme.toml` dosyasına koyun; böylece onu kuran herkes için çalışırlar.

Omarchy, iki türü temanın kendi içinde bir git reposu olup olmadığına göre ayırt eder; bu, `omarchy theme install` komutunun klonlama yaptığında geride bıraktığı şeydir.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkleri, terminallerin ne kadar yarı saydam olduğunu, pencerelerin düzenini, boşlukları, köşeleri, gölgeleri, animasyonları, başlık çubuklarını ve resim çerçevelerini, çubuğu, menüyü ve panelleri, fare imleçlerini ve Hakkında bölümündeki logoyu. Ayrıca çubuğu, dock'u ve masaüstündeki simgeleri düzenleyebilir ve başka bir temaya geçtiğinizde sizinkiler geri gelir. O zaman yalnızca resimler onun yanında durur ve eski dosyalar yok sayılır. Bir temanın açık ve koyu bir sürümünü de barındırabilir:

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

Bunlar arasında `omarchy theme mode light` ve `omarchy theme mode dark` ile geçiş yapın. [Her ayar burada listelenmiştir](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
