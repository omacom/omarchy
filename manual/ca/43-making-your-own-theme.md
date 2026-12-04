# Crear el teu propi tema

Pots afegir els teus propis temes a `~/.config/omarchy/themes`. Només has de copiar un dels existents com a base (mira a `/usr/share/omarchy/themes`), i després retocar-lo al teu gust. Mentre el teu tema estigui dins d'aquesta carpeta, s'inclourà al menú de selecció de temes.

El fitxer principal que has de retocar és `colors.toml`. Aquest defineix el conjunt de colors que després s'utilitza per generar configuracions per al terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome i altres navegadors Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, les aplicacions Qt, la retroil·luminació del teclat, el mètode d'entrada, el selector de compartició de pantalla, les icones de les aplicacions, diverses eines d'IA (Claude, Pi, Hermes, T3 Code, Herdr) i tot el shell d'Omarchy (barra superior, menú, notificacions, OSD i pantalla de bloqueig).

També pots utilitzar l'aplicació Aether inclosa per crear un tema nou amb una interfície GUI preciosa per jugar amb els colors i cercar fons. Només has d'iniciar-la des de la graella d'aplicacions amb `Super + Alt + Space`.

### Què pot contenir un tema instal·lat

Un tema que escriguis tu mateix a `~/.config/omarchy/themes` pot contenir el que vulguis — és la teva màquina i el teu fitxer, i Omarchy ho aplica tot.

Un tema que instal·les des del repositori d'una altra persona amb `omarchy theme install` conserva tot el que és color, i perd el grapat de fitxers que executarien codi a la teva màquina: qualsevol fitxer `.lua`, les configuracions del terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) i `vscode.json`. El `hyprland.lua` d'un tema és Lua que el teu compositor executa en iniciar sessió, una configuració de terminal anomena el programa que inicia el teu terminal, i `vscode.json` anomena una extensió de VSCode per instal·lar. Instal·lar el tema d'algú hauria de canviar l'aspecte del teu escriptori, mai el que executa.

Tota la resta continua funcionant exactament com l'autor del tema ho va escriure — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, els fons i les previsualitzacions es conserven tots. Només el que s'ha descartat es regenera a partir de `colors.toml` a la teva màquina.

Omarchy distingeix tots dos pel fet que el tema tingui el seu propi repositori git a dins, que és el que deixa enrere `omarchy theme install` quan clona. Així, un tema que has escrit continua sent teu, i un que has baixat d'internet continua sent colors.

### Mode clar

Si estàs fent un tema en mode clar, defineix `mode = "light"` a la part superior del teu `colors.toml`. Llavors s'aparellarà automàticament amb el mode clar per a totes les aplicacions. (La manera antiga de deixar un fitxer buit anomenat `light.mode` a l'arrel del teu tema encara funciona també.)

### Pantalles d'arrencada i d'inici de sessió

La pantalla que demana la contrasenya de la unitat a l'arrencada, i la pantalla d'inici de sessió, dibuixen el logotip d'Omarchy amb el color `accent` del teu tema sobre el seu `background`, amb el camp de contrasenya en el seu `foreground` i `red` per a una contrasenya incorrecta. No hi ha res extra a incloure per a elles: Omarchy ja no utilitza l'`unlock.png` ni el `preview-unlock.png` d'un tema. Als Macs amb Apple Silicon, la pantalla de contrasenya de la unitat manté l'aspecte predeterminat d'Omarchy sigui quin sigui el tema.

### Tematitzar aplicacions que Omarchy no cobreix

Si utilitzes una aplicació que no és a aquesta llista, pots ensenyar a Omarchy a tematitzar-la tu mateix amb una plantilla. Deixa un fitxer a `~/.config/omarchy/themed/` anomenat com la configuració que genera més una extensió `.tpl`, i escriu la configuració amb `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fins a `{{ color15 }}`, i la resta de la paleta com a marcadors de posició. Cada vegada que canvies de tema, el fitxer es regenera amb els colors d'aquest tema.

Hi ha un `alacritty.toml.tpl.sample` completament comentat en aquesta carpeta per copiar-ne — llista totes les variables que pots utilitzar, a més dels modificadors `_strip` i `_rgb` per a aplicacions que volen els seus colors sense el `#` o com a RGB decimal. Les teves plantilles tenen prioritat sobre les pròpies d'Omarchy, de manera que també pots utilitzar això per substituir com es tematitza una aplicació integrada.

### Distribuir el teu tema

Si vols distribuir el teu tema perquè altres el puguin utilitzar, has de posar-lo en un servidor git públic, com GitHub. Llavors la gent el pot instal·lar utilitzant _Install > Style > Theme_ al menú d'Omarchy utilitzant aquest URL. Es recomana que segueixis la convenció de noms `omarchy-[themename]-theme`, ja que el tema es mostrarà correctament com a només `[themename]` al menú de selecció de temes després de la instal·lació.

Aquest `[themename]` restant es converteix en el nom del directori del tema, de manera que ha de ser un que Omarchy pugui moure amb seguretat: ha de començar amb una lletra, un dígit o un guió baix, i la resta pot contenir lletres, dígits, `.`, `_`, `+` i `-`. Les majúscules es passen a minúscules per tu, però qualsevol altra cosa — un espai, una cometa, un caràcter no anglès — es rebutja en el moment de la instal·lació en lloc de convertir-se en un nom de directori. Així, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` s'instal·len tots sense problemes.

Recorda que una vegada s'ha instal·lat des d'un repositori, qualsevol `.lua`, configuració de terminal o `vscode.json` que inclogui es descarta, així que no construeixis el tema al voltant d'aquests.

Pots fer que el teu tema s'afegeixi a [la pàgina de temes extra](https://omarchy.org/themes/) enviant una pull request al [repositori omarchy-site](https://github.com/omacom-io/omarchy-site).
