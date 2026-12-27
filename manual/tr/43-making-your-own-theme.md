# Kendi Temanızı Oluşturmak

Tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbinde tek bir renk dosyası, `colors.toml`, bulunur ve Omarchy bunu tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürür. Temanız o klasörün içinde olduğu sürece tema seçim menüsünde yer alır.

Onu oluşturmanın üç yolu vardır:

- **Bir ajanla.** Ajanlar panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh hâlini veya bir yeri tarif edin. Theme Studio, ajanınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Duvar kâğıdını penceresiz görmek için masaüstüne tıklayın, dilediğiniz rengi veya duvar kâğıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` klasörüne bakın), ardından gönlünüzce ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### `colors.toml` neleri temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmakta kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Çeşitli AI araçları (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız `colors.toml` dosyanızın en üstüne `mode = "light"` satırını ekleyin. Böylece tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengini, yanlış bir parola ise `red` rengini kullanır. Bunlar için ekstradan göndermeniz gereken hiçbir şey yoktur ve bir temanın `unlock.png` veya `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Başlangıç sesi

Bir tema, giriş yaptığınızda sizi bir sesle karşılayabilir. Temanızın köküne yaklaşık iki saniyelik bir `startup.mp3`, `startup.ogg` veya `startup.wav` ekleyin; iki buçuk saniyeyi aşan kısmı kesilir. Başlangıç sesleri, _Appearance > Sounds > Startup_ altında açana kadar kapalıdır; burası ayrıca geçerli temanın sesini de çalar, böylece onu duyabilirsiniz. Tekrar duymak için `omarchy theme startup sound play` komutunu çalıştırın.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu nasıl temalandıracağını kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını taşıyan ve üzerine `.tpl` uzantısı eklenmiş bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası değerler ve paletin geri kalanıyla yazın. Temaları her değiştirişinizde dosya, o temanın renkleriyle yeniden oluşturulur.

O klasörde kopyalamanız için tamamen açıklamalı bir `alacritty.toml.tpl.sample` bulunur. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar onu Omarchy menüsündeki (`Super + Space`) _Appearance > Theme > Install_ seçeneğini kullanarak o URL ile kurabilirler.

Depoyu `omarchy-[themename]-theme` olarak adlandırın; tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. Bu `[themename]`, temanın dizin adı hâline gelir, bu yüzden onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka her şey kurulum sırasında reddedilir.

Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` örneklerinin hepsi sorunsuz kurulur.

[omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak, masaüstünüzün ne çalıştırdığını değil, nasıl göründüğünü değiştirmelidir. Bu yüzden Omarchy iki tür temaya farklı davranır:

- **`~/.config/omarchy/themes` içinde kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- **`omarchy theme install` ile başkasının deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan nelerin kaldırıldığı ve neden:

| Dosya | Neden kaldırılır |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın girişte çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Temanın bir `theme.toml` dosyası yoksa, geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin hepsi korunur. Yalnızca kaldırılanlar, makinenizde `colors.toml` dosyasından yeniden oluşturulur. Dolayısıyla bir tema dağıtıyorsanız onu bu dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` içine koyun; böylece onu kuran herkes için çalışırlar.

Omarchy, temanın içinde kendi git deposu olup olmadığına bakarak iki türü birbirinden ayırır; `omarchy theme install`, klonladığında geride bunu bırakır.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi içerebilir: renkleri, terminallerin ne kadar saydam olduğunu, pencerelerin düzenini, boşlukları, köşeleri, gölgeleri ve animasyonları, çubuğu, menüyü ve panelleri, fare imleçlerini ve About içindeki logoyu. Ardından yanında yalnızca resimler durur ve eski dosyalar yok sayılır. Temanın açık ve koyu bir sürümünü de içerebilir:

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
