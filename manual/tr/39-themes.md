# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy, yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Appearance > Theme > Choose_ üzerinden seçim yapabilir veya `Super + Ctrl + T` kullanarak doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ı (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu şekillendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ üzerinden elle seçmeniz gerekir.

Temaların bir dizi arka plan görseli vardır; bunlar arasında `Super + Ctrl + W` kullanarak seçim yapabilirsiniz. Kendi görsellerinizi eklemek için [arka planlar](40-backgrounds.md) sayfasına bakın.

Son kart olan _More themes_, topluluğun [themes.omarchy.org](https://themes.omarchy.org) üzerinde yaptığı temaları açar. Aramak için yazın ve seçtiğiniz temayı kurup ona geçmek için `Enter` tuşuna basın. _Appearance > Theme > Update_, bunların en yeni sürümlerini getirir. Ayrıca [kendi temanızı da yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Mevcut renklerinizdeki setleri önizlemek için _Appearance > Cursors > Choose_ seçeneğini açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve piksel kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bloklardan oluşan bir halka. Üçü de tema değiştirdiğinizde renklerinizi takip eder. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Kendiniz kurduğunuz imleç temaları, bir paketten veya `~/.local/share/icons` içine, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti Git deposundan _Appearance > Cursors > Install_ altında veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Appearance > Cursors > Remove_ seçeneğini veya `omarchy cursors remove <name>` komutunu kullanın. Aktif seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi anında değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamadan çıkın ve onu başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları, başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler, temanızın renklerinde çizilir; bu yüzden temayla birlikte değişirler. Bunlar bir simge setinden gelir; bunu temadan ayrı olarak, her setin önizlemelerinden, tema seçtiğiniz gibi _Appearance > Icons > Choose_ altında seçersiniz:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir tarzda çizilir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_, aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_, her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başka birinin yaptığı bir simge setini _Appearance > Icons > Install_ ile (veya `omarchy icons install <git url>` ile) kurabilir ve _Appearance > Icons > Remove_ altında tekrar kaldırabilirsiniz. _Appearance > Icons > Update_, kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy, simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve oturum açma

Bilgisayar başladığında sürücü parolanızı soran ekran ve oturum açma ekranı da temayı takip eder. Her tema değiştirdiğinizde, bunlar temanın arka planını, metin, vurgu ve kırmızı renklerini ve varsa Omarchy logosunun yerine kendi görselini alır; bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir görseli olabilir. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

![Üç temada sürücü parolası ekranı; her birinde Omarchy logosu ve parola alanı o temanın renklerinde](images/themes-login.webp)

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
