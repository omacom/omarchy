# Ajustos habituals

Aquests són els petits canvis que la gent fa més sovint a Omarchy. Per saber on són els fitxers de configuració i com funcionen, vegeu [fitxers de configuració](44-dotfiles.md).

De tant en tant, una actualització del sistema ha de restaurar una configuració al seu estat original. Si això passa, els teus canvis no es perden, sinó que es desen en un fitxer `.bak.<timestamp>` al costat de l'original.

Si ho esguerres, pots restaurar una configuració individual mitjançant _Actualització > Configuració_ al menú d'Omarchy (`Super + Space`). Si _de debò_ ho esguerres tot, vegeu [restablir els valors predeterminats](44-dotfiles.md#resetting-to-the-defaults).

### Mostra totes les icones de la safata sempre

Per defecte, les icones de la safata, com ara Dropbox, 1Password o Steam, s'amaguen darrere de la fletxa d'expansió de la safata a la barra superior, que les mostra quan hi passes el cursor per sobre. Si vols tenir-les exposades sempre, fes clic amb el botó dret a la fletxa d'expansió per obrir el gestor d'icones de la safata i, després, fixa les icones que vols mantenir visibles. També pots amagar les que no vols veure mai.

### Cantonades de finestra arrodonides

El disseny predeterminat d'Omarchy és de cantonades quadrades, però si t'agrada suavitzar-lo una mica, tria _Aparença > Finestres > Cantonades > Arrodonides_ al menú d'Omarchy, o executa `omarchy hyprland corners rounded`. _Tema_ torna a allò que utilitzi el tema.

Per triar el teu propi radi, mantén _Tema_ (`omarchy hyprland corners theme`), perquè Arrodonides i Quadrades es carreguen després de la teva configuració i la sobreescriuen. Després, descomenta rounding a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Elimina els espais entre finestres

En pantalles de portàtil, algunes persones prefereixen no malgastar cap píxel en espais entre finestres (ni tan sols en una barra superior, que pots activar i desactivar amb `Super + Shift + Space`). Desactiva tots els espais i les vores amb _Aparença > Finestres > Sense espais_ al menú d'Omarchy, o amb `Super + Shift + Backspace`. Es mantindran desactivats fins que els tornis a activar.

### Fer les coses més fàcils de veure

Omarchy té un grapat d'ajustos per quan la pantalla costa de llegir o està massa carregada:

- **Fes zoom a tota la pantalla.** `Super + Ctrl + Z` amplia on és el punter, i la vista segueix el punter mentre el mous. Prem-lo una altra vegada per ampliar més, i `Super + Ctrl + Alt + Z` per tornar a allunyar-ho tot.
- **Text més gran a tot arreu.** El panell de pantalla de la barra superior té un ajust de mida del text que escala el text als menús i panells propis d'Omarchy, a les aplicacions i als terminals, sense fer més gran tota la resta. `omarchy display text size 16` ho fa des d'un terminal, i `omarchy display text size reset` ho restableix.
- **Tot més gran.** `Super + /` augmenta l'escala de la pantalla pas a pas i `Super + Alt + /` la redueix pas a pas. Vegeu [monitors](34-monitors.md).
- **Sense moviment.** _Aparença > Animacions desactivades_ al menú d'Omarchy desactiva les animacions, el desenfocament i les ombres.
- **Finestres sòlides.** _Aparença > Finestres > Opacitat > Opac_ impedeix que es vegi res a través de darrere del que estàs llegint.
- **Dictat en lloc d'escriure.** Mantén premuda `Right Alt` i parla. Vegeu [dictat](15-text-extraction-dictation.md).

Omarchy no inclou lector de pantalla, teclat en pantalla ni tecles enganxoses.

### Llengua i regió

Omarchy parla 50 llengües, el mateix conjunt que omarchy.org, i l'anglès és la predeterminada. Per canviar-la, obre el menú d'Omarchy i ves a _Configuració > Regió > Llengua_, o executa `omarchy language <code>` en un terminal (`omarchy language list` mostra els codis). El menú, l'escriptori i les notificacions pròpies d'Omarchy canvien de llengua immediatament, i totes les aplicacions que obris després també ho faran. Les aplicacions que ja estaven obertes hi canvien quan les reinicies.

![El menú d'Omarchy canviant entre anglès, català, grec, polonès i singalès](images/language-menu.webp)

Per mantenir la llengua però escriure dates, hores, nombres, diners, unitats i mides de paper com ho fa una altra regió (anglès amb dates europees i un rellotge de 24 hores, per exemple), tria una regió a _Configuració > Regió > Formats_, on cada opció mostra un exemple, o executa `omarchy region formats <code>` (`omarchy region formats list` mostra els codis). _Igual que la llengua_ torna als formats propis de la llengua. Com un canvi de llengua, arriba a les aplicacions que obris després.

Omarchy ve en dues edicions. L'edició de la Xina té les rèpliques de la Xina d'Omarchy (els servidors dels quals es descarreguen les actualitzacions) i aplicacions que funcionen a la Xina continental en lloc de les bloquejades, amb les seves dreceres de teclat. L'edició global és tota la resta. L'instal·lador tria l'edició de la Xina a partir d'una zona horària de la Xina continental.

Per canviar-la, tria _Xina_ o _Global_ a _Configuració > Regió > Edició_, o executa `omarchy region set cn` o `omarchy region set global`. Afegeix les aplicacions i les dreceres de teclat de l'edició i actualitza el sistema des de les seves rèpliques immediatament; les eines de desenvolupament com ara npm, pip i Go ho segueixen després del proper reinici.
