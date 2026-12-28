# Kendi Temanızı Yapmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Temanın kalbi, Omarchy'nin tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyası olan `colors.toml` dosyasıdır. Temanız o klasörün içinde olduğu sürece, tema seçim menüsüne dahil edilir.

Bir tema yapmanın üç yolu vardır:

- **Bir agent ile.** Agent panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini veya bir yeri tarif edin. Agent'ınız üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, dilediğiniz rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ seçeneğine basın. Bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _A full theme_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _In this theme_, bir temanın nelere sahip olduğunu gösterir ve eksik olanları ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), sonra keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Uygulamayı `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml nelere tema uygular

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Omarchy kabuğunun tamamı (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka aydınlatması
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını ekleyin. Böylece tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyüklemede sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle, parola alanını `foreground` rengiyle ve yanlış bir parola için `red` rengiyle çizer. Bunlar için gönderecek fazladan bir şey yoktur, ancak bir tema şunları yapabilir: bir `splash/unlock.png`, logonun yerini alır ve bir `splash/shutdown.png`, kapatma ekranının simgesinin yerini alır. Bunları en fazla 320'ye 200 piksel ve 16 renk olacak şekilde piksel sanatı olarak çizin. Daha büyük olanlar bu boyuta küçültülür. `colors.toml` dosyasının yanındaki bir `unlock.png` veya `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; bu bölüm, duyabilmeniz için geçerli temanın sesini de çalar. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçebilir ve bunların her birinden kendi içeriklerini getirebilir. Bunlar temanız etkin olduğu sürece görünür ve insanların kendilerinin seçmiş oldukları, bir sonraki temayla birlikte geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü halinde oynayan bir `screensaver.mp4` dosyasını veya grafik kartının çizmesi için bir `screensaver.frag` shader'ını barındırır.
- `fonts/`, çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası, bir yazı tipi seçer: `colors.toml` dosyası olan bir tema için `shell.toml` içindeki `[font]` altında veya tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyası olan bir tema için `[shell.font]` altında. Terminal, insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu kendiniz nasıl temalandıracağını öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını ve buna ek olarak bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ögesinden `{{ color15 }}` ögesine kadar olanlar ve paletin geri kalanı yer tutucular olarak gelecek şekilde yazın. Temaları her değiştirdiğinizde, dosya o temanın renkleriyle yeniden üretilir.

O klasörde, kopyalamanız için tamamen açıklamalı bir `alacritty.toml.tpl.sample` dosyası vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için, GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar, Omarchy menüsündeki (`Super + Space`) _Appearance > Theme > Install_ seçeneğini o URL ile kullanarak temayı kurabilir.

Repoyu `omarchy-[themename]-theme` olarak adlandırın; tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. Bu `[themename]`, temanın dizin adı olur, dolayısıyla bunun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey, kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` temalarının tümü sorunsuz kurulur.

[omarchy-site reposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmeli, ne çalıştırdığını asla değiştirmemelidir. Bu yüzden Omarchy, iki tema türüne farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy bunların tümünü uygular.
- `omarchy theme install` ile **başka birinin reposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak olan bir avuç dosyayı kaybeder.

Kurulu bir temadan neler atılır ve neden:

| Dosya | Neden atılır |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın girişte çalıştırdığı Lua kodudur |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temada bir `theme.toml` yoksa, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve varsa simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca atılanlar, makinenizde `colors.toml` dosyasından yeniden üretilir. Dolayısıyla bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` dosyasına koyun; böylece temayı kuran herkes için çalışırlar.

Omarchy, iki türü, temanın içinde kendi git reposu olup olmadığına göre ayırt eder; `omarchy theme install` klonladığında geride bıraktığı şey budur.

## Tüm tema için tek dosya

Bir `theme.toml`, her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler, animasyonlar, başlık çubukları ve resim çerçeveleri, çubuk, menü ve paneller, fare imleçleri ve About içindeki logo. O zaman yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Temanın bir açık ve bir koyu sürümünü de barındırabilir:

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
