# Kendi Temanızı Oluşturmak

Bir tema, `~/.config/omarchy/themes` içinde bir klasördür. Kalbi, Omarchy'nin tema uyguladığı her uygulama için uyumlu yapılandırmalara dönüştürdüğü tek bir renk dosyasıdır: `colors.toml`. Temanız o klasörün içinde olduğu sürece tema seçim menüsünde yer alır.

Bir tema oluşturmanın üç yolu vardır:

- **Bir agent ile.** Agent panelinde _Harika bir şey yap > Tema_ seçeneğini seçin, uygulama başlatıcıdan Theme Studio'yu açın ya da `omarchy studio theme` komutunu çalıştırın ve bir görünümü, bir ruh halini ya da bir yeri tarif edin. Agent'ınız tema üzerinde çalışırken Theme Studio temayı bir masaüstü olarak çizer. Duvar kağıdını penceresiz görmek için masaüstüne tıklayın, dilediğiniz rengi ya da duvar kağıdını kendiniz değiştirin ve beğendiğinizde _Temayı uygula_ seçeneğine basın.
- **Elle.** Mevcut temalardan birini temel olarak kopyalayın (`/usr/share/omarchy/themes` klasörüne bakın), sonra da keyfinize göre ince ayar yapın.
- **Aether ile.** Birlikte gelen Aether uygulaması, renklerle oynayabileceğiniz ve arka planlar arayabileceğiniz hoş bir GUI kullanarak yeni bir tema oluşturmanızı sağlar. Onu `Super + Alt + Space` ile uygulamalar ızgarasından başlatın.

### `colors.toml` neyi temalandırır

İnce ayar yapmanız gereken ana dosya `colors.toml` dosyasıdır. Şunlar için yapılandırmalar üretmekte kullanılan renk kümesini tanımlar:

- Omarchy kabuğunun tamamı (üst çubuk, menü, bildirimler, OSD ve kilit ekranı) ve Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ve btop
- Chrome ve diğer Chromium tarayıcıları
- Neovim, Helix, VSCode ve Obsidian
- Qt uygulamaları, uygulama simgeleri, giriş yöntemi ve ekran paylaşımı seçicisi
- Klavye arka ışığı
- Birkaç yapay zekâ aracı (Claude, Pi, Hermes, T3 Code, Herdr)

### Açık mod

Açık mod teması yapıyorsanız, `colors.toml` dosyanızın en üstüne `mode = "light"` ayarını ekleyin. O zaman tüm uygulamalar için otomatik olarak açık modla eşleştirilir. (Temanızın köküne `light.mode` adlı boş bir dosya bırakmak da işe yarar.)

### Açılış ve giriş ekranları

Açılışta sürücü parolasını soran ekran ve giriş ekranı, Omarchy logosunu temanızın `background` rengi üzerinde `accent` rengiyle çizer; parola alanı `foreground` rengini, yanlış parola ise `red` rengini kullanır. Bunlar için ekstradan bir şey göndermenize gerek yoktur ve bir temanın `unlock.png` ya da `preview-unlock.png` dosyası kullanılmaz. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Omarchy'nin kapsamadığı uygulamaları temalandırmak

Yukarıdaki listede olmayan bir uygulama kullanıyorsanız, bir şablonla Omarchy'ye onu nasıl temalandıracağını kendiniz öğretebilirsiniz. `~/.config/omarchy/themed/` klasörüne, ürettiği yapılandırmanın adını artı `.tpl` uzantısını taşıyan bir dosya bırakın ve yapılandırmayı yer tutucular olarak `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` ile `{{ color15 }}` arası değerler ve paletin geri kalanıyla yazın. Temayı her değiştirdiğinizde dosya, o temanın renkleriyle yeniden üretilir.

O klasörde kopyalamanız için tamamen açıklamalı bir `alacritty.toml.tpl.sample` dosyası vardır. Kullanabileceğiniz her değişkeni, ayrıca renklerini `#` olmadan ya da ondalık RGB olarak isteyen uygulamalar için `_strip` ve `_rgb` değiştiricilerini listeler. Şablonlarınız Omarchy'nin kendi şablonlarına göre önceliklidir, dolayısıyla bunu yerleşik bir uygulamanın nasıl temalandırılacağını geçersiz kılmak için de kullanabilirsiniz.

### Temanızı dağıtmak

Temanızı paylaşmak için onu GitHub gibi herkese açık bir git sunucusuna koyun. İnsanlar daha sonra o URL ile Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Kur_ yolunu kullanarak temayı kurabilir.

Depoya `omarchy-[themename]-theme` adını verin; tema kurulduktan sonra tema seçim menüsünde doğru şekilde yalnızca `[themename]` olarak görünür. O `[themename]`, temanın dizin adı hâline gelir, bu yüzden onun için kurallar vardır:

- Bir harf, bir rakam ya da bir alt çizgi ile başlamalıdır.
- Geri kalanı harfler, rakamlar, `.`, `_`, `+` ve `-` içerebilir.
- Büyük harfler sizin için küçük harfe dönüştürülür.
- Boşluk, tırnak işareti ya da İngilizce olmayan bir karakter gibi diğer her şey kurulum sırasında reddedilir.

Yani `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ve `omarchy-c++-theme` temalarının hepsi sorunsuz kurulur.

Bir pull request göndererek temanızın [omarchy-site deposu](https://github.com/omacom-io/omarchy-site) üzerinden [ekstra temalar sayfasına](https://omarchy.org/themes/) eklenmesini sağlayabilirsiniz.

### Kurulu bir tema neleri içerebilir

Birinin temasını kurmak masaüstünüzün görünümünü değiştirmelidir, çalıştırdığı şeyi asla. Bu yüzden Omarchy iki tür temaya farklı davranır:

- **`~/.config/omarchy/themes` içinde kendiniz yazdığınız bir tema** dilediğiniz her şeyi içerebilir. Makine de dosya da sizindir ve Omarchy hepsini uygular.
- **`omarchy theme install` ile başkasının deposundan kurulan bir tema**, renk olan her şeyi korur ve makinenizde kod çalıştıracak bir avuç dosyayı kaybeder.

Kurulan bir temadan bırakılanlar ve nedenleri:

| Dosya | Neden bırakılıyor |
| --- | --- |
| Herhangi bir `.lua` dosyası | Bir temanın `hyprland.lua` dosyası, dizgi yöneticinizin girişte çalıştırdığı Lua kodudur |
| Terminal yapılandırmaları (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Bir terminal yapılandırması, terminalinizin başlattığı programı adlandırır |
| `vscode.json` | Kurulacak bir VSCode uzantısını adlandırır |

Diğer her şey, tema yazarının yazdığı gibi aynen çalışır: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, arka planlar ve önizlemelerin hepsi korunur. Yalnızca bırakılanlar makinenizde `colors.toml` dosyasından yeniden üretilir. Yani bir tema dağıtıyorsanız, temanızı bu dosyalar etrafında kurmayın.

Omarchy iki türü, temanın içinde kendi git deposu olup olmadığına bakarak ayırt eder; bu, `omarchy theme install` komutunun klonlama yaptığında geride bıraktığı şeydir.
