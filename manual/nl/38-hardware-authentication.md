# Hardware-authenticatie

Je hoeft niet elke keer je wachtwoord te typen. Omarchy kan je authenticeren met de vingerafdruksensor van je laptop of een FIDO2-beveiligingssleutel. Beide stel je in vanuit het Omarchy-menu (`Super + Space`).

| | Vingerafdruk | FIDO2-sleutel |
| --- | --- | --- |
| Ontgrendelen vanaf het vergrendelscherm | Ja | Nee |
| `sudo` in de terminal | Ja | Ja |
| Autorisatieprompts van het systeem | Ja | Ja |

### Vingerafdrukauthenticatie

Voer _Setup > Security > Fingerprint_ uit in het Omarchy-menu. Dat opent een vingerafdruk op volledig scherm die zich vult terwijl je de sensor aanraakt. Daarachter installeert Omarchy het vingerafdrukpakket, registreert je afdruk en verifieert die.

Vanaf dat moment kun je je vingerafdruk gebruiken om vanaf het vergrendelscherm te ontgrendelen (dat je kunt activeren met `Super + Ctrl + L`), `sudo` te gebruiken en systeemprompts te autoriseren.

Een paar dingen om te weten:

- Zodra het vergrendelscherm het beeldscherm heeft uitgeschakeld, rust de sensor om stroom te besparen, dus wek het scherm met een willekeurige toets of het touchpad voordat je hem aanraakt.
- Wanneer de klep van je laptop dicht is, wordt de vingerafdrukprompt automatisch overgeslagen, zodat je direct naar de wachtwoordprompt gaat in plaats van te wachten op een sensor die je niet kunt bereiken.
- Als je anders moet werken op een extern toetsenbord dat geen sensor heeft, druk dan op `Ctrl + C` wanneer `sudo` om je vingerafdruk vraagt.

Verwijder vingerafdrukauthenticatie met _Remove > Security > Fingerprint_.

### FIDO2-authenticatie

Als je een FIDO2-apparaat gebruikt, stel het dan in met _Setup > Security > Security Key_. Het dekt `sudo` en autorisatieprompts van het systeem, maar niet het ontgrendelen van je computer.

Verwijder het met _Remove > Security > Security Key_.
