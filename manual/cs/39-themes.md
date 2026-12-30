# Motivy

Motiv nastavuje barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti osmi krásnými motivy. Vybrat si mezi nimi můžete přes _Vzhled > Motiv > Vybrat_ v nabídce Omarchy (`Super + Space`), nebo přejít rovnou do výběru motivu pomocí `Super + Ctrl + T`.

Každý motiv upravuje vzhled plochy, terminálu, Neovim, Activity Monitor (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) a celého prostředí Omarchy: horní lišty, nabídky, oznámení, vyskakovacích oken hlasitosti a jasu a zamykací obrazovky. Pro Obsidian musíte motiv Omarchy vybrat ručně přes _Appearance > Themes_ uvnitř aplikace.

Motivy mají sadu obrázků na pozadí, mezi kterými si můžete vybírat pomocí `Super + Ctrl + W`. Viz [pozadí](40-backgrounds.md), kde se dozvíte, jak přidat vlastní.

_Vintage Machines_ je samostatná karta blízko konce. Stiskněte `Enter`, abyste ji otevřeli a vybrali si z _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ a _Omac OS X_, které promění celou plochu v jiný počítač, s vlastními ikonami, ukazateli, titulkovými pruhy, lištou, spořičem obrazovky a zamykací obrazovkou. `Escape` vás vrátí zpět.

Poslední karta, _More themes_, otevírá motivy vytvořené komunitou na [themes.omarchy.org](https://themes.omarchy.org). Pište pro vyhledávání a stisknutím `Enter` nainstalujte vámi vybraný motiv a přepněte na něj. _Vzhled > Motiv > Aktualizovat_ získá jejich nejnovější verze. Můžete si také [vytvořit vlastní motiv](43-making-your-own-theme.md).

### Kurzor myši

Otevřete _Vzhled > Kurzory > Vybrat_, abyste si prohlédli náhled sad ve vašich aktuálních barvách. **Kite**, výchozí sada, má skládaný ukazatel a točící se kruh. **Arcade** spojuje stupňovité okraje a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ta střízlivá: klín bez ocasu, rovné okraje a ostré rohy v celém návrhu a kruh z bloků pro čekání. Všechny tři se při změně motivů přizpůsobí vašim barvám. Vyberte **Adwaita**, chcete-li se vrátit ke standardnímu kurzoru.

Motivy kurzoru, které si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Zachovávají si vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete pod _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Chcete-li nějakou odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud okno stále zobrazuje předchozí ukazatel, ukončete aplikaci a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým potomkům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou kresleny v barvách vašeho motivu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte odděleně od motivu pod _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejně jako si vybíráte motiv:

- _Papercraft_ je výchozí: vše, co je nainstalováno, je nakresleno v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají jeho tvar a přebírají barvy motivu.
- _Arcade_ kreslí tytéž aplikace jako 8bitové pixel art, jako by to dělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat pomocí _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a opět ji odebrat pod _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` aplikace (její položce ve spouštěči):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se kreslí v barvách motivu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy nakreslí náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým místem, odkud začít. Chcete-li změnit jedinou ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k vašemu disku, a přihlašovací obrazovka se také řídí motivem. Pokaždé, když přepnete motivy, převezmou jeho pozadí, text, akcentní a červené barvy a jeho vlastní obrázek místo loga Omarchy, pokud nějaký má, takže není potřeba vybírat žádný samostatný design odemykání. Motiv může mít také obrázek pro obrazovku vypnutí. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

![Obrazovka s heslem k disku ve třech motivech, pokaždé s logem Omarchy a polem pro heslo v barvách daného motivu](images/themes-login.webp)

### Motivy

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
