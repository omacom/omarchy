# Motivy

Motiv nastavuje barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti třemi krásnými motivy. Můžete mezi nimi vybírat přes _Vzhled > Motiv > Vybrat_ v nabídce Omarchy (`Super + Space`) nebo přejít přímo k výběru motivu pomocí `Super + Ctrl + T`.

Každý motiv upravuje vzhled plochy, terminálu, Neovim, Monitoru aktivity (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) a celého prostředí Omarchy: horní lišty, nabídky, oznámení, vyskakovacích oken hlasitosti a jasu a zamykací obrazovky. V Obsidianu musíte motiv Omarchy vybrat ručně přes _Vzhled > Motivy_ přímo v aplikaci.

Motivy mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Viz [pozadí](40-backgrounds.md) pro přidání vlastních.

Poslední karta, _Další motivy_, otevře motivy vytvořené komunitou na [themes.omarchy.org](https://themes.omarchy.org). Začněte psát pro vyhledávání a stisknutím `Enter` nainstalujete vybraný motiv a přepnete na něj. _Vzhled > Motiv > Aktualizovat_ získá jejich nejnovější verze. Můžete si také [vytvořit vlastní motiv](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory > Vybrat_ a prohlédněte si sady ve vašich aktuálních barvách. **Kite**, výchozí, má skládaný ukazatel a otáčející se kroužek. **Arcade** spojuje stupňovité okraje a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ten střízlivý: klín bez ocasu, rovné okraje a ostré rohy všude a kroužek z bloků pro čekání. Všechny tři se přizpůsobí vašim barvám, když změníte motivy. Vyberte **Adwaita** pro návrat ke standardnímu kurzoru.

Motivy kurzorů, které si sami nainstalujete, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Ponechávají si vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Nainstalujte sadu z repozitáře Git pod _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Chcete-li některou odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud okno stále zobrazuje předchozí ukazatel, ukončete aplikaci a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým podprocesům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykreslené v barvách vašeho motivu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou vybíráte odděleně od motivu pod _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejně jako vybíráte motiv:

- _Papercraft_ je výchozí: vše, co je nainstalované, vykreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si ponechávají jeho tvar a přebírají barvy motivu.
- _Arcade_ vykresluje stejné aplikace jako 8bitovou pixelovou grafiku, jako by to udělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat pomocí _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a znovu ji odebrat pod _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní sadu, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` aplikace (její položce ve spouštěči):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se vykreslí v barvách motivu: napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}` tam, kam patří barva.
- Přidejte `preview.png`, aby se vaše sada zobrazila ve výběru. Bez něj Omarchy vykreslí náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím bodem. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, a přihlašovací obrazovka se také řídí motivem. Pokaždé, když přepnete motivy, převezmou jeho pozadí, barvy textu, zvýraznění a červené barvy a jeho vlastní obrázek místo loga Omarchy, pokud ho má, takže není třeba vybírat samostatný vzhled odemykání. Motiv může mít také obrázek pro obrazovku vypnutí. Na počítačích Mac s Apple Silicon si obrazovka hesla k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

![Obrazovka hesla k disku ve třech motivech, každá s logem Omarchy a polem pro heslo v barvách daného motivu](images/themes-login.webp)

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
