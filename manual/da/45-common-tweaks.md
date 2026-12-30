# Almindelige tilpasninger

Det er de små ændringer, folk oftest foretager i Omarchys udseende. Se [konfigurationsfiler](44-dotfiles.md) for at se, hvor konfigurationsfilerne ligger, og hvordan de fungerer.

En gang imellem må en systemopdatering gendanne en konfiguration til dens oprindelige tilstand. Hvis det sker, går dine ændringer ikke tabt, men bliver lagt i en `.bak.<timestamp>`-fil ved siden af originalen.

Hvis du ødelægger noget, kan du gendanne en enkelt konfiguration via _Update > Config_ i Omarchy-menuen (`Super + Space`). Hvis du _virkelig_ ødelægger det hele, så se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

### Vis alle ikoner i systembakken hele tiden

Som standard er ikoner i systembakken, som Dropbox, 1Password eller Steam, skjult bag pilen til udvidelse af systembakken i den øverste bjælke, som viser dem, når du holder musen over den. Hvis du gerne vil have dem fremme hele tiden, skal du højreklikke på udvidelsespilen for at åbne administrationsværktøjet til ikoner i systembakken og derefter fastgøre de ikoner, du vil blive ved med at se. Du kan også skjule dem, du aldrig vil se.

### Afrundede vindueshjørner

Omarchys standarddesign har firkantede hjørner, men hvis du gerne vil bløde det lidt op, kan du vælge _Appearance > Windows > Corners > Rounded_ i Omarchy-menuen eller køre `omarchy hyprland corners rounded`. _Theme_ går tilbage til det, temaet bruger.

Hvis du vil vælge din egen radius, skal du blive på _Theme_ (`omarchy hyprland corners theme`), da Rounded og Sharp indlæses efter din konfiguration og tilsidesætter den. Fjern derefter kommenteringen af rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjern mellemrum mellem vinduer

På bærbare skærme foretrækker nogle ikke at spilde nogen pixels på mellemrum mellem vinduer (eller endda en øverste bjælke, som du kan slå fra med `Super + Shift + Space`). Slå alle mellemrum og kanter fra med _Appearance > Windows > Gaps Off_ i Omarchy-menuen eller `Super + Shift + Backspace`. De forbliver slået fra, indtil du slår dem til igen.

### Gør ting nemmere at se

Omarchy har en håndfuld indstillinger til, når skærmen er svær at læse eller for rodet:

- **Zoom hele skærmen.** `Super + Ctrl + Z` zoomer ind, hvor markøren er, og visningen følger markøren, når du bevæger den. Tryk igen for at zoome mere ind, og `Super + Ctrl + Alt + Z` for at zoome helt ud igen.
- **Større tekst overalt.** Skærmpanelet i den øverste bjælke har en indstilling for tekststørrelse, som skalerer tekst i Omarchys egne menuer og paneler, i apps og i terminaler uden at gøre alt andet større. `omarchy display text size 16` gør det fra en terminal, og `omarchy display text size reset` går tilbage.
- **Større alting.** `Super + /` øger skærmskaleringen, og `Super + Alt + /` mindsker den. Se [skærme](34-monitors.md).
- **Ingen bevægelse.** _Appearance > Animations Off_ i Omarchy-menuen slår animationer, sløring og skygger fra.
- **Uigennemsigtige vinduer.** _Appearance > Windows > Opacity > Opaque_ forhindrer, at noget vises igennem bag det, du læser.
- **Diktering i stedet for at skrive.** Hold `Right Alt` nede, og tal. Se [diktering](15-text-extraction-dictation.md).

Omarchy leveres ikke med en skærmlæser, et skærmtastatur eller klæbrige taster.
