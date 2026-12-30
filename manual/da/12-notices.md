# Notifikationer & meddelelser

Notifikationer fra apps og fra Omarchy selv lander i øverste højre hjørne af den fokuserede skærm, medmindre dit tema placerer dem et andet sted. Meddelelser er notifikationer, du selv beder om med en genvejstast: dato og klokkeslæt, batteristatus og det aktuelle vejr.

## Notifikationer

Notifikationer fra den samme app eller det samme websted samles i en stak, så en snakkesalig Slack-kanal ikke skubber din fejlslagne build af skærmen. Hold markøren over en stak for at folde den ud; der glider ikke noget nyt ind under din markør, mens du læser. Klik på et kort for at springe til det sted, det kom fra. Højreklik, midterklik, eller tryk på ✕ for at afvise det.

Kortene tilbyder det, de bringer med sig: _Kopiér kode_ til bekræftelseskoder (holdes ude af [udklipsholderhistorikken](11-unified-clipboard-history.md) og ryddes efter et minut) samt eventuelle knapper, appen leverer. Links i en notifikations tekst åbnes, når du klikker på dem.

### Genvejstaster til notifikationer

| Genvejstast | Funktion |
| --- | --- |
| `Super + ,` | Afvis den nyeste notifikation, eller åbn det, den peger på, når den tilbyder det |
| `Super + Alt + ,` | Afvis kun den sidste |
| `Super + Shift + ,` | Afvis dem alle |
| `Super + Shift + Alt + ,` | Åbn historikken |
| `Super + Ctrl + ,` | Styr notifikationer med tastaturet |
| `Super + Ctrl + Alt + ,` | Gør notifikationer tavse, eller hold op med at gøre dem tavse |

`Super + Ctrl + ,` lader dig bruge notifikationer uden musen. Den nyeste notifikation er valgt, og dens knapper er nummererede: tryk på et tal for at bruge en, `Return` for at klikke på notifikationen, `↑` og `↓` for at bevæge dig mellem notifikationer, `Delete` for at afvise en og `Esc` for at give tastaturet tilbage. Den giver også slip af sig selv efter et par sekunders inaktivitet.

### At gøre notifikationer tavse

`Super + Ctrl + Alt + ,` gør notifikationer tavse (forstyr ikke). Der dukker intet op, mens det er slået til, og indikatoren med den overstregede klokke sidder i den øverste bjælke for at minde dig om, hvorfor skrivebordet er blevet stille. Det findes også under _Trigger > Toggle_ i Omarchy-menuen sammen med de andre [skiftemuligheder](16-toggles-idle-screensaver.md).

Tre typer meddelelser slipper stadig igennem: Omarchys egne bekræftelser på noget, du lige har gjort ("Tema ændret", "Skærmbillede gemt"), kritiske advarsler sendt fra kommandolinjen og bekræftelseskoder. Chatapps, der markerer alt som kritisk for at tvinge sig vej foran dig, kvalificerer sig ikke.

Notifikationer holdes tilbage på samme måde, mens et vindue er i fuld skærm på den pågældende skærm, så et spil eller en video ikke bliver afbrudt.

Intet går dog tabt. Sæt de seneste par stykker tilbage på skærmen, uanset om de blev holdt tilbage eller ej, med `Super + Shift + Alt + ,`. Historikken gemmes i et døgn.

## Meddelelser via genvejstaster

### Dato og tid

`Super + Ctrl + Alt + T`

![En meddelelse, der viser dag, klokkeslæt, dato og ugenummer](images/notice-datetime.webp)

### Vejr

`Super + Ctrl + Alt + W`

![En vejrmeddelelse med den aktuelle temperatur, vind, luftfugtighed og en tredages vejrudsigt](images/notice-weather.webp)

Placeringen registreres ud fra din IP-adresse, hvilket som regel er tæt nok på, men ikke altid. Du kan fastlåse den med `omarchy weather location --set Malibu`, eller være helt præcis ved at tilføje koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kør `omarchy weather location` på egen hånd for at se, hvor den tror, du er, og `--clear` for at gå tilbage til automatisk registrering.

Enheder (°C eller °F) følger det fastlåste steds land, når et sådant er gemt, og hvis du vælger et søgeforslag, gemmes dets land for dig. Fra terminalen kan du angive en landekode på to bogstaver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` holder Melbourne i °C, selv når dit systemsprog er amerikansk engelsk. Uden et gemt land følger enhederne det land, vejrtjenesten rapporterer, og derefter dit systems sprog og formater.

### Batteri

`Super + Ctrl + Alt + B`

![En meddelelse, der viser batteriprocent, tid til fuld opladning og strømforbrug](images/notice-battery.webp)
