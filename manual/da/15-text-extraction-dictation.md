# Tekstudtrækning og diktering

To måder at få tekst uden at skrive den på: træk den ud af hvad som helst på skærmen, eller tal den.

### Tekstudtrækning

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtrækning. Tesseract, en open source OCR-motor (til tekstgenkendelse), konverterer derefter hurtigt det valgte område til tekst og lægger det i udklipsholderen. Derefter trykker du bare på `Super + V` for at indsætte. Det findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optagelsesværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser ud af billedsidefødder eller telefonnumre, der er indlejret i overskrifter på websteder.

![En meddelelse, der bekræfter, at tekst fra det valgte område blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede, og tal, så vises den dikterede tekst i det fokuserede indtastningsområde. Eller tryk på `Alt + Space` for at starte dikteringen og igen for at stoppe.

To dikteringsbackends (programmerne, der transskriberer) understøttes, og de samme genvejstaster fungerer med begge. Vælg en via _Setup > Dictation > Engine_ i Omarchy-menuen. Når du vælger en backend, installeres den om nødvendigt og gøres til standard for diktering.

| Backend | Sådan fungerer det | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på nye installationer på alle andre sprog, hvor det at trykke på `Alt + Space` første gang installerer den (en download på 65MB). Bruger behandling i skyen uden download af offline-modeller | Sit eget indstillingsvindue, hvor du vælger behandling i skyen eller lokalt. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standarden på nye installationer på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, græsk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den kan selv høre, hvilket af dem du taler. Kører udelukkende på din maskine, uden konto eller baggrundstjeneste. En download på 430MB plus ca. 440MB på Intel Panther Lake, hvor den kører på NPU'en. Fjerner også »øh«-er og falske starter | Intet at sætte op. Den skriver alt på én gang, når du stopper, eller mens du taler med _Setup > Dictation > Live_. Navne i det vindue, du dikterer i, bliver rigtige, da den læser vinduet, mens du taler, uden at gemme eller sende noget. Angiv andre navne og begreber, den tager fejl af, under _Setup > Dictation > Words_, ét pr. linje. Mens den lytter, sættes musik og videoer på pause, et mikrofonikon vises i den øverste bjælke, og et skær følger din stemme langs bunden af vinduet |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du bør vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modificeringstast, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayout, hvor `Right Alt` er AltGr, herunder når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr trykket sammen med en anden tast skriver stadig dets tegn.
- Når du vælger Superwhisper, deaktiveres dens egen hold-nede-genvejstast, og dens egen skiftetast sættes til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én egen optagegenvejstast, og dens annulleringstast forbliver tilgængelig. Der er ikke brug for nogen Superwhisper-konfiguration i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til tryk-og-tal eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre disse taster til apps og panelet skal du fjerne eventuelle ældre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriptionen.

### Tilføjelse af en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Angiv en eksekverbar fil ved navn `omarchy-dictation-<backend>` i `PATH`, som accepterer `start`, `stop` og `toggle` og vender tilbage med det samme, med en status, der ikke er nul, ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Angiv `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backendnavne bruger små bogstaver, tal og bindestreger.
- Tilføj et menupunkt under `setup.dictation.engine` via en Omarchy-menuudvidelse for at kalde den vælger.
- Valgfri skrivebordsintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
