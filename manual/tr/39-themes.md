# Temalar

Bir tema, tüm sistemin renklerini ve arka planını aynı anda ayarlar. Omarchy otuz güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Seç_ yoluyla seçim yapabilir ya da `Super + Ctrl + T` ile doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu stillendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için, Omarchy temasını uygulama içindeki _Görünüm > Temalar_ yoluyla elle seçmelisiniz.

Temaların, `Super + Ctrl + W` kullanarak aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendinizinkileri eklemek için [arka planlar](40-backgrounds.md) sayfasına bakın.

_Vintage Machines_ sona yakın, kendine ait bir karttır. Açmak için `Enter` tuşuna basın ve tüm masaüstünü kendi simgeleri, işaretçileri, başlık çubukları, çubuğu, ekran koruyucusu ve kilit ekranıyla başka bir bilgisayara dönüştüren _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ve _Omac OS X_ arasından seçim yapın. `Escape` geri gider.

Son kart olan _More themes_, [themes.omarchy.org](https://themes.omarchy.org) adresindeki, topluluk tarafından yapılan temaları açar. Aramak için yazın, seçtiğinizi kurup ona geçmek için `Enter` tuşuna basın. _Görünüm > Tema > Güncelle_ en yeni sürümlerini alır. Ayrıca [kendi temanızı da yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Setleri mevcut renklerinizde önizlemek için _Görünüm > İmleçler > Seç_ yolunu açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, kademeli kenarları ve piksel bir kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve beklemek için bloklardan oluşan bir halka. Üçü de siz tema değiştirdiğinizde renklerinizi izler. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Bir paketten ya da `~/.local/share/icons` içine kendiniz kurduğunuz imleç temaları, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti bir Git deposundan _Görünüm > İmleçler > Kur_ yoluyla ya da `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Görünüm > İmleçler > Kaldır_ yolunu ya da `omarchy cursors remove <name>` komutunu kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa, uygulamayı kapatıp başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları, başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi kendi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler, temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bunlar, _Görünüm > Simgeler > Seç_ altında, her setin önizlemelerinden, tema seçtiğiniz gibi, temadan ayrı olarak seçtiğiniz bir simge setinden gelir:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir stilde çizilmiştir. Chrome, HEY ya da YouTube gibi logosuyla tanınan uygulamalar, şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları, eski bir oyun konsolunun yapacağı gibi, 8 bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı, yapımcısının verdiği simgeyle gösterir.

#### Simge setleri kurmak ve yapmak

Başkası tarafından yapılmış bir simge setini _Görünüm > Simgeler > Kur_ yoluyla (ya da `omarchy icons install <git url>` ile) kurabilir ve _Görünüm > Simgeler > Kaldır_ altında yeniden kaldırabilirsiniz. _Görünüm > Simgeler > Güncelle_, kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için, simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya, temanın renklerinde çizilir: bir rengin geleceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ya da `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan, Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için, kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve oturum açma

Bilgisayar başladığında sürücü parolanızı isteyen ekran ve oturum açma ekranı da temayı izler. Tema değiştirdiğiniz her seferde, bunlar temanın arka planını, metnini, vurgu ve kırmızı renklerini ve varsa Omarchy logosunun yerine kendi resmini alır, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir resmi olabilir. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
