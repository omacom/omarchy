# Motivy

Motiv nastavuje barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti devíti krásnými motivy. Vybírat mezi nimi můžete přes _Vzhled > Motiv > Vybrat_ v nabídce Omarchy (`Super + Space`) nebo skočit rovnou do výběru motivu pomocí `Super + Ctrl + T`.

Každý motiv nastyluje plochu, terminál, Neovim, Activity Monitor (btop), váš prohlížeč (Chrome, Chromium, Edge nebo Brave) a celý shell Omarchy: horní lištu, nabídku, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Pro Obsidian musíte motiv Omarchy vybrat ručně přes _Vzhled > Motivy_ uvnitř aplikace.

Motivy mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Viz [pozadí](40-backgrounds.md), kde se dozvíte, jak přidat vlastní.

_Vintage Machines_ je samostatná karta skoro na konci. Stisknutím `Enter` ji otevřete a vyberete si z _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ a _Omac OS X_, které promění celou plochu v jiný počítač, s vlastními ikonami, ukazateli, titulkovými pruhy, lištou, spořičem obrazovky a zamykací obrazovkou. `Escape` vás vrátí zpět.

Poslední karta, _Další motivy_, otevře motivy vytvořené komunitou na [themes.omarchy.org](https://themes.omarchy.org). Pište pro vyhledávání a stisknutím `Enter` nainstalujete vybraný motiv a přepnete na něj. _Vzhled > Motiv > Aktualizovat_ získá jejich nejnovější verze. Můžete si také [vytvořit vlastní motiv](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory > Vybrat_ a prohlédněte si sady ve svých aktuálních barvách. **Kite**, výchozí sada, má složený ukazatel a točící se prstenec. **Arcade** kombinuje stupňovité okraje a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ta střízlivá: klín bez ocásku, rovné okraje a všude ostré rohy a prstenec z bloků pro čekání. Všechny tři se řídí vašimi barvami, když měníte motivy. Výběrem **Adwaita** se vrátíte ke standardnímu kurzoru.

Motivy kurzorů, které si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Zachovávají si své vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete pod _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Chcete-li některou odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud okno stále zobrazuje předchozí ukazatel, ukončete aplikaci a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým podřízeným procesům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v docku jsou kresleny v barvách vašeho motivu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou vybíráte odděleně od motivu pod _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejným způsobem, jakým vybíráte motiv:

- _Papercraft_ je výchozí: vše, co je nainstalováno, nakreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají svůj tvar a přebírají barvy motivu.
- _Arcade_ kreslí stejné aplikace jako 8bitové pixel art, jak by to udělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat pomocí _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a znovu ji odebrat pod _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní sadu, umístěte ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položky ve spouštěči):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se nakreslí v barvách motivu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy nakreslí náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobré místo, odkud začít. Chcete-li změnit jedinou ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá o heslo k disku, a přihlašovací obrazovka se také řídí motivem. Při každém přepnutí motivu převezmou jeho pozadí, text, zvýrazňující a červené barvy a jeho vlastní obrázek místo loga Omarchy, pokud nějaký má, takže není nutné vybírat samostatný design odemykání. Motiv může mít také obrázek pro obrazovku vypnutí. Na Macích s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

![Obrazovka s heslem k disku ve třech motivech, každá s logem Omarchy a polem pro heslo v barvách daného motivu](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_
