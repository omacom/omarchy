# Tekstudtræk og diktering

To måder at få tekst uden at skrive den på: træk den ud af alt på skærmen, eller sig den.

### Tekstudtræk

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtræk. Tesseract, en open source OCR-motor (til tekstgenkendelse), konverterer derefter hurtigt den markering til tekst og lægger den på udklipsholderen. Derefter trykker du bare på `Super + V` for at indsætte. Den findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optageværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser ud af billedsidefødder eller telefonnumre, der er indlejret i overskrifter på websteder.

![En meddelelse, der bekræfter, at tekst fra markeringen blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede, og tal, så vises den dikterede tekst i det fokuserede indtastningsområde. Eller tryk på `Alt + Space` for at starte diktering og igen for at stoppe.

Fire dikteringsbackends (de programmer, der udfører transskriptionen) understøttes, og de samme genvejstaster fungerer med dem alle. Vælg en via _Setup > Defaults > Dictation_ i Omarchy-menuen. Når du vælger en backend, installeres den om nødvendigt og gøres til standard for diktering.

| Backend | Sådan fungerer den | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på nyinstallationer på alle andre sprog, hvor den bruger cloudbehandling uden downloads af offlinemodeller | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standarden på nyinstallationer på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, græsk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den kan selv høre, hvilket af dem du taler. Kører udelukkende på din maskine, uden konto eller baggrundstjeneste. Et download på 430MB plus ca. 440MB på Intel Panther Lake, hvor den kører på NPU'en. Fjerner også "øh"er og falske starter | Intet at sætte op. Den skriver alt på én gang, når du stopper, eller mens du taler med `omarchy dictation live on`. Mens den lytter, sættes musik og videoer på pause, et mikrofonikon vises i den øverste bjælke, og et skær følger din stemme langs bunden af vinduet |
| [Voxtype](https://voxtype.io/) | Kører på din maskine. Indlæser en engelsk basismodel, der fylder 150MB | Skift modellen med `voxtype setup model`, og andre indstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste bjælke eller ved at køre `hex` for at skifte modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du bør vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modifikatortast, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayout, hvor `Right Alt` er AltGr, herunder når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr trykket sammen med en anden tast skriver stadig dens tegn.
- Hvis du vælger Superwhisper, deaktiveres dens egen hold-genvejstast, og dens egen til/fra-tast sættes til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én optagegenvejstast for sig selv, og dens annulleringstast forbliver tilgængelig. Der kræves ingen Superwhisper-konfiguration i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre disse taster til apps og panelet skal du fjerne eventuelle ældre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriptionen.

### Tilføjelse af en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Sørg for en eksekverbar fil med navnet `omarchy-dictation-<backend>` på `PATH`, som accepterer `start`, `stop` og `toggle` og vender tilbage med det samme, med en status forskellig fra nul ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Sørg for `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den tidligere backend og gemmer valget.
- Backend-navne bruger små bogstaver, tal og bindestreger.
- Tilføj et menupunkt under Defaults via en Omarchy-menuudvidelse for at kalde den pågældende vælger.
- Valgfri skrivebordsintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
