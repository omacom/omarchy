# Kendi Temanızı Yapmak

Tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, tek bir renk dosyası olan `colors.toml` dosyasıdır; Omarchy bunu temalandırdığı her uygulama için eşleşen yapılandırmalara dönüştürür. Temanız o klasörün içinde olduğu sürece tema seçim menüsüne dahil edilir.

Bir tema yapmanın iki yolu vardır:

- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` içine bakın), sonra gönlünüzce ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynamak ve arka planlar aramak için hoş bir GUI kullanarak yeni bir tema oluşturmanıza olanak tanır. Onu `Super + Alt + Space` üzerindeki uygulamalar ızgarasından başlatın.

### colors.toml neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar oluşturmakta kullanılan renk kümesini tanımlar:

- Tüm Omarchy kabuğu (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Birkaç yapay zeka aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını koyun. O zaman tüm uygulamalar için otomatik olarak açık mod ile eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Önyükleme ve oturum açma ekranları

Önyüklemede sürücü parolasını soran ekran ile oturum açma ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengindedir ve yanlış bir parola için `red` kullanılır. Bunlar için gönderecek ekstra bir şey yoktur ve bir temanın `unlock.png` veya `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırma

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablon ile Omarchy'ye onu temalandırmayı kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` içine, oluşturduğu yapılandırmanın adını taşıyan ve üzerine `.tpl` uzantısı eklenmiş bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası ve paletin geri kalanıyla yazın. Tema her değiştirdiğinizde dosya o temanın renkleriyle yeniden oluşturulur.

O klasörde, kopyalamanız için tamamen yorumlarla açıklanmış bir `alacritty.toml.tpl.sample` dosyası vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan veya ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, yani bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. Sonra insanlar onu o URL ile Omarchy menüsündeki (`Super + Space`) _Install > Style > Theme_ yolunu kullanarak kurabilir.

Deponun adını `omarchy-[themename]-theme` koyun; tema, kurulumdan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı olur, yani onun için kurallar vardır:

- Bir harf, bir rakam veya bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti veya İngilizce olmayan bir karakter gibi başka herhangi bir şey kurulum sırasında reddedilir.

Yani `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` hepsi sorunsuz kurulur.

[omarchy-site deposuna](https://github.com/omacom-io/omarchy-site) bir pull request göndererek temanızın [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulan bir tema ne içerebilir

Birinin temasını kurmak masaüstünüzün nasıl göründüğünü değiştirmeli, asla ne çalıştırdığını değiştirmemelidir. Yani Omarchy iki tür temaya farklı davranır:

- `~/.config/omarchy/themes` içine **kendiniz yazdığınız bir tema** istediğiniz her şeyi içerebilir. Bu sizin makineniz ve sizin dosyanızdır ve Omarchy hepsini uygular.
- `omarchy theme install` ile **başkasının deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan ne bırakılır ve neden:

| Dosya | Neden bırakıldığı |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, compositor'ınızın oturum açarken çalıştırdığı Lua'dır |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Geri kalan her şey tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin hepsi korunur. Yalnızca bırakılanlar makinenizde `colors.toml` dosyasından yeniden oluşturulur. Yani bir tema dağıtıyorsanız, onu o dosyalar etrafında kurmayın.

Omarchy, temanın içinde kendi git deposu olup olmadığına bakarak iki türü birbirinden ayırır; `omarchy theme install` klonladığında geride bıraktığı şey budur.
