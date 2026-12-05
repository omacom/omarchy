# Varsler

Varsler havner øverst til høyre på skjermen som er i fokus. Du kan også raskt få fram dato og klokkeslett, batteristatus og aktuelt vær med hurtigtastvarslene.

## Varsler

Varsler fra samme app eller nettsted stables i en bunke, så en pratsom Slack-kanal ikke dytter byggfeilen din ut av skjermen. Hold pekeren over en bunke for å vifte den ut; ingenting nytt glir inn under pekeren mens du leser. Klikk på et kort for å hoppe dit det kom fra, høyreklikk, midtklikk eller trykk på ✕ for å lukke det.

Kort tilbyr det de bærer med seg: _Kopier kode_ for verifiseringskoder (holdes utenfor [utklippstavlehistorikken](08-unified-clipboard-history.md) og tømmes etter ett minutt), pluss eventuelle knapper appen tilbyr. Lenker i teksten i et varsel åpnes når du klikker på dem.

`Super + ,` lukker det nyeste varselet, eller åpner det det peker til når det tilbyr det, `Super + Alt + ,` lukker bare det siste, `Super + Shift + ,` lukker alle, og `Super + Shift + Alt + ,` åpner historikken. For å bruke dem uten mus trykker du `Super + Ctrl + ,`. Det nyeste varselet er valgt og knappene er nummerert: trykk på et tall for å bruke en, `Enter` for å klikke på varselet, `↑` og `↓` for å flytte mellom varsler, `Delete` for å lukke ett, og `Esc` for å gi tastaturet tilbake. Den slipper også taket av seg selv etter noen sekunders inaktivitet.

Å dempe varsler holder dem tilbake, unntatt Omarchys egne bekreftelser, nødvarsler og verifiseringskoder, som du ba om for et øyeblikk siden. Varsler holdes tilbake på samme måte mens et vindu er i fullskjerm på den skjermen, så et spill eller en video ikke blir avbrutt. Sett de siste få tilbake på skjermen, holdt tilbake eller ikke, med `Super + Shift + Alt + ,`. Historikken oppbevares i én dag.

## Hurtigtastvarsler

### Dato og klokkeslett

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vær

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Stedet oppdages fra IP-adressen din, noe som vanligvis er nært nok, men ikke alltid. Du kan spisse det med `omarchy weather location --set Malibu`, eller være nøyaktig ved å legge til koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kjør `omarchy weather location` alene for å se hvor den tror du er, og `--clear` for å gå tilbake til automatisk oppdagelse.

Enheter følger landet til det festede stedet når ett er lagret, og å velge et søkeforslag lagrer landet for deg. Fra CLI sender du en kode på to bokstaver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` holder Melbourne i °C på en `en_US`-økt selv når wttr.in er utilgjengelig. Uten et lagret land følger enheter landet som wttr.in rapporterer, deretter øktens lokale innstillinger.

### Batteri

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
