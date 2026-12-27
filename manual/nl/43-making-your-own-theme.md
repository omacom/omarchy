# Je eigen thema maken

Een thema is een map in `~/.config/omarchy/themes`. Het hart ervan is één kleurenbestand, `colors.toml`, dat Omarchy omzet in bijpassende configs voor elke app die het van een thema voorziet. Zolang je thema in die map staat, staat het in het menu voor themaselectie.

Er zijn drie manieren om er een te maken:

- **Met een agent.** Kies _Vibe Studios > Theme_ in het agentpaneel, open Theme Studio vanuit de app launcher, of voer `omarchy studio theme` uit, en beschrijf een uitstraling, een sfeer of een plek. Theme Studio tekent het thema als een desktop terwijl je agent eraan werkt. Klik op de desktop om het menu en de panelen te zien, en opnieuw om alleen de wallpaper te zien, wijzig zelf een kleur of wallpaper, en druk op _Apply theme_ wanneer je tevreden bent. Vink _A full theme_ aan om er een te krijgen met alles wat een thema kan bevatten: licht en donker, vensterhoeken, tussenruimtes en randen, animaties, doorzichtige terminals, menu's, cursors en logo's. _In this theme_ laat zien wat een thema heeft en voegt toe wat het mist, zodat een eenvoudig thema later kan groeien.
- **Met de hand.** Kopieer een van de bestaande thema's als basis (kijk in `/usr/share/omarchy/themes`), en pas het daarna naar hartenlust aan.
- **Met Aether.** Met de meegeleverde Aether-applicatie maak je een nieuw thema met een mooie GUI om met kleuren te spelen en naar achtergronden te zoeken. Start hem vanuit het app-raster met `Super + Alt + Space`.

### Wat colors.toml van een thema voorziet

Het belangrijkste bestand dat je moet aanpassen is `colors.toml`. Het definieert de kleurenset die wordt gebruikt om configuraties te genereren voor:

- De volledige Omarchy-shell (bovenbalk, menu, meldingen, OSD en vergrendelscherm) en Hyprland
- De terminal (Foot/Alacritty/Ghostty/Kitty) en btop
- Chrome en andere Chromium-browsers
- Neovim, Helix, VSCode en Obsidian
- Qt-apps, de app-pictogrammen, de invoermethode en de kiezer voor scherm delen
- De toetsenbordverlichting
- Verschillende AI-tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Lichte modus

Als je een thema in lichte modus maakt, zet dan `mode = "light"` bovenaan je `colors.toml`. Dan wordt het automatisch gekoppeld aan de lichte modus voor alle apps. (Een leeg bestand met de naam `light.mode` in de hoofdmap van je thema plaatsen werkt ook.)

### Opstart- en inlogschermen

Het scherm dat bij het opstarten om het wachtwoord van de schijf vraagt, en het inlogscherm, tekenen het Omarchy-logo in de `accent`-kleur van je thema op de `background` ervan, met het wachtwoordveld in de `foreground` ervan en `red` voor een verkeerd wachtwoord. Je hoeft er niets extra's voor mee te leveren, en een `unlock.png` of `preview-unlock.png` van een thema wordt niet gebruikt. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord de standaarduitstraling van Omarchy, ongeacht het thema.

### Opstartgeluid

Een thema kan je begroeten met een geluid wanneer je inlogt. Voeg een `startup.mp3`, `startup.ogg` of `startup.wav` van ongeveer twee seconden toe aan de hoofdmap van je thema; alles na tweeënhalve seconde wordt afgekapt. Opstartgeluiden staan uit totdat je ze inschakelt onder _Appearance > Sounds > Startup_, waar ook het geluid van het huidige thema wordt afgespeeld zodat je het kunt horen. Voer `omarchy theme startup sound play` uit om het opnieuw te horen.

### Thema's toepassen op apps die Omarchy niet dekt

Als je een app gebruikt die niet in de bovenstaande lijst staat, kun je Omarchy zelf leren om die van een thema te voorzien met een sjabloon. Plaats een bestand in `~/.config/omarchy/themed/` met de naam van de config die het genereert plus de extensie `.tpl`, en schrijf de config met `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` tot en met `{{ color15 }}`, en de rest van het palet als placeholders. Telkens wanneer je van thema wisselt, wordt het bestand opnieuw gegenereerd met de kleuren van dat thema.

In die map staat een volledig becommentarieerde `alacritty.toml.tpl.sample` om van te kopiëren. Die vermeldt elke variabele die je kunt gebruiken, plus de modifiers `_strip` en `_rgb` voor apps die hun kleuren zonder de `#` willen of als decimale RGB. Je sjablonen krijgen voorrang boven die van Omarchy zelf, dus je kunt dit ook gebruiken om te overschrijven hoe een ingebouwde app van een thema wordt voorzien.

### Je thema verspreiden

Om je thema te delen, zet je het op een openbare git-server, zoals GitHub. Daarna kunnen mensen het installeren met die URL via _Appearance > Theme > Install_ in het Omarchy-menu (`Super + Space`).

Noem de repo `omarchy-[themename]-theme`, en het thema verschijnt na installatie correct als alleen `[themename]` in het menu voor themaselectie. Die `[themename]` wordt de mapnaam van het thema, dus er gelden regels voor:

- Het moet beginnen met een letter, een cijfer of een underscore.
- De rest mag letters, cijfers, `.`, `_`, `+` en `-` bevatten.
- Hoofdletters worden voor je omgezet in kleine letters.
- Al het andere, zoals een spatie, een aanhalingsteken of een niet-Engels teken, wordt geweigerd tijdens de installatie.

Dus `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` en `omarchy-c++-theme` installeren allemaal probleemloos.

Je kunt je thema laten toevoegen aan [de pagina met extra thema's](https://omarchy.org/themes/) door een pull request te sturen naar [de omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Wat een geïnstalleerd thema kan bevatten

Het installeren van iemands thema moet veranderen hoe je desktop eruitziet, nooit wat hij uitvoert. Daarom behandelt Omarchy de twee soorten thema's verschillend:

- **Een thema dat je zelf schrijft** in `~/.config/omarchy/themes` mag alles bevatten wat je maar wilt. Het is jouw machine en jouw bestand, en Omarchy past alles toe.
- **Een thema dat is geïnstalleerd vanuit de repo van iemand anders** met `omarchy theme install` behoudt alles wat kleur is, en verliest het handjevol bestanden dat code op jouw machine zou uitvoeren.

Wat uit een geïnstalleerd thema wordt verwijderd, en waarom:

| Bestand | Waarom het wordt verwijderd |
| --- | --- |
| Elk `.lua`-bestand | De `hyprland.lua` van een thema is Lua die je compositor uitvoert bij het inloggen |
| De terminalconfigs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Een terminalconfig geeft aan welk programma je terminal start |
| `vscode.json` | Het geeft een te installeren VSCode-extensie aan |

Tenzij het thema een `theme.toml` heeft, werkt al het andere nog precies zoals de auteur van het thema het heeft geschreven: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, de achtergronden en de previews blijven allemaal behouden. Alleen wat is verwijderd, wordt op jouw machine opnieuw gegenereerd vanuit `colors.toml`. Dus als je een thema verspreidt, bouw het dan niet rond die bestanden. Plaats dezelfde uitstraling in plaats daarvan in een `theme.toml`, en die werkt voor iedereen die het installeert.

Omarchy onderscheidt de twee soorten aan de hand van de vraag of het thema een eigen git-repo in zich heeft, wat `omarchy theme install` achterlaat wanneer het kloont.

## Eén bestand voor het hele thema

Een `theme.toml` kan alles bevatten: de kleuren, hoe doorzichtig terminals zijn, de lay-out van de vensters, tussenruimtes, hoeken, schaduwen en animaties, de balk, het menu en de panelen, de muiscursors en het logo in About. Daarna staan alleen de afbeeldingen ernaast, en worden de oudere bestanden genegeerd. Het kan ook een lichte en een donkere versie van het thema bevatten:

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

Wissel ertussen met `omarchy theme mode light` en `omarchy theme mode dark`. [Elke instelling staat hier vermeld](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
