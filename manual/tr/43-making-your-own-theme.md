# Kendi Temanızı Oluşturmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin temalandırdığı her uygulama için eşleşen yapılandırmalara dönüştürdüğü tek bir renk dosyası olan `colors.toml` dosyasıdır. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema oluşturmanın üç yolu vardır:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Tema_ öğesini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini veya bir yeri tarif edin. Theme Studio, ajanınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, herhangi bir rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Temayı uygula_ düğmesine basın. Bir temanın içerebileceği her şeyi içeren bir tema elde etmek için _Tam bir tema_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _Bu temada_, bir temanın nelere sahip olduğunu gösterir ve eksiklerini ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` dizinine bakın), ardından keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Uygulamayı `Super + Alt + Space` ile açılan uygulamalar ızgarasından başlatın.

### `colors.toml` neyi temalandırır

Değiştirmeniz gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcılar
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Çeşitli AI araçları (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` satırını ekleyin. Böylece tema tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adında boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyükleme sırasında sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle, parola alanını `foreground` rengiyle ve yanlış parola girildiğinde `red` rengiyle çizer. Bunlar için göndermeniz gereken fazladan bir şey yoktur, ancak bir tema şunları yapabilir: `splash/unlock.png` logonun yerini alır ve `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. Bunları en fazla 320'ye 200 piksel boyutunda ve 16 renkten oluşan piksel sanatı olarak çizin. Daha büyük olanlar bu boyuta küçültülür. `colors.toml` dosyasının yanındaki bir `unlock.png` veya `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniye uzunluğunda bir `startup.mp3`, `startup.ogg` veya `startup.wav` dosyası ekleyin; iki buçuk saniyeyi aşan her şey kesilir. Başlangıç sesleri, _Görünüm > Sesler > Başlangıç_ altında açana kadar kapalıdır; bu bölüm, duyabilmeniz için geçerli temanın sesini de çalar. Sesi tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçerek bunların her birinin kendi çeşidini de getirebilir. Temanız etkinken bunlar gösterilir ve insanların kendilerinin seçtiği şeyler bir sonraki temayla geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü halinde oynayan bir `screensaver.mp4` dosyasını veya grafik kartının çizeceği bir `screensaver.frag` shader'ını barındırır.
- `fonts/`, çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family` yani yazı tipinin adı ve `file` yani klasördeki dosyası bir yazı tipi seçer: `colors.toml` içeren bir tema için `shell.toml` içindeki `[font]` altında veya tüm temayı içeren ve `colors.toml` dosyasının yerini alan bir `theme.toml` içeren tema için `[shell.font]` altında. Terminal, `theme.toml` dosyasında `[terminal]` altında bir `font` bulunmadıkça insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede yer almayan bir uygulama kullanıyorsanız, bir şablon kullanarak Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` dizinine, ürettiği yapılandırmanın adını taşıyan ve `.tpl` uzantısına sahip bir dosya bırakın; yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasındaki değerler ve paletin geri kalanını kullanarak yazın. Temaları her değiştirdiğinizde dosya, o temanın renkleriyle yeniden oluşturulur.

Bu klasörde kopyalayabileceğiniz tam açıklamalı bir `alacritty.toml.tpl.sample` dosyası vardır. Bu dosya kullanabileceğiniz her değişkeni ve ayrıca renklerini `#` olmadan veya ondalık RGB biçiminde isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın temalandırılma biçimini geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için GitHub gibi genel bir git sunucusuna koyun. Ardından insanlar, Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Kur_ seçeneğini kullanarak temayı o URL ile kurabilir.

Deponun adını `omarchy-[themename]-theme` olarak belirleyin; tema, kurulumdan sonra tema seçim menüsünde doğru biçimde yalnızca `[themename]` olarak görünür. Bu `[themename]`, temanın dizin adı olur, dolayısıyla bunun için bazı kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgiyle başlamalıdır.
- Geri kalan bölüm harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` temalarının tümü sorunsuz kurulur.

Temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulan bir tema neleri içerebilir

Birinin temasını kurmak masaüstünüzün görünümünü değiştirmeli, ancak asla ne çalıştırdığını değiştirmemelidir. Bu nedenle Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy bunların tamamını uygular.
- `omarchy theme install` ile **başka birinin deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak olan az sayıdaki dosyayı kaybeder.

Kurulan bir temadan neler kaldırılır ve neden:

| Dosya | Neden kaldırılır |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, giriş yaptığınızda compositor'ınızın çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı belirtir |
| `vscode.json` | Kurulacak bir VSCode uzantısını belirtir |

Temada bir `theme.toml` yoksa diğer her şey tema yazarının yazdığı haliyle aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve varsa simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca kaldırılan dosyalar makinenizde `colors.toml` dosyasından yeniden oluşturulur. Dolayısıyla bir tema dağıtıyorsanız temayı bu dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` dosyasına koyun; böylece bunlar temayı kuran herkes için çalışır.

Omarchy, iki türü temanın kendi içinde bir git deposu bulunup bulunmadığına göre ayırt eder; bu, `omarchy theme install` komutunun klonlama sırasında geride bıraktığı şeydir.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler, animasyonlar, başlık çubukları ve resim çerçeveleri, çubuk, menü ve paneller, fare imleçleri ve Hakkında bölümündeki logo. Ayrıca çubuğu, dock'u ve masaüstündeki simgeleri de düzenleyebilir; başka bir temaya geçtiğinizde sizinkiler geri gelir. Bu durumda yanında yalnızca resimler bulunur ve eski dosyalar yok sayılır. Temanın açık ve koyu sürümlerini de barındırabilir:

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

Bunlar arasında `omarchy theme mode light` ve `omarchy theme mode dark` komutlarıyla geçiş yapın. [Her ayar burada listelenmiştir](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
