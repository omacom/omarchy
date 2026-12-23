# Thema's

Een thema bepaalt in één keer de kleuren en achtergrond van het hele systeem. Omarchy wordt geleverd met drieëntwintig prachtige thema's. Je kunt ertussen kiezen via _Uiterlijk > Thema_ in het Omarchy-menu (`Super + Space`) of direct naar de themakiezer springen met `Super + Ctrl + T`.

Elk thema geeft vorm aan het bureaublad, de terminal, Neovim, Activity Monitor (btop), je browser (Chrome, Chromium, Edge of Brave) en de volledige Omarchy-shell: bovenbalk, menu, meldingen, pop-ups voor volume en helderheid, en het vergrendelscherm. Voor Obsidian moet je het Omarchy-thema handmatig selecteren via _Uiterlijk > Thema's_ in de app.

Thema's hebben een set achtergrondafbeeldingen waaruit je kunt kiezen met `Super + Ctrl + W`. Zie [achtergronden](40-backgrounds.md) om je eigen achtergronden toe te voegen.

Nog meer thema's vind je op [de pagina met extra thema's](https://omarchy.org/themes/) of je kunt zelfs [je eigen thema maken](43-making-your-own-theme.md).

### App-pictogrammen

De pictogrammen in de app-launcher en het dock worden getekend in de kleuren van je thema, dus ze veranderen met het thema mee. Ze komen uit een pictogrammenset, die je los van het thema kiest onder _Uiterlijk > Pictogrammen_, aan de hand van voorbeelden van elke set, op dezelfde manier als je een thema kiest:

- _Papercraft_ is de standaard: alles wat standaard geïnstalleerd is, getekend in één stijl. Apps die bekend zijn om hun logo, zoals Chrome, HEY of YouTube, behouden hun vorm en nemen de kleuren van het thema over.
- _Arcade_ tekent dezelfde apps als 8-bit pixelart, zoals een oude spelconsole dat zou doen.
- _Original_ toont elke app met het pictogram dat de maker ervan heeft meegegeven.

#### Pictogrammensets installeren en maken

Je kunt een pictogrammenset die iemand anders heeft gemaakt installeren via _Installeren > Stijl > Pictogrammen_ (of `omarchy icons install <git url>`), en hem weer verwijderen onder _Verwijderen > Pictogrammen_. _Bijwerken > Extra pictogrammen_ haalt de nieuwste versie op van de sets die je hebt geïnstalleerd.

Om je eigen set te maken, zet je je pictogrammen in `~/.config/omarchy/icons/<name>/`, één bestand per app, genoemd naar de `Icon=`-regel van het `.desktop`-bestand van de app (de launcher-vermelding):

- Een bestand dat eindigt op `.svg` wordt weergegeven zoals het is.
- Een bestand dat eindigt op `.svg.tpl` wordt getekend in de kleuren van het thema: schrijf `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` of `{{ icon_orange }}` waar een kleur hoort.
- Voeg een `preview.png` toe om je set in de kiezer te tonen. Zonder zo'n bestand tekent Omarchy een voorbeeld op basis van je pictogrammen.

De standaardset in `/usr/share/omarchy/icons/papercraft/` is een goed startpunt. Om één pictogram van de standaardset te wijzigen, zet je jouw versie in `~/.config/omarchy/icons/papercraft/`.

### Opstarten en inloggen

Het scherm dat bij het opstarten van de computer om je schijfwachtwoord vraagt, en het inlogscherm, volgen het thema ook. Elke keer dat je van thema wisselt, nemen ze de achtergrond-, tekst-, accent- en rode kleuren ervan over, dus er is geen apart ontgrendelingsontwerp om te kiezen. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord altijd het standaarduiterlijk van Omarchy, welk thema je ook kiest.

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
