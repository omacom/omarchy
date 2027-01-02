# Vanlige tilpasninger

Dette er de små endringene folk oftest gjør i Omarchy. For hvor konfigurasjonsfilene ligger og hvordan de fungerer, se [konfigurasjonsfiler](44-dotfiles.md).

Av og til må en systemoppdatering tilbakestille en konfigurasjon til opprinnelig tilstand. Hvis dette skjer, går ikke endringene dine tapt, men legges i en `.bak.<timestamp>`-fil ved siden av originalen.

Hvis du roter noe til, kan du gjenopprette en enkelt konfigurasjon via _Update > Config_ i Omarchy-menyen (`Super + Space`). Hvis du _virkelig_ roter alt til, se [tilbakestilling til standardinnstillingene](44-dotfiles.md#resetting-to-the-defaults).

### Vis alle ikoner i systemstatusfeltet hele tiden

Som standard er ikoner i systemstatusfeltet, som Dropbox, 1Password eller Steam, skjult bak utvidelsespilen for systemstatusfeltet i topplinjen, som viser dem når du holder pekeren over den. Hvis du vil at de skal være synlige hele tiden, høyreklikker du på utvidelsespilen for å åpne behandleren for ikoner i systemstatusfeltet, og fester deretter ikonene du vil holde synlige. Du kan også skjule dem du aldri vil se.

### Avrundede vindushjørner

Standarddesignet i Omarchy har firkantede hjørner, men hvis du vil myke det opp litt, velger du _Appearance > Windows > Corners > Rounded_ i Omarchy-menyen, eller kjører `omarchy hyprland corners rounded`. _Theme_ går tilbake til det temaet bruker.

For å velge din egen radius blir du på _Theme_ (`omarchy hyprland corners theme`), siden Rounded og Sharp lastes etter konfigurasjonen din og overstyrer den. Fjern deretter kommenteringen av rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjern mellomrom mellom vinduer

På bærbare skjermer foretrekker noen å ikke sløse bort en eneste piksel på mellomrom mellom vinduer (eller til og med en topplinje, som du kan slå av med `Super + Shift + Space`). Slå av alle mellomrom og kanter med _Appearance > Windows > Gaps Off_ i Omarchy-menyen, eller `Super + Shift + Backspace`. De forblir av til du slår dem på igjen.

### Gjør ting lettere å se

Omarchy har en håndfull innstillinger for når skjermen er vanskelig å lese eller for travel:

- **Zoom hele skjermen.** `Super + Ctrl + Z` zoomer inn der pekeren er, og visningen følger pekeren mens du beveger den. Trykk den igjen for mer, og `Super + Ctrl + Alt + Z` for å zoome helt ut igjen.
- **Større tekst overalt.** Skjermpanelet i topplinjen har en innstilling for tekststørrelse som skalerer tekst i Omarchys egne menyer og paneler, i apper og i terminaler, uten å gjøre alt annet større. `omarchy display text size 16` gjør det fra en terminal, og `omarchy display text size reset` går tilbake.
- **Større alt.** `Super + /` øker skjermskaleringen trinnvis og `Super + Alt + /` reduserer den trinnvis. Se [skjermer](34-monitors.md).
- **Ingen bevegelse.** _Appearance > Animations Off_ i Omarchy-menyen slår av animasjoner, uskarphet og skygger.
- **Solide vinduer.** _Appearance > Windows > Opacity > Opaque_ hindrer at noe skinner gjennom bak det du leser.
- **Diktering i stedet for tasting.** Hold `Right Alt` og snakk. Se [diktering](15-text-extraction-dictation.md).

Omarchy leveres ikke med skjermleser, skjermtastatur eller trege taster.

### Språk og region

Omarchy snakker 50 språk, det samme utvalget som omarchy.org, og engelsk er standarden. For å bytte åpner du Omarchy-menyen og går til _Setup > Region > Language_, eller kjører `omarchy language <code>` i en terminal (`omarchy language list` viser kodene). Menyen, skrivebordet og Omarchys egne varsler bytter språk umiddelbart, og hver app du åpner etterpå følger også med. Apper som allerede var åpne, bytter når du starter dem på nytt.

![Omarchy-menyen som bytter mellom engelsk, katalansk, gresk, polsk og singalesisk](images/language-menu.webp)

For å beholde språket, men skrive datoer, klokkeslett, tall, penger, enheter og papirstørrelser slik en annen region gjør det (engelsk med europeiske datoer og 24-timersklokke, for eksempel), velger du en region under _Setup > Region > Formats_, der hvert valg viser et eksempel, eller kjører `omarchy region formats <code>` (`omarchy region formats list` viser kodene). _Same as language_ går tilbake til språkets egne formater. Som et språkbytte når det appene du åpner etterpå.

Omarchy kommer i to utgaver. Kina-utgaven har Omarchys Kina-speil (serverne oppdateringer lastes ned fra), og apper som fungerer i Fastlands-Kina i stedet for blokkerte apper, med hurtigtastene deres. Den globale utgaven er alt annet. Installasjonsprogrammet velger Kina-utgaven ut fra en tidssone i Fastlands-Kina.

For å bytte velger du _China_ eller _Global_ under _Setup > Region > Edition_, eller kjører `omarchy region set cn` eller `omarchy region set global`. Det legger til utgavens apper og hurtigtaster og oppdaterer systemet fra speilene dens med en gang; utviklerverktøy som npm, pip og Go følger etter neste omstart.
