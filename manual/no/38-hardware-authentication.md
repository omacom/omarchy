# Maskinvareautentisering

Du trenger ikke å skrive inn passordet ditt hver gang. Omarchy kan autentisere deg med fingeravtrykkssensoren på den bærbare datamaskinen din eller en FIDO2-sikkerhetsnøkkel. Begge settes opp fra Omarchy-menyen (`Super + Space`).

| | Fingeravtrykk | FIDO2-nøkkel |
| --- | --- | --- |
| Lås opp fra låseskjermen | Ja | Nei |
| `sudo` i terminalen | Ja | Ja |
| Autorisasjonsforespørsler i systemet | Ja | Ja |

### Autentisering med fingeravtrykk

Kjør _Oppsett > Sikkerhet > Fingeravtrykk_ i Omarchy-menyen. Da åpnes et fingeravtrykk i fullskjerm som fylles ut etter hvert som du berører sensoren. Bak kulissene installerer Omarchy fingeravtrykkspakken, registrerer avtrykket ditt og verifiserer det.

Fra da av kan du bruke fingeravtrykket ditt til å låse opp fra låseskjermen (som du kan utløse med `Super + Ctrl + L`), gå inn i sudo-modus og autorisere systemforespørsler.

Noen ting du bør vite:

- Når låseskjermen har slått av skjermen, hviler sensoren for å spare strøm, så vekk skjermen med en hvilken som helst tast eller styreflaten før du berører den.
- Når lokket på den bærbare datamaskinen er lukket, hoppes forespørselen om fingeravtrykk over automatisk, så du går rett til passordforespørselen i stedet for å vente på en sensor du ikke når.
- Hvis du ellers må jobbe på et eksternt tastatur som ikke har en sensor, trykker du `Ctrl + C` når `sudo` ber om fingeravtrykket ditt.

Fjern autentisering med fingeravtrykk med _Fjern > Sikkerhet > Fingeravtrykk_.

### FIDO2-autentisering

Hvis du bruker en FIDO2-enhet, setter du den opp med _Oppsett > Sikkerhet > Sikkerhetsnøkkel_. Den dekker `sudo` og autorisasjonsforespørsler i systemet, men ikke opplåsing av datamaskinen din.

Fjern den med _Fjern > Sikkerhet > Sikkerhetsnøkkel_.
