# Crear el vostre propi tema

Un tema és una carpeta a `~/.config/omarchy/themes`. El seu cor és un fitxer de colors, `colors.toml`, que Omarchy converteix en configuracions coincidents per a cada aplicació que tematitza. Mentre el vostre tema sigui dins d'aquesta carpeta, s'inclou al menú de selecció de temes.

Hi ha tres maneres de crear-ne un:

- **Amb un agent.** Trieu _Vibe Studios > Tema_ al tauler d'agents, obriu Theme Studio des del llançador d'aplicacions o executeu `omarchy studio theme`, i descriviu un aspecte, un estat d'ànim o un lloc. Theme Studio dibuixa el tema com un escriptori mentre el vostre agent hi treballa. Feu clic a l'escriptori per veure el menú i els taulers, i una altra vegada per veure només el fons de pantalla, canvieu qualsevol color o fons de pantalla vosaltres mateixos i premeu _Aplica el tema_ quan us agradi. Marqueu _Un tema complet_ per obtenir-ne un amb tot el que un tema pot contenir: clar i fosc, cantonades de les finestres, buits i vores, animacions, terminals transparents, menús, cursors i logotips. _En aquest tema_ mostra què té un tema i hi afegeix el que li falta, de manera que un de senzill pot créixer més endavant.
- **A mà.** Copieu un dels temes existents com a base (mireu a `/usr/share/omarchy/themes`) i després retokeu-lo tant com vulgueu.
- **Amb Aether.** L'aplicació Aether inclosa us permet crear un tema nou amb una GUI preciosa per jugar amb els colors i cercar fons. Inicieu-la des de la graella d'aplicacions amb `Super + Alt + Space`.

### Què tematitza colors.toml

El fitxer principal que heu de retocar és `colors.toml`. Defineix el conjunt de colors que s'utilitza per generar configuracions per a:

- Tota la shell d'Omarchy (barra superior, menú, notificacions, OSD i pantalla de bloqueig) i Hyprland
- El terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i altres navegadors Chromium
- Neovim, Helix, VSCode i Obsidian
- Les aplicacions Qt, les icones de les aplicacions, el mètode d'entrada i el selector per compartir pantalla
- La retroil·luminació del teclat
- Diverses eines d'IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode clar

Si esteu creant un tema en mode clar, definiu `mode = "light"` a la part superior del vostre `colors.toml`. Aleshores s'aparellarà automàticament amb el mode clar per a totes les aplicacions. (Deixar un fitxer buit anomenat `light.mode` a l'arrel del vostre tema també funciona.)

### Pantalles d'arrencada i d'inici de sessió

La pantalla que demana la contrasenya de la unitat a l'arrencada i la pantalla d'inici de sessió dibuixen el logotip d'Omarchy amb el color `accent` del vostre tema sobre el seu `background`, amb el camp de contrasenya en el seu `foreground` i `red` per a una contrasenya incorrecta. No cal incloure res més per a aquestes pantalles, però un tema pot fer-ho: un `splash/unlock.png` ocupa el lloc del logotip, i un `splash/shutdown.png`, el de la icona de la pantalla d'apagada. Dibuixeu-los com a pixel art de fins a 320 per 200 píxels i 16 colors. Els més grans es redueixen a aquesta mida. Un `unlock.png` o un `preview-unlock.png` al costat de `colors.toml` no s'utilitza. Als Mac amb Apple Silicon, la pantalla de contrasenya de la unitat conserva l'aspecte per defecte d'Omarchy, sigui quin sigui el tema.

### So d'inici

Un tema us pot saludar amb un so quan inicieu la sessió. Afegiu un `startup.mp3`, `startup.ogg` o `startup.wav` d'uns dos segons a l'arrel del vostre tema; tot el que passi de dos segons i mig es talla. Els sons d'inici estan desactivats fins que els activeu a _Aparença > Sons > Inici_, que també reprodueix el so del tema actual perquè el pugueu escoltar. Per tornar-lo a escoltar, executeu `omarchy theme startup sound play`.

### Icones, cursors, un estalvi de pantalla i tipus de lletra

Un tema pot anar més enllà dels colors i aportar-ne de propis de cadascun. Es mostren mentre el vostre tema és actiu, i el que la gent havia triat torna amb el següent:

- `icons/` conté icones d'aplicacions, disposades com [un conjunt d'icones](39-themes.md).
- `cursors/` conté cursors del ratolí, disposats com un conjunt de cursors.
- `screensaver/` conté un `screensaver.mp4` que es reprodueix en bucle, o un shader `screensaver.frag` perquè el dibuixi la targeta gràfica.
- `fonts/` conté tipus de lletra per a la barra, els menús i les notificacions. `family`, el nom del tipus de lletra, i `file`, el seu fitxer a la carpeta, en trien un: a `[font]` de `shell.toml` per a un tema amb un `colors.toml`, o a `[shell.font]` per a un amb un `theme.toml`, que conté tot el tema i ocupa el lloc de `colors.toml`. El terminal conserva el tipus de lletra que la gent ha triat, tret que un `theme.toml` tingui un `font` a `[terminal]`.

### Tematitzar aplicacions que Omarchy no cobreix

Si utilitzeu una aplicació que no és a la llista anterior, podeu ensenyar a Omarchy a tematitzar-la vosaltres mateixos amb una plantilla. Deixeu un fitxer a `~/.config/omarchy/themed/` amb el nom de la configuració que genera més una extensió `.tpl`, i escriviu la configuració amb `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fins a `{{ color15 }}`, i la resta de la paleta com a marcadors de posició. Cada vegada que canvieu de tema, el fitxer es regenera amb els colors d'aquell tema.

Hi ha un `alacritty.toml.tpl.sample` completament comentat en aquella carpeta per copiar-ne. Enumera totes les variables que podeu utilitzar, a més dels modificadors `_strip` i `_rgb` per a aplicacions que volen els colors sense el `#` o com a RGB decimal. Les vostres plantilles tenen prioritat sobre les d'Omarchy, de manera que també podeu utilitzar això per substituir com es tematitza una aplicació integrada.

### Distribuir el vostre tema

Per compartir el vostre tema, poseu-lo en un servidor git públic, com GitHub. Aleshores la gent el pot instal·lar amb _Aparença > Tema > Instal·la_ al menú d'Omarchy (`Super + Space`) amb aquella URL.

Anomeneu el repositori `omarchy-[themename]-theme`, i el tema es mostrarà correctament només com a `[themename]` al menú de selecció de temes després de la instal·lació. Aquest `[themename]` esdevé el nom del directori del tema, de manera que hi ha regles per a ell:

- Ha de començar amb una lletra, un dígit o un guió baix.
- La resta pot contenir lletres, dígits, `.`, `_`, `+` i `-`.
- Les majúscules es converteixen en minúscules per vosaltres.
- Qualsevol altra cosa, com un espai, una cometa o un caràcter no anglès, es rebutja en el moment de la instal·lació.

Així, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` s'instal·len tots sense problemes.

Podeu fer que el vostre tema s'afegeixi a [la pàgina de temes addicionals](https://omarchy.org/themes/) enviant una pull request al [repositori omarchy-site](https://github.com/omacom-io/omarchy-site).

### Què pot contenir un tema instal·lat

Instal·lar el tema d'algú altre hauria de canviar l'aspecte del vostre escriptori, mai el que executa. Per això Omarchy tracta els dos tipus de tema de manera diferent:

- **Un tema que escriviu vosaltres mateixos** a `~/.config/omarchy/themes` pot contenir el que vulgueu. És la vostra màquina i el vostre fitxer, i Omarchy ho aplica tot.
- **Un tema instal·lat des del repositori d'algú altre** amb `omarchy theme install` conserva tot el que és color i perd el grapat de fitxers que executarien codi a la vostra màquina.

Què es descarta d'un tema instal·lat, i per què:

| Fitxer | Per què es descarta |
| --- | --- |
| Qualsevol fitxer `.lua` | El `hyprland.lua` d'un tema és Lua que el vostre compositor executa a l'inici de sessió |
| Les configuracions del terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuració del terminal anomena el programa que inicia el vostre terminal |
| `vscode.json` | Anomena una extensió de VSCode per instal·lar |

Tret que el tema tingui un `theme.toml`, tota la resta continua funcionant exactament com l'autor del tema ho va escriure: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, els fons, les vistes prèvies i qualsevol icona, cursor, estalvi de pantalla i tipus de lletra es conserven tots. Només el que s'ha descartat es regenera a partir de `colors.toml` a la vostra màquina. Així que, si distribuïu un tema, no el construïu al voltant d'aquests fitxers. Poseu el mateix aspecte en un `theme.toml`, i funcionarà per a tothom qui l'instal·li.

Omarchy distingeix els dos tipus segons si el tema té el seu propi repositori git a dins, que és el que `omarchy theme install` deixa enrere quan clona.

## Un sol fitxer per a tot el tema

Un `theme.toml` pot contenir-ho tot: els colors, com de transparents són els terminals, la disposició de les finestres, els buits, les cantonades, les ombres, les animacions, les barres de títol i els marcs de les imatges, la barra, el menú i els taulers, els cursors del ratolí i el logotip a Quant a. Aleshores només les imatges queden al seu costat, i els fitxers més antics s'ignoren. També pot contenir una versió clara i una de fosca del tema:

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

Canvieu entre ells amb `omarchy theme mode light` i `omarchy theme mode dark`. [Tots els paràmetres es llisten aquí](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
