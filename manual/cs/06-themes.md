# Motivy

Omarchy přichází s dvaceti třemi krásnými motivy. Můžete mezi nimi vybírat přes _Vzhled > Motiv_ v Omarchy Menu (`Super + Space`), nebo skočit rovnou do výběru motivu pomocí `Super + Ctrl + T`.

Každý motiv nastyluje plochu, terminál, neovim, obrazovku aktivity (btop), váš prohlížeč (Chrome, Chromium, Edge nebo Brave) i celé prostředí Omarchy: horní lištu, menu, oznámení, OSD a zamykací obrazovku. (U Obsidianu musíte motiv Omarchy vybrat ručně přes _Vzhled > Motivy_ přímo v aplikaci).

Motivy mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`.

Ještě více motivů najdete na [stránce s dalšími motivy](https://omarchy.org/themes/), nebo si dokonce [vytvořte vlastní motiv](43-making-your-own-theme.md).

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

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykreslené v barvách vašeho motivu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte odděleně od motivu pod _Vzhled > Ikony_, z náhledů jednotlivých sad, stejně jako si vybíráte motiv:

- _Papercraft_ je výchozí: vše, co je nainstalované, vykreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovají svůj tvar a převezmou barvy motivu.
- _Arcade_ vykresluje stejné aplikace jako 8bitové pixelové umění, jako by to udělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat přes _Instalace > Styl > Ikony_ (nebo příkazem `omarchy icons install <git url>`) a znovu ji odebrat pod _Odebrat > Ikony_. _Aktualizace > Další ikony_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace. Soubor končící na `.svg` se zobrazí tak, jak je. Soubor končící na `.svg.tpl` se vykreslí v barvách motivu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`. Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím místem. Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru; bez něj Omarchy nakreslí náhled z vašich ikon. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k vašemu disku, i přihlašovací obrazovka se rovněž řídí motivem. Pokaždé, když motiv změníte, převezmou jeho pozadí, text, akcentní a červené barvy, takže není třeba vybírat žádné samostatné provedení odemykání. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.
