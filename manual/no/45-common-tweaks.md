# Vanlige justeringer

Dette er de små endringene folk oftest gjør med utseendet til Omarchy. For hvor konfigurasjonsfilene ligger og hvordan de fungerer, se [konfigurasjonsfiler](44-dotfiles.md).

Av og til må en systemoppdatering tilbakestille en konfigurasjon til opprinnelig tilstand. Hvis dette skjer, er endringene dine ikke tapt, men lagt i en `.bak.<timestamp>`-fil ved siden av originalen.

Hvis du roter noe til, kan du gjenopprette en enkelt konfigurasjon via _Update > Config_ i Omarchy-menyen (`Super + Space`). Hvis du _virkelig_ roter alt til, se [tilbakestilling til standardinnstillingene](44-dotfiles.md#resetting-to-the-defaults).

### Vis alle ikoner i systemstatusfeltet hele tiden

Som standard er ikoner i systemstatusfeltet, som Dropbox, 1Password eller Steam, skjult bak utvidelsespilen for systemstatusfeltet i topplinjen, som viser dem når du holder pekeren over den. Hvis du vil at de skal være synlige hele tiden, høyreklikker du på utvidelsespilen for å åpne ikonbehandleren for systemstatusfeltet, og fester deretter ikonene du vil beholde som synlige. Du kan også skjule dem du aldri vil se.

### Avrundede vindushjørner

Omarchys standarddesign har firkantede hjørner, men hvis du vil myke det opp litt, velger du _Appearance > Windows > Corners > Rounded_ i Omarchy-menyen, eller kjører `omarchy hyprland corners rounded`. _Theme_ går tilbake til det temaet bruker.

For å velge din egen radius holder du deg på _Theme_ (`omarchy hyprland corners theme`), siden Rounded og Sharp lastes inn etter konfigurasjonen din og overstyrer den. Fjern deretter kommentartegnet fra rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjern mellomrom mellom vinduer

På bærbare skjermer foretrekker noen å ikke kaste bort noen piksler på mellomrom mellom vinduer (eller til og med en topplinje, som du kan slå av med `Super + Shift + Space`). Slå av alle mellomrom og kanter med _Appearance > Windows > Gaps Off_ i Omarchy-menyen, eller `Super + Shift + Backspace`. De forblir avslått til du slår dem på igjen.

### Slik gjør du ting lettere å se

Omarchy har en håndfull innstillinger for når skjermen er vanskelig å lese eller for travel:

- **Zoom hele skjermen.** `Super + Ctrl + Z` zoomer inn der pekeren er, og visningen følger pekeren når du beveger den. Trykk en gang til for mer, og `Super + Ctrl + Alt + Z` for å zoome helt ut igjen.
- **Større tekst overalt.** Skjermpanelet i topplinjen har en innstilling for tekststørrelse som skalerer tekst i Omarchys egne menyer og paneler, i apper og i terminaler, uten å gjøre alt annet større. `omarchy display text size 16` gjør det fra en terminal, og `omarchy display text size reset` går tilbake.
- **Større alt.** `Super + /` øker skjermskaleringen trinnvis, og `Super + Alt + /` reduserer den trinnvis. Se [skjermer](34-monitors.md).
- **Ingen bevegelse.** _Appearance > Animations Off_ i Omarchy-menyen slår av animasjoner, uskarphet og skygger.
- **Solide vinduer.** _Appearance > Windows > Opacity > Opaque_ hindrer at noe skinner gjennom bak det du leser.
- **Diktering i stedet for skriving.** Hold inne `Right Alt` og snakk. Se [diktering](15-text-extraction-dictation.md).

Omarchy leveres ikke med skjermleser, skjermtastatur eller trege taster.
