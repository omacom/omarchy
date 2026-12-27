# Kendi Temanızı Oluşturmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Onun kalbi, Omarchy'nin temalandırdığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyası olan `colors.toml` dosyasıdır. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema oluşturmanın üç yolu vardır:

- **Bir agent ile.** Agents panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini veya bir yeri tarif edin. Agent'ınız üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Duvar kağıdını pencereler olmadan görmek için masaüstüne tıklayın, istediğiniz rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` konumuna bakın), ardından dilediğiniz gibi ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynayabileceğiniz ve arka planlar arayabileceğiniz hoş bir GUI kullanarak yeni bir tema oluşturmanıza olanak tanır. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmak üzere kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcılar
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını ekleyin. Ardından tüm uygulamalar için otomatik olarak açık mod ile eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengini, yanlış bir parola ise `red` rengini kullanır. Bunlar için göndermeniz gereken ekstra bir şey yoktur ve bir temanın `unlock.png` veya `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız Omarchy'ye onu temalandırmayı bir şablonla kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını taşıyan ve `.tpl` uzantısına sahip bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası değerler ve paletin geri kalanını yer tutucular olarak kullanarak yazın. Temaları her değiştirdiğinizde dosya, o temanın renkleriyle yeniden oluşturulur.

O klasörde kopyalayabileceğiniz, tamamen açıklamalı bir `alacritty.toml.tpl.sample` bulunur. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, bu nedenle bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Ardından insanlar onu Omarchy menüsünde (`Super + Space`) _Appearance > Theme > Install_ seçeneğini kullanarak o URL ile yükleyebilir.

Depoyu `omarchy-[themename]-theme` olarak adlandırın; tema, yükleme sonrasında tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, bu nedenle onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka her şey yükleme sırasında reddedilir.

Bu nedenle `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` sorunsuz yüklenir.

Bir pull request göndererek temanızın [omarchy-site repo](https://github.com/omacom-io/omarchy-site) üzerinden [ek temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Yüklenmiş bir tema neleri içerebilir

Başkasının temasını yüklemek masaüstünüzün görünümünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Bu nedenle Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy bunların tamamını uygular.
- `omarchy theme install` ile **başkasının deposundan yüklenen bir tema**, renkle ilgili olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Yüklenmiş bir temadan kaldırılanlar ve nedenleri:

| Dosya | Neden kaldırılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın girişte çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Yüklenecek bir VSCode uzantısını adlandırır |

Temada bir `theme.toml` olmadığı sürece, diğer her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin tamamı korunur. Yalnızca kaldırılanlar makinenizde `colors.toml` dosyasından yeniden oluşturulur. Bu nedenle bir tema dağıtıyorsanız onu bu dosyalar etrafında kurmayın. Aynı görünümleri bunun yerine bir `theme.toml` dosyasına koyun; böylece onu yükleyen herkes için çalışırlar.

Omarchy, iki türü temanın içinde kendi git deposuna sahip olup olmadığına göre ayırt eder; bu, `omarchy theme install` klonladığında geride bıraktığı şeydir.

## Tüm tema için tek dosya

Bir `theme.toml` her şeyi içerebilir: renkler, terminallerin ne kadar saydam olduğu, pencerelerin düzeni, boşluklar, köşeler, gölgeler ve animasyonlar, çubuk, menü ve paneller, fare imleçleri ve About içindeki logo. Ardından yanında yalnızca resimler yer alır ve eski dosyalar yoksayılır. Temanın açık ve koyu bir sürümünü de içerebilir:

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

Bunlar arasında `omarchy theme mode light` ve `omarchy theme mode dark` ile geçiş yapın. [Her ayar burada listeleniyor](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
