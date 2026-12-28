# Je eigen thema maken

Een thema is een map in `~/.config/omarchy/themes`. Het hart ervan is één kleurenbestand, `colors.toml`, dat Omarchy omzet in bijpassende configuraties voor elke app die het van een thema voorziet. Zolang je thema in die map staat, is het opgenomen in het menu voor themaselectie.

Er zijn drie manieren om er een te maken:

- **Met een agent.** Kies _Vibe Studios > Theme_ in het agentpaneel, open Theme Studio vanuit de app launcher, of voer `omarchy studio theme` uit, en beschrijf een look, een sfeer of een plaats. Theme Studio tekent het thema als een bureaublad terwijl je agent eraan werkt. Klik op het bureaublad om het menu en de panelen te zien, en nog een keer om alleen de achtergrond te zien, wijzig zelf een kleur of achtergrond, en druk op _Apply theme_ wanneer je tevreden bent. Vink _A full theme_ aan om er een te krijgen met alles wat een thema kan bevatten: licht en donker, vensterhoeken, tussenruimtes en randen, animaties, doorzichtige terminals, menu's, cursors en logo's. _In this theme_ laat zien wat een thema heeft en voegt toe wat het mist, zodat een eenvoudig thema later kan groeien.
- **Met de hand.** Kopieer een van de bestaande thema's als basis (kijk in `/usr/share/omarchy/themes`) en pas het daarna naar hartenlust aan.
- **Met Aether.** Met de meegeleverde Aether-applicatie maak je een nieuw thema via een fijne GUI om met kleuren te spelen en naar achtergronden te zoeken. Start hem vanuit het app-overzicht met `Super + Alt + Space`.

### Wat `colors.toml` allemaal van een thema voorziet

Het belangrijkste bestand dat je moet aanpassen is `colors.toml`. Het definieert de kleurenset die wordt gebruikt om configuraties te genereren voor:

- De volledige Omarchy-shell (bovenbalk, menu, meldingen, OSD en vergrendelscherm) en Hyprland
- De terminal (Foot/Alacritty/Ghostty/Kitty) en btop
- Chrome en andere Chromium-browsers
- Neovim, Helix, VSCode en Obsidian
- Qt-apps, de app-iconen, de invoermethode en de kiezer voor het delen van je scherm
- De achtergrondverlichting van het toetsenbord
- Verschillende AI-tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Lichte modus

Als je een thema in lichte modus maakt, zet dan `mode = "light"` bovenaan je `colors.toml`. Dan wordt het automatisch gekoppeld aan de lichte modus voor alle apps. (Een leeg bestand met de naam `light.mode` in de hoofdmap van je thema neerzetten werkt ook.)

### Opstart- en inlogschermen

Het scherm dat bij het opstarten om het wachtwoord van de schijf vraagt en het inlogscherm tekenen het Omarchy-logo in de `accent`-kleur van je thema op de `background` ervan, met het wachtwoordveld in de `foreground` en `red` voor een verkeerd wachtwoord. Je hoeft er niets extra's voor mee te leveren, maar een thema kan dat wel: een `splash/unlock.png` neemt de plaats van het logo in en een `splash/shutdown.png` die van het icoon op het afsluitscherm. Teken ze als pixelart van maximaal 320 bij 200 pixels en 16 kleuren. Grotere worden tot dat formaat verkleind. Een `unlock.png` of `preview-unlock.png` naast `colors.toml` wordt niet gebruikt. Op Macs met Apple Silicon behoudt het scherm voor het schijfwachtwoord altijd de standaardweergave van Omarchy, ongeacht het thema.

### Opstartgeluid

Een thema kan je met een geluid begroeten wanneer je inlogt. Voeg een `startup.mp3`, `startup.ogg` of `startup.wav` van ongeveer twee seconden toe aan de hoofdmap van je thema; alles voorbij de twee en een halve seconde wordt afgekapt. Opstartgeluiden staan uit totdat je ze inschakelt onder _Appearance > Sounds > Startup_, waar ook het geluid van het huidige thema wordt afgespeeld zodat je het kunt horen. Om het opnieuw te horen, voer je `omarchy theme startup sound play` uit.

### Iconen, cursors, een schermbeveiliging en lettertypen

Een thema kan verder gaan dan kleuren en van elk zijn eigen exemplaren meebrengen. Ze worden weergegeven zolang je thema actief is, en wat mensen zelf hadden gekozen komt terug bij het volgende thema:

- `icons/` bevat app-iconen, ingedeeld zoals [een iconenset](39-themes.md).
- `cursors/` bevat muiscursors, ingedeeld zoals een cursorset.
- `screensaver/` bevat een `screensaver.mp4` die in een lus afspeelt, of een `screensaver.frag` shader die door de grafische kaart getekend wordt.
- `fonts/` bevat lettertypen voor de balk, menu's en meldingen. `family`, de naam van het lettertype, en `file`, het bestand ervan in de map, kiezen er een: onder `[font]` in `shell.toml` voor een thema met een `colors.toml`, of onder `[shell.font]` voor een thema met een `theme.toml`, dat het hele thema bevat en de plaats inneemt van `colors.toml`. De terminal behoudt het lettertype dat mensen hebben gekozen, tenzij een `theme.toml` een `font` heeft onder `[terminal]`.

### Thema's toepassen op apps die Omarchy niet dekt

Als je een app gebruikt die niet in de bovenstaande lijst staat, kun je Omarchy zelf leren die van een thema te voorzien met een sjabloon. Zet een bestand in `~/.config/omarchy/themed/` met de naam van de configuratie die het genereert plus de extensie `.tpl`, en schrijf de configuratie met `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` tot en met `{{ color15 }}` en de rest van het palet als plaatshouders. Elke keer dat je van thema wisselt, wordt het bestand opnieuw gegenereerd met de kleuren van dat thema.

In die map staat een volledig van commentaar voorziene `alacritty.toml.tpl.sample` om van te kopiëren. Daarin staat elke variabele die je kunt gebruiken, plus de modifiers `_strip` en `_rgb` voor apps die hun kleuren zonder de `#` willen of als decimale RGB. Je sjablonen hebben voorrang op die van Omarchy zelf, dus je kunt dit ook gebruiken om te overschrijven hoe een ingebouwde app van een thema wordt voorzien.

### Je thema verspreiden

Om je thema te delen, zet je het op een openbare git-server, zoals GitHub. Daarna kunnen mensen het installeren via _Appearance > Theme > Install_ in het Omarchy-menu (`Super + Space`) met die URL.

Noem de repo `omarchy-[themename]-theme`, en het thema wordt na installatie correct weergegeven als alleen `[themename]` in het menu voor themaselectie. Die `[themename]` wordt de mapnaam van het thema, dus daar gelden regels voor:

- Het moet beginnen met een letter, een cijfer of een underscore.
- De rest mag letters, cijfers, `.`, `_`, `+` en `-` bevatten.
- Hoofdletters worden voor je omgezet naar kleine letters.
- Al het andere, zoals een spatie, een aanhalingsteken of een niet-Engels teken, wordt bij de installatie geweigerd.

Dus `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` en `omarchy-c++-theme` installeren allemaal probleemloos.

Je kunt je thema laten toevoegen aan [de pagina met extra thema's](https://omarchy.org/themes/) door een pull request te sturen naar [de omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Wat een geïnstalleerd thema mag bevatten

Het installeren van iemands thema hoort te veranderen hoe je bureaublad eruitziet, nooit wat het uitvoert. Daarom behandelt Omarchy de twee soorten thema's verschillend:

- **Een thema dat je zelf schrijft** in `~/.config/omarchy/themes` mag bevatten wat je maar wilt. Het is jouw machine en jouw bestand, en Omarchy past alles toe.
- **Een thema dat is geïnstalleerd vanuit de repo van iemand anders** met `omarchy theme install` behoudt alles wat kleur is, en verliest het handjevol bestanden dat code op jouw machine zou uitvoeren.

Wat er uit een geïnstalleerd thema wordt verwijderd, en waarom:

| Bestand | Waarom het wordt verwijderd |
| --- | --- |
| Elk `.lua`-bestand | De `hyprland.lua` van een thema is Lua die je compositor bij het inloggen uitvoert |
| De terminalconfiguraties (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Een terminalconfiguratie benoemt het programma dat je terminal start |
| `vscode.json` | Het benoemt een VSCode-extensie die geïnstalleerd moet worden |

Tenzij het thema een `theme.toml` heeft, werkt al het andere nog precies zoals de auteur van het thema het heeft geschreven: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, de achtergronden, de voorbeeldweergaven en eventuele iconen, cursors, schermbeveiliging en lettertypen blijven allemaal behouden. Alleen wat is verwijderd, wordt op jouw machine opnieuw gegenereerd uit `colors.toml`. Dus als je een thema verspreidt, bouw het dan niet rond die bestanden. Zet dezelfde looks in plaats daarvan in een `theme.toml`, en ze werken voor iedereen die het installeert.

Omarchy onderscheidt de twee soorten aan de hand van de vraag of het thema een eigen git-repo in zich heeft, wat `omarchy theme install` achterlaat wanneer het kloont.

## Eén bestand voor het hele thema

Een `theme.toml` kan alles bevatten: de kleuren, hoe doorzichtig terminals zijn, de indeling van de vensters, tussenruimtes, hoeken, schaduwen, animaties, titelbalken en afbeeldingskaders, de balk, het menu en de panelen, de muiscursors en het logo in About. Dan staan alleen de afbeeldingen ernaast, en worden de oudere bestanden genegeerd. Het kan ook een lichte en een donkere versie van het thema bevatten:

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
