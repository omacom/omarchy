# Kendi Temanızı Oluşturma

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyasıdır: `colors.toml`. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema oluşturmanın üç yolu vardır:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Tema_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Ajanınız üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Menüyü ve panelleri görmek için masaüstüne tıklayın, yalnızca duvar kağıdını görmek için tekrar tıklayın, dilediğiniz rengi ya da duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Temayı uygula_ düğmesine basın. Bir temanın barındırabileceği her şeye sahip bir tema elde etmek için _Tam bir tema_ seçeneğini işaretleyin: açık ve koyu, pencere köşeleri, boşluklar ve kenarlıklar, animasyonlar, saydam terminaller, menüler, imleçler ve logolar. _Bu temada_, bir temanın neleri içerdiğini gösterir ve eksik olanları ekler, böylece basit bir tema daha sonra büyüyebilir.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), ardından gönlünüzce ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanıza olanak tanır. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

Düzenlemeniz gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka aydınlatması
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` satırını ayarlayın. Ardından tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyüklemede sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `accent` rengiyle ve `background` üzerinde çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için göndermeniz gereken fazladan bir şey yoktur ve bir temanın `unlock.png` ya da `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` ya da `startup.wav` ekleyin; iki buçuk saniyeyi geçen her şey kesilir. Başlangıç sesleri, _Görünüm > Sesler > Başlangıç_ altında açana kadar kapalıdır; bu bölüm ayrıca mevcut temanın sesini çalar, böylece onu duyabilirsiniz. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu nasıl temalandıracağını kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını taşıyan ve üzerine `.tpl` uzantısı eklenmiş bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasında ve paletin geri kalanıyla yazın. Temaları her değiştirdiğinizde dosya, o temanın renkleriyle yeniden üretilir.

O klasörde kopyalayabileceğiniz, tamamen yorumlarla açıklanmış bir `alacritty.toml.tpl.sample` vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan ya da ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar onu o URL ile Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Kur_ seçeneğini kullanarak kurabilirler.

Depoyu `omarchy-[themename]-theme` olarak adlandırın; tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, dolayısıyla onun için kurallar vardır:

- Bir harf, bir rakam ya da bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, bir tırnak işareti ya da İngilizce olmayan bir karakter gibi başka her şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` örneklerinin tümü sorunsuz kurulur.

Temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak masaüstünüzün nasıl göründüğünü değiştirmelidir, ne çalıştırdığını asla değiştirmemelidir. Bu yüzden Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- `omarchy theme install` ile **bir başkasının deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulu bir temadan düşürülenler ve nedenleri:

| Dosya | Neden düşürülüyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın girişte çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temanın bir `theme.toml` dosyası yoksa, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin tümü korunur. Yalnızca düşürülenler makinenizde `colors.toml` dosyasından yeniden üretilir. Dolayısıyla bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın. Aynı görünümleri onun yerine bir `theme.toml` içine koyun; böylece onu kuran herkes için çalışırlar.

Omarchy, iki türü temanın içinde kendi git deposuna sahip olup olmadığına bakarak ayırt eder; `omarchy theme install`, klonlama yaptığında geride bunu bırakır.

## Tüm tema için tek dosya

Bir `theme.toml`, her şeyi barındırabilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler ve animasyonlar, çubuk, menü ve paneller, fare imleçleri ve Hakkında'daki logo. Ardından yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Bir temanın açık ve koyu bir sürümünü de barındırabilir:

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
