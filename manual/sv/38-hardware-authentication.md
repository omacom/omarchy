# Hårdvaruautentisering

Du behöver inte skriva in ditt lösenord varje gång. Omarchy kan autentisera dig med din laptops fingeravtryckssensor eller en FIDO2-säkerhetsnyckel. Båda konfigureras från Omarchy-menyn (`Super + Space`).

| | Fingeravtryck | FIDO2-nyckel |
| --- | --- | --- |
| Lås upp från låsskärmen | Ja | Nej |
| `sudo` i terminalen | Ja | Ja |
| Systemets behörighetsfrågor | Ja | Ja |

### Autentisering med fingeravtryck

Kör _Setup > Security > Fingerprint_ i Omarchy-menyn. Det öppnar ett fingeravtryck i helskärm som fylls i när du rör vid sensorn. Bakom kulisserna installerar Omarchy fingeravtryckspaketet, registrerar ditt avtryck och verifierar det.

Från och med då kan du använda ditt fingeravtryck för att låsa upp från låsskärmen (som du kan aktivera med `Super + Ctrl + L`), använda sudo och godkänna systemfrågor.

Några saker att känna till:

- När låsskärmen har släckt skärmen vilar sensorn för att spara ström, så väck skärmen med valfri tangent eller styrplattan innan du rör vid den.
- När locket till din laptop är stängt hoppas fingeravtrycksfrågan över automatiskt, så du kommer direkt till lösenordsfrågan istället för att vänta på en sensor du inte kan nå.
- Om du behöver arbeta på ett externt tangentbord som saknar sensor trycker du på `Ctrl + C` när `sudo` frågar efter ditt fingeravtryck.

Ta bort autentisering med fingeravtryck med _Remove > Security > Fingerprint_.

### FIDO2-autentisering

Om du använder en FIDO2-enhet konfigurerar du den med _Setup > Security > Fido2_. Den täcker `sudo` och systemets behörighetsfrågor, men inte upplåsning av din dator.

Ta bort den med _Remove > Security > Fido2_.
