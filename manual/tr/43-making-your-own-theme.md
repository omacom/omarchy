# Kendi Temanızı Oluşturma

Bir tema, `~/.config/omarchy/themes` içinde yer alan bir klasördür. Onun kalbi, Omarchy'nin temalandırdığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü, renklerden oluşan tek bir dosyadır: `colors.toml`. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema oluşturmanın üç yolu vardır:

- **Bir agent ile.** Agent'lar panelinde _Vibe Studios > Theme_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın ya da `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Agent'ınız tema üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Duvar kağıdını pencereler olmadan görmek için masaüstüne tıklayın, dilediğiniz rengi ya da duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Apply theme_ düğmesine basın.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` dizinine bakın), sonra da keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

Değiştirmeniz gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık modlu bir tema yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` satırını ekleyin. O zaman tüm uygulamalar için otomatik olarak açık mod ile eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ile giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengini, yanlış bir parola ise `red` rengini kullanır. Bunlar için göndermeniz gereken fazladan bir şey yoktur ve bir temanın `unlock.png` ya da `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu nasıl temalandıracağını kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını ve üzerine `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasındaki değerler ve paletin geri kalanıyla yer tutucu olarak yazın. Temaları her değiştirdiğinizde dosya, o temanın renkleriyle yeniden üretilir.

O klasörde, kopyalamanız için tamamen yorumlarla açıklanmış bir `alacritty.toml.tpl.sample` dosyası vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan ya da ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, yani bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu Omarchy menüsünde (`Super + Space`) _Appearance > Theme > Install_ yolunu izleyerek o URL ile kurabilir.

Depoya `omarchy-[themename]-theme` adını verin; tema kurulduktan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, yani onun için kurallar vardır:

- Bir harf, bir rakam ya da bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti ya da İngilizce olmayan bir karakter gibi başka her şey kurulum sırasında reddedilir.

Yani `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` örneklerinin hepsi sorunsuz kurulur.

Temanızın [ek temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak masaüstünüzün nasıl göründüğünü değiştirmelidir, ne çalıştırdığını asla. Yani Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içinde **kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- `omarchy theme install` ile **başkasının deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan neler düşürülür ve neden:

| Dosya | Neden düşürülür |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, giriş yaptığınızda kompozitörünüzün çalıştırdığı Lua kodudur |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin hepsi korunur. Yalnızca düşürülenler makinenizde `colors.toml` dosyasından yeniden üretilir. Yani bir tema dağıtıyorsanız, onu bu dosyalar etrafında kurmayın.

Omarchy iki türü, temanın içinde kendi git deposu olup olmadığına göre ayırt eder; bu, `omarchy theme install` komutunun klonlama yaptığında geride bıraktığı şeydir.
