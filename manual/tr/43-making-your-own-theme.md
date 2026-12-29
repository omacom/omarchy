# Kendi temanızı yapma

Kendi temalarınızı `~/.config/omarchy/themes` içine ekleyebilirsiniz. Mevcutlardan birini temel olarak kopyalamanız (şuraya bakın: `/usr/share/omarchy/themes`), sonra da keyfinize göre ince ayar yapmanız yeterli. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilecektir.

İnce ayar yapmanız gereken ana dosya `colors.toml`. Bu dosya, daha sonra terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome ve diğer Chromium tarayıcıları, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt uygulamaları, klavye arka ışığı, giriş yöntemi, ekran paylaşımı seçicisi, uygulama simgeleri, birkaç AI aracı (Claude, Pi, Hermes, T3 Code, Herdr) ve tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar.

Birlikte gelen Aether uygulamasını da kullanabilirsiniz; renklerle oynayıp arka planlar arayabileceğiniz hoş bir GUI arayüzüyle yeni bir tema oluşturabilirsiniz. Onu `Super + Alt + Space` ile uygulama ızgarasından başlatmanız yeterli.

### Yüklenmiş bir temanın içerebilecekleri

`~/.config/omarchy/themes` içinde kendiniz yazdığınız bir tema ne isterseniz içerebilir — bu sizin makineniz ve sizin dosyanız, Omarchy de hepsini uygular.

Başkasının deposundan `omarchy theme install` ile yüklediğiniz bir tema, renkle ilgili her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder: herhangi bir `.lua` dosyası, terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) ve `vscode.json`. Bir temanın `hyprland.lua` dosyası, compositor'ınızın oturum açarken çalıştırdığı Lua'dır; bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır ve `vscode.json`, kurulacak bir VSCode uzantısını adlandırır. Birinin temasını yüklemek masaüstünüzün nasıl göründüğünü değiştirmelidir, asla ne çalıştırdığını değil.

Diğer her şey tema yazarının yazdığı gibi aynen çalışır — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin hepsi korunur. Yalnızca düşürülenler, makinenizde `colors.toml` dosyasından yeniden üretilir.

Omarchy ikisini, temanın içinde kendi git deposu olup olmadığına göre ayırt eder; `omarchy theme install` klonladığında geride bıraktığı şey budur. Böylece sizin yazdığınız bir tema sizin olarak kalır, internetten çektiğiniz bir tema ise renkler olarak kalır.

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını koyun. O zaman tüm uygulamalar için otomatik olarak açık mod ile eşleştirilecektir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmaktan ibaret eski yöntem de hâlâ çalışır.)

### Önyükleme ve oturum açma ekranları

Önyüklemede sürücü parolasını soran ekran ve oturum açma ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için ekstradan göndermeniz gereken bir şey yok: Omarchy artık bir temanın `unlock.png` veya `preview-unlock.png` dosyalarını kullanmıyor. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

O listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, ürettiği yapılandırmanın adını ve bir `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arasını ve paletin geri kalanını kullanarak yazın. Her tema değiştirdiğinizde dosya, o temanın renkleriyle yeniden üretilir.

O klasörde, kopyalamanız için tamamen açıklamalı bir `alacritty.toml.tpl.sample` var — kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtma

Temanızı başkalarının kullanabilmesi için dağıtmak istiyorsanız, onu GitHub gibi herkese açık bir git sunucusuna koymanız gerekir. Sonra insanlar onu Omarchy menüsünde _Install > Style > Theme_ yolunu kullanarak o URL ile yükleyebilirler. `omarchy-[themename]-theme` adlandırma kuralını izlemeniz önerilir, çünkü tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünecektir.

Geriye kalan o `[themename]`, temanın dizin adı olur; dolayısıyla Omarchy'nin güvenle elden ele verebileceği bir ad olmalıdır: bir harf, bir rakam veya bir alt çizgi ile başlamalı ve geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir. Büyük harfler sizin için küçük harfe çevrilir, ama başka her şey — bir boşluk, bir tırnak işareti, İngilizce olmayan bir karakter — bir dizin adına dönüştürülmek yerine kurulum sırasında reddedilir. Dolayısıyla `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` hepsi sorunsuz kurulur.

Bir depodan kurulduktan sonra, beraberinde gönderdiği herhangi bir `.lua`, terminal yapılandırması veya `vscode.json` dosyasının düşürüleceğini unutmayın; yani temayı bunların etrafında kurmayın.

Temanızın [ek temalar sayfasına](https://omarchy.org/themes/) eklenmesini, [omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek sağlayabilirsiniz.
