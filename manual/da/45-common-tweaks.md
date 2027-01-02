# Almindelige justeringer

Disse er de små ændringer, folk oftest laver i Omarchy. Se [konfigurationsfiler](44-dotfiles.md) for at se, hvor konfigurationsfilerne ligger, og hvordan de fungerer.

En systemopdatering er indimellem nødt til at gendanne en konfiguration til dens oprindelige tilstand. Hvis det sker, går dine ændringer ikke tabt, men lægges i en `.bak.<timestamp>`-fil ved siden af originalen.

Hvis du roder noget til, kan du gendanne en enkelt konfiguration via _Opdater > Konfiguration_ i Omarchy-menuen (`Super + Space`). Hvis du *virkelig* roder alting til, så se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

### Vis alle systembakkeikoner hele tiden

Som standard er systembakkeikoner som Dropbox, 1Password eller Steam skjult bag udvidelsespilen til systembakken i den øverste bjælke, som viser dem, når du holder markøren over den. Hvis du gerne vil have dem fremme hele tiden, så højreklik på udvidelsespilen for at åbne administrationsværktøjet til systembakkeikoner, og fastgør derefter de ikoner, du vil blive ved med at se. Du kan også skjule dem, du aldrig vil se.

### Afrundede vindueshjørner

Omarchys standarddesign har firkantede hjørner, men hvis du gerne vil bløde det lidt op, så vælg _Udseende > Vinduer > Hjørner > Afrundede_ i Omarchy-menuen, eller kør `omarchy hyprland corners rounded`. _Tema_ går tilbage til det, temaet bruger.

For at vælge din egen radius skal du blive på _Tema_ (`omarchy hyprland corners theme`), da Afrundede og Skarpe indlæses efter din konfiguration og tilsidesætter den. Fjern derefter kommenteringen af rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjern vinduesmellemrum

På bærbare skærme foretrækker nogle ikke at spilde en eneste pixel på vinduesmellemrum (eller endda en øverste bjælke, som du kan slå fra med `Super + Shift + Space`). Slå alle mellemrum og kanter fra med _Udseende > Vinduer > Mellemrum fra_ i Omarchy-menuen, eller `Super + Shift + Backspace`. De forbliver slået fra, indtil du slår dem til igen.

### Gør ting lettere at se

Omarchy har en håndfuld indstillinger til, når skærmen er svær at læse eller for rodet:

- **Zoom hele skærmen.** `Super + Ctrl + Z` zoomer ind på det sted, hvor markøren er, og visningen følger markøren, når du bevæger den. Tryk igen for at zoome mere ind, og `Super + Ctrl + Alt + Z` for at zoome helt ud igen.
- **Større tekst overalt.** Skærmpanelet i den øverste bjælke har en indstilling for tekststørrelse, som skalerer tekst i Omarchys egne menuer og paneler, i apps og i terminaler, uden at gøre alt andet større. `omarchy display text size 16` gør det fra en terminal, og `omarchy display text size reset` går tilbage.
- **Alt større.** `Super + /` øger skærmskaleringen trinvis, og `Super + Alt + /` mindsker den trinvis. Se [skærme](34-monitors.md).
- **Ingen bevægelse.** _Udseende > Animationer fra_ i Omarchy-menuen slår animationer, sløring og skygger fra.
- **Uigennemsigtige vinduer.** _Udseende > Vinduer > Gennemsigtighed > Uigennemsigtig_ forhindrer, at noget skinner igennem bag det, du læser.
- **Diktering i stedet for at taste.** Hold `Right Alt` nede, og tal. Se [diktering](15-text-extraction-dictation.md).

Omarchy leveres ikke med en skærmlæser, et skærmtastatur eller træge taster.

### Sprog og region

Omarchy taler 50 sprog, det samme sæt som omarchy.org, og engelsk er standarden. For at skifte skal du åbne Omarchy-menuen og gå til _Opsætning > Region > Sprog_, eller køre `omarchy language <code>` i en terminal (`omarchy language list` viser koderne). Menuen, skrivebordet og Omarchys egne notifikationer skifter sprog med det samme, og alle apps, du åbner bagefter, følger også med. Apps, der allerede var åbne, skifter, når du genstarter dem.

![Omarchy-menuen, der skifter mellem engelsk, catalansk, græsk, polsk og singhalesisk](images/language-menu.webp)

Hvis du vil beholde sproget, men skrive datoer, klokkeslæt, tal, valuta, enheder og papirstørrelser, som man gør i en anden region (engelsk med europæiske datoer og 24-timers ur, for eksempel), så vælg en region under _Opsætning > Region > Formater_, hvor hvert valg viser et eksempel, eller kør `omarchy region formats <code>` (`omarchy region formats list` viser koderne). _Samme som sprog_ går tilbage til sprogets egne formater. Ligesom et sprogskift gælder det for de apps, du åbner bagefter.

Omarchy findes i to udgaver. Kina-udgaven har Omarchys Kina-spejle (de servere, opdateringer downloades fra) og apps, der fungerer i Fastlandskina, i stedet for blokerede apps, med deres genvejstaster. Den globale udgave er alt andet. Installationsprogrammet vælger Kina-udgaven ud fra en tidszone i Fastlandskina.

For at skifte skal du vælge _Kina_ eller _Global_ under _Opsætning > Region > Udgave_, eller køre `omarchy region set cn` eller `omarchy region set global`. Det tilføjer udgavens apps og genvejstaster og opdaterer systemet fra dens spejle med det samme; udviklerværktøjer som npm, pip og Go følger efter ved din næste genstart.
