# Kendi Temanızı Yapmak

Tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyası olan `colors.toml` dosyasıdır. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema yapmanın üç yolu vardır:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcısından Theme Studio'yu açın ya da `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Ajanınız tema üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, herhangi bir rengi ya da duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın. Bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _A full theme_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _In this theme_, bir temanın neye sahip olduğunu gösterir ve eksik olanı ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), sonra keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanıza olanak tanır. Onu `Super + Alt + Space` üzerindeki uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst bar, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Çeşitli AI araçları (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` yazın. O zaman tüm uygulamalar için otomatik olarak açık mod ile eşleştirilir. (Temanızın köküne `light.mode` adında boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyüklemede sürücü parolasını soran ekran ve giriş ekranı, temanızın `background` rengi üzerinde `accent` rengiyle Omarchy logosunu, parola alanını ise `foreground` rengiyle ve yanlış bir parola için `red` rengiyle çizer. Onlar için göndermeniz gereken ekstra bir şey yoktur ama bir tema şunları yapabilir: bir `splash/unlock.png` logonun yerini alır ve bir `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. 320'ye 200 piksele kadar olan küçük resimler pixel art olarak ele alınır ve tam adımlarla büyütülür; daha büyük resimler tam çözünürlükte yumuşak bir şekilde işlenir (unlock için 1920'ye 1200'e kadar ve shutdown için 960'a 540'a kadar). Birinin hareket etmesini sağlamak için, sonraki karelerini yanına `unlock-2.png`, `unlock-3.png` ve bu şekilde (ya da `shutdown-2.png`) aynı boyutta 16 adede kadar ekleyin: unlock resmi sürücünün kilidi açılırken oynar ve shutdown resmi makine kapanana kadar oynar. `colors.toml` yanındaki bir `unlock.png` ya da `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` ya da `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, onları _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; burası aynı zamanda mevcut temanın sesini çalar, böylece onu duyabilirsiniz. Onu tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçebilir ve bunların her birinden kendi getirdiğini getirebilir. Onlar temanız açıkken gösterilir ve insanların kendilerinin seçmiş olduğu şey bir sonraki temayla geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü halinde oynayan bir `screensaver.mp4` ya da grafik kartının çizeceği bir `screensaver.frag` shader'ını barındırır.
- `fonts/`, bar, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası, birini seçer: `colors.toml` dosyası olan bir tema için `shell.toml` içindeki `[font]` altında ya da tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyası olan bir tema için `[shell.font]` altında. Bir `theme.toml` dosyasında `[terminal]` altında bir `font` olmadıkça terminal, insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu kendiniz temalandırmayı öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını artı bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası ve paletin geri kalanını yer tutucular olarak kullanarak yazın. Temaları her değiştirdiğinizde dosya, o temanın renkleriyle yeniden üretilir.

O klasörde, kopyalamanız için tamamen yorumlanmış bir `alacritty.toml.tpl.sample` vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan ya da ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. O zaman insanlar onu Omarchy menüsünde (`Super + Space`) _Appearance > Theme > Install_ seçeneğini kullanarak o URL ile kurabilir.

Depoyu `omarchy-[themename]-theme` olarak adlandırın; tema kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, dolayısıyla onun için kurallar vardır:

- Bir harf, bir rakam ya da bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe çevrilir.
- Boşluk, tırnak ya da İngilizce olmayan bir karakter gibi başka her şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` hepsi sorunsuz kurulur.

Temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulu bir tema ne içerebilir

Birinin temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Dolayısıyla Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- `omarchy theme install` ile **başka birinin deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulu bir temadan düşürülenler ve nedenleri:

| Dosya | Neden düşürülür |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, bestecinizin girişte çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temada bir `theme.toml` olmadıkça, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve tüm simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca düşürülenler makinenizde `colors.toml` dosyasından yeniden üretilir. Dolayısıyla bir tema dağıtıyorsanız, onu o dosyalar etrafında kurmayın. Aynı görünümleri onun yerine bir `theme.toml` içine koyun; onlar, onu kuran herkes için çalışır.

Omarchy, iki türü temanın içinde kendi git deposu olup olmadığına göre ayırt eder; bu, `omarchy theme install` komutunun klonladığında geride bıraktığı şeydir.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler, animasyonlar, başlık çubukları ve resim çerçeveleri, bar, menü ve paneller, fare imleçleri ve About bölümündeki logo. Ayrıca barı, dock'u ve masaüstündeki simgeleri düzenleyebilir ve başka bir temaya geçtiğinizde sizinkiler geri gelir. O zaman yalnızca resimler yanında durur ve eski dosyalar yok sayılır. Bir temanın açık ve koyu bir sürümünü de barındırabilir:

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

Aralarında `omarchy theme mode light` ve `omarchy theme mode dark` ile geçiş yapın. [Her ayar burada listelenmiştir](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
