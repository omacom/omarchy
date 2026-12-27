# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app den setter tema for. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Vibe Studios > Tema_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å se bare bakgrunnsbildet, endre hvilken som helst farge eller hvilket som helst bakgrunnsbilde selv, og trykk _Bruk tema_ når du liker det. Huk av for _Et komplett tema_ for å få et med alt et tema kan inneholde: lyst og mørkt, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, markører og logoer. _I dette temaet_ viser hva et tema har og legger til det det mangler, så et enkelt tema kan vokse senere.
- **For hånd.** Kopier et av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til du er fornøyd.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet med `Super + Alt + Space`.

### Hva colors.toml setter tema for

Hovedfilen du må justere, er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinjen, menyen, varsler, OSD og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnsbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da pares det automatisk med lys modus for alle appene. (Å legge en tom fil med navnet `light.mode` i roten av temaet ditt fungerer også.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på temaets `background`, med passordfeltet i temaets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere med til dem, og et temas `unlock.png` eller `preview-unlock.png` brukes ikke. På Apple Silicon Mac-er beholder diskpassordskjermen Omarchys standardutseende uansett hvilket tema du bruker.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg til en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund blir klippet bort. Oppstartslyder er av til du slår dem på under _Utseende > Lyder > Oppstart_, som også spiller av lyden til det gjeldende temaet så du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Sette tema på apper Omarchy ikke dekker

Hvis du bruker en app som ikke står i listen over, kan du lære Omarchy å sette tema for den selv med en mal. Legg en fil i `~/.config/omarchy/themed/` med navnet til konfigurasjonen den genererer pluss endelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, regenereres filen med det temaets farger.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine har forrang framfor Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Utseende > Tema > Installer_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjonen. Det `[themename]` blir temaets mappenavn, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere noen andres tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene temaer forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt sammen.
- **Et tema installert fra noen andres repo** med `omarchy theme install` beholder alt som er farge, og mister den lille håndfullen filer som ville kjørt kode på maskinen din.

Hva som fjernes fra et installert tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt nøyaktig slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene beholdes alle sammen. Bare det som ble fjernet, regenereres fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, må du ikke bygge det rundt de filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer det for alle som installerer det.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminalene er, vinduenes oppsett, mellomrom, hjørner, skygger og animasjoner, linjen, menyen og panelene, musemarkørene og logoen i Om. Da ligger bare bildene ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle innstillingene er listet her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
