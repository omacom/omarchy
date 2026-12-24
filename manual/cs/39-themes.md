# Témata

Téma nastaví barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti třemi krásnými tématy. Můžete mezi nimi vybírat přes _Appearance > Theme_ v menu Omarchy (`Super + Space`) nebo skočit přímo do výběru tématu pomocí `Super + Ctrl + T`.

Každé téma styluje plochu, terminál, Neovim, Activity Monitor (btop), váš prohlížeč (Chrome, Chromium, Edge nebo Brave) a celé prostředí Omarchy: horní lištu, menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Pro Obsidian musíte téma Omarchy vybrat ručně přes _Appearance > Themes_ uvnitř aplikace.

Témata mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Přidání vlastních najdete v části [pozadí](40-backgrounds.md).

Ještě více témat najdete na [stránce s dalšími tématy](https://omarchy.org/themes/) nebo si dokonce [vytvořte vlastní téma](43-making-your-own-theme.md).

### Ikony aplikací

Ikony ve spouštěči aplikací a v docku jsou vykreslené v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou vybíráte odděleně od tématu v části _Appearance > Icons_, z náhledů jednotlivých sad, stejně jako vybíráte téma:

- _Papercraft_ je výchozí: vše, co je nainstalované, vykreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají svůj tvar a přebírají barvy tématu.
- _Arcade_ vykresluje stejné aplikace jako 8bitovou pixel art grafiku, jako by to dělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat přes _Install > Style > Icons_ (nebo `omarchy icons install <git url>`) a znovu ji odebrat v části _Remove > Icons_. _Update > Extra Icons_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položce spouštěče):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se vykreslí v barvách tématu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy vytvoří náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým místem, odkud začít. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, a přihlašovací obrazovka se tématu přizpůsobí také. Při každé změně tématu převezmou jeho pozadí, barvy textu, akcentu a červenou, takže nemusíte vybírat žádný samostatný design odemykání. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

![Obrazovka s heslem k disku ve třech tématech, každá s logem Omarchy a polem pro heslo v barvách daného tématu](images/themes-login.webp)

### Témata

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
