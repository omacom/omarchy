# Thema's

Een thema bepaalt in één keer de kleuren en achtergrond van het hele systeem. Omarchy wordt geleverd met dertig prachtige thema's. Je kunt ertussen kiezen via _Appearance > Theme > Choose_ in het Omarchy-menu (`Super + Space`) of direct naar de themakiezer springen met `Super + Ctrl + T`.

Elk thema geeft stijl aan het bureaublad, de terminal, Neovim, Activity Monitor (btop), je browser (Chrome, Chromium, Edge of Brave) en de hele Omarchy-shell: bovenbalk, menu, meldingen, pop-ups voor volume en helderheid, en het vergrendelscherm. Voor Obsidian moet je het Omarchy-thema handmatig selecteren via _Appearance > Themes_ in de app zelf.

Thema's hebben een set achtergrondafbeeldingen waaruit je kunt kiezen met `Super + Ctrl + W`. Zie [achtergronden](40-backgrounds.md) om je eigen achtergronden toe te voegen.

_Vintage Machines_ is een eigen kaart bijna aan het einde. Druk op `Enter` om deze te openen en kies uit _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ en _Omac OS X_, die het hele bureaublad in een andere computer veranderen, met hun eigen pictogrammen, aanwijzers, titelbalk, balk, schermbeveiliging en vergrendelscherm. Met `Escape` ga je terug.

De laatste kaart, _More themes_, opent de thema's die door de community zijn gemaakt op [themes.omarchy.org](https://themes.omarchy.org). Typ om te zoeken en druk op `Enter` om het door jou gekozen thema te installeren en ernaar over te schakelen. Via _Appearance > Theme > Update_ krijg je de nieuwste versies ervan. Je kunt ook [je eigen thema maken](43-making-your-own-theme.md).

### Muiscursors

Open _Appearance > Cursors > Choose_ om de sets in je huidige kleuren te bekijken. **Kite**, de standaard, heeft een gevouwen aanwijzer en een draaiende ring. **Arcade** combineert hoekige randen en een pixelzandloper met de Arcade-pictogrammen. **Monolith** is de sobere: een staartloze wig, rechte randen en harde hoeken overal, en een ring van blokken tijdens het wachten. Alle drie volgen je kleuren wanneer je van thema wisselt. Kies **Adwaita** om terug te keren naar de standaardcursor.

Cursorthema's die je zelf installeert, uit een pakket of in `~/.local/share/icons`, verschijnen in dezelfde kiezer met hun eigen voorbeeld. Ze behouden hun eigen kleuren.

Je kunt ook `omarchy cursors list`, `omarchy cursors current` en `omarchy cursors set Kite` uitvoeren. Installeer een set uit een Git-repository via _Appearance > Cursors > Install_ of met `omarchy cursors install <git-url>`. Om er een te verwijderen, gebruik je _Appearance > Cursors > Remove_ of `omarchy cursors remove <name>`. Als je de actieve set verwijdert, komt Kite terug.

De bureaubladaanwijzer verandert onmiddellijk. Als een venster nog steeds de vorige aanwijzer toont, sluit je de app en open je deze opnieuw vanuit de launcher. Qt-, Electron-, XWayland- en Flatpak-apps kunnen de cursor behouden die ze bij het opstarten hebben geladen. Een terminal die je al open had, kan de vorige keuze doorgeven aan zijn onderliggende processen.

### App-pictogrammen

De pictogrammen in de app-launcher en het dock worden getekend in de kleuren van je thema, dus ze veranderen mee. Ze komen uit een pictogrammenset, die je los van het thema kiest via _Appearance > Icons > Choose_, uit voorbeelden van elke set, op dezelfde manier als je een thema kiest:

- _Papercraft_ is de standaard: alles wat meegeleverd wordt geïnstalleerd, getekend in één stijl. Apps die bekend zijn om hun logo, zoals Chrome, HEY of YouTube, behouden hun vorm en nemen de kleuren van het thema over.
- _Arcade_ tekent dezelfde apps als 8-bit pixelart, zoals een oude spelconsole dat zou doen.
- _Cutout_ tekent ze als vette, met de hand uitgeknipte prints met een papieren rand. Het is de set waar _Bound_ mee wordt geleverd.
- _Original_ toont elke app met het pictogram dat de maker eraan heeft gegeven.

#### Pictogrammensets installeren en maken

Je kunt een pictogrammenset die iemand anders heeft gemaakt installeren via _Appearance > Icons > Install_ (of `omarchy icons install <git url>`), en deze weer verwijderen via _Appearance > Icons > Remove_. _Appearance > Icons > Update_ haalt de nieuwste versie op van de sets die je hebt geïnstalleerd.

Om je eigen set te maken, zet je je pictogrammen in `~/.config/omarchy/icons/<name>/`, één bestand per app, vernoemd naar de `Icon=`-regel van het `.desktop`-bestand van de app (de vermelding in de launcher):

- Een bestand dat eindigt op `.svg` wordt weergegeven zoals het is.
- Een bestand dat eindigt op `.svg.tpl` wordt getekend in de kleuren van het thema: schrijf `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` of `{{ icon_orange }}` waar een kleur moet komen.
- Voeg een `preview.png` toe om je set in de kiezer te tonen. Zonder zo'n bestand tekent Omarchy een voorbeeld op basis van je pictogrammen.

De standaardset in `/usr/share/omarchy/icons/papercraft/` is een goed startpunt. Om één pictogram van de standaardset te wijzigen, zet je jouw versie in `~/.config/omarchy/icons/papercraft/`.

### Opstarten en inloggen

Het scherm dat bij het opstarten van de computer om je schijfwachtwoord vraagt, en het inlogscherm, volgen het thema ook. Elke keer dat je van thema wisselt, nemen ze de achtergrond, tekst, accent- en rode kleuren ervan over, en de eigen afbeelding in plaats van het Omarchy-logo als het thema er een heeft, dus er is geen apart ontgrendelingsontwerp om te kiezen. Een thema kan ook een afbeelding hebben voor het afsluitscherm. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord de standaardweergave van Omarchy, welk thema je ook gebruikt.

![Het scherm voor het schijfwachtwoord in drie thema's, elk met het Omarchy-logo en wachtwoordveld in de kleuren van dat thema](images/themes-login.webp)

### De thema's

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
