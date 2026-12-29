# Tekstudtrækning og diktering

To måder at få tekst på uden at taste den: træk den ud af hvad som helst på skærmen, eller sig den.

### Tekstudtrækning

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtrækning. Tesseract, en open source OCR-motor (til tekstgenkendelse), konverterer derefter hurtigt det valgte område til tekst og placerer det i udklipsholderen. Derefter trykker du bare på `Super + V` for at sætte det ind. Den findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optagelsesværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser ud af billedsidefødder eller telefonnumre, der er indlejret i overskrifter på websteder.

![En meddelelse, der bekræfter, at tekst fra det valgte område blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede, og tal, så vises den dikterede tekst i det fokuserede indtastningsfelt. Eller tryk på `Alt + Space` for at starte dikteringen og igen for at stoppe den.

Fire dikteringsbackends (de programmer, der foretager transskriberingen) understøttes, og de samme genvejstaster fungerer med dem alle. Vælg en via _Setup > Defaults > Dictation_ i Omarchy-menuen. Når du vælger en backend, installeres den, hvis det er nødvendigt, og gøres til standard for diktering.

| Backend | Sådan fungerer det | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på nyinstallationer på alle andre sprog og bruger cloud-behandling uden downloads af offline-modeller | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på nyinstallationer på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, græsk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den kan selv høre, hvilket af dem du taler. Kører udelukkende på din maskine uden konto eller baggrundstjeneste. En download på 430MB, plus ca. 440MB på Intel Panther Lake, hvor den kører på NPU. Fjerner også "øh"er og falske starter | Intet at sætte op. Den skriver ved hver pause, mens du taler. Mens den lytter, pauser musik og videoer, der vises et mikrofonikon i den øverste bjælke, og et lysglimt følger din stemme langs bunden af vinduet |
| [Voxtype](https://voxtype.io/) | Kører på din maskine. Indlæser en grundlæggende engelsk model, der optager 150MB | Skift modellen med `voxtype setup model`, og andre indstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste bjælke eller ved at køre `hex` for at ændre modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, som er værd at vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modifikatortast, så brug `Left Alt` til genvejstaster, der har brug for Alt.
- På tastaturlayouts, hvor `Right Alt` er AltGr, også når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. Når AltGr trykkes ned sammen med en anden tast, skriver den stadig sit tegn.
- Hvis du vælger Superwhisper, deaktiveres dens egen hold-genvejstast, og dens egen til/fra-genvejstast sættes til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagelsestaster. Superwhisper kræver mindst én optagelsesgenvejstast af sin egen, og dens annulleringsgenvejstast forbliver tilgængelig. Der kræves ingen Superwhisper-konfiguration i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre disse taster til apps og panelet skal du fjerne eventuelle gamle dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Brug `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle` til dine egne genvejstaster og scripts. Den valgte backend håndterer optagelsen og transskriberingen.

### Tilføjelse af en anden backend

Yderligere backends kan integrere uden at ændre Omarchy:

- Sørg for en eksekverbar fil med navnet `omarchy-dictation-<backend>` på `PATH`, som accepterer `start`, `stop` og `toggle` og returnerer med det samme, med en status, der ikke er nul, ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Sørg for `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter en vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backendnavne bruger små bogstaver, cifre og bindestreger.
- Tilføj et menupunkt i Defaults via en Omarchy-menuudvidelse for at kalde denne vælger.
- Valgfri skrivebordsintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
