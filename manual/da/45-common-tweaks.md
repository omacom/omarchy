# Almindelige justeringer

Det er de små ændringer, folk oftest foretager i Omarchys udseende. Se [konfigurationsfiler](44-dotfiles.md) for at finde ud af, hvor konfigurationsfilerne ligger, og hvordan de fungerer.

En gang imellem er en systemopdatering nødt til at gendanne en konfiguration til dens oprindelige tilstand. Hvis det sker, går dine ændringer ikke tabt, men lægges i en `.bak.<timestamp>`-fil ved siden af originalen.

Hvis du kludrer i det, kan du gendanne en enkelt konfiguration via _Update > Config_ i Omarchy-menuen (`Super + Space`). Hvis du _virkelig_ kludrer i alting, så se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

### Vis alle ikoner i systembakken hele tiden

Som standard er ikoner i systembakken, som Dropbox, 1Password eller Steam, skjult bag udvidelsespilen til systembakken i den øverste bjælke, som afslører dem, når du holder musen over den. Hvis du gerne vil have dem fremme hele tiden, så højreklik på udvidelsespilen for at åbne håndteringen af ikoner i systembakken, og fastgør derefter de ikoner, du vil beholde synlige. Du kan også skjule dem, du aldrig vil se.

### Afrundede vindueshjørner

Omarchys standarddesign har firkantede hjørner, men hvis du gerne vil bløde det lidt op, så vælg _Appearance > Windows > Window Corners > Rounded Corners_ i Omarchy-menuen, eller kør `omarchy hyprland corners rounded`. _Theme Corners_ går tilbage til det, temaet bruger.

For at vælge din egen radius skal du blive på _Theme Corners_ (`omarchy hyprland corners theme`), da Rounded og Sharp indlæses efter din konfiguration og tilsidesætter den. Fjern derefter kommentarmarkeringen fra rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjern mellemrum mellem vinduer

På bærbare skærme foretrækker nogle ikke at spilde en eneste pixel på mellemrum mellem vinduer (eller endda en øverste bjælke, som du kan slå fra med `Super + Shift + Space`). Slå alle mellemrum og kanter fra med _Appearance > Windows > Window Gaps Off_ i Omarchy-menuen, eller `Super + Shift + Backspace`. De forbliver slået fra, indtil du slår dem til igen.

### Gør ting lettere at se

Omarchy har en håndfuld indstillinger til, når skærmen er svær at læse eller for rodet:

- **Zoom hele skærmen.** `Super + Ctrl + Z` zoomer ind på, hvor markøren er, og visningen følger markøren, når du bevæger den. Tryk på den igen for at zoome mere ind, og `Super + Ctrl + Alt + Z` for at zoome helt ud igen.
- **Større tekst overalt.** Skærmpanelet i den øverste bjælke har en indstilling for tekststørrelse, som skalerer tekst i Omarchys egne menuer og paneler, i apps og i terminaler, uden at gøre alt andet større. `omarchy display text size 16` gør det fra en terminal, og `omarchy display text size reset` går tilbage.
- **Alt større.** `Super + /` øger skærmskaleringen, og `Super + Alt + /` mindsker den. Se [skærme](34-monitors.md).
- **Ingen bevægelse.** _Appearance > Animations Off_ i Omarchy-menuen slår animationer, sløring og skygger fra.
- **Solide vinduer.** _Appearance > Windows > Window Opacity > Opaque Windows_ forhindrer, at noget skinner igennem bag det, du læser.
- **Diktering i stedet for at taste.** Hold `Right Alt` nede, og tal. Se [diktering](15-text-extraction-dictation.md).

Omarchy leveres ikke med en skærmlæser, et skærmtastatur eller klæbrige taster.
