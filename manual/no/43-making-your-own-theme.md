# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for alle appene det setter tema på. Så lenge temaet ditt ligger i den mappen, er det med i menyen for valg av tema.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Vibe Studios > Tema_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å bare se bakgrunnsbildet, endre hvilken som helst farge eller bakgrunnsbilde selv, og trykk på _Bruk tema_ når du liker det. Kryss av for _Et fullt tema_ for å få ett med alt et tema kan romme: lyst og mørkt, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, pekere og logoer. _I dette temaet_ viser hva et tema har og legger til det det mangler, så et enkelt tema kan vokse senere.
- **For hånd.** Kopier ett av de eksisterende temaene som base (se i `/usr/share/omarchy/themes`), og juster det så det blir akkurat som du vil.
- **Med Aether.** Den medfølgende Aether-appen lar deg lage et nytt tema med et lekkert GUI der du kan leke med farger og søke etter bakgrunner. Start den fra app-rutenettet på `Super + Alt + Space`.

### Hva colors.toml setter tema på

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinje, meny, varsler, OSD og låseskjerm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Baklyset på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk paret med lys modus for alle appene. (Det fungerer også å slippe en tom fil som heter `light.mode` i roten av temaet ditt.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om passordet til disken ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere til dem, men et tema kan det: en `splash/unlock.png` tar plassen til logoen, og en `splash/shutdown.png` ikonet på avslutningsskjermen. Tegn dem som pikselkunst på opptil 320 ganger 200 piksler og 16 farger. Større bilder blir krympet til det. En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` blir ikke brukt. På Apple Silicon Mac-er beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt over to og et halvt sekund blir kuttet av. Oppstartslyder er av til du slår dem på under _Utseende > Lyder > Oppstart_, som også spiller av lyden til det gjeldende temaet så du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Ikoner, pekere, en skjermsparer og skrifter

Et tema kan gå lenger enn farger og ta med sine egne av hver. De vises mens temaet ditt er på, og det folk selv hadde valgt, kommer tilbake med det neste:

- `icons/` rommer appikoner, lagt ut som [et ikonsett](39-themes.md).
- `cursors/` rommer musepekere, lagt ut som et pekersett.
- `screensaver/` rommer en `screensaver.mp4` som går i løkke, eller en `screensaver.frag`-shader som grafikkortet skal tegne.
- `fonts/` rommer skrifter for topplinjen, menyene og varslene. `family`, skriftens navn, og `file`, filen dens i mappen, velger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som rommer hele temaet og tar plassen til `colors.toml`. Terminalen beholder skriften folk har valgt.

### Tema for apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du selv lære Omarchy å sette tema på den med en mal. Slipp en fil i `~/.config/omarchy/themed/` oppkalt etter konfigurasjonen den genererer pluss en `.tpl`-endelse, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, blir filen generert på nytt med fargene til det temaet.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen å kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB. Malene dine går foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Utseende > Tema > Installer_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, og temaet vises riktig som bare `[themename]` i menyen for valg av tema etter installasjon. Det `[themename]` blir katalognavnet til temaet, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et tegn som ikke er engelsk, blir avvist ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle helt fint.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere andres tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Så Omarchy behandler de to typene tema forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er maskinen din og filen din, og Omarchy bruker alt sammen.
- **Et tema installert fra andres repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som slippes fra et installert tema, og hvorfor:

| Fil | Hvorfor den slippes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt akkurat som temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og eventuelle ikoner, pekere, skjermsparer og skrifter blir alle beholdt. Bare det som ble sluppet, blir generert på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, må du ikke bygge det rundt de filene. Legg samme utseende i en `theme.toml` i stedet, og det fungerer for alle som installerer det.

Omarchy skiller de to typene fra hverandre etter om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan romme alt: fargene, hvor gjennomsiktige terminalene er, vinduenes oppsett, mellomrom, hjørner, skygger og animasjoner, topplinjen, menyen og panelene, musepekerne og logoen i Om. Deretter ligger bare bildene ved siden av den, og de eldre filene blir ignorert. Den kan også romme en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle innstillingene er listet opp her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
