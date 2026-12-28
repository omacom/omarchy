# Autenticació per maquinari

No cal que escriguis la contrasenya cada vegada. Omarchy et pot autenticar amb el sensor d'empremta dactilar del portàtil o amb una clau de seguretat FIDO2. Totes dues opcions es configuren des del menú d'Omarchy (`Super + Space`).

| | Empremta dactilar | Clau FIDO2 |
| --- | --- | --- |
| Desbloqueig des de la pantalla de bloqueig | Sí | No |
| `sudo` al terminal | Sí | Sí |
| Sol·licituds d'autorització del sistema | Sí | Sí |

### Autenticació amb empremta dactilar

Ves a _Configuració > Seguretat > Empremta dactilar_ al menú d'Omarchy. Això obre una empremta dactilar a pantalla completa que es va omplint a mesura que toques el sensor. Per darrere, Omarchy instal·la el paquet d'empremta dactilar, recull la teva empremta i la verifica.

A partir d'aleshores, pots fer servir l'empremta dactilar per desbloquejar des de la pantalla de bloqueig (que pots activar amb `Super + Ctrl + L`), entrar en mode sudo i autoritzar les sol·licituds del sistema.

Algunes coses que has de saber:

- Una vegada la pantalla de bloqueig ha apagat la pantalla, el sensor reposa per estalviar energia, així que desperta la pantalla amb qualsevol tecla o amb el panell tàctil abans de tocar-lo.
- Quan la tapa del portàtil està tancada, la sol·licitud d'empremta dactilar se salta automàticament, així que vas directament a la sol·licitud de contrasenya en lloc d'esperar un sensor al qual no pots arribar.
- Si, en cas contrari, necessites treballar amb un teclat extern que no té sensor, prem `Ctrl + C` quan `sudo` et demani l'empremta dactilar.

Elimina l'autenticació amb empremta dactilar amb _Elimina > Seguretat > Empremta dactilar_.

### Autenticació FIDO2

Si fas servir un dispositiu FIDO2, configura'l amb _Configuració > Seguretat > Clau de seguretat_. Cobreix `sudo` i les sol·licituds d'autorització del sistema, però no el desbloqueig de l'ordinador.

Elimina-la amb _Elimina > Seguretat > Clau de seguretat_.
