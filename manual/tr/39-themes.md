# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde ayarlar. Omarchy, yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Seç_ üzerinden seçim yapabilir veya `Super + Ctrl + T` ile doğrudan tema seçiciye geçebilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu şekillendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Görünüm > Temalar_ üzerinden elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` ile aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendi görsellerinizi eklemek için bkz. [arka planlar](40-backgrounds.md).

Daha da fazla temayı [ekstra temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Kümeleri geçerli renklerinizle önizlemek için _Görünüm > İmleçler > Seç_ seçeneğini açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve piksel kum saatini Arcade simgeleriyle eşleştirir. İkisi de tema değiştirdiğinizde renklerinizi izler. Standart imlece dönmek için **Adwaita** öğesini seçin.

Kendiniz kurduğunuz imleç temaları, bir paketten veya `~/.local/share/icons` içine, kendi önizlemeleriyle aynı seçicide görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir kümeyi bir Git deposundan _Görünüm > İmleçler > Kur_ üzerinden veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Görünüm > İmleçler > Kaldır_ seçeneğini veya `omarchy cursors remove <name>` komutunu kullanın. Etkin kümeyi kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa, uygulamayı başlatıcıdan kapatıp yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları, başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler temanızın renkleriyle çizilir, bu yüzden temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Görünüm > Simgeler > Seç_ altında, her kümenin önizlemelerinden, tema seçtiğiniz şekilde seçtiğiniz bir simge kümesinden gelir:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir tarzda çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla bilinen uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları 8-bit piksel sanatı olarak, eski bir oyun konsolunun yapacağı gibi çizer.
- _Original_ her uygulamayı, üreticisinin verdiği simgeyle gösterir.

#### Simge kümelerini kurma ve yapma

Başkasının yaptığı bir simge kümesini _Görünüm > Simgeler > Kur_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Görünüm > Simgeler > Kaldır_ altında tekrar kaldırabilirsiniz. _Görünüm > Simgeler > Güncelle_, kurduğunuz kümelerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Kümenizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan, Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan küme, başlamak için iyi bir yerdir. Varsayılan kümenin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Önyükleme ve oturum açma

Bilgisayar başladığında sürücü parolanızı soran ekran ve oturum açma ekranı da temayı izler. Tema her değiştirdiğinizde, arka planını, metnini, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
