# Témata

Téma nastaví barvy a pozadí celého systému najednou. Omarchy obsahuje dvacet tři krásných témat. Můžete mezi nimi vybírat přes _Vzhled > Téma_ v nabídce Omarchy (`Super + Space`) nebo přejít přímo do výběru témat pomocí `Super + Ctrl + T`.

Každé téma upraví plochu, terminál, Neovim, Activity Monitor (btop), váš prohlížeč (Chrome, Chromium, Edge nebo Brave) a celé prostředí Omarchy: horní lištu, nabídku, oznámení, vyskakovací okna hlasitosti a jasu i zamykací obrazovku. V aplikaci Obsidian musíte téma Omarchy vybrat ručně přes _Vzhled > Témata_ přímo v aplikaci.

Témata mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Přidání vlastních popisuje [pozadí](40-backgrounds.md).

Ještě více témat najdete na [stránce s dalšími tématy](https://omarchy.org/themes/) a můžete si dokonce [vytvořit vlastní téma](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory_ a prohlédněte si sady ve svých aktuálních barvách. **Kite** má skládaný ukazatel a rotující kroužek. **Arcade** kombinuje stupňovité okraje a pixelové přesýpací hodiny s ikonami Arcade. Obě sady se při změně tématu přizpůsobí vašim barvám. Výběrem **Adwaita** se vrátíte ke standardnímu kurzoru.

Témata kurzorů, která si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Ponechávají si vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete přes _Instalovat > Styl > Kurzory_ nebo příkazem `omarchy cursors install <git-url>`. K odstranění použijte _Odebrat > Kurzory_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Adwaita.

Ukazatel na ploše se změní okamžitě. Pokud okno stále zobrazuje předchozí ukazatel, aplikaci ukončete a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým dceřiným procesům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykreslené v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou vybíráte odděleně od tématu přes _Vzhled > Ikony_ z náhledů jednotlivých sad, stejně jako vybíráte téma:

- _Papercraft_ je výchozí: vše, co je nainstalované, vykreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovají jeho tvar a převezmou barvy tématu.
- _Arcade_ vykresluje stejné aplikace jako 8bitovou pixelovou grafiku, jako by to dělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat přes _Instalovat > Styl > Ikony_ (nebo `omarchy icons install <git url>`) a znovu ji odebrat přes _Odebrat > Ikony_. _Aktualizovat > Další ikony_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položky ve spouštěči):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se vykreslí v barvách tématu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazila ve výběru. Bez něj Omarchy vytvoří náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím bodem. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, i přihlašovací obrazovka se také řídí tématem. Při každé změně tématu převezmou jeho pozadí, text, akcentní a červenou barvu, takže není třeba vybírat samostatný vzhled odemykání. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

![Obrazovka pro heslo k disku ve třech tématech, každá s logem Omarchy a polem pro heslo v barvách daného tématu](images/themes-login.webp)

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
