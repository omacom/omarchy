# Kendi Temanızı Oluşturmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek renk dosyası olan `colors.toml`'dur. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema oluşturmanın üç yolu var:

- **Bir agent ile.** Agents panelinde _Make something cool > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın veya `omarchy studio theme` çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Theme Studio, agent'ınız üzerinde çalışırken temayı bir masaüstü olarak çizer. Duvar kağıdını penceresiz görmek için masaüstüne tıklayın, istediğiniz rengi veya duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` dizinine bakın), sonra gönlünüzce ince ayar yapın.
- **Aether ile.** Dahili Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` üzerindeki uygulamalar ızgarasından başlatın.

### `colors.toml` neleri temalandırır

Düzenlemeniz gereken ana dosya `colors.toml`'dur. Şunlar için yapılandırmalar oluşturmakta kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçici
- Klavye arka ışığı
- Çeşitli AI araçları (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını koyun. O zaman tüm uygulamalar için otomatik olarak açık mod ile eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve giriş ekranları

Önyükleme sırasında sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerine `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için fazladan göndermeniz gereken hiçbir şey yok ve bir temanın `unlock.png` veya `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını ve üstüne bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı yer tutucu olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası ve paletin geri kalanıyla yazın. Temayı her değiştirdiğinizde dosya, o temanın renkleriyle yeniden oluşturulur.

O klasörde kopyalayabileceğiniz, tamamen açıklamalı bir `alacritty.toml.tpl.sample` var. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, yani bunu yerleşik bir uygulamanın nasıl temalandırıldığını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu o URL ile Omarchy menüsündeki (`Super + Space`) _Install > Style > Theme_ yolunu kullanarak kurabilir.

Repoyu `omarchy-[themename]-theme` olarak adlandırın; tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, bu yüzden onun için kurallar var:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe çevrilir.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka her şey kurulum sırasında reddedilir.

Yani `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` temalarının hepsi sorunsuz kurulur.

Temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site reposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak masaüstünüzün nasıl göründüğünü değiştirmeli, ne çalıştırdığını asla değiştirmemelidir. Bu yüzden Omarchy, iki tür temaya farklı davranır:

- **Kendiniz yazdığınız bir tema**, `~/.config/omarchy/themes` içinde ne isterseniz içerebilir. Makine sizin, dosya sizin ve Omarchy hepsini uygular.
- **Başka birinin reposundan kurulan bir tema**, `omarchy theme install` ile renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulu bir temadan neler atılır ve neden:

| Dosya | Neden atılır |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın oturum açarken çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Diğer her şey, tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin hepsi korunur. Yalnızca atılanlar, makinenizde `colors.toml` dosyasından yeniden oluşturulur. Yani bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın.

Omarchy, iki türü temanın içinde kendi git reposu olup olmadığına bakarak ayırt eder; bu da `omarchy theme install` komutunun klonladığında geride bıraktığı şeydir.
