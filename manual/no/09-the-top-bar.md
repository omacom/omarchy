# Topplinjen

Stripen langs toppen av skjermen din er topplinjen. Den viser arbeidsområdene dine, klokken og statusen for lyd, nettverk, batteri og resten, og hvert ikon på den åpner et panel der du endrer disse tingene. Det er den ene delen av skrivebordet som alltid er på skjermen, så det er verdt å vite hva alle de små symbolene gjør.

Topplinjen er en del av Omarchy-skallet, det ene programmet som også tegner menyen, varslene, popup-ene for volum og lysstyrke og låseskjermen. Derfor får den et tema som passer perfekt med alt annet, og derfor åpnes et panel umiddelbart i stedet for å starte en ny app.

## Hva som er på den som standard

Topplinjen har tre seksjoner:

- **Venstre:** Omarchy-logoen (som åpner Omarchy-menyen) og indikatorene for arbeidsområder.
- **Midten:** status[indikatorene](#indicators), klokken, Elsewhen (en verdensklokke), været og et merke for Omarchy-oppdatering.
- **Høyre:** systemstatusfeltet (ikoner fra apper som kjører), tastaturoppsettet, agenter, bluetooth, lyd, nettverk, skjerm og strøm.

![Venstre del av topplinjen: Omarchy-logoen og tallene for arbeidsområdene](images/top-bar-left.webp)
![Midten av topplinjen: statusindikatorer, klokken, verdensklokken og været](images/top-bar-center.webp)

![Høyre del av topplinjen: systemstatusfeltet, deretter agenter, bluetooth, lyd, skjerm, nettverk og strøm](images/top-bar-right.webp)

Noen av dem vises bare når de har noe å si:

- Tastaturoppsettet vises bare hvis du har konfigurert mer enn ett oppsett eller én inndatametode.
- Oppdateringsmerket vises bare når en Omarchy-oppdatering venter.
- En kamera-widget vises til høyre mens webkameraet ditt er i bruk, med gamma, kontrast og metning for bildet.
- En Shure MV7+-widget vises til høyre mens den mikrofonen er koblet til.

## Å klikke rundt

Nesten hver widget gjør noe ved venstre-, høyre- og midtklikk, og flere reagerer på rulling. Dette er delen folk går glipp av: det er bak høyre- og midtknappen mye av det gode skjuler seg.

| Widget | Venstre | Høyre | Midt / rull |
| --- | --- | --- | --- |
| Meny | Omarchy-meny | Ny terminal | — |
| Arbeidsområder | Fokuser det arbeidsområdet på denne skjermen | — | Rull: neste/forrige arbeidsområde |
| Klokke | Kalender-popup | Bla gjennom formater for etiketten | Midt: velger for tidssone |
| Verdensklokke | Panel for verdensklokke | Oppdater | Midt: oppdater |
| Vær | Popup med værmelding | Full værmelding som et varsel | Midt: oppdater |
| Lyd | Lydpanel | Demp | Midt: panel · rull: volum |
| Mikrofon | Demp mikrofonen | — | Midt: lydpanel · rull: inngangsvolum |
| Nettverk | Nettverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen av/på | — |
| Skjerm | Skjermpanel | — | Rull: lysstyrke |
| Strøm | Strømpanel | Slå batteriprosenten av/på | — |
| Medier | Spill av / pause | Popup med omslagsbilde | Midt: neste · rull: forrige/neste |
| Agenter | Agentpanel | Start agenten din | Midt: oppdater bruk |
| Systemstatusfelt | Hold musepekeren over for å vise skuffen | Høyreklikk på chevron-tegnet for å administrere | — |
| Omarchy-oppdatering | Kjør oppdateringen | — | — |

Ikke alt i den tabellen er på topplinjen din rett ut av boksen. Medie-widgeten (hva som spilles nå, med et rullende spor og artist) og mikrofon-widgeten er begge innebygd, men av som standard. Legg dem til hvis du vil ha dem, som beskrevet under [å omorganisere linjen](#rearranging-the-bar).

## Panelene

Å klikke på et ikon på topplinjen åpner et panel, som er en ordentlig popup med glidebrytere, lister og tastaturnavigasjon i stedet for et verktøytips. Hvert av dem har også en hurtigtast, så du aldri trenger å sikte på et symbol på 16 piksler:

| Hurtigtast | Panel |
| --- | --- |
| `Super + Ctrl + A` | Lyd |
| `Super + Ctrl + N` | Nettverk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjerm |
| `Super + Ctrl + P` | Strøm |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Verdensklokke |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Slå av/på det n-te panelet i høyre seksjon |

Bluetooth, Lyd, Skjerm og Strøm finnes også i Omarchy-menyen under _Setup > Hardware_, og Wi-Fi under _Setup > Network_, hver så lenge ikonet dens er på linjen.

Panelene er ikke avlesninger. Det er der du faktisk gjør jobben:

- **Lyd** har en glidebryter for hovedvolum, en velger for utgangsenhet og en mikser per app, slik at du kan dempe den ene nettleserfanen uten å røre alt annet.
- **Nettverk** skanner etter Wi-Fi, viser signalstyrke, kobler til og lar deg velge en DNS-leverandør.
- **Bluetooth** lister opp enhetene dine med tilkobling/frakobling og batterinivåer. Å pare en ny er dekket under [lyd og Bluetooth](#sound-and-bluetooth).
- **Strøm** viser batteriets ladning, størrelse og helse, og hvor mye batteri den siste hvilen brukte. Den kartlegger de siste 24 timene med batterinivå og tid på strøm (hold musepekeren over en time for å se hva den brukte) sammen med tiden skjermen har vært på. Den begrenser også lading for å skåne batteriet (med en engangs påfylling til 100 % når du skal reise), og bytter strømprofiler (den husker et eget valg for batteri og AC).
- **Skjerm** viser én skjerm om gangen, med lysstyrken, tekststørrelsen, skalaen, oppløsningen og oppdateringsfrekvensen dens. Med mer enn én skjerm viser et kart nedenfor dem alle med sine relative størrelser: dra én ved siden av en annen for å arrangere dem, høyreklikk på én for å rotere den, eller bytt hele oppsettet mellom Extend og Mirror. Se [skjermer](34-monitors.md) for mer.
- **Klokke** åpner et månedsrutenett med ISO-ukenummer og blaing mellom måneder.
- **Verdensklokke** holder en rad per by, med været der og hvordan dagen går der. Søk finner byer så vel som tidssoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst navngir feil by, klikker du på den og sier hvor du er. Velg et sted i en annen tidssone, og systemklokken flytter dit også, noe som er praktisk når du reiser. Hold musepekeren over en by og klikk på personknappen for å si hvem som bor der: enkle navn, eller `@` GitHub-brukernavn for å ta med ansiktene deres.

Hvert panel tar imot tastaturet i tillegg til musen: pilene flytter, `Return` aktiverer, `Tab` går til panelet ved siden av, og `Esc` lukker.

`Super + Ctrl + 1-9` teller paneler fra venstre til høyre i høyre seksjon, og hopper over systemstatusfeltet siden det ikke har et eget panel. Dermed stemmer tallet med ikonet du ville pekt på.

### Tailscale og Dropbox

To widgeter til vises på topplinjen først når du installerer den tilhørende tjenesten fra _Install > Service_, og begge gjør mer enn å vise status. Se [kommersielle apper og tjenester](22-commercial-apps-services.md) for selve tjenestene.

**Tailscale**-panelet kobler til og fra tailnet-et ditt (det private nettverket Tailscale lager av maskinene dine), bytter mellom kontoer og velger en exit node, en maskin internettrafikken din forlater nettet gjennom (både dine egne maskiner og Mullvad-regioner vises i den listen).

Det lar deg også bla gjennom maskinene dine. Når én er valgt, sender `s` filer til den over Taildrop, Tailscales filoverføring, som er den raskeste måten å flytte en fil til telefonen din eller en annen bærbar PC på. `c` kopierer maskinens IP, `n` navnet dens og `d` det fulle DNS-navnet dens. Det finnes også en sendeknapp på hver maskinrad, hvis du heller vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [nettverk](36-networking.md) for mer.

**Dropbox**-panelet håndterer innlogging, viser hvor mye lagringsplass du har brukt, og lister opp nylig synkroniserte filer.

Hvis du fjerner en av tjenestene, forsvinner widgeten dens fra topplinjen igjen.

## Lyd og Bluetooth

To paneler dekker alt om hva du hører og hva som hører deg: Lyd på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åpnes også fra ikonene deres på topplinjen.

### Koble til Bluetooth-hodetelefoner, høyttalere, mus og tastaturer

1. Sett enheten i paringsmodus. Det er vanligvis et langt trykk på strøm- eller Bluetooth-knappen dens til en lampe blinker.
2. Åpne Bluetooth-panelet med `Super + Ctrl + B`. Det skanner så snart det åpnes. Hvis Bluetooth er av, slår du den på i panelet først.
3. Finn enheten under _AVAILABLE_ og trykk på _Pair_.

Det var det. Enheten flytter opp til _CONNECTED_, og fra da av kobler den seg til igjen av seg selv når den slås på i nærheten. Den blir i panelet under _PAIRED_ mens den er borte, der du kan _Connect_ den manuelt, _Disconnect_ den eller _Forget_ den for å starte på nytt.

Hvis lyden fortsatt kommer ut av den bærbare PC-en etter at hodetelefonene er koblet til, velger du dem som utgang i Lyd-panelet.

### Velge hvor lyden kommer ut og går inn

Lyd-panelet har tre deler:

- _OUTPUT_ har volumet og alle steder lyden kan gå til: høyttalere på den bærbare PC-en, hodetelefoner, en skjerm over HDMI, en Bluetooth-høyttaler. Klikk på ett for å sende alt dit, inkludert det som allerede spilles. AirPods med støydemping viser også batteriet sitt og tre lyttemoduser her: _Noiseless_ stenger verden ute, _Adaptive_ tilpasser seg den, og _Transparent_ slipper den inn.
- _INPUT_ gjør det samme for mikrofoner.
- _SOURCES_ lister opp hver app som lager lyd akkurat nå, med et eget volum, slik at du kan dempe én nettleserfane eller et spill uten å røre resten. Den vises bare mens noe spilles.

På tastaturet gjør volum- og dempetastene det du forventer, og `Alt` sammen med volum opp eller ned flytter i finere trinn. `Shift + Mute` hopper til neste utgang, som er den raske måten å veksle mellom høyttalere og hodetelefoner på. Dempetasten for mikrofonen demper mikrofonen.

### Fra terminalen

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er på, og hva som er koblet til |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tvers av omstarter |
| `omarchy bluetooth scan` | Se etter enheter i nærheten |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og koble til en enhet, etter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som knappene i panelet |
| `omarchy audio output switch` | Hopp til neste utgang |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, eller `+1` og `-1` for fine trinn |
| `omarchy audio input mute` | Demp eller opphev demping av mikrofonen |

Hvis lyd eller Bluetooth slutter å fungere helt, se [feilsøking](50-troubleshooting.md).

## Indikatorer

Den lille klyngen i midten er indikator-widgeten. Dette er statussymboler for moduser du har slått på: ikke forstyrr, nattlys, en [påminnelse](13-reminders.md) i kø, et aktivt skjermopptak og hold deg våken, pluss advarsler, røde i de fleste temaer, mens passordløs sudo eller [passordløs innlogging](49-security.md#passwordless-login) er på. De lyser når modusen er aktiv og holder seg ellers unna. Hold musepekeren rett ved siden av dem, der de inaktive ville sittet, og de toner inn dempet, slik at du kan klikke på én for å slå den på uten å kjenne hurtigtasten dens. Å klikke på en aktiv slår den av igjen. Én til er bare status: en ekstern økt lyser rødt mens noen er koblet til denne maskinen gjennom gliff. Selve modusene er dekket i [brytere](16-toggles-idle-screensaver.md).

Mens [Omarchy Dictation](15-text-extraction-dictation.md) lytter, vises en mikrofon på linjen. Klikk på den for å stoppe opptaket og lime inn teksten.

Hvis du heller vil at de alltid skal være synlige, setter du `alwaysShow` til `true` på `omarchy.indicators`-oppføringen i [konfigurasjonsfilen](#the-config-file). Og hvis du bare bryr deg om noen av dem, lister du opp dem du vil ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer enn én indikator-widget, slik at ulike seksjoner kan vise ulike delmengder.

## Omorganisere linjen

Du trenger ikke åpne en konfigurasjonsfil for å flytte ting. Du gjør det med musen:

- **Flytt linjen.** Ta tak i et tomt område på linjen rundt midten og dra det mot en annen skjermkant, og linjen flytter dit. Venstre, høyre, topp eller bunn fungerer alle, og hver widget tilpasser seg (vertikale linjer faller tilbake til kompakte former med bare ikoner). Et klikk-og-hold starter den samme draingen.
- **Endre bakgrunnen.** Dobbeltklikk med venstre knapp på det samme tomme området for å bla gjennom bakgrunnen til linjen fra klar til glassaktig til ugjennomsiktig.
- **Flytt en widget.** Dra en hvilken som helst widget for å endre rekkefølgen eller kaste den inn i en annen seksjon. De andre widgetene glir fra hverandre for å gi plass der den skal lande.

Midten av linjen er en boks: det som er i den, forblir sentrert som én gruppe, og widgetene på hver side av den henger på kantene dens. Mens du drar en widget, vises boksen som et omriss, eller en linje på tvers av linjen når den er tom, og du kan slippe inn i den eller ved siden av den. Når et slipp ville landet i boksen, vokser boksen for å ta widgeten inn.

En widget du vil ha tilgjengelig, men ikke alltid i syne, kan legges i skuffen til systemstatusfeltet: dra den inn på systemstatusfeltet, og skuffen åpnes for å ta den imot. Den sitter der etter app-ikonene, vises hver gang skuffen gjør det, og holder skuffen sin åpen mens panelet dens er oppe. Dra den tilbake ut på linjen for å sette den tilbake.

Hvis du heller vil velge fra en meny, har _Appearance > Menu Bar_ posisjonen, og _Background_ velger hvordan linjen tegnes: _Opaque_, _Glassy_ (gjennomsiktig, med det som er bak den, uskarpt) eller _Clear_.

De samme tingene har kommandoer, som er det du vil ha for et [dotfiles](44-dotfiles.md)-oppsett:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For å legge til eller fjerne en widget helt, bruker du plugin-kommandoene. `omarchy plugin list` skriver ut hver widget skallet kjenner til, med ID-en dens, og deretter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### En oppgavelinje eller en menylinje

Tre widgeter til er innebygd og av som standard, for en linje som fungerer som den på datamaskinen du kom fra. De vises på en linje langs toppen eller bunnen.

| Widget | Hva det er | Slå den på |
| --- | --- | --- |
| Vindusliste | Vinduene på arbeidsområdet etter ikon og tittel. Klikk på ett for å fokusere det, eller for å minimere det du er i; midtklikk lukker det | `omarchy plugin enable omarchy.window-list` |
| Menylinje | Menyer for appen du er i og vinduene dens, og én for systemet når Omarchy-menyen ikke er på linjen | `omarchy plugin enable omarchy.menu-bar` |
| Skjermtittel | Omarchy-versjonen og minnet som er ledig | `omarchy plugin enable omarchy.screen-title` |

Vinduslisten og menylinjen henter også minimerte vinduer tilbake. Uten noen av dem kommer en dokk som er av, fram mens et vindu er minimert.

Omarchy-menyen kan ha et ord ved siden av logoen sin, for eksempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menyen åpnes midt på skjermen. Hvis du vil at den i stedet skal åpnes inntil knappen sin, slik en startmeny gjør:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skjule linjen

`Super + Shift + Space` slår linjen av og på igjen. Paneler og hurtigtaster fortsetter å fungere, du får bare pikslene tilbake. Den finnes også i menyen under _Appearance > Menu Bar > Hide_.

## Konfigurasjonsfilen

Alt sammen er lagret i `~/.config/omarchy/shell.json`, under `bar`-nøkkelen. Her er en forkortet versjon:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Hver widget er én oppføring i én av de fem layout-matrisene, og innstillingene dens sitter innebygd på den oppføringen. Det finnes ingen separat innstillingsfil og ikke noe `config`-underobjekt. Klokkens `format`, `formatAlt` (det høyreklikk blar til) og `verticalFormat` lever alle rett der på `{ "id": "omarchy.clock" }`.

`center` er boksen midt på linjen: alt i den er sentrert på skjermen som én gruppe. `centerBegin` og `centerEnd` henger på hver side av boksen, og det er slik klokken forblir dødt i midten selv om været og oppdateringsmerket kommer og går. Sett mer enn én widget i `center`, og de sentreres sammen; la den være tom, og `centerBegin` og `centerEnd` møtes midt på linjen.

Én regel verdt å internalisere: **når du har din egen `shell.json`, er det den som teller**. Inntil du tilpasser noe, leser skallet Omarchys standardfil. I det øyeblikket du drar en widget, kjører `omarchy bar` eller redigerer filen selv, eier du den. Omarchy fletter ikke standardene sine inn i filen din, så nye standard-widgeter i framtidige Omarchy-utgivelser dukker ikke opp på linjen din automatisk. `omarchy bar defaults` setter det medfølgende oppsettet tilbake når du vil starte med blanke ark.

Den samme filen holder også inaktivitetstidene dine på toppnivå, utenfor `bar`-nøkkelen. Se [inaktivitet](16-toggles-idle-screensaver.md#idle).
