# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for alle apper den gir tema til. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å se bare bakgrunnen, endre en farge eller bakgrunnen selv, og trykk på _Bruk tema_ når du er fornøyd. Kryss av for _Et fullstendig tema_ for å få et tema med alt et tema kan inneholde: lyst og mørkt, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, markører og logoer. _I dette temaet_ viser hva et tema har og legger til det som mangler, slik at et enkelt tema kan vokse senere.
- **For hånd.** Kopier et av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertens lyst.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema i et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra appoversikten med `Super + Alt + Space`.

### Hva colors.toml gir tema til

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinjen, menyen, varsler, OSD og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Tastaturbaklyset
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk koblet til lys modus for alle appene. (Det fungerer også å legge en tom fil med navnet `light.mode` i roten av temaet ditt.)

### Oppstarts- og påloggingsskjermer

Skjermen som ber om passordet til disken ved oppstart, og påloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Du trenger ikke å ta med noe ekstra for dem, og et temas `unlock.png` eller `preview-unlock.png` blir ikke brukt. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet; alt over to og et halvt sekund blir kuttet av. Oppstartslyder er av til du slår dem på under _Utseende > Lyder > Oppstart_, som også spiller av det gjeldende temaets lyd slik at du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Ikoner, markører, en skjermsparer og fonter

Et tema kan gå utover farger og ta med sine egne av hver type. De vises mens temaet ditt er på, og det folk selv hadde valgt, kommer tilbake med det neste:

- `icons/` inneholder appikoner, organisert som [et ikonsett](39-themes.md).
- `cursors/` inneholder musemarkører, organisert som et markørsett.
- `screensaver/` inneholder en `screensaver.mp4` som går i loop, eller en `screensaver.frag`-shader som grafikkortet tegner.
- `fonts/` inneholder fonter for linjen, menyene og varslene. `family`, navnet på fonten, og `file`, filen dens i mappen, velger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et tema med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder fonten folk har valgt.

### Tema til apper Omarchy ikke dekker

Hvis du bruker en app som ikke står på listen over, kan du selv lære Omarchy å gi den tema med en mal. Legg en fil i `~/.config/omarchy/themed/` med navnet til konfigurasjonen den genererer pluss filendelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, blir filen generert på nytt med fargene fra det temaet.

I den mappen ligger det en `alacritty.toml.tpl.sample` med utfyllende kommentarer som du kan kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimal RGB. Malene dine har prioritet over Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuer temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med den URL-en via _Utseende > Tema > Installer_ i Omarchy-menyen (`Super + Space`).

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjon. Det `[themename]` blir navnet på temaets mappe, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, blir avvist ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` kan alle installeres uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere en annens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene temaer forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy tar i bruk alt sammen.
- **Et tema installert fra en annens repo** med `omarchy theme install` beholder alt som er farger, og mister den lille håndfullen filer som ville kjørt kode på maskinen din.

Hva som blir fjernet fra et installert tema, og hvorfor:

| Fil | Hvorfor den blir fjernet |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved pålogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt akkurat slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og eventuelle ikoner, markører, skjermsparer og fonter blir alle beholdt. Bare det som ble fjernet, blir generert på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt de filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer det for alle som installerer det.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når den kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminalene er, vinduenes oppsett, mellomrom, hjørner, skygger og animasjoner, linjen, menyen og panelene, musemarkørene og logoen i Om. Da ligger bare bildene ved siden av den, og de eldre filene blir ignorert. Den kan også inneholde en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle innstillinger er listet opp her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
