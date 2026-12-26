# Temes

Un tema defineix els colors i el fons de tot el sistema d'una sola vegada. Omarchy inclou vint-i-tres temes preciosos. Pots triar entre ells mitjançant _Aparença > Tema > Tria_ al menú d'Omarchy (`Super + Space`) o anar directament al selector de temes amb `Super + Ctrl + T`.

Cada tema dona estil a l'escriptori, el terminal, Neovim, el Monitor d'activitat (btop), el teu navegador (Chrome, Chromium, Edge o Brave) i tota la shell d'Omarchy: la barra superior, el menú, les notificacions, les finestres emergents de volum i brillantor, i la pantalla de bloqueig. Per a Obsidian, has de seleccionar manualment el tema d'Omarchy mitjançant _Aparença > Temes_ dins de l'aplicació.

Els temes tenen un conjunt d'imatges de fons entre les quals pots triar amb `Super + Ctrl + W`. Consulta [fons](40-backgrounds.md) per afegir-hi els teus.

Pots trobar encara més temes a [la pàgina de temes addicionals](https://omarchy.org/themes/) o fins i tot [crear el teu propi tema](43-making-your-own-theme.md).

### Cursors del ratolí

Obre _Aparença > Cursors > Tria_ per previsualitzar els conjunts amb els teus colors actuals. **Kite**, el predeterminat, té un punter plegat i un anell que gira. **Arcade** combina vores esglaonades i un rellotge de sorra de píxels amb les icones Arcade. Tots dos segueixen els teus colors quan canvies de tema. Tria **Adwaita** per tornar al cursor estàndard.

Els temes de cursor que instal·les tu mateix, des d'un paquet o a `~/.local/share/icons`, apareixen al mateix selector amb la seva pròpia previsualització. Mantenen els seus propis colors.

També pots executar `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instal·la un conjunt des d'un repositori Git a _Aparença > Cursors > Instal·la_ o amb `omarchy cursors install <git-url>`. Per eliminar-ne un, utilitza _Aparença > Cursors > Elimina_ o `omarchy cursors remove <name>`. Si elimines el conjunt actiu, torna Kite.

El punter de l'escriptori canvia immediatament. Si una finestra encara mostra el punter anterior, tanca l'aplicació i torna-la a obrir des del llançador. Les aplicacions Qt, Electron, XWayland i Flatpak poden mantenir el cursor que van carregar en iniciar-se. Un terminal que ja tenies obert pot transmetre l'elecció anterior als seus processos fills.

### Icones d'aplicacions

Les icones del llançador d'aplicacions i del dock es dibuixen amb els colors del teu tema, de manera que canvien juntament amb ell. Provenen d'un conjunt d'icones, que tries per separat del tema a _Aparença > Icones > Tria_, a partir de les previsualitzacions de cada conjunt, de la mateixa manera que tries un tema:

- _Papercraft_ és el predeterminat: tot el que ve instal·lat, dibuixat en un sol estil. Les aplicacions conegudes pel seu logotip, com Chrome, HEY o YouTube, en mantenen la forma i adopten els colors del tema.
- _Arcade_ dibuixa les mateixes aplicacions com a art de píxels de 8 bits, com faria una consola de jocs antiga.
- _Original_ mostra cada aplicació amb la icona que li va donar el seu creador.

#### Instal·lar i crear conjunts d'icones

Pots instal·lar un conjunt d'icones que hagi creat una altra persona amb _Aparença > Icones > Instal·la_ (o `omarchy icons install <git url>`), i eliminar-lo de nou a _Aparença > Icones > Elimina_. _Aparença > Icones > Actualitza_ obté la versió més recent dels conjunts que tens instal·lats.

Per crear el teu propi, posa les teves icones a `~/.config/omarchy/icons/<name>/`, un fitxer per aplicació, amb el nom de la línia `Icon=` del fitxer `.desktop` de l'aplicació (la seva entrada al llançador):

- Un fitxer que acaba en `.svg` es mostra tal com és.
- Un fitxer que acaba en `.svg.tpl` es dibuixa amb els colors del tema: escriu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` on va un color.
- Afegeix-hi un `preview.png` per mostrar el teu conjunt al selector. Sense aquest fitxer, Omarchy dibuixa una previsualització a partir de les teves icones.

El conjunt predeterminat de `/usr/share/omarchy/icons/papercraft/` és un bon punt de partida. Per canviar una sola icona del conjunt predeterminat, posa la teva versió a `~/.config/omarchy/icons/papercraft/`.

### Arrencada i inici de sessió

La pantalla que et demana la contrasenya del disc quan l'ordinador s'inicia, i la pantalla d'inici de sessió, també segueixen el tema. Cada vegada que canvies de tema, adopten el seu fons, el seu color de text, el seu color d'accent i el seu color vermell, de manera que no hi ha cap disseny de desbloqueig separat per triar. Als Mac amb Apple Silicon, la pantalla de la contrasenya del disc manté l'aspecte predeterminat d'Omarchy sigui quin sigui el tema.

![La pantalla de la contrasenya del disc en tres temes, cadascun amb el logotip d'Omarchy i el camp de contrasenya amb els colors d'aquell tema](images/themes-login.webp)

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
