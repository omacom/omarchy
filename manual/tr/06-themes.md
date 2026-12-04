# Temalar

Omarchy yirmi üç güzel temayla birlikte gelir. Aralarında Omarchy Menüsündeki (`Super + Space`) _Görünüm > Tema_ üzerinden seçim yapabilir ya da `Super + Ctrl + T` kullanarak doğrudan tema seçicisine atlayabilirsiniz.

Her tema masaüstünü, terminali, neovim'i, etkinlik ekranını (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu stillendirir: üst çubuk, menü, bildirimler, OSD ve kilit ekranı. (Obsidian için, Omarchy temasını uygulama içindeki _Görünüm > Temalar_ üzerinden elle seçmeniz gerekir).

Temaların bir dizi arka plan görseli vardır; bunlar arasında `Super + Ctrl + W` kullanarak seçim yapabilirsiniz.

Daha da fazla temayı [ekstra temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler temanızın renkleriyle çizilir, böylece temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Görünüm > Simgeler_ altında, her kümenin önizlemelerinden, tema seçtiğinizle aynı şekilde seçtiğiniz bir simge kümesinden gelir:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir stilde çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla bilinen uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları 8-bit piksel sanatı olarak çizer, eski bir oyun konsolunun yapacağı gibi.
- _Original_ her uygulamayı yapımcısının ona verdiği simgeyle gösterir.

Başkasının yaptığı bir simge kümesini _Kur > Stil > Simgeler_ ile (veya `omarchy icons install <git url>` ile) kurabilir ve _Kaldır > Simgeler_ altında tekrar kaldırabilirsiniz. _Güncelle > Ekstra Simgeler_, kurduğunuz kümelerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının `Icon=` satırına göre adlandırarak koyun. `.svg` ile biten bir dosya olduğu gibi gösterilir. `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın. `/usr/share/omarchy/icons/papercraft/` içindeki varsayılan küme başlamak için iyi bir yerdir. Kümenizi seçicide göstermek için bir `preview.png` ekleyin; onsuz, Omarchy simgelerinizden bir önizleme çizer. Varsayılan kümenin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Önyükleme ve oturum açma

Bilgisayar başladığında sürücü parolanızı soran ekran ve oturum açma ekranı da temayı takip eder. Temayı her değiştirdiğinizde, onun arka plan, metin, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.
