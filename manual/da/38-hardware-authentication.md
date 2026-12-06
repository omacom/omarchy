# Hardwaregodkendelse

Du behøver ikke at indtaste din adgangskode hver eneste gang. Omarchy kan godkende dig med din bærbare computers fingeraftrykssensor eller en FIDO2-sikkerhedsnøgle. Begge dele sættes op fra Omarchy-menuen (`Super + Space`).

| | Fingeraftryk | FIDO2-nøgle |
| --- | --- | --- |
| Lås op fra låseskærmen | Ja | Nej |
| `sudo` i terminalen | Ja | Ja |
| Systemgodkendelsesprompter | Ja | Ja |

### Godkendelse med fingeraftryk

Kør _Opsætning > Sikkerhed > Fingeraftryk_ i Omarchy-menuen. Det åbner et fingeraftryk i fuld skærm, som fyldes ud, mens du rører ved sensoren. Bagved installerer Omarchy fingeraftrykspakken, registrerer dit aftryk og bekræfter det.

Derefter kan du bruge dit fingeraftryk til at låse op fra låseskærmen (som du kan aktivere med `Super + Ctrl + L`), gå i sudo-tilstand og godkende systemprompter.

Et par ting, du bør vide:

- Når låseskærmen har slukket skærmen, hviler sensoren for at spare strøm, så væk skærmen med en vilkårlig tast eller touchpad'en, før du rører ved den.
- Når låget på din bærbare computer er lukket, springes fingeraftryksprompten automatisk over, så du går direkte til adgangskodeprompten i stedet for at vente på en sensor, du ikke kan nå.
- Hvis du ellers har brug for at arbejde på et eksternt tastatur, der ikke har en sensor, så tryk på `Ctrl + C`, når `sudo` beder om dit fingeraftryk.

Fjern godkendelse med fingeraftryk med _Fjern > Sikkerhed > Fingeraftryk_.

### FIDO2-godkendelse

Hvis du bruger en FIDO2-enhed, så sæt den op med _Opsætning > Sikkerhed > Fido2_. Den dækker `sudo` og systemgodkendelsesprompter, men ikke oplåsning af din computer.

Fjern den med _Fjern > Sikkerhed > Fido2_.
