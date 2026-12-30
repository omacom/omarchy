# Varsler og meldinger

Varsler fra apper og fra Omarchy selv lander øverst i høyre hjørne på den fokuserte skjermen, med mindre temaet ditt plasserer dem et annet sted. Meldinger er varsler du ber om med en hurtigtast: dato og klokkeslett, batteristatus og været akkurat nå.

## Varsler

Varsler fra samme app eller nettsted stables i en bunke, så en pratsom Slack-kanal ikke dytter byggfeilen din ut av skjermen. Hold musepekeren over en bunke for å spre den ut; ingenting nytt glir inn under pekeren mens du leser. Klikk på et kort for å hoppe til der det kom fra. Høyreklikk, midtklikk eller trykk på ✕ for å lukke det.

Kortene tilbyr det de bærer med seg: _Kopier kode_ for verifiseringskoder (holdt utenfor [utklippstavlehistorikken](11-unified-clipboard-history.md) og fjernet etter ett minutt), pluss eventuelle knapper appen gir. Lenker i teksten i et varsel åpnes når du klikker på dem.

### Hurtigtaster for varsler

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + ,` | Lukk det nyeste varselet, eller åpne det det peker til når det tilbyr det |
| `Super + Alt + ,` | Lukk bare det siste |
| `Super + Shift + ,` | Lukk alle sammen |
| `Super + Shift + Alt + ,` | Åpne historikken |
| `Super + Ctrl + ,` | Styr varsler med tastaturet |
| `Super + Ctrl + Alt + ,` | Demp varsler, eller slutt å dempe dem |

`Super + Ctrl + ,` lar deg bruke varsler uten musen. Det nyeste varselet er valgt, og knappene på det er nummererte: trykk på et tall for å bruke én, `Return` for å klikke på varselet, `↑` og `↓` for å flytte mellom varsler, `Delete` for å lukke ett, og `Esc` for å gi tastaturet tilbake. Det slipper også taket av seg selv etter noen sekunder uten aktivitet.

### Demping av varsler

`Super + Ctrl + Alt + ,` demper varsler (ikke forstyrr). Ingenting dukker opp mens det er på, og indikatoren med den overstrøkne bjellen sitter i topplinjen for å minne deg på hvorfor skrivebordet har blitt stille. Det finnes også under _Utløser > Veksle_ i Omarchy-menyen, sammen med de andre [vekslene](16-toggles-idle-screensaver.md).

Tre typer meldinger slipper fortsatt gjennom: Omarchys egne bekreftelser på noe du nettopp gjorde ("Tema endret", "Skjermbilde lagret"), kritiske varsler sendt fra kommandolinjen og verifiseringskoder. Chat-apper som markerer alt som kritisk for å tvinge seg foran deg, kvalifiserer ikke.

Varsler holdes tilbake på samme måte mens et vindu er i fullskjerm på den skjermen, så et spill eller en video ikke blir avbrutt.

Ingenting går likevel tapt. Sett de siste få tilbake på skjermen, holdt tilbake eller ikke, med `Super + Shift + Alt + ,`. Historikken oppbevares i én dag.

## Meldinger med hurtigtast

### Dato og klokkeslett

`Super + Ctrl + Alt + T`

![En melding som viser dag, klokkeslett, dato og ukenummer](images/notice-datetime.webp)

### Vær

`Super + Ctrl + Alt + W`

![En værmelding med gjeldende temperatur, vind, luftfuktighet og en tredagers værmelding](images/notice-weather.webp)

Stedet oppdages fra IP-adressen din, noe som vanligvis er nært nok, men ikke alltid. Du kan presisere det med `omarchy weather location --set Malibu`, eller være nøyaktig ved å legge til koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kjør `omarchy weather location` alene for å se hvor den tror du er, og `--clear` for å gå tilbake til automatisk oppdaging.

Enheter (°C eller °F) følger landet til det festede stedet når ett er lagret, og å velge et søkeforslag lagrer landet for deg. Fra terminalen sender du med en landkode på to bokstaver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` beholder Melbourne i °C selv når systemspråket ditt er amerikansk engelsk. Uten et lagret land følger enhetene landet værtjenesten rapporterer, deretter systemspråket og formatene dine.

### Batteri

`Super + Ctrl + Alt + B`

![En melding som viser batteriprosent, tid til fulladet og strømforbruk](images/notice-battery.webp)
