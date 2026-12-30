# Témata

Téma nastaví barvy a pozadí celého systému najednou. Omarchy přichází se třiceti krásnými tématy. Můžete mezi nimi vybírat přes _Vzhled > Téma > Vybrat_ v menu Omarchy (`Super + Space`) nebo přejít rovnou do výběru témat pomocí `Super + Ctrl + T`.

Každé téma upraví vzhled plochy, terminálu, aplikace Neovim, Monitoru aktivity (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) a celého shellu Omarchy: horní lišty, menu, oznámení, vyskakovacích oken hlasitosti a jasu a zamykací obrazovky. V aplikaci Obsidian musíte téma Omarchy vybrat ručně přes _Vzhled > Témata_ uvnitř aplikace.

Témata mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Viz [pozadí](40-backgrounds.md), kde se dozvíte, jak přidat vlastní.

_Vintage Machines_ je samostatná karta skoro na konci. Stisknutím `Enter` ji otevřete a vyberete si z _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ a _Omac OS X_, které promění celou plochu v jiný počítač, s vlastními ikonami, ukazateli, titulkovými pruhy, lištou, spořičem obrazovky a zamykací obrazovkou. `Escape` vás vrátí zpět.

Poslední karta, _More themes_, otevře témata vytvořená komunitou na [themes.omarchy.org](https://themes.omarchy.org). Pište pro vyhledávání a stisknutím `Enter` nainstalujete vybrané téma a přepnete na něj. _Vzhled > Téma > Aktualizovat_ získá jejich nejnovější verze. Můžete si také [vytvořit vlastní téma](43-making-your-own-theme.md).

### Ukazatele myši

Otevřete _Vzhled > Kurzory > Vybrat_ a prohlédněte si sady ve svých aktuálních barvách. **Kite**, výchozí sada, má složený ukazatel a točící se prstenec. **Arcade** kombinuje stupňovité hrany a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ta střízlivá: klín bez ocasu, rovné hrany a ostré rohy všude a prstenec z bloků pro čekání. Všechny tři se přizpůsobí vašim barvám, když změníte téma. Výběrem **Adwaita** se vrátíte ke standardnímu kurzoru.

Témata kurzorů, která si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Zachovávají si vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z Git repozitáře nainstalujete přes _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Chcete-li některou odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud okno stále zobrazuje předchozí ukazatel, aplikaci ukončete a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým potomkům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou kresleny v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou vybíráte odděleně od tématu přes _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejně jako vybíráte téma:

- _Papercraft_ je výchozí: vše, co je nainstalováno, nakreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají svůj tvar a přebírají barvy tématu.
- _Arcade_ kreslí tytéž aplikace jako 8bitovou pixelovou grafiku, jako by to udělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat přes _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a znovu ji odebrat přes _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položce ve spouštěči):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se nakreslí v barvách tématu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy náhled nakreslí z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím bodem. Chcete-li změnit jedinou ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spouštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, i přihlašovací obrazovka se rovněž řídí tématem. Pokaždé, když téma přepnete, převezmou jeho pozadí, barvy textu, akcentu a červenou, a pokud má téma vlastní obrázek, použijí ho místo loga Omarchy, takže není potřeba vybírat žádné samostatné provedení odemykání. Téma může mít také obrázek pro obrazovku vypnutí. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

![Obrazovka pro heslo k disku ve třech tématech, každé s logem Omarchy a polem pro heslo v barvách daného tématu](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
