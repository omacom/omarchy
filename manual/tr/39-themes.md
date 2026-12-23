# Temalar

Bir tema, tüm sistemin renklerini ve arka planını aynı anda belirler. Omarchy yirmi üç güzel temayla gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Appearance > Theme_ üzerinden seçim yapabilir veya `Super + Ctrl + T` ile doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve Omarchy kabuğunun tamamını biçimlendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ üzerinden elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` ile aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

Daha da fazla temayı [ek temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler temanızın renkleriyle çizilir, bu yüzden temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Appearance > Icons_ altında, her kümenin önizlemelerinden, tema seçtiğiniz gibi seçtiğiniz bir simge kümesinden gelir:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir üslupla çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge kümelerini kurma ve yapma

Başkasının yaptığı bir simge kümesini _Install > Style > Icons_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Remove > Icons_ altında tekrar kaldırabilirsiniz. _Update > Extra Icons_, kurduğunuz kümelerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasındaki (başlatıcı girdisindeki) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Kümenizi seçicide göstermek için bir `preview.png` ekleyin. Bir tane yoksa, Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan küme, başlamak için iyi bir yerdir. Varsayılan kümenin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve giriş

Bilgisayar başladığında sürücü parolanızı isteyen ekran ve giriş ekranı da temayı takip eder. Temayı her değiştirdiğinizde, onun arka planını, metin, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
