# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet er én fargefil, `colors.toml`, som Omarchy gjør om til matchende oppsett for hver app den gir tema til. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage ett på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å se bare bakgrunnen, endre hvilken som helst farge eller bakgrunn selv, og trykk på _Apply theme_ når du liker det. Huk av for _A full theme_ for å få ett med alt et tema kan inneholde: lys og mørk, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, markører og logoer. _In this theme_ viser hva et tema har og legger til det som mangler, så et enkelt tema kan vokse senere.
- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertets lyst.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet med `Super + Alt + Space`.

### Hva colors.toml gir tema til

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere oppsett for:

- Hele Omarchy-skallet (topplinjen, menyen, varsler, OSD og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnslyset på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da kobles den automatisk med lys modus for alle appene. (Å legge en tom fil kalt `light.mode` i roten av temaet ditt fungerer også.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere til dem, men et tema kan: en `splash/unlock.png` tar logoens plass, og en `splash/shutdown.png` ikonet på avslutningsskjermen. Tegn dem som pikselkunst på opptil 320 ganger 200 piksler og 16 farger. Større bilder krympes til det. En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` brukes ikke. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg til en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund kuttes av. Oppstartslyder er av til du slår dem på under _Appearance > Sounds > Startup_, som også spiller av lyden til det gjeldende temaet så du kan høre den. For å høre den igjen, kjører du `omarchy theme startup sound play`.

### Ikoner, markører, en skjermsparer og skrifter

Et tema kan gå utover farger og ta med sine egne av hver. De vises mens temaet ditt er på, og det folk hadde valgt selv kommer tilbake med det neste:

- `icons/` inneholder appikoner, lagt ut som [et ikonsett](39-themes.md).
- `cursors/` inneholder musemarkører, lagt ut som et markørsett.
- `screensaver/` inneholder en `screensaver.mp4` som går i løkke, eller en `screensaver.frag`-shader som grafikkortet skal tegne.
- `fonts/` inneholder skrifter for topplinjen, menyer og varsler. `family`, skriftens navn, og `file`, filen dens i mappen, velger én: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for ett med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder skriften folk valgte, med mindre en `theme.toml` har en `font` under `[terminal]`.

### Gi tema til apper Omarchy ikke dekker

Hvis du bruker en app som ikke er på listen over, kan du lære Omarchy å gi den tema selv med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter oppsettet den genererer pluss en `.tpl`-endelse, og skriv oppsettet med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med det temaets farger.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen å kopiere fra. Den lister alle variabler du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine har forrang framfor Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuer temaet ditt

For å dele temaet ditt, legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repositoriet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjon. Det `[themename]` blir temaets mappenavn, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres til små for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle fint.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [repositoriet omarchy-site](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere noens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Så behandler Omarchy de to typene tema forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt.
- **Et tema installert fra noen andres repositorium** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som fjernes fra et installert tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Alle `.lua`-filer | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminaloppsettene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Et terminaloppsett navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt nøyaktig som temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og alle ikoner, markører, skjermsparere og skrifter beholdes. Bare det som ble fjernet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt de filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer de for alle som installerer det.

Omarchy skiller de to typene ved om temaet har sitt eget git-repositorium inni seg, noe `omarchy theme install` etterlater når det kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminalene er, vinduenes oppsett, mellomrom, hjørner, skygger, animasjoner, tittellinjer og bilderammer, topplinjen, menyen og panelene, musemarkørene og logoen i About. Da er det bare bildene som ligger ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle innstillinger er listet her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
