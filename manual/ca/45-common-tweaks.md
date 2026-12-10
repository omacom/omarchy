# Ajustos comuns

Aquests són els petits canvis que la gent fa més sovint a l'aspecte d'Omarchy. Per saber on viuen els fitxers de configuració i com funcionen, vegeu [fitxers de configuració](44-dotfiles.md).

De tant en tant, una actualització del sistema ha de restaurar una configuració a l'estat original. Si passa això, els vostres canvis no es perden, sinó que es desen en un fitxer `.bak.<timestamp>` al costat de l'original.

Si l'espatlleu, podeu restaurar una configuració individual mitjançant _Actualitza > Configuració_ al menú d'Omarchy (`Super + Space`). Si ho espatlleu _de debò_ tot, vegeu [restablir els valors predeterminats](44-dotfiles.md#resetting-to-the-defaults).

### Mostra totes les icones de la safata sempre

Per defecte, les icones de la safata, com Dropbox, 1Password o Steam, s'amaguen darrere de la fletxa d'expansió de la safata a la barra superior, que les revela quan hi passeu el punter per sobre. Si voleu que estiguin visibles sempre, feu clic amb el botó dret a la fletxa d'expansió per obrir el gestor d'icones de la safata i fixeu les icones que voleu mantenir visibles. També podeu amagar les que no voleu veure mai.

### Cantonades de finestra arrodonides

El disseny predeterminat d'Omarchy és de cantonades quadrades, però si voleu suavitzar-lo una mica, trieu _Aparença > Finestres > Cantonades de finestra > Cantonades arrodonides_ al menú d'Omarchy, o executeu `omarchy hyprland corners rounded`. _Cantonades del tema_ torna a allò que utilitzi el tema.

Per triar el vostre propi radi, quedeu-vos a _Cantonades del tema_ (`omarchy hyprland corners theme`), ja que Rounded i Sharp es carreguen després de la vostra configuració i la sobreescriuen. A continuació, descomenteu l'arrodoniment a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Elimina els espais entre finestres

A les pantalles de portàtil, algunes persones prefereixen no malgastar cap píxel en espais entre finestres (ni tan sols en una barra superior, que podeu activar i desactivar amb `Super + Shift + Space`). Desactiveu tots els espais i les vores amb _Aparença > Finestres > Desactiva els espais entre finestres_ al menú d'Omarchy, o amb `Super + Shift + Backspace`. Queden desactivats fins que els torneu a activar.

### Fer les coses més fàcils de veure

Omarchy té un grapat d'ajustos per a quan la pantalla és difícil de llegir o hi ha massa coses:

- **Fes zoom a tota la pantalla.** `Super + Ctrl + Z` amplia allà on és el punter, i la vista segueix el punter mentre us moveu. Premeu-ho una altra vegada per ampliar més, i `Super + Ctrl + Alt + Z` per tornar a reduir-ho tot completament.
- **Text més gran a tot arreu.** El tauler de pantalla de la barra superior té un ajust de mida del text que escala el text als menús i taulers propis d'Omarchy, a les aplicacions i als terminals, sense fer més gran tota la resta. `omarchy display text size 16` ho fa des d'un terminal, i `omarchy display text size reset` torna enrere.
- **Tot més gran.** `Super + /` augmenta l'escalat de la pantalla pas a pas i `Super + Alt + /` el redueix. Vegeu [monitors](34-monitors.md).
- **Sense moviment.** _Aparença > Desactiva les animacions_ al menú d'Omarchy desactiva les animacions, el desenfocament i les ombres.
- **Finestres sòlides.** _Aparença > Finestres > Opacitat de les finestres > Finestres opaques_ evita que es vegi res a través de darrere del que esteu llegint.
- **Dictat en lloc d'escriure.** Mantingueu premut `Right Alt` i parleu. Vegeu [dictat](15-text-extraction-dictation.md).

Omarchy no ve amb un lector de pantalla, un teclat en pantalla ni tecles enganxoses.
