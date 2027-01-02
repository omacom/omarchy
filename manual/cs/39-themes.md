# Témata

Téma nastaví barvy a pozadí celého systému najednou. Omarchy přichází s třiceti krásnými tématy. Mezi nimi můžete přepínat přes _Vzhled > Téma > Vybrat_ v menu Omarchy (`Super + Space`) nebo skočit přímo do výběru tématu pomocí `Super + Ctrl + T`.

Každé téma upraví vzhled plochy, terminálu, Neovim, Monitoru aktivity (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) a celého prostředí Omarchy: horní lišty, menu, oznámení, vyskakovacích oken hlasitosti a jasu a zamykací obrazovky. U Obsidianu musíte téma Omarchy vybrat ručně přes _Vzhled > Témata_ uvnitř aplikace.

Témata mají sadu obrázků na pozadí, mezi kterými můžete přepínat pomocí `Super + Ctrl + W`. Jak si přidat vlastní, najdete v části [pozadí](40-backgrounds.md).

_Vintage Machines_ je samostatná karta skoro na konci. Stisknutím `Enter` ji otevřete a vyberete si z _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ a _Omarchy XP_, které promění celou plochu v jiný počítač, s vlastními ikonami, ukazateli, titulkovými pruhy, lištou, spořičem obrazovky a zamykací obrazovkou. `Escape` vás vrátí zpět.

Poslední karta, _More themes_, otevře témata vytvořená komunitou na [themes.omarchy.org](https://themes.omarchy.org). Pište pro vyhledávání a stisknutím `Enter` nainstalujete vybrané téma a přepnete na něj. _Vzhled > Téma > Aktualizovat_ získá jejich nejnovější verze. Můžete si také [vytvořit vlastní téma](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory > Vybrat_ a prohlédněte si sady v aktuálních barvách. **Kite**, výchozí sada, má složený ukazatel a točící se prstenec. **Arcade** spojuje stupňovité hrany a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ta střízlivá: klín bez ocasu, rovné hrany a ostré rohy všude, a prstenec z bloků pro čekání. Všechny tři při změně témat přebírají vaše barvy. Zvolte **Adwaita**, pokud se chcete vrátit ke standardnímu kurzoru.

Témata kurzorů, která si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Ponechávají si své vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z Git repozitáře nainstalujete pod _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Pokud ji chcete odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud některé okno stále zobrazuje předchozí ukazatel, aplikaci ukončete a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který jste už měli otevřený, může předchozí volbu předat svým potomkům.

### Ikony aplikací

Ikony ve spouštěči aplikací a docku jsou kreslené v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte odděleně od tématu pod _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejně jako si vybíráte téma:

- _Papercraft_ je výchozí: vše, co je nainstalované, nakreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si ponechávají svůj tvar a přebírají barvy tématu.
- _Arcade_ kreslí tytéž aplikace jako 8bitový pixel art, jako by to dělala stará herní konzole.
- _Cutout_ je kreslí jako výrazné ručně vystřižené tisky s papírovým okrajem. Je to sada, se kterou přichází _Bound_.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat pomocí _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a znovu ji odstranit pod _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ stáhne nejnovější verzi sad, které máte nainstalované.

Pokud si chcete vytvořit vlastní, umístěte ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor na aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` aplikace (její položky spouštěče):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se nakreslí v barvách tématu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy náhled nakreslí z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím bodem. Pokud chcete změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, a přihlašovací obrazovka se také řídí tématem. Pokaždé, když téma přepnete, převezmou jeho pozadí, text, akcentní a červené barvy a jeho vlastní obrázek místo loga Omarchy, pokud ho má, takže není potřeba vybírat žádné samostatné provedení odemykání. Téma může mít také obrázek pro obrazovku vypnutí. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku ponechává výchozí vzhled Omarchy bez ohledu na téma.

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
