# Lage ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fil med farger, `colors.toml`, som Omarchy gjør om til matchende oppsett for hver app den gir tema til. Så lenge temaet ditt er inne i den mappen, er det med i menyen for valg av tema.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Lag noe kult > Tema_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se bakgrunnen uten vinduer, endre hvilken som helst farge eller bakgrunn selv, og trykk _Bruk tema_ når du liker det.
- **For hånd.** Kopier et av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster det deretter så mye du vil.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet på `Super + Alt + Space`.

### Hva colors.toml gir tema til

Hovedfilen du må justere, er `colors.toml`. Den definerer fargesettet som brukes til å generere oppsett for:

- Hele Omarchy-skallet (topplinjen, menyen, varsler, OSD og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Tastaturbaklyset
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da pares det automatisk med lys modus for alle appene. (Å legge en tom fil som heter `light.mode`, i roten av temaet ditt fungerer også.)

### Oppstarts- og påloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og påloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` ved feil passord. Det er ingenting ekstra å levere for dem, og et temas `unlock.png` eller `preview-unlock.png` blir ikke brukt. På Apple Silicon Mac-er beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Gi tema til apper Omarchy ikke dekker

Hvis du bruker en app som ikke står i listen ovenfor, kan du selv lære Omarchy å gi den tema med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter oppsettet den genererer, pluss en `.tpl`-endelse, og skriv oppsettet med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, regenereres filen med det temaets farger.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen du kan kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifierne `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimal RGB. Malene dine har prioritet over Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Installer > Stil > Tema_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for valg av tema etter installasjon. Det `[themename]` blir temaets mappenavn, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, siffer, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere temaet til noen andre skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene tema ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes`, kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt sammen.
- **Et tema installert fra noen andres repo** med `omarchy theme install` beholder alt som er farge, og mister den lille håndfullen filer som ville kjørt kode på maskinen din.

Hva som droppes fra et installert tema, og hvorfor:

| Fil | Hvorfor den droppes |
| --- | --- |
| Alle `.lua`-filer | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved pålogging |
| Terminaloppsettene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Et terminaloppsett navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Alt annet fungerer fortsatt akkurat slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene blir alle beholdt. Bare det som ble droppet, regenereres fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt de filene.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.
