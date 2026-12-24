# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Appearance > Theme_ üzerinden seçim yapabilir veya `Super + Ctrl + T` ile doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu şekillendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ üzerinden elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` ile aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendi görsellerinizi eklemek için bkz. [arka planlar](40-backgrounds.md).

[Ek tema sayfasında](https://omarchy.org/themes/) daha da fazla tema bulabilir, hatta [kendi temanızı oluşturabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Setleri geçerli renklerinizle önizlemek için _Appearance > Cursors_ seçeneğini açın. **Kite** katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve piksel bir kum saatini Arcade simgeleriyle bir araya getirir. İkisi de tema değiştirdiğinizde renklerinizi takip eder. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Kendiniz kurduğunuz imleç temaları, bir paketten veya `~/.local/share/icons` içine, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti bir Git deposundan _Install > Style > Cursors_ altında veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Remove > Cursors_ veya `omarchy cursors remove <name>` kullanın. Etkin seti kaldırmak Adwaita'yı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamayı kapatın ve başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler temanızın renkleriyle çizilir, bu yüzden temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Appearance > Icons_ altında, her setin önizlemelerinden, tema seçtiğiniz şekilde seçtiğiniz bir simge setinden gelir:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir tarzda çizilir. Chrome, HEY veya YouTube gibi logosuyla bilinen uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge setleri kurma ve oluşturma

Başkasının yaptığı bir simge setini _Install > Style > Icons_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Remove > Icons_ altında tekrar kaldırabilirsiniz. _Update > Extra Icons_, kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisi) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Önyükleme ve giriş

Bilgisayar başladığında sürücü parolanızı soran ekran ve giriş ekranı da temayı takip eder. Tema her değiştirdiğinizde arka planını, metnini, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

![Üç temada sürücü parolası ekranı, her birinde o temanın renklerinde Omarchy logosu ve parola alanı](images/themes-login.webp)

### Temalar

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
