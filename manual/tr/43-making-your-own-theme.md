# Kendi Temanızı Oluşturmak

Bir tema, `~/.config/omarchy/themes` içinde yer alan bir klasördür. Kalbinde tek bir renk dosyası, `colors.toml` bulunur; Omarchy bunu, tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürür. Temanız o klasörün içinde olduğu sürece tema seçim menüsünde yer alır.

Onu oluşturmanın üç yolu var:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini veya bir yeri tarif edin. Theme Studio, ajanınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, herhangi bir rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın. Bir temanın içerebileceği her şeye sahip bir tema elde etmek için _A full theme_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _In this theme_, bir temanın neleri içerdiğini gösterir ve eksiklerini ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), sonra keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` üzerindeki uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` yazın. Sonra tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için fazladan göndermeniz gereken hiçbir şey yok, ancak bir tema şunları yapabilir: bir `splash/unlock.png` logonun yerini alır ve bir `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. 320'ye 200 piksele kadar olan küçük görüntüler pixel art olarak ele alınır ve tam katlar hâlinde büyütülür; daha büyük görüntüler tam çözünürlükte yumuşak bir şekilde işlenir (kilit açma için 1920'ye 1200'e kadar ve kapatma için 960'a 540'a kadar). Birini hareket ettirmek için, sonraki karelerini yanına `unlock-2.png`, `unlock-3.png` ve benzeri şekilde (veya `shutdown-2.png`), aynı boyutta 16 taneye kadar ekleyin: kilit açma resmi, sürücünün kilidi açılırken oynar ve kapatma resmi makine kapanana kadar oynar. `colors.toml` yanındaki bir `unlock.png` veya `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, oturum açtığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; burası aynı zamanda geçerli temanın sesini de çalar, böylece onu duyabilirsiniz. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçebilir ve bunların her birinden kendininkini getirebilir. Temanız açıkken görünürler ve insanların kendilerinin seçmiş oldukları, bir sonraki temayla geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır. Omarchy'nin zaten sahip olduğu bir seti kullanmak için, bunun yerine onu `theme.toml` içinde adlandırın: `[icons]` altında `name = "Cutout"`.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü hâlinde oynayan bir `screensaver.mp4` veya grafik kartının çizmesi için bir `screensaver.frag` shader'ı barındırır.
- `fonts/`, çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası, birini seçer: `colors.toml` içeren bir tema için `shell.toml` içinde `[font]` altında, veya tüm temayı barındıran ve `colors.toml` yerine geçen bir `theme.toml` içeren bir tema için `[shell.font]` altında. Bir `theme.toml`, `[terminal]` altında bir `font` içermedikçe terminal, insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını ve bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` üzerinden `{{ color15 }}` değerine kadar ve paletin geri kalanını yer tutucular olarak kullanarak yazın. Her tema değiştirdiğinizde, dosya o temanın renkleriyle yeniden üretilir.

Kopyalamanız için o klasörde tamamen yorumlanmış bir `alacritty.toml.tpl.sample` var. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu o URL ile Omarchy menüsünde (`Super + Space`) _Appearance > Theme > Install_ kullanarak kurabilir.

Depoyu `omarchy-[themename]-theme` olarak adlandırın ve tema, kurulumdan sonra tema seçim menüsünde doğru bir şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı hâline gelir, bu yüzden onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey kurulum sırasında reddedilir.

Böylece `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` hepsi sorunsuz kurulur.

Temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmelidir, ne çalıştırdığını asla. Bu yüzden Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- **Başkasının deposundan** `omarchy theme install` ile **kurulmuş bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Bir kurulu temadan nelerin atıldığı ve neden:

| Dosya | Neden atılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, kompozitörünüzün oturum açarken çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temada bir `theme.toml` olmadıkça, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve varsa simgeler, imleçler, ekran koruyucu ve yazı tipleri hepsi korunur. Yalnızca atılanlar, makinenizde `colors.toml` üzerinden yeniden üretilir. Bu yüzden bir tema dağıtıyorsanız, onu o dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` içine koyun; böylece onu kuran herkes için çalışırlar.

Omarchy, iki türü temanın içinde kendi git deposuna sahip olup olmadığına göre ayırt eder; bu, `omarchy theme install` klonladığında geride bıraktığı şeydir.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler, animasyonlar, başlık çubukları ve resim çerçeveleri, çubuk, menü ve paneller, fare imleçleri ve About içindeki logo. Ayrıca çubuğu, dock'u ve masaüstündeki simgeleri de düzenleyebilir ve başka bir temaya geçtiğinizde sizinkiler geri gelir. O zaman yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Temanın açık ve koyu bir sürümünü de barındırabilir:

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

`omarchy theme mode light` ve `omarchy theme mode dark` ile aralarında geçiş yapın. [Her ayar burada listelenmiştir](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
