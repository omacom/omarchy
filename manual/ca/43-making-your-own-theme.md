# Crear el teu propi tema

Un tema és una carpeta a `~/.config/omarchy/themes`. El seu cor és un fitxer de colors, `colors.toml`, que Omarchy converteix en configuracions a joc per a cada aplicació que tematitza. Mentre el teu tema sigui dins d'aquesta carpeta, s'inclou al menú de selecció de temes.

Hi ha tres maneres de crear-ne un:

- **Amb un agent.** Tria _Vibe Studios > Theme_ al tauler d'agents, obre Theme Studio des del llançador d'aplicacions, o executa `omarchy studio theme`, i descriu un aspecte, un estat d'ànim o un lloc. Theme Studio dibuixa el tema com un escriptori mentre el teu agent hi treballa. Fes clic a l'escriptori per veure el menú i els taulers, i una altra vegada per veure només el fons de pantalla, canvia tu mateix qualsevol color o fons de pantalla, i prem _Apply theme_ quan t'agradi. Marca _A full theme_ per obtenir-ne un amb tot el que un tema pot contenir: clar i fosc, cantonades de les finestres, espais i vores, animacions, terminals transparents, menús, cursors i logotips. _In this theme_ mostra què té un tema i hi afegeix el que li falta, de manera que un de senzill pot créixer més endavant.
- **A mà.** Copia un dels temes existents com a base (mira a `/usr/share/omarchy/themes`), i després retoca'l al teu gust.
- **Amb Aether.** L'aplicació Aether inclosa et permet crear un tema nou amb una GUI preciosa per jugar amb els colors i cercar fons. Inicia-la des de la graella d'aplicacions amb `Super + Alt + Space`.

### Què tematitza colors.toml

El fitxer principal que has de retocar és `colors.toml`. Defineix el conjunt de colors que s'utilitza per generar configuracions per a:

- La shell completa d'Omarchy (barra superior, menú, notificacions, OSD i pantalla de bloqueig) i Hyprland
- El terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i altres navegadors Chromium
- Neovim, Helix, VSCode i Obsidian
- Les aplicacions Qt, les icones d'aplicacions, el mètode d'entrada i el selector per compartir pantalla
- La retroil·luminació del teclat
- Diverses eines d'IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode clar

Si crees un tema en mode clar, defineix `mode = "light"` a la part superior del teu `colors.toml`. Després es vincularà automàticament amb el mode clar per a totes les aplicacions. (També funciona deixar un fitxer buit anomenat `light.mode` a l'arrel del teu tema.)

### Pantalles d'arrencada i d'inici de sessió

La pantalla que demana la contrasenya de la unitat a l'arrencada, i la pantalla d'inici de sessió, dibuixen el logotip d'Omarchy en el color `accent` del teu tema sobre el seu `background`, amb el camp de contrasenya en el seu `foreground` i `red` per a una contrasenya incorrecta. No cal incloure res més per a aquestes pantalles, però un tema pot fer-ho: un `splash/unlock.png` ocupa el lloc del logotip, i un `splash/shutdown.png` el de la icona de la pantalla d'apagada. Dibuixa'ls com a pixel art de fins a 320 per 200 píxels i 16 colors. Els més grans es redueixen a aquesta mida. Un `unlock.png` o un `preview-unlock.png` al costat de `colors.toml` no s'utilitza. Als Mac amb Apple Silicon, la pantalla de la contrasenya de la unitat conserva l'aspecte per defecte d'Omarchy sigui quin sigui el tema.

### So d'inici

Un tema et pot saludar amb un so quan inicies sessió. Afegeix un `startup.mp3`, un `startup.ogg` o un `startup.wav` d'uns dos segons a l'arrel del teu tema; tot el que passi de dos segons i mig es retalla. Els sons d'inici estan desactivats fins que els actives a _Appearance > Sounds > Startup_, on també es reprodueix el so del tema actual perquè el puguis escoltar. Per tornar-lo a escoltar, executa `omarchy theme startup sound play`.

### Icones, cursors, un estalvi de pantalla i tipus de lletra

Un tema pot anar més enllà dels colors i portar els seus propis de cadascun. Es mostren mentre el teu tema està actiu, i el que la gent havia triat torna amb el següent:

- `icons/` conté icones d'aplicacions, organitzades com [un conjunt d'icones](39-themes.md).
- `cursors/` conté cursors del ratolí, organitzats com un conjunt de cursors.
- `screensaver/` conté un `screensaver.mp4` que es reprodueix en bucle, o un shader `screensaver.frag` perquè la targeta gràfica el dibuixi.
- `fonts/` conté tipus de lletra per a la barra, els menús i les notificacions. `family`, el nom del tipus de lletra, i `file`, el seu fitxer a la carpeta, en trien un: a `[font]` de `shell.toml` per a un tema amb un `colors.toml`, o a `[shell.font]` per a un amb un `theme.toml`, que conté tot el tema i ocupa el lloc de `colors.toml`. El terminal conserva el tipus de lletra que la gent havia triat.

### Tematitzar aplicacions que Omarchy no cobreix

Si utilitzes una aplicació que no és a la llista anterior, pots ensenyar a Omarchy a tematitzar-la tu mateix amb una plantilla. Deixa un fitxer a `~/.config/omarchy/themed/` amb el nom de la configuració que genera més l'extensió `.tpl`, i escriu la configuració amb `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fins a `{{ color15 }}`, i la resta de la paleta com a marcadors de posició. Cada vegada que canvies de tema, el fitxer es regenera amb els colors d'aquell tema.

En aquesta carpeta hi ha un `alacritty.toml.tpl.sample` completament comentat del qual pots copiar. Enumera totes les variables que pots utilitzar, a més dels modificadors `_strip` i `_rgb` per a aplicacions que volen els seus colors sense el `#` o com a RGB decimal. Les teves plantilles tenen prioritat sobre les d'Omarchy, així que també pots utilitzar això per substituir la manera com es tematitza una aplicació integrada.

### Distribuir el teu tema

Per compartir el teu tema, posa'l en un servidor git públic, com GitHub. Després la gent el podrà instal·lar amb _Appearance > Theme > Install_ al menú d'Omarchy (`Super + Space`) amb aquella URL.

Anomena el repositori `omarchy-[themename]-theme`, i el tema es mostrarà correctament només com a `[themename]` al menú de selecció de temes després de la instal·lació. Aquell `[themename]` esdevé el nom del directori del tema, així que hi ha regles per a ell:

- Ha de començar amb una lletra, un dígit o un guió baix.
- La resta pot contenir lletres, dígits, `.`, `_`, `+` i `-`.
- Les majúscules es passen a minúscules per tu.
- Qualsevol altra cosa, com un espai, una cometa o un caràcter no anglès, es rebutja en el moment de la instal·lació.

Així, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` s'instal·len tots sense problemes.

Pots fer que el teu tema s'afegeixi a [la pàgina de temes addicionals](https://omarchy.org/themes/) enviant una pull request a [el repositori omarchy-site](https://github.com/omacom-io/omarchy-site).

### Què pot contenir un tema instal·lat

Instal·lar el tema d'una altra persona hauria de canviar l'aspecte del teu escriptori, mai el que executa. Així que Omarchy tracta els dos tipus de tema de manera diferent:

- **Un tema que escrius tu mateix** a `~/.config/omarchy/themes` pot contenir el que vulguis. És la teva màquina i el teu fitxer, i Omarchy ho aplica tot.
- **Un tema instal·lat des del repositori d'una altra persona** amb `omarchy theme install` conserva tot el que és color, i perd el grapat de fitxers que executarien codi a la teva màquina.

Què s'elimina d'un tema instal·lat, i per què:

| Fitxer | Per què s'elimina |
| --- | --- |
| Qualsevol fitxer `.lua` | El `hyprland.lua` d'un tema és Lua que el teu compositor executa en iniciar sessió |
| Les configuracions del terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuració del terminal anomena el programa que el teu terminal inicia |
| `vscode.json` | Anomena una extensió de VSCode per instal·lar |

Tret que el tema tingui un `theme.toml`, tota la resta continua funcionant exactament com l'autor del tema ho va escriure: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, els fons, les previsualitzacions, i qualsevol icona, cursor, estalvi de pantalla i tipus de lletra es conserven tots. Només el que s'ha eliminat es regenera a partir de `colors.toml` a la teva màquina. Així que si distribueixes un tema, no el construeixis al voltant d'aquests fitxers. Posa el mateix aspecte en un `theme.toml`, i funcionarà per a tothom que l'instal·li.

Omarchy distingeix els dos tipus segons si el tema té el seu propi repositori git a dins, que és el que `omarchy theme install` deixa enrere quan clona.

## Un sol fitxer per a tot el tema

Un `theme.toml` ho pot contenir tot: els colors, com de transparents són els terminals, la disposició de les finestres, els espais, les cantonades, les ombres i les animacions, la barra, el menú i els taulers, els cursors del ratolí, i el logotip d'About. Després només les imatges queden al seu costat, i els fitxers més antics s'ignoren. També pot contenir una versió clara i una versió fosca del tema:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Canvia entre ells amb `omarchy theme mode light` i `omarchy theme mode dark`. [Tots els paràmetres s'enumeren aquí](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
