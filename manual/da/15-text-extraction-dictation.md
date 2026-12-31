# Tekstudtrækning & diktering

To måder at få tekst uden at skrive den: Træk den ud af alt på skærmen, eller sig den.

### Tekstudtrækning

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtrækning. Tesseract, en open source OCR-motor (til tekstgenkendelse), konverterer derefter hurtigt det valgte område til tekst og lægger den på udklipsholderen. Derefter trykker du bare på `Super + V` for at indsætte. Den findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optageværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt, når du skal hente adresser ud af billedfødder eller telefonnumre, der er indlejret i overskrifter på websites.

![En meddelelse, der bekræfter, at tekst fra det valgte område blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede og tal, så vises den dikterede tekst i det fokuserede indtastningsområde. Eller tryk på `Alt + Space` for at starte diktering og igen for at stoppe.

Der understøttes tre dikteringsbackends (de programmer, der udfører transskriptionen), og de samme genvejstaster fungerer med dem alle. Vælg én via _Setup > Dictation > Engine_ i Omarchy-menuen. Når du vælger en backend, installeres den om nødvendigt og gøres til standard for diktering.

| Backend | Sådan fungerer den | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden ved nye installationer på alle andre sprog, hvor et tryk på `Alt + Space` første gang installerer den (en download på 65MB). Bruger cloudbehandling uden downloads af offlinemodeller | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standarden ved nye installationer på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, græsk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv, hvilket af dem du taler. Kører udelukkende på din maskine, uden konto eller baggrundstjeneste. En download på 430MB plus ca. 440MB på Intel Panther Lake, hvor den kører på NPU'en. Fjerner også "øh"er og falske starter | Intet at sætte op. Den skriver alt på én gang, når du stopper, eller mens du taler med _Setup > Dictation > Live_. Navne i det vindue, du dikterer i, bliver rigtige, fordi den læser vinduet, mens du taler, uden at gemme eller sende noget. Skriv andre navne og udtryk, den tager fejl af, under _Setup > Dictation > Words_, ét pr. linje. Mens den lytter, sættes musik og videoer på pause, et mikrofonikon vises i den øverste bjælke, og en glød følger din stemme langs bunden af vinduet |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste bjælke eller ved at køre `hex` for at ændre modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du bør vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modificeringstast, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayout, hvor `Right Alt` er AltGr, også når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr trykket sammen med en anden tast skriver stadig dets tegn.
- Når du vælger Superwhisper, deaktiveres dens egen hold-nede-tast, og dens egen til/fra-tast sættes til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én egen optagegenvejstast, og dens annulleringstast forbliver tilgængelig. Der kræves ingen Superwhisper-konfiguration i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. Fjern eventuelle gamle dikteringstastebindinger under _Setup > Keyboard > Keybindings_ for at frigøre de taster til apps og panelet.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriptionen.

### Tilføjelse af en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Lever en eksekverbar fil med navnet `omarchy-dictation-<backend>` på `PATH`, som accepterer `start`, `stop` og `toggle` og returnerer med det samme, med en status forskellig fra nul ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Lever `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backendnavne bruger små bogstaver, tal og bindestreger.
- Tilføj et menupunkt under `setup.dictation.engine` via en Omarchy-menuudvidelse for at kalde den pågældende vælger.
- Valgfri desktopintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
