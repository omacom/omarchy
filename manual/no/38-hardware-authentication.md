# Maskinvareautentisering

Du trenger ikke å skrive inn passordet ditt hver gang. Omarchy kan autentisere deg med fingeravtrykkssensoren på den bærbare datamaskinen din eller en FIDO2-sikkerhetsnøkkel. Begge deler settes opp fra Omarchy-menyen (`Super + Space`).

| | Fingeravtrykk | FIDO2-nøkkel |
| --- | --- | --- |
| Lås opp fra låseskjermen | Ja | Nei |
| `sudo` i terminalen | Ja | Ja |
| Meldinger om systemgodkjenning | Ja | Ja |

### Autentisering med fingeravtrykk

Kjør _Oppsett > Sikkerhet > Fingeravtrykk_ i Omarchy-menyen. Da åpnes et fingeravtrykk i fullskjerm som fylles ut etter hvert som du berører sensoren. Bak kulissene installerer Omarchy fingeravtrykkspakken, registrerer avtrykket ditt og bekrefter det.

Fra da av kan du bruke fingeravtrykket ditt til å låse opp fra låseskjermen (som du kan åpne med `Super + Ctrl + L`), gå inn i sudo-modus og godkjenne systemmeldinger.

Noen ting det er verdt å vite:

- Når låseskjermen har slått av skjermen, hviler sensoren for å spare strøm, så vekk skjermen med en hvilken som helst tast eller pekeplaten før du berører den.
- Når lokket på den bærbare datamaskinen er lukket, hoppes fingeravtrykksmeldingen automatisk over, så du går rett til passordmeldingen i stedet for å vente på en sensor du ikke når.
- Hvis du ellers må jobbe på et eksternt tastatur uten sensor, trykker du `Ctrl + C` når `sudo` ber om fingeravtrykket ditt.

Fjern autentisering med fingeravtrykk med _Fjern > Sikkerhet > Fingeravtrykk_.

### FIDO2-autentisering

Hvis du bruker en FIDO2-enhet, setter du den opp med _Oppsett > Sikkerhet > Fido2_. Den dekker `sudo` og meldinger om systemgodkjenning, men ikke opplåsing av datamaskinen.

Fjern den med _Fjern > Sikkerhet > Fido2_.
