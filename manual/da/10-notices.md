# Meddelelser

Notifikationer lander i øverste højre hjørne af den fokuserede skærm. Du kan også hurtigt få adgang til dato og klokkeslæt, batteristatus og det aktuelle vejr ved hjælp af genvejsmeddelelserne.

## Notifikationer

Notifikationer fra samme app eller websted stables i en bunke, så en snakkesalig Slack-kanal ikke skubber din fejlslagne build af skærmen. Hold markøren over en bunke for at folde den ud; der glider ikke noget nyt ind under din markør, mens du læser. Klik på et kort for at springe til, hvor det kom fra, højreklik, midterklik, eller tryk på ✕ for at afvise det.

Kort tilbyder det, de bærer: _Kopiér kode_ til bekræftelseskoder (holdes ude af [udklipsholderhistorik](08-unified-clipboard-history.md) og ryddes efter et minut) plus alle de knapper, appen leverer. Links i en notifikations tekst åbnes, når der klikkes på dem.

`Super + ,` afviser den nyeste notifikation, eller åbner det, den peger på, når den tilbyder det, `Super + Alt + ,` afviser kun den seneste, `Super + Shift + ,` afviser dem alle, og `Super + Shift + Alt + ,` åbner historikken. For at bruge dem uden musen skal du trykke på `Super + Ctrl + ,`. Den nyeste notifikation vælges, og dens knapper nummereres: tryk på et tal for at bruge en, `Enter` for at klikke på notifikationen, `↑` og `↓` for at flytte mellem notifikationer, `Delete` for at afvise en og `Esc` for at give tastaturet tilbage. Den giver også slip af sig selv efter et par sekunders inaktivitet.

Når du dæmper notifikationer, holdes de tilbage, undtagen Omarchys egne bekræftelser, nødalarmer og bekræftelseskoder, som du bad om for et øjeblik siden. Notifikationer holdes tilbage på samme måde, mens et vindue er i fuld skærm på den pågældende skærm, så et spil eller en video ikke afbrydes. Sæt de seneste par stykker tilbage på skærmen, holdt tilbage eller ej, med `Super + Shift + Alt + ,`. Historikken gemmes i en dag.

## Genvejsmeddelelser

### Dato og klokkeslæt

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vejr

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Placeringen registreres ud fra din IP-adresse, hvilket som regel er tæt nok, men ikke altid. Du kan præcisere den med `omarchy weather location --set Malibu`, eller være nøjagtig ved at tilføje koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kør `omarchy weather location` alene for at se, hvor den tror, du er, og `--clear` for at gå tilbage til automatisk registrering.

Enheder følger det fastgjorte steds land, når et sådant er gemt, og hvis du vælger et søgeforslag, gemmes dets land for dig. Fra CLI'en skal du angive en kode på to bogstaver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` holder Melbourne i °C på en `en_US`-session, selv når wttr.in ikke er tilgængelig. Uden et gemt land følger enheder det land, wttr.in rapporterer, og derefter sessionens locale.

### Batteri

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
