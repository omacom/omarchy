# Témata

Téma nastavuje barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti třemi krásnými tématy. Můžete mezi nimi vybírat přes _Vzhled > Téma > Vybrat_ v nabídce Omarchy (`Super + Space`) nebo přejít rovnou do výběru tématu pomocí `Super + Ctrl + T`.

Každé téma upravuje plochu, terminál, Neovim, Activity Monitor (btop), váš prohlížeč (Chrome, Chromium, Edge nebo Brave) a celé prostředí Omarchy: horní lištu, nabídku, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. V Obsidianu musíte téma Omarchy vybrat ručně přes _Vzhled > Témata_ uvnitř aplikace.

Témata mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Viz [pozadí](40-backgrounds.md), kde najdete, jak přidat vlastní.

Ještě více témat najdete na [stránce s dalšími tématy](https://omarchy.org/themes/) nebo si dokonce [vytvořte vlastní téma](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory > Vybrat_ a prohlédněte si sady ve svých aktuálních barvách. **Kite**, výchozí sada, má složený ukazatel a točící se prstenec. **Arcade** spojuje stupňovité okraje a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ta střízlivá: klín bez ocasu, rovné okraje a ostré rohy všude a prstenec z bloků pro čekání. Všechny tři se řídí vašimi barvami, když měníte témata. Vyberte **Adwaita**, chcete-li se vrátit ke standardnímu kurzoru.

Témata kurzorů, která si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Ponechávají si vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete pod _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Chcete-li některou odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud některé okno stále zobrazuje předchozí ukazatel, ukončete aplikaci a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým potomkům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou kresleny v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte odděleně od tématu pod _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejně jako si vybíráte téma:

- _Papercraft_ je výchozí: vše, co je nainstalováno, nakreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají svůj tvar a přebírají barvy tématu.
- _Arcade_ kreslí stejné aplikace jako 8bitový pixel art, jako by to udělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat pomocí _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a opět ji odebrat pod _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ načte nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní sadu, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položce spouštěče):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se kreslí v barvách tématu: napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}` tam, kam patří barva.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy nakreslí náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím místem. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spouštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, a přihlašovací obrazovka se také řídí tématem. Pokaždé, když přepnete témata, převezmou jeho pozadí, text, zvýrazňující a červené barvy a jeho vlastní obrázek místo loga Omarchy, pokud ho má, takže není třeba vybírat zvláštní vzhled odemykání. Téma může mít také obrázek pro obrazovku vypnutí. Na počítačích Apple Silicon Mac si obrazovka hesla k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

![Obrazovka hesla k disku ve třech tématech, každá s logem Omarchy a polem pro heslo v barvách daného tématu](images/themes-login.webp)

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
