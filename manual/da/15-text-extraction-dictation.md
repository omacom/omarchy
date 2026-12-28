# Tekstudtrækning og diktering

To måder at få tekst uden at skrive den på: træk den ud af hvad som helst på skærmen, eller sig den.

### Tekstudtrækning

Tryk på `Super + Ctrl + Print Screen` for at vælge et område på skærmen til tekstudtrækning. Tesseract, en open source-motor til OCR (tekstgenkendelse), vil derefter hurtigt konvertere det valgte område til tekst og lægge det på udklipsholderen. Derefter trykker du bare på `Super + V` for at indsætte. Den findes også under _Trigger > Capture_ i Omarchy-menuen sammen med resten af [optagelsesværktøjerne](14-screenshots-recording.md).

Det er meget nyttigt til at hente adresser ud af sidefødder i billeder eller telefonnumre, der er indlejret i overskrifter på websteder.

![En notifikation, der bekræfter, at tekst fra det valgte område blev kopieret til udklipsholderen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede, og tal, så vises den dikterede tekst i det fokuserede indtastningsområde, når du slipper. Eller tryk på `Alt + Space` for at starte dikteringen og igen for at stoppe.

Der understøttes fire dikteringsbackends (de programmer, der laver transskriptionen), og de samme genvejstaster virker med dem alle. Vælg én via _Setup > Defaults > Dictation_ i Omarchy-menuen. Når du vælger en backend, installeres den, hvis det er nødvendigt, og gøres til standard for diktering.

| Backend | Sådan virker den | Indstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på nye installationer, der bruger cloudbehandling uden downloads af offline-modeller | Dens eget indstillingsvindue, hvor du vælger cloud- eller lokal behandling. Den holdes opdateret af `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Kører udelukkende på din maskine, uden konto eller baggrundstjeneste. En download på 420MB. Fjerner også "um"er og falske starter, kun på engelsk | Intet at sætte op. Et mikrofonikon vises i den øverste bjælke, mens den lytter |
| [Voxtype](https://voxtype.io/) | Kører på din maskine. Indlæser en engelsk basismodel, der fylder 150MB | Skift modellen med `voxtype setup model`, og andre indstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kører på din maskine. Downloader sin talemodel under opsætningen og kører som brugertjenesten `hex.service` | Åbn dens vindue fra bakkeikonet i den øverste bjælke eller ved at køre `hex` for at skifte modellen og andre indstillinger |

Kør `omarchy default dictation` for at se, hvilken der er valgt.

Et par ting, du skal vide om tasterne:

- `Right Alt` starter også diktering, når den bruges sammen med en anden modifier, så brug `Left Alt` til genvejstaster, der kræver Alt.
- På tastaturlayout, hvor `Right Alt` er AltGr, også når et sådant layout er et, du skifter til, skal du holde den nede alene et øjeblik for at diktere. AltGr trykket sammen med en anden tast skriver stadig dens tegn.
- Når du vælger Superwhisper, deaktiveres dens egen hold-genvejstast, og dens egen skiftetast sættes til `Ctrl + Alt + Space`, så den holdes adskilt fra Omarchys optagetaster. Superwhisper kræver mindst én egen optagegenvejstast, og dens annulleringsgenvejstast forbliver tilgængelig. Ingen Superwhisper-konfiguration er nødvendig i `~/.config/hypr/`.
- Hvis du satte diktering op, før `Alt + Space` blev standarden, har du muligvis stadig `F9` til push-to-talk eller `Super + Ctrl + X` til at slå diktering til/fra. Agentpanelet bruger også `Super + Ctrl + X`. For at frigøre de taster til apps og panelet skal du fjerne eventuelle ældre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til dine egne genvejstaster og scripts skal du bruge `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backend håndterer optagelsen og transskriptionen.

### Tilføjelse af en anden backend

Yderligere backends kan integreres uden at ændre Omarchy:

- Tilbyd en eksekverbar fil med navnet `omarchy-dictation-<backend>` på `PATH`, der accepterer `start`, `stop` og `toggle` og returnerer med det samme, med en status, der er forskellig fra nul, ved fejl. `stop` skal lykkes, når udbyderen er inaktiv eller utilgængelig.
- Tilbyd `omarchy-install-dictation-<backend>` til opsætning; `omarchy default dictation <backend>` starter den. Den konfigurerer udbyderen og kalder `omarchy-dictation-use <backend>` efter vellykket opsætning, hvilket stopper den forrige backend og gemmer valget.
- Backendnavne bruger små bogstaver, cifre og bindestreger.
- Tilføj et menupunkt under Defaults via en Omarchy-menuudvidelse for at kalde den vælger.
- Valgfri skrivebordsintegration kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
