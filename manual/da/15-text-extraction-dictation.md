# Tekstudtræk & diktering

To måder at få tekst uden at taste den på: træk den ud af hvad som helst på skærmen, eller tal den.

### Tekstudtræk

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtræk. Tesseract, en OCR-motor (tekstgenkendelse) med åben kildekode, omdanner derefter hurtigt markeringen til tekst og lægger den på udklipsholderen. Så skal du bare trykke på `Super + V` for at indsætte. Funktionen findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optagelsesværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser fra billedfodnoter eller telefonnumre, der er indlejret i overskrifter på websteder.

![En notifikation, der bekræfter, at tekst fra markeringen blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede, og tal, så vises den dikterede tekst i det fokuserede indtastningsområde. Eller tryk på `Alt + Space` for at starte dikteringen og igen for at stoppe den.

Fire dikteringsbackends (de programmer, der står for transskriptionen) understøttes, og de samme genvejstaster virker med dem alle. Vælg én under _Setup > Defaults > Dictation_ i Omarchy-menuen. Når du vælger en backend, installeres den, hvis det er nødvendigt, og gøres til standard for diktering.

| Backend | Sådan virker den | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på nye installationer på alle andre sprog, med cloudbehandling uden download af offlinemodeller | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standarden på nye installationer på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, græsk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv, hvilket af dem du taler. Kører udelukkende på din maskine, uden konto eller baggrundstjeneste. Et download på 430MB plus ca. 440MB på Intel Panther Lake, hvor den kører på NPU'en. Fjerner også "um"-lyde og falske starter | Intet at sætte op. Den skriver, mens du taler, eller det hele på én gang, når du stopper, med `omarchy dictation live off`. Mens den lytter, sættes musik og videoer på pause, et mikrofonikon vises i den øverste bjælke, og et skær følger din stemme langs bunden af vinduet |
| [Voxtype](https://voxtype.io/) | Kører på din maskine. Indlæser en grundlæggende engelsk model, der fylder 150MB | Skift modellen med `voxtype setup model`, og andre indstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste bjælke eller ved at køre `hex` for at ændre modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du skal vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modifikatortast, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayout, hvor `Right Alt` er AltGr, også når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr trykket sammen med en anden tast skriver stadig dens tegn.
- Når du vælger Superwhisper, deaktiveres dens egen hold-genvejstast, og dens egen skiftetast sættes til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én optagegenvejstast af sin egen, og dens annulleringstast forbliver tilgængelig. Der er ingen Superwhisper-konfiguration nødvendig i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre disse taster til apps og panelet skal du fjerne eventuelle ældre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriptionen.

### Tilføjelse af en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Stil en eksekverbar fil ved navn `omarchy-dictation-<backend>` til rådighed på `PATH`, som accepterer `start`, `stop` og `toggle` og returnerer med det samme, med en status forskellig fra nul ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Stil `omarchy-install-dictation-<backend>` til rådighed til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backendnavne bruger små bogstaver, tal og bindestreger.
- Tilføj et menupunkt under Defaults via en Omarchy-menuudvidelse for at kalde den pågældende vælger.
- Valgfri skrivebordsintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
