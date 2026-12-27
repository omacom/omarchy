# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fil med farger, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app det setter tema for. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Vibe Studios > Tema_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se bakgrunnen uten vinduer, endre en farge eller bakgrunnen selv, og trykk på _Bruk tema_ når du liker det.
- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster det så mye du vil.
- **Med Aether.** Den medfølgende Aether-appen lar deg lage et nytt tema med et nydelig GUI for å leke med farger og søke etter bakgrunner. Start den fra appoversikten med `Super + Alt + Space`.

### Hva colors.toml setter tema for

Hovedfilen du må justere, er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinjen, menyen, varslene, OSD-en og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og skjermdelingsvelgeren
- Tastaturbakgrunnslyset
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da kobles det automatisk til lys modus for alle appene. (Det fungerer også å legge en tom fil som heter `light.mode` i roten av temaet ditt.)

### Oppstarts- og påloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og påloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på temaets `background`, med passordfeltet i `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere med dem, og et temas `unlock.png` eller `preview-unlock.png` brukes ikke. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Sette tema for apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du lære Omarchy å sette tema for den selv med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter konfigurasjonen den genererer pluss filendelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med fargene fra det temaet.

Det ligger en fullstendig kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimal RGB. Malene dine har forrang foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Utseende > Tema > Installer_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Kall repoet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjonen. Det `[themename]` blir mappenavnet til temaet, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjonen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere en annens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene tema ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt sammen.
- **Et tema installert fra en annens repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som fjernes fra et installert tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved pålogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt akkurat som temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene beholdes alle. Bare det som ble fjernet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, må du ikke bygge det rundt de filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer det for alle som installerer det.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminalene er, vinduenes oppsett, mellomrom, hjørner, skygger og animasjoner, linjen, menyen og panelene, musepekerne og logoen i Om. Da ligger bare bildene ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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
