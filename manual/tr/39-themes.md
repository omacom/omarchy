# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy yirmi sekiz güzel temayla birlikte gelir. Omarchy menüsünde (`Super + Space`) _Görünüm > Tema > Seç_ yoluyla bunlar arasında seçim yapabilir ya da `Super + Ctrl + T` kullanarak doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu biçimlendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için, uygulama içindeki _Görünüm > Temalar_ yoluyla Omarchy temasını elle seçmeniz gerekir.

Temaların bir dizi arka plan görseli vardır; `Super + Ctrl + W` kullanarak bunlar arasında seçim yapabilirsiniz. Kendi görsellerinizi eklemek için [arka planlar](40-backgrounds.md) sayfasına bakın.

_Vintage Machines_, sona yakın kendine ait bir karttır. Açmak için `Enter` tuşuna basın ve tüm masaüstünü kendi simgeleri, işaretçileri, başlık çubukları, çubuğu ve ekran koruyucusuyla başka bir bilgisayara dönüştüren _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ve _Omac OS X_ arasından seçim yapın. `Escape` geri döner.

Son kart olan _More themes_, [themes.omarchy.org](https://themes.omarchy.org) adresinde topluluğun yaptığı temaları açar. Aramak için yazın ve seçtiğinizi kurup ona geçmek için `Enter` tuşuna basın. _Görünüm > Tema > Güncelle_ bunların en yeni sürümlerini getirir. Ayrıca [kendi temanızı da yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Mevcut renklerinizde kümeleri önizlemek için _Görünüm > İmleçler > Seç_ yolunu açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve bir piksel kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bloklardan oluşan bir halka. Üçü de tema değiştirdiğinizde renklerinizi izler. Standart imlece dönmek için **Adwaita** öğesini seçin.

Kendiniz kurduğunuz imleç temaları, bir paketten ya da `~/.local/share/icons` içine, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir kümeyi bir Git deposundan _Görünüm > İmleçler > Kur_ altında ya da `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Görünüm > İmleçler > Kaldır_ yolunu ya da `omarchy cursors remove <name>` komutunu kullanın. Etkin kümeyi kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamayı kapatıp başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler temanızın renkleriyle çizilir, bu yüzden temayla birlikte değişirler. Bunlar bir simge kümesinden gelir; bunu temadan ayrı olarak _Görünüm > Simgeler > Seç_ altında, bir tema seçtiğiniz gibi her kümenin önizlemelerinden seçersiniz:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir üslupta çizilir. Chrome, HEY ya da YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları 8-bit piksel sanatı olarak, eski bir oyun konsolunun yapacağı gibi çizer.
- _Original_ her uygulamayı, yapımcısının verdiği simgeyle gösterir.

#### Simge kümelerini kurma ve yapma

Başkasının yaptığı bir simge kümesini _Görünüm > Simgeler > Kur_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Görünüm > Simgeler > Kaldır_ altında yeniden kaldırabilirsiniz. _Görünüm > Simgeler > Güncelle_, kurduğunuz kümelerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisi) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Kümenizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy, simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan küme, başlamak için iyi bir yerdir. Varsayılan kümenin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve oturum açma

Bilgisayar başladığında sürücü parolanızı soran ekran ve oturum açma ekranı da temayı izler. Tema her değiştirdiğinizde bunlar onun arka planını, metnini, vurgu ve kırmızı renklerini ve varsa Omarchy logosunun yerinde onun kendi resmini alır; bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir resmi olabilir. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

![Sürücü parolası ekranı üç temada, her birinde Omarchy logosu ve parola alanı o temanın renklerinde](images/themes-login.webp)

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
