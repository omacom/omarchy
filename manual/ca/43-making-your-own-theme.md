# Crea el teu propi tema

Un tema és una carpeta a `~/.config/omarchy/themes`. El seu cor és un fitxer de colors, `colors.toml`, que Omarchy converteix en configuracions coincidents per a cada aplicació que tematitza. Mentre el teu tema sigui dins d'aquesta carpeta, s'inclou al menú de selecció de temes.

Hi ha tres maneres de crear-ne un:

- **Amb un agent.** Tria _Vibe Studios > Theme_ al panell d'agents, obre Theme Studio des del llançador d'aplicacions, o executa `omarchy studio theme`, i descriu un aspecte, un ambient o un lloc. Theme Studio dibuixa el tema com un escriptori mentre el teu agent hi treballa. Fes clic a l'escriptori per veure el fons de pantalla sense finestres, canvia tu mateix qualsevol color o fons de pantalla, i prem _Apply theme_ quan t'agradi.
- **A mà.** Copia un dels temes existents com a base (mira a `/usr/share/omarchy/themes`) i després retoca'l tant com vulguis.
- **Amb Aether.** L'aplicació Aether inclosa et permet crear un tema nou amb una GUI encantadora per jugar amb els colors i cercar fons. Inicia-la des de la graella d'aplicacions amb `Super + Alt + Space`.

### Què tematitza colors.toml

El fitxer principal que has de retocar és `colors.toml`. Defineix el conjunt de colors que s'utilitza per generar configuracions per a:

- Tota la shell d'Omarchy (barra superior, menú, notificacions, OSD i pantalla de bloqueig) i Hyprland
- El terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i altres navegadors Chromium
- Neovim, Helix, VSCode i Obsidian
- Les aplicacions Qt, les icones de les aplicacions, el mètode d'entrada i el selector de compartició de pantalla
- La retroil·luminació del teclat
- Diverses eines d'IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode clar

Si fas un tema en mode clar, defineix `mode = "light"` a la part superior del teu `colors.toml`. Aleshores es vincularà automàticament amb el mode clar per a totes les aplicacions. (Si deixes un fitxer buit anomenat `light.mode` a l'arrel del teu tema, també funciona.)

### Pantalles d'arrencada i d'inici de sessió

La pantalla que demana la contrasenya de la unitat en arrencar, i la pantalla d'inici de sessió, dibuixen el logotip d'Omarchy amb el color `accent` del teu tema sobre el seu `background`, amb el camp de contrasenya en el seu `foreground` i `red` per a una contrasenya incorrecta. No cal incloure res més per a elles, i no s'utilitza cap `unlock.png` ni `preview-unlock.png` d'un tema. Als Mac amb Apple Silicon, la pantalla de contrasenya de la unitat manté l'aspecte per defecte d'Omarchy sigui quin sigui el tema.

### Com tematitzar aplicacions que Omarchy no cobreix

Si utilitzes una aplicació que no és a la llista anterior, pots ensenyar tu mateix a Omarchy a tematitzar-la amb una plantilla. Deixa un fitxer a `~/.config/omarchy/themed/` amb el nom de la configuració que genera més l'extensió `.tpl`, i escriu la configuració amb `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fins a `{{ color15 }}`, i la resta de la paleta com a marcadors de posició. Cada vegada que canvies de tema, el fitxer es regenera amb els colors d'aquest tema.

En aquesta carpeta hi ha un `alacritty.toml.tpl.sample` completament comentat perquè el puguis copiar. Enumera totes les variables que pots utilitzar, a més dels modificadors `_strip` i `_rgb` per a aplicacions que volen els seus colors sense el `#` o com a RGB decimal. Les teves plantilles tenen prioritat sobre les d'Omarchy, de manera que també pots utilitzar-ho per sobreescriure com es tematitza una aplicació integrada.

### Com distribuir el teu tema

Per compartir el teu tema, posa'l en un servidor git públic, com GitHub. Aleshores, la gent el podrà instal·lar mitjançant _Appearance > Theme > Install_ al menú d'Omarchy (`Super + Space`) amb aquest URL.

Anomena el repositori `omarchy-[themename]-theme`, i el tema es mostrarà correctament com a només `[themename]` al menú de selecció de temes després de la instal·lació. Aquest `[themename]` es converteix en el nom del directori del tema, de manera que hi ha regles per a ell:

- Ha de començar amb una lletra, un dígit o un guió baix.
- La resta pot contenir lletres, dígits, `.`, `_`, `+` i `-`.
- Les lletres majúscules es passen a minúscules per tu.
- Qualsevol altra cosa, com un espai, una cometa o un caràcter no anglès, es rebutja en el moment de la instal·lació.

Així doncs, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` s'instal·len sense problemes.

Pots aconseguir que el teu tema s'afegeixi a [la pàgina de temes extra](https://omarchy.org/themes/) enviant una pull request al [repositori omarchy-site](https://github.com/omacom-io/omarchy-site).

### Què pot contenir un tema instal·lat

Instal·lar el tema d'una altra persona hauria de canviar l'aspecte del teu escriptori, mai el que executa. Per això Omarchy tracta els dos tipus de tema de manera diferent:

- **Un tema que escrius tu mateix** a `~/.config/omarchy/themes` pot contenir el que vulguis. És la teva màquina i el teu fitxer, i Omarchy ho aplica tot.
- **Un tema instal·lat des del repositori d'una altra persona** amb `omarchy theme install` conserva tot el que és color, i perd el grapat de fitxers que executarien codi a la teva màquina.

Què s'elimina d'un tema instal·lat, i per què:

| Fitxer | Per què s'elimina |
| --- | --- |
| Qualsevol fitxer `.lua` | El `hyprland.lua` d'un tema és Lua que el teu compositor executa en iniciar sessió |
| Les configuracions de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuració de terminal anomena el programa que el teu terminal inicia |
| `vscode.json` | Anomena una extensió de VSCode per instal·lar |

Tret que el tema tingui un `theme.toml`, tota la resta continua funcionant exactament com l'autor del tema ho va escriure: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, els fons i les previsualitzacions es conserven tots. Només el que s'ha eliminat es regenera a partir de `colors.toml` a la teva màquina. Per tant, si distribueixes un tema, no el construeixis al voltant d'aquests fitxers. Posa el mateix aspecte en un `theme.toml`, i funcionarà per a tothom qui l'instal·li.

Omarchy distingeix els dos tipus segons si el tema té el seu propi repositori git a dins, que és el que `omarchy theme install` deixa enrere quan clona.

## Un sol fitxer per a tot el tema

Un `theme.toml` pot contenir-ho tot: els colors, com de transparents són els terminals, la disposició de les finestres, els buits, les cantonades, les ombres i les animacions, la barra, el menú i els panells, els cursors del ratolí i el logotip a About. Aleshores només les imatges queden al seu costat, i els fitxers més antics s'ignoren. També pot contenir una versió clara i una versió fosca del tema:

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

Canvia entre elles amb `omarchy theme mode light` i `omarchy theme mode dark`. [Aquí s'enumeren tots els paràmetres](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
