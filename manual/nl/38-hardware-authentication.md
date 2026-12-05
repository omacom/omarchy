# Hardware-authenticatie

Je hoeft niet elke keer je wachtwoord te typen. Omarchy kan je authenticeren met de vingerafdruksensor van je laptop of een FIDO2-beveiligingssleutel. Beide stel je in vanuit het Omarchy-menu (`Super + Space`).

| | Vingerafdruk | FIDO2-sleutel |
| --- | --- | --- |
| Ontgrendelen vanaf het vergrendelscherm | Ja | Nee |
| `sudo` in de terminal | Ja | Ja |
| Autorisatieprompts van het systeem | Ja | Ja |

### Vingerafdrukauthenticatie

Voer _Instellen > Beveiliging > Vingerafdruk_ uit in het Omarchy-menu. Dat opent een vingerafdruk op volledig scherm die zich vult terwijl je de sensor aanraakt. Op de achtergrond installeert Omarchy het vingerafdrukpakket, registreert je afdruk en verifieert die.

Vanaf dat moment kun je je vingerafdruk gebruiken om te ontgrendelen vanaf het vergrendelscherm (dat je kunt activeren met `Super + Ctrl + L`), de sudo-modus te openen en systeemprompts te autoriseren.

Een paar dingen die je moet weten:

- Zodra het vergrendelscherm het beeldscherm heeft uitgeschakeld, rust de sensor om energie te besparen, dus wek het scherm met een willekeurige toets of het touchpad voordat je de sensor aanraakt.
- Wanneer het deksel van je laptop gesloten is, wordt de vingerafdrukprompt automatisch overgeslagen, zodat je direct naar de wachtwoordprompt gaat in plaats van te wachten op een sensor die je niet kunt bereiken.
- Als je anders moet werken op een extern toetsenbord dat geen sensor heeft, druk dan op `Ctrl + C` wanneer `sudo` om je vingerafdruk vraagt.

Verwijder vingerafdrukauthenticatie met _Verwijderen > Beveiliging > Vingerafdruk_.

### FIDO2-authenticatie

Als je een FIDO2-apparaat gebruikt, stel het dan in met _Instellen > Beveiliging > Fido2_. Het dekt `sudo` en autorisatieprompts van het systeem, maar niet het ontgrendelen van je computer.

Verwijder het met _Verwijderen > Beveiliging > Fido2_.
