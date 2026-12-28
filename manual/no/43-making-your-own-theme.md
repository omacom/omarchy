# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende oppsett for hver app det gir tema til. Så lenge temaet ditt er inne i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og en gang til for å se bare bakgrunnen, endre hvilken som helst farge eller bakgrunn selv, og trykk på _Bruk tema_ når du liker det. Huk av for _Et fullstendig tema_ for å få et med alt et tema kan romme: lys og mørk, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, markører og logoer. _I dette temaet_ viser hva et tema har, og legger til det det mangler, slik at et enkelt tema kan vokse senere.
- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og tilpass det deretter akkurat slik du vil.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet på `Super + Alt + Space`.

### Hva `colors.toml` gir tema til

Hovedfilen du må tilpasse, er `colors.toml`. Den definerer fargesettet som brukes til å generere oppsett for:

- Hele Omarchy-skallet (topplinjen, menyen, varsler, OSD og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnsbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk paret med lys modus for alle appene. (Det fungerer også å slippe en tom fil kalt `light.mode` i roten av temaet ditt.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere til dem, men et tema kan: en `splash/unlock.png` tar plassen til logoen, og en `splash/shutdown.png` ikonet på avslutningsskjermen. Tegn dem som pikselkunst på opptil 320 ganger 200 piksler og 16 farger. Større bilder krympes til det. En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` brukes ikke. På Apple Silicon Mac-er beholder skjermen for diskpassord Omarchy-standardutseendet uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund blir kuttet av. Oppstartslyder er av til du slår dem på under _Utseende > Lyder > Oppstart_, som også spiller av lyden i det gjeldende temaet slik at du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Ikoner, markører, en skjermsparer og skrifter

Et tema kan gå lenger enn farger og ha med sine egne av hver av dem. De vises mens temaet ditt er på, og det folk selv hadde valgt, kommer tilbake med det neste:

- `icons/` inneholder appikoner, organisert som [et ikonsett](39-themes.md).
- `cursors/` inneholder musemarkører, organisert som et markørsett.
- `screensaver/` inneholder en `screensaver.mp4` som går i løkke, eller en `screensaver.frag`-shader som grafikkortet skal tegne.
- `fonts/` inneholder skrifter for linjen, menyene og varslene. `family`, skriftens navn, og `file`, filen dens i mappen, velger én: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder skriften folk har valgt, med mindre en `theme.toml` har en `font` under `[terminal]`.

### Å gi tema til apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du selv lære Omarchy å gi den tema med en mal. Slipp en fil i `~/.config/omarchy/themed/` oppkalt etter oppsettet den genererer pluss filendelsen `.tpl`, og skriv oppsettet med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med det temaets farger.

Det ligger en fullstendig kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine går foran Omarchy sine egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Å distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med den URL-en via _Utseende > Tema > Installer_ i Omarchy-menyen (`Super + Space`).

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjonen. Denne `[themename]` blir temaets mappenavn, så det finnes regler for den:

- Den må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjonstidspunktet.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle helt fint.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere en annens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene temaer forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er maskinen din og filen din, og Omarchy bruker alt sammen.
- **Et tema installert fra en annens repo** med `omarchy theme install` beholder alt som er farge, og mister den lille håndfullen med filer som ville kjørt kode på maskinen din.

Det som slippes fra et installert tema, og hvorfor:

| Fil | Hvorfor den slippes |
| --- | --- |
| Alle `.lua`-filer | En temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminaloppsettene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Et terminaloppsett navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt akkurat slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og eventuelle ikoner, markører, skjermsparer og skrifter beholdes alle. Bare det som ble sluppet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt disse filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer de for alle som installerer det.

Omarchy skiller de to typene fra hverandre etter om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan romme alt: fargene, hvor gjennomsiktige terminaler er, vinduenes oppsett, mellomrom, hjørner, skygger, animasjoner, tittellinjer og bilderammer, linjen, menyen og panelene, musemarkørene og logoen i About. Den kan også ordne linjen, dokken og ikonene på skrivebordet, og dine er tilbake når du bytter til et annet tema. Da ligger bare bildene ved siden av den, og de eldre filene ignoreres. Den kan også romme en lys og en mørk versjon av temaet:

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
