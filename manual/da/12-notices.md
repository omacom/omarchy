# Notifikationer og beskeder

Notifikationer fra apps og fra Omarchy selv lander i øverste højre hjørne af den fokuserede skærm. Beskeder er notifikationer, du selv beder om med en genvejstast: dato og klokkeslæt, batteristatus og aktuelt vejr.

## Notifikationer

Notifikationer fra samme app eller website stables i en bunke, så en snakkesalig Slack-kanal ikke skubber din fejlslagne build ud af skærmen. Hold markøren over en bunke for at vifte den ud; der glider ikke noget nyt ind under markøren, mens du læser. Klik på et kort for at springe til, hvor det kom fra. Højreklik, midterklik, eller tryk på ✕ for at afvise det.

Kort tilbyder det, de bærer på: _Kopiér kode_ til bekræftelseskoder (holdes ude af [udklipsholderhistorik](11-unified-clipboard-history.md) og ryddes efter et minut), plus de knapper, appen stiller til rådighed. Links i en notifikations tekst åbnes, når der klikkes på dem.

### Genvejstaster til notifikationer

| Genvejstast | Funktion |
| --- | --- |
| `Super + ,` | Afvis den nyeste notifikation, eller åbn det, den peger på, når den tilbyder det |
| `Super + Alt + ,` | Afvis kun den seneste |
| `Super + Shift + ,` | Afvis dem alle |
| `Super + Shift + Alt + ,` | Åbn historikken |
| `Super + Ctrl + ,` | Styr notifikationer med tastaturet |
| `Super + Ctrl + Alt + ,` | Sæt notifikationer på lydløs, eller slå lydløs fra igen |

`Super + Ctrl + ,` lader dig bruge notifikationer uden musen. Den nyeste notifikation er valgt, og dens knapper er nummererede: tryk på et tal for at bruge en, `Return` for at klikke på notifikationen, `↑` og `↓` for at flytte mellem notifikationer, `Delete` for at afvise en og `Esc` for at give tastaturet tilbage. Den slipper også af sig selv efter et par sekunders inaktivitet.

### Slå notifikationer fra

`Super + Ctrl + Alt + ,` sætter notifikationer på lydløs (forstyr ikke). Der dukker intet op, mens det er slået til, og indikatoren med den overstregede klokke sidder i topbjælken for at minde dig om, hvorfor skrivebordet er blevet stille. Den findes også under _Trigger > Toggle_ i Omarchy-menuen sammen med de andre [til-/frakoblinger](16-toggles-idle-screensaver.md).

Tre slags beskeder slipper stadig igennem: Omarchys egne bekræftelser på noget, du lige har gjort ("Tema ændret", "Skærmbillede gemt"), kritiske advarsler sendt fra kommandolinjen og bekræftelseskoder. Chat-apps, der markerer alt som kritisk for at mase sig vej ind foran dig, kvalificerer sig ikke.

Notifikationer holdes tilbage på samme måde, mens et vindue er i fuldskærm på den pågældende skærm, så et spil eller en video ikke bliver afbrudt.

Intet går dog tabt. Sæt de seneste par stykker tilbage på skærmen, holdt tilbage eller ej, med `Super + Shift + Alt + ,`. Historikken gemmes i et døgn.

## Beskeder via genvejstaster

### Dato og klokkeslæt

`Super + Ctrl + Alt + T`

![En besked, der viser dag, klokkeslæt, dato og ugenummer](images/notice-datetime.webp)

### Vejr

`Super + Ctrl + Alt + W`

![En vejrmeddelelse med aktuel temperatur, vind, luftfugtighed og en tredages vejrudsigt](images/notice-weather.webp)

Placeringen registreres ud fra din IP-adresse, hvilket som regel er tæt nok på, men ikke altid. Du kan fastlåse den med `omarchy weather location --set Malibu`, eller være helt præcis ved at tilføje koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kør `omarchy weather location` alene for at se, hvor den tror, du er, og `--clear` for at gå tilbage til automatisk registrering.

Enheder (°C eller °F) følger det fastlåste steds land, når ét er gemt, og at vælge et søgeforslag gemmer dets land for dig. Fra terminalen skal du angive en landekode på to bogstaver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` holder Melbourne i °C, selv når dit systemsprog er amerikansk engelsk. Uden et gemt land følger enhederne det land, vejrtjenesten rapporterer, og derefter dit systems sprog og formater.

### Batteri

`Super + Ctrl + Alt + B`

![En besked, der viser batteriprocent, tid til fuld opladning og strømforbrug](images/notice-battery.webp)
