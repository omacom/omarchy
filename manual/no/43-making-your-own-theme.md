# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende oppsett for hver app det setter tema på. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage ett på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se bakgrunnen uten vinduer, endre hvilken som helst farge eller bakgrunn selv, og trykk på _Apply theme_ når du liker det.
- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertets lyst.
- **Med Aether.** Med den medfølgende appen Aether kan du lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra appoversikten med `Super + Alt + Space`.

### Hva colors.toml setter tema på

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere oppsett for:

- Hele Omarchy-skallet (topplinje, meny, varsler, OSD og låseskjerm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnsbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk koblet til lys modus for alle appene. (Det fungerer også å legge en tom fil med navnet `light.mode` i roten av temaet ditt.)

### Oppstarts- og påloggingsskjermer

Skjermen som ber om passordet til disken ved oppstart, og påloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for feil passord. Det er ingenting ekstra å levere med for dem, og temaets `unlock.png` eller `preview-unlock.png` blir ikke brukt. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Tema på apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du selv lære Omarchy å sette tema på den med en mal. Legg en fil i `~/.config/omarchy/themed/` med navn etter oppsettet den genererer pluss filendelsen `.tpl`, og skriv oppsettet med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med fargene fra det temaet.

Det ligger en fullstendig kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine går foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med den URL-en via _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`).

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjon. Det `[themename]` blir navnet på temaets mappe, så det finnes regler for det:

- Det må begynne med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere noen andres tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to temavariantene ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt sammen.
- **Et tema installert fra noen andres repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen med filer som ville kjørt kode på maskinen din.

Hva som fjernes fra et installert tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Temaets `hyprland.lua` er Lua som kompositoren din kjører ved pålogging |
| Terminaloppsettene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Et terminaloppsett navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Alt annet fungerer fortsatt akkurat slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene beholdes alle. Bare det som ble fjernet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt de filene.

Omarchy skiller de to variantene fra hverandre ved å se om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.
