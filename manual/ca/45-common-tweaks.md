# Retocs habituals

Aquests són els petits canvis que la gent fa més sovint a l'aspecte d'Omarchy. Per saber on es troben els fitxers de configuració i com funcionen, consulteu els [fitxers de configuració](44-dotfiles.md).

De tant en tant, una actualització del sistema ha de restaurar una configuració a l'estat original. Si això passa, els vostres canvis no es perden, sinó que es desen en un fitxer `.bak.<timestamp>` al costat de l'original.

Si espatlleu alguna cosa, podeu restaurar una configuració individual mitjançant _Actualització > Configuració_ al menú d'Omarchy (`Super + Space`). Si _realment_ ho espatlleu tot, consulteu [restablir els valors predeterminats](44-dotfiles.md#resetting-to-the-defaults).

### Mostreu sempre totes les icones de la safata

Per defecte, les icones de la safata, com Dropbox, 1Password o Steam, estan amagades darrere de la fletxa d'expansió de la safata, a la barra superior, que les revela quan hi passeu el punter per sobre. Si voleu tenir-les exposades sempre, feu clic amb el botó dret a la fletxa d'expansió per obrir el gestor d'icones de la safata i, tot seguit, fixeu les icones que voleu mantenir visibles. També podeu amagar les que no voleu veure mai.

### Cantonades de les finestres arrodonides

El disseny per defecte d'Omarchy és de cantonades quadrades, però si voleu suavitzar-lo una mica, trieu _Aparença > Finestres > Cantonades > Arrodonides_ al menú d'Omarchy o executeu `omarchy hyprland corners rounded`. _Tema_ torna al que faci servir el tema.

Per triar el vostre propi radi, quedeu-vos a _Tema_ (`omarchy hyprland corners theme`), perquè Arrodonides i Quadrades es carreguen després de la vostra configuració i la sobreescriuen. A continuació, descomenteu l'arrodoniment a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eliminar els espais entre finestres

En pantalles de portàtil, algunes persones prefereixen no malgastar cap píxel en espais entre finestres (ni tan sols en una barra superior, que podeu activar i desactivar amb `Super + Shift + Space`). Desactiveu tots els espais i les vores amb _Aparença > Finestres > Sense espais_ al menú d'Omarchy o amb `Super + Shift + Backspace`. Romandran desactivats fins que els torneu a activar.

### Fer que les coses siguin més fàcils de veure

Omarchy té un grapat d'ajustos per a quan costa llegir la pantalla o està massa carregada:

- **Feu zoom a tota la pantalla.** `Super + Ctrl + Z` fa zoom al punt on hi ha el punter, i la vista segueix el punter a mesura que us moveu. Torneu-ho a prémer per fer més zoom, i `Super + Ctrl + Alt + Z` per tornar a allunyar-ho tot completament.
- **Text més gran a tot arreu.** El panell de pantalla de la barra superior té un ajust de mida del text que escala el text als propis menús i panells d'Omarchy, a les aplicacions i als terminals, sense fer més gran tota la resta. `omarchy display text size 16` ho fa des d'un terminal, i `omarchy display text size reset` ho restableix.
- **Tot més gran.** `Super + /` fa pujar l'escala de la pantalla pas a pas i `Super + Alt + /` la fa baixar pas a pas. Consulteu [monitors](34-monitors.md).
- **Sense moviment.** _Aparença > Animacions desactivades_ al menú d'Omarchy desactiva les animacions, el difuminat i les ombres.
- **Finestres sòlides.** _Aparença > Finestres > Opacitat > Opaca_ impedeix que es vegi res a través de darrere del que esteu llegint.
- **Dictat en lloc d'escriure.** Manteniu premuda `Right Alt` i parleu. Consulteu [dictat](15-text-extraction-dictation.md).

Omarchy no inclou un lector de pantalla, un teclat en pantalla ni tecles enganxoses.
