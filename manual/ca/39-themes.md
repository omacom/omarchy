# Temes

Un tema defineix els colors i el fons de tot el sistema d'una sola vegada. Omarchy inclou trenta temes preciosos. Pots triar entre ells a través d'_Aparença > Tema > Tria_ al menú d'Omarchy (`Super + Space`) o saltar directament al selector de temes amb `Super + Ctrl + T`.

Cada tema aplica el seu estil a l'escriptori, el terminal, Neovim, el Monitor d'activitat (btop), el teu navegador (Chrome, Chromium, Edge o Brave) i a tota la interfície d'Omarchy: la barra superior, el menú, les notificacions, les finestres emergents de volum i brillantor i la pantalla de bloqueig. Per a Obsidian, has de seleccionar manualment el tema d'Omarchy a través d'_Aparença > Temes_ dins de l'aplicació.

Els temes tenen un conjunt d'imatges de fons entre les quals pots triar amb `Super + Ctrl + W`. Consulta [fons de pantalla](40-backgrounds.md) per afegir-ne de teves.

_Vintage Machines_ és una targeta pròpia prop del final. Prem `Enter` per obrir-la i triar entre _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ i _Omarchy XP_, que converteixen tot l'escriptori en un altre ordinador, amb les seves pròpies icones, punters, barres de títol, barra, estalvi de pantalla i pantalla de bloqueig. `Escape` torna enrere.

L'última targeta, _Més temes_, obre els temes creats per la comunitat a [themes.omarchy.org](https://themes.omarchy.org). Escriu per cercar i prem `Enter` per instal·lar el que hagis triat i canviar-hi. _Aparença > Tema > Actualitza_ n'obté les versions més noves. També pots [fer el teu propi tema](43-making-your-own-theme.md).

### Cursors del ratolí

Obre _Aparença > Cursors > Tria_ per previsualitzar els conjunts amb els teus colors actuals. **Kite**, el predeterminat, té un punter plegat i un anell que gira. **Arcade** combina vores esglaonades i un rellotge de sorra de píxels amb les icones Arcade. **Monolith** és el sobri: una falca sense cua, vores rectes i cantonades dures per tot arreu, i un anell de blocs per a l'espera. Tots tres segueixen els teus colors quan canvies de tema. Tria **Adwaita** per tornar al cursor estàndard.

Els temes de cursor que instal·les tu mateix, des d'un paquet o a `~/.local/share/icons`, apareixen al mateix selector amb la seva pròpia previsualització. Mantenen els seus propis colors.

També pots executar `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instal·la un conjunt des d'un repositori Git a _Aparença > Cursors > Instal·la_ o amb `omarchy cursors install <git-url>`. Per eliminar-ne un, fes servir _Aparença > Cursors > Elimina_ o `omarchy cursors remove <name>`. Si elimines el conjunt actiu, torna Kite.

El punter de l'escriptori canvia immediatament. Si una finestra encara mostra el punter anterior, surt de l'aplicació i torna-la a obrir des del llançador. Les aplicacions Qt, Electron, XWayland i Flatpak poden conservar el cursor que van carregar en iniciar-se. Un terminal que ja tenies obert pot passar la tria anterior als seus fills.

### Icones de les aplicacions

Les icones del llançador d'aplicacions i del dock es dibuixen amb els colors del teu tema, de manera que canvien amb ell. Provenen d'un conjunt d'icones, que tries separadament del tema a _Aparença > Icones > Tria_, a partir de previsualitzacions de cada conjunt, de la mateixa manera que tries un tema:

- _Papercraft_ és el predeterminat: tot el que ve instal·lat, dibuixat amb un sol estil. Les aplicacions conegudes pel seu logotip, com Chrome, HEY o YouTube, en conserven la forma i adopten els colors del tema.
- _Arcade_ dibuixa les mateixes aplicacions com a art de píxels de 8 bits, com faria una consola de jocs antiga.
- _Cutout_ les dibuixa com a estampes marcades retallades a mà amb una vora de paper. És el conjunt que inclou _Bound_.
- _Original_ mostra cada aplicació amb la icona que li va donar el seu creador.

#### Instal·lació i creació de conjunts d'icones

Pots instal·lar un conjunt d'icones que hagi fet algú altre amb _Aparença > Icones > Instal·la_ (o `omarchy icons install <git url>`), i eliminar-lo de nou a _Aparença > Icones > Elimina_. _Aparença > Icones > Actualitza_ obté la versió més recent dels conjunts que tens instal·lats.

Per crear-ne un de teu, posa les teves icones a `~/.config/omarchy/icons/<name>/`, un fitxer per aplicació, amb el nom de la línia `Icon=` del fitxer `.desktop` de l'aplicació (la seva entrada del llançador):

- Un fitxer acabat en `.svg` es mostra tal com és.
- Un fitxer acabat en `.svg.tpl` es dibuixa amb els colors del tema: escriu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` on va un color.
- Afegeix un `preview.png` per mostrar el teu conjunt al selector. Sense cap, Omarchy dibuixa una previsualització a partir de les teves icones.

El conjunt predeterminat a `/usr/share/omarchy/icons/papercraft/` és un bon lloc per començar. Per canviar una sola icona del conjunt predeterminat, posa la teva versió a `~/.config/omarchy/icons/papercraft/`.

### Arrencada i inici de sessió

La pantalla que demana la contrasenya de la unitat quan l'ordinador s'inicia, i la pantalla d'inici de sessió, també segueixen el tema. Cada vegada que canvies de tema, adopten el seu fons, els colors del text, d'accent i vermells, i la seva pròpia imatge en lloc del logotip d'Omarchy si en té una, de manera que no hi ha cap disseny de desbloqueig separat per triar. Un tema també pot tenir una imatge per a la pantalla d'apagada. Als Mac amb Apple Silicon, la pantalla de contrasenya de la unitat conserva l'aspecte predeterminat d'Omarchy sigui quin sigui el tema.

![La pantalla de contrasenya de la unitat en tres temes, cadascun amb el logotip d'Omarchy i el camp de contrasenya amb els colors d'aquell tema](images/themes-login.webp)

### Els temes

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
