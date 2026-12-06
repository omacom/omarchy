# Tekstudtræk og diktering

To måder at få tekst uden at skrive den: træk den ud af hvad som helst på skærmen, eller tal den.

### Tekstudtræk

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtræk. Tesseract, en open source OCR-motor (tekstgenkendelse), konverterer derefter hurtigt det valgte område til tekst og placerer det på udklipsholderen. Derefter trykker du bare på `Super + V` for at indsætte. Det findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optagelsesværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser fra billedfodnoter eller telefonnumre indlejret i overskrifter på websites.

![En notifikation, der bekræfter, at tekst fra det valgte område blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede og tal, så vises den dikterede tekst i det fokuserede indtastningsfelt, når du slipper. Eller tryk på `Alt + Space` for at starte diktering og igen for at stoppe.

Tre dikteringsbackends (programmerne, der transskriberer) understøttes, og de samme genvejstaster fungerer med dem alle. Vælg en via _Setup > Defaults > Dictation_ i Omarchy-menuen. Når du vælger en backend, installeres den, hvis det er nødvendigt, og gøres til standard for diktering.

| Backend | Sådan fungerer det | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på friske installationer, bruger cloudbehandling uden offline modeldownloads | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Voxtype](https://voxtype.io/) | Kører på din maskine. Indlæser en engelsk basismodel, der fylder 150MB | Skift modellen med `voxtype setup model`, og andre indstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste linje eller ved at køre `hex` for at ændre modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du skal vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modifikatortast, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayouts, hvor `Right Alt` er AltGr, herunder når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr trykket sammen med en anden tast skriver stadig sit tegn.
- Når du vælger Superwhisper, deaktiveres dens egen holdegenvejstast, og dens egen skiftetast indstilles til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én optagegenvejstast af sin egen, og dens annulleringsgenvejstast forbliver tilgængelig. Der er ikke brug for nogen Superwhisper-konfiguration i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre disse taster til apps og panelet skal du fjerne eventuelle ældre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriptionen.

### Tilføjelse af en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Lever en eksekverbar fil med navnet `omarchy-dictation-<backend>` på `PATH`, som accepterer `start`, `stop` og `toggle` og returnerer med det samme, med en status forskellig fra nul ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Lever `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backend-navne bruger små bogstaver, cifre og bindestreger.
- Tilføj et menupunkt under Defaults via en Omarchy-menuudvidelse til at kalde den pågældende vælger.
- Valgfri skrivebordsintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
