# Motivy

Motiv nastaví barvy a pozadí celého systému naráz. Omarchy obsahuje dvacet tři krásných motivů. Mezi nimi můžete vybírat přes _Vzhled > Motiv > Vybrat_ v nabídce Omarchy (`Super + Space`), nebo přejít rovnou do výběru motivu pomocí `Super + Ctrl + T`.

Každý motiv upraví vzhled plochy, terminálu, Neovim, Activity Monitor (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) i celého prostředí Omarchy: horní lišty, nabídky, oznámení, vyskakovacích oken hlasitosti a jasu a zamykací obrazovky. V Obsidian musíte motiv Omarchy vybrat ručně přes _Vzhled > Motivy_ přímo v aplikaci.

Motivy mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Jak přidat vlastní, najdete v části [pozadí](40-backgrounds.md).

Ještě více motivů najdete na [stránce s dalšími motivy](https://omarchy.org/themes/), nebo si dokonce [vytvořte vlastní motiv](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory > Vybrat_ a prohlédněte si sady ve svých aktuálních barvách. **Kite**, výchozí sada, má skládaný ukazatel a točící se kroužek. **Arcade** spojuje stupňovité hrany a pixelové přesýpací hodiny s ikonami Arcade. **Monolith** je ta střízlivá: klín bez ocasu, rovné hrany a ostré rohy všude a kroužek z kostek při čekání. Všechny tři se při změně motivu přizpůsobí vašim barvám. Chcete-li se vrátit ke standardnímu kurzoru, vyberte **Adwaita**.

Motivy kurzorů, které si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném výběru s vlastním náhledem. Zachovávají si vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete přes _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. Chcete-li některou odebrat, použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se vrátí Kite.

Ukazatel na ploše se změní okamžitě. Pokud okno stále zobrazuje předchozí ukazatel, aplikaci ukončete a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který jste už měli otevřený, může předchozí volbu předat svým potomkům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykreslené v barvách vašeho motivu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte odděleně od motivu přes _Vzhled > Ikony > Vybrat_, z náhledů jednotlivých sad, stejně jako si vybíráte motiv:

- _Papercraft_ je výchozí: vše, co je nainstalované, vykreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají svůj tvar a přebírají barvy motivu.
- _Arcade_ vykresluje stejné aplikace jako 8bitový pixel art, jako by to dělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, nainstalujete přes _Vzhled > Ikony > Instalovat_ (nebo `omarchy icons install <git url>`) a opět ji odeberete přes _Vzhled > Ikony > Odebrat_. _Vzhled > Ikony > Aktualizovat_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položce ve spouštěči):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se vykreslí v barvách motivu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy vykreslí náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím bodem. Chcete-li změnit jedinou ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spouštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k disku, i přihlašovací obrazovka se také řídí motivem. Při každé změně motivu převezmou jeho pozadí, text, zvýrazňující a červené barvy, takže není potřeba vybírat žádné samostatné provedení odemykání. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

![Obrazovka pro heslo k disku ve třech motivech, v každém s logem Omarchy a polem pro heslo v barvách daného motivu](images/themes-login.webp)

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
