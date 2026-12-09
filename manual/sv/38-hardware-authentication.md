# Hårdvaruautentisering

Du behöver inte skriva ditt lösenord varje gång. Omarchy kan autentisera dig med din bärbara dators fingeravtryckssensor eller en FIDO2-säkerhetsnyckel. Båda ställs in från Omarchy-menyn (`Super + Space`).

| | Fingeravtryck | FIDO2-nyckel |
| --- | --- | --- |
| Lås upp från låsskärmen | Ja | Nej |
| `sudo` i terminalen | Ja | Ja |
| Frågor om systemauktorisering | Ja | Ja |

### Fingeravtrycksautentisering

Kör _Ställ in > Säkerhet > Fingeravtryck_ i Omarchy-menyn. Det öppnar ett fingeravtryck i helskärm som fylls i medan du rör vid sensorn. I bakgrunden installerar Omarchy fingeravtryckspaketet, samlar in ditt avtryck och verifierar det.

Från och med då kan du använda ditt fingeravtryck för att låsa upp från låsskärmen (som du kan aktivera med `Super + Ctrl + L`), gå in i sudo-läge och auktorisera systemfrågor.

Några saker att känna till:

- När låsskärmen har släckt skärmen vilar sensorn för att spara ström, så väck skärmen med valfri tangent eller styrplattan innan du rör vid den.
- När locket på din bärbara dator är stängt hoppas fingeravtrycksfrågan över automatiskt, så du går direkt till lösenordsfrågan i stället för att vänta på en sensor du inte kan nå.
- Om du i andra fall behöver arbeta på ett externt tangentbord som inte har någon sensor trycker du på `Ctrl + C` när `sudo` frågar efter ditt fingeravtryck.

Ta bort fingeravtrycksautentisering med _Ta bort > Säkerhet > Fingeravtryck_.

### FIDO2-autentisering

Om du använder en FIDO2-enhet ställer du in den med _Ställ in > Säkerhet > Säkerhetsnyckel_. Den täcker `sudo` och frågor om systemauktorisering, men inte upplåsning av datorn.

Ta bort den med _Ta bort > Säkerhet > Säkerhetsnyckel_.
