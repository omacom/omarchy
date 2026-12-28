# Tekstudtrækning & diktering

To måder at få tekst uden at taste den på: hiv den ud af hvad som helst på skærmen, eller tal den.

### Tekstudtrækning

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtrækning. Tesseract, en open source OCR-motor (til tekstgenkendelse), vil derefter hurtigt omdanne det valgte område til tekst og lægge den på udklipsholderen. Derefter trykker du bare på `Super + V` for at indsætte. Den findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optageværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser ud af sidefødder på billeder eller telefonnumre, der er indlejret i overskrifter på websites.

![En notifikation, der bekræfter, at tekst fra det valgte område blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede, og tal, så vises den dikterede tekst i det fokuserede indtastningsområde, når du slipper. Eller tryk på `Alt + Space` for at starte dikteringen og igen for at stoppe.

Der understøttes fire dikterings-backends (de programmer, der står for transskriberingen), og de samme genvejstaster virker med dem alle sammen. Vælg én via _Setup > Defaults > Dictation_ i Omarchy-menuen. Når du vælger en backend, installeres den, hvis det er nødvendigt, og gøres til standard for diktering.

| Backend | Sådan virker den | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på friske installationer, med cloud-behandling uden downloads af offline-modeller | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Kører udelukkende på din maskine, uden konto eller baggrundstjeneste. En download på 430MB, plus ca. 440MB på Intel Panther Lake, hvor den kører på NPU'en. Fjerner også "øh"er og falske starter | Intet at sætte op. Mens den lytter, sættes musik og videoer på pause, et mikrofonikon vises i den øverste bjælke, og et skær følger din stemme langs bunden af vinduet |
| [Voxtype](https://voxtype.io/) | Kører på din maskine. Indlæser en grundlæggende engelsk model, der fylder 150MB | Skift modellen med `voxtype setup model`, og andre indstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste bjælke eller ved at køre `hex` for at skifte modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du bør vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modificeringstast, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayouts, hvor `Right Alt` er AltGr, også når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr, der trykkes sammen med en anden tast, skriver stadig sit tegn.
- Når du vælger Superwhisper, deaktiveres dens egen holde-genvejstast, og dens egen skifte-genvejstast indstilles til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én egen optage-genvejstast, og dens annullerings-genvejstast forbliver tilgængelig. Der kræves ingen Superwhisper-konfiguration i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til og fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre de taster til apps og panelet skal du fjerne eventuelle ældre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriberingen.

### Sådan tilføjer du en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Sørg for en eksekverbar fil ved navn `omarchy-dictation-<backend>` på `PATH`, som accepterer `start`, `stop` og `toggle` og returnerer med det samme, med en status, der ikke er nul, ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Sørg for `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backend-navne bruger små bogstaver, tal og bindestreger.
- Tilføj et menupunkt i Defaults-menuen via en Omarchy-menuudvidelse til at kalde den pågældende vælger.
- Valgfri desktopintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
