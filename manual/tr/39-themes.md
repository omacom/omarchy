# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki _Appearance > Theme > Choose_ üzerinden seçim yapabilirsiniz (`Super + Space`) ya da `Super + Ctrl + T` kullanarak doğrudan tema seçicisine atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu biçimlendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ üzerinden elle seçmeniz gerekir.

Temaların bir dizi arka plan resmi vardır ve `Super + Ctrl + W` kullanarak bunlar arasında seçim yapabilirsiniz. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

Daha da fazla temayı [ek temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Mevcut renklerinizdeki setleri önizlemek için _Appearance > Cursors > Choose_ seçeneğini açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve piksel bir kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bir blok halkası. Üçü de tema değiştirdiğinizde renklerinizi takip eder. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Bir paketten veya `~/.local/share/icons` içine kendiniz kurduğunuz imleç temaları, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti bir Git deposundan _Appearance > Cursors > Install_ altında veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Appearance > Cursors > Remove_ seçeneğini veya `omarchy cursors remove <name>` komutunu kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamayı kapatın ve başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bunlar bir simge setinden gelir ve bu seti temadan ayrı olarak _Appearance > Icons > Choose_ altında, her setin önizlemelerinden, tema seçtiğiniz şekilde seçersiniz:

- _Papercraft_ varsayılandır: kurulu gelen her şey tek bir tarzda çizilir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başka birinin yaptığı bir simge setini _Appearance > Icons > Install_ ile (veya `omarchy icons install <git url>` ile) kurabilir ve _Appearance > Icons > Remove_ altında tekrar kaldırabilirsiniz. _Appearance > Icons > Update_ kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasındaki (başlatıcı girdisindeki) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin geleceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve giriş

Bilgisayar başladığında sürücü parolanızı isteyen ekran ve giriş ekranı da temayı takip eder. Temayı her değiştirdiğinizde bunlar temanın arka planını, metin, vurgu ve kırmızı renklerini ve varsa Omarchy logosu yerine kendi resmini alır, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir resmi olabilir. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

![Üç temada sürücü parolası ekranı, her birinde Omarchy logosu ve parola alanı o temanın renklerinde](images/themes-login.webp)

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
