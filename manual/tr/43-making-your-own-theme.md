# Kendi Temanızı Yapmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin temalandırdığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyasıdır: `colors.toml`. Temanız bu klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tane yapmanın üç yolu var:

- **Bir agent ile.** Agentlar panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Theme Studio, agentınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, istediğiniz rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ öğesine basın. Bir temanın barındırabileceği her şeye sahip bir tane elde etmek için _A full theme_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _In this theme_, bir temanın neye sahip olduğunu gösterir ve eksik olanı ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), sonra keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmakta kullanılan renk setini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Birkaç yapay zekâ aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` yazın. Sonra tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve oturum açma ekranları

Önyüklemede sürücü parolasını soran ekran ve oturum açma ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için gönderecek ekstra bir şey yok ve bir temanın `unlock.png` veya `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, oturum açtığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; burası ayrıca duyabilmeniz için geçerli temanın sesini de çalar. Tekrar duymak için `omarchy theme startup sound play` çalıştırın.

### Simgeler, imleçler, bir ekran koruyucu ve yazı tipleri

Bir tema renklerin ötesine geçip bunların her birinden kendininkini getirebilir. Temanız etkinken onlar görünür ve insanların kendilerinin seçmiş olduğu şey bir sonraki temayla geri gelir:

- `icons/`, [bir simge seti](39-themes.md) gibi düzenlenmiş uygulama simgelerini barındırır.
- `cursors/`, bir imleç seti gibi düzenlenmiş fare imleçlerini barındırır.
- `screensaver/`, döngü halinde oynayan bir `screensaver.mp4` veya ekran kartının çizmesi için bir `screensaver.frag` shader'ı barındırır.
- `fonts/`, çubuk, menüler ve bildirimler için yazı tiplerini barındırır. `family`, yazı tipinin adı ve `file`, klasördeki dosyası birini seçer: `colors.toml` içeren bir tema için `shell.toml` içinde `[font]` altında veya tüm temayı barındıran ve `colors.toml` dosyasının yerini alan bir `theme.toml` dosyasına sahip bir tema için `[shell.font]` altında. Terminal, insanların seçtiği yazı tipini korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını ve bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasındaki değerler ve paletin geri kalanıyla yazın. Tema değiştirdiğiniz her seferde dosya o temanın renkleriyle yeniden oluşturulur.

O klasörde kopyalayabileceğiniz, tamamen açıklamalı bir `alacritty.toml.tpl.sample` var. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu Omarchy menüsündeki (`Super + Space`) _Appearance > Theme > Install_ seçeneğini ve o URL'yi kullanarak kurabilir.

Repoyu `omarchy-[themename]-theme` olarak adlandırın; tema kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, bu yüzden onun için kurallar var:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe çevrilir.
- Bir boşluk, bir tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` temalarının hepsi sorunsuz kurulur.

Temanızın [ek temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site reposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulu bir tema ne içerebilir

Birinin temasını kurmak, masaüstünüzün nasıl göründüğünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Bu yüzden Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- **`omarchy theme install` ile bir başkasının reposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulu bir temadan nelerin kaldırıldığı ve neden:

| Dosya | Neden kaldırılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın oturum açarken çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temada bir `theme.toml` yoksa, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar, önizlemeler ve varsa simgeler, imleçler, ekran koruyucu ve yazı tiplerinin hepsi korunur. Yalnızca kaldırılanlar makinenizde `colors.toml` dosyasından yeniden oluşturulur. Bu yüzden bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın. Bunun yerine aynı görünümleri bir `theme.toml` içine koyun; böylece onu kuran herkes için çalışırlar.

Omarchy, iki türü temanın içinde kendi git reposu olup olmadığına göre ayırt eder; `omarchy theme install` klonladığında geride bıraktığı şey budur.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler ve animasyonlar, çubuk, menü ve paneller, fare imleçleri ve About içindeki logo. O zaman yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Temanın açık ve koyu bir sürümünü de barındırabilir:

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
