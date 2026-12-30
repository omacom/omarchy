# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende oppsett for hver app den gir tema til. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage ett på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å se bare bakgrunnen, endre hvilken som helst farge eller bakgrunn selv, og trykk på _Apply theme_ når du liker det. Huk av for _A full theme_ for å få ett med alt et tema kan inneholde: lyst og mørkt, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, pekere og logoer. _In this theme_ viser hva et tema har og legger til det det mangler, så et enkelt ett kan vokse senere.
- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og finjuster deretter så mye du vil.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet på `Super + Alt + Space`.

### Hva `colors.toml` gir tema til

Hovedfilen du må finjustere er `colors.toml`. Den definerer fargesettet som brukes til å generere oppsett for:

- Hele Omarchy-skallet (topplinje, meny, varsler, OSD og låseskjerm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnslyset på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`-filen din. Da pares det automatisk med lys modus for alle appene. (Å legge en tom fil kalt `light.mode` i roten av temaet ditt fungerer også.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om passordet til disken ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for feil passord. Det er ingenting ekstra du må levere til dem, men et tema kan: en `splash/unlock.png` tar plassen til logoen, og en `splash/shutdown.png` ikonet på avslutningsskjermen. Små bilder på opptil 320 x 200 piksler behandles som pixel art og forstørres i hele trinn; større bilder gjengis jevnt i full oppløsning (opptil 1920 x 1200 for opplåsing og 960 x 540 for avslutning). For å få ett til å bevege seg legger du de neste bildene ved siden av det som `unlock-2.png`, `unlock-3.png` og så videre (eller `shutdown-2.png`), opptil 16 med samme størrelse: opplåsingsbildet spiller mens disken låses opp, og avslutningsbildet til maskinen er av. En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` brukes ikke. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse på deg med en lyd når du logger inn. Legg en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund kuttes. Oppstartslyder er av til du slår dem på under _Appearance > Sounds > Startup_, som også spiller av gjeldende temas lyd så du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Ikoner, pekere, en skjermsparer og fonter

Et tema kan gå utover farger og ta med sine egne av hvert. De vises mens temaet ditt er på, og det folk selv hadde valgt, kommer tilbake med det neste:

- `icons/` inneholder appikoner, lagt ut som [et ikonsett](39-themes.md).
- `cursors/` inneholder musepekere, lagt ut som et pekersett.
- `screensaver/` inneholder en `screensaver.mp4` som går i løkke, eller en `screensaver.frag`-shader som grafikkortet skal tegne.
- `fonts/` inneholder fonter for topplinjen, menyer og varsler. `family`, navnet på fonten, og `file`, filen dens i mappen, velger én: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder fonten folk valgte, med mindre en `theme.toml` har en `font` under `[terminal]`.

### Gi tema til apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du selv lære Omarchy å gi den tema med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter oppsettet den genererer pluss filendelsen `.tpl`, og skriv oppsettet med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med det temaets farger.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen du kan kopiere fra. Den lister hver variabel du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine går foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Navngi repoet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjon. Det `[themename]` blir mappenavnet til temaet, så det finnes regler for det:

- Det må begynne med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere noens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to temetypene forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt sammen.
- **Et tema installert fra noen annens repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som fjernes fra et installert tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminaloppsettene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Et terminaloppsett navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt nøyaktig som temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og eventuelle ikoner, pekere, skjermsparer og fonter beholdes alle. Bare det som ble fjernet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt de filene. Legg de samme utseendene i en `theme.toml` i stedet, så fungerer de for alle som installerer det.

Omarchy skiller de to typene fra hverandre etter om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminaler er, vinduenes oppsett, mellomrom, hjørner, skygger, animasjoner, tittellinjer og bilderammer, topplinjen, menyen og panelene, musepekerne og logoen i About. Den kan også ordne topplinjen, dokken og ikonene på skrivebordet, og dine kommer tilbake når du bytter til et annet tema. Da er det bare bildene som ligger ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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
