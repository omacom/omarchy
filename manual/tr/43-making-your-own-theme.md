# Kendi Temanızı Oluşturma

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin temalandırdığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyası olan `colors.toml` dosyasıdır. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Oluşturmanın üç yolu var:

- **Bir agent ile.** Agent panelinde _Vibe Studios > Tema_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini veya bir yeri tarif edin. Theme Studio, agent'ınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, istediğiniz herhangi bir rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Temayı uygula_ seçeneğine basın. Açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar dahil, bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _Tam bir tema_ seçeneğini işaretleyin. _Bu temada_, bir temanın nelere sahip olduğunu gösterir ve eksik olanı ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` altına bakın), sonra keyfinize göre ince ayar yapın.
- **Aether ile.** Dahil edilen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

Değiştirmeniz gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmakta kullanılan renk setini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Çeşitli AI araçları (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını koyun. O zaman tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyüklemede sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengini, yanlış bir parola ise `red` rengini kullanır. Onlar için göndermeniz gereken ekstra bir şey yok, ancak bir tema şunları yapabilir: bir `splash/unlock.png`, logonun yerini alır ve bir `splash/shutdown.png` kapatma ekranının simgesinin yerini alır. Onları en fazla 320'ye 200 piksel ve 16 renk olacak şekilde pixel art olarak çizin. Daha büyük olanlar o boyuta küçültülür. `colors.toml` dosyasının yanındaki bir `unlock.png` veya `preview-unlock.png` kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, onları _Görünüm > Sesler > Başlangıç_ altından açana kadar kapalıdır; bu bölüm ayrıca geçerli temanın sesini çalar, böylece onu duyabilirsiniz. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçebilir ve bunların her birinden kendine ait olanı getirebilir. Onlar temanız açıkken görünür ve insanların kendilerinin seçmiş olduğu şeyler bir sonraki temayla geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü halinde oynayan bir `screensaver.mp4` veya grafik kartının çizmesi için bir `screensaver.frag` shader'ını barındırır.
- `fonts/`, çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası olmak üzere birini seçin: `colors.toml` dosyası olan bir tema için `shell.toml` içinde `[font]` altında veya tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyası olan bir tema için `[shell.font]` altında. Terminal, insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, Omarchy'ye onu kendiniz temalandırmayı bir şablonla öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını ve bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasındaki değerler ve paletin geri kalanıyla yazın. Temaları her değiştirdiğinizde dosya, o temanın renkleriyle yeniden oluşturulur.

Kopyalamanız için o klasörde tamamen yorumlanmış bir `alacritty.toml.tpl.sample` var. Kullanabileceğiniz her değişkeni, artı renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Kur_ seçeneğini o URL ile kullanarak kurabilir.

Depoyu `omarchy-[themename]-theme` olarak adlandırın; tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, dolayısıyla onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` örneklerinin tümü sorunsuz kurulur.

Temanızın, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Bu yüzden Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy bunların tümünü uygular.
- `omarchy theme install` ile **başka birinin deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulu bir temadan kaldırılanlar ve nedenleri:

| Dosya | Neden kaldırılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın giriş yaptığınızda çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temanın bir `theme.toml` dosyası yoksa, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve tüm simgeler, imleçler, ekran koruyucu ve yazı tipleri korunur. Yalnızca kaldırılanlar, makinenizde `colors.toml` dosyasından yeniden oluşturulur. Dolayısıyla bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın. Aynı görünümü bunun yerine bir `theme.toml` dosyasına koyun; böylece onu kuran herkes için çalışırlar.

Omarchy, iki türü temanın içinde kendi git deposu olup olmadığına göre ayırt eder; bu, `omarchy theme install` komutunun klonladığında geride bıraktığı şeydir.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler ve animasyonlar, çubuk, menü ve paneller, fare imleçleri ve Hakkında bölümündeki logo. O zaman yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Temanın açık ve koyu bir sürümünü de barındırabilir:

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
