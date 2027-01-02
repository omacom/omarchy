# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy otuz güzel temayla gelir. Omarchy menüsünde (`Super + Space`) _Appearance > Theme > Choose_ yoluyla aralarında seçim yapabilir ya da `Super + Ctrl + T` kullanarak doğrudan tema seçicisine gidebilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve Omarchy kabuğunun tamamını biçimlendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ yoluyla elle seçmeniz gerekir.

Temaların bir dizi arka plan görseli vardır; `Super + Ctrl + W` kullanarak aralarında seçim yapabilirsiniz. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

_Vintage Machines_, sonlara doğru kendi kartına sahiptir. Açmak için `Enter` tuşuna basın ve tüm masaüstünü kendi simgeleri, işaretçileri, başlık çubukları, çubuğu, ekran koruyucusu ve kilit ekranıyla başka bir bilgisayara dönüştüren _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ ve _Omarchy XP_ arasından seçim yapın. `Escape` geri döner.

Son kart olan _More themes_, topluluğun [themes.omarchy.org](https://themes.omarchy.org) adresinde yaptığı temaları açar. Aramak için yazın ve seçtiğinizi kurup ona geçmek için `Enter` tuşuna basın. _Appearance > Theme > Update_ en yeni sürümlerini getirir. Ayrıca [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Setleri mevcut renklerinizle önizlemek için _Appearance > Cursors > Choose_ yolunu açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve pikselli bir kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bloklardan oluşan bir halka. Üçü de tema değiştirdiğinizde renklerinizi izler. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Bir paketten ya da `~/.local/share/icons` içine kendiniz kurduğunuz imleç temaları, kendi önizlemeleriyle aynı seçicide görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir Git deposundan set kurmak için _Appearance > Cursors > Install_ yolunu ya da `omarchy cursors install <git-url>` komutunu kullanın. Birini kaldırmak için _Appearance > Cursors > Remove_ yolunu ya da `omarchy cursors remove <name>` komutunu kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamadan çıkın ve başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bir simge setinden gelirler; bu seti temadan ayrı olarak, bir tema seçtiğiniz gibi her setin önizlemelerinden _Appearance > Icons > Choose_ altında seçersiniz:

- _Papercraft_ varsayılandır: kurulu gelen her şey tek bir tarzda çizilir. Chrome, HEY ya da YouTube gibi logosuyla bilinen uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_, aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Cutout_ onları kâğıt kenarlı, cesur ve elle kesilmiş baskılar olarak çizer. _Bound_ ile birlikte gelen set budur.
- _Original_ her uygulamayı yapanın verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başkasının yaptığı bir simge setini _Appearance > Icons > Install_ ile (ya da `omarchy icons install <git url>` ile) kurabilir ve _Appearance > Icons > Remove_ altında yeniden kaldırabilirsiniz. _Appearance > Icons > Update_, kurduğunuz setlerin en yeni sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine koyun; uygulama başına bir dosya ve dosya adı, uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırından alınır:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin geleceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ya da `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy, simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve giriş

Bilgisayar başladığında sürücü parolanızı soran ekran ve giriş ekranı da temayı izler. Tema her değiştirdiğinizde, arka planını, metnini, vurgu ve kırmızı renklerini ve varsa Omarchy logosu yerine kendi resmini alırlar; bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir resmi olabilir. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

![Her birinde Omarchy logosu ve parola alanı o temanın renklerinde olan, üç temadaki sürücü parolası ekranı](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
