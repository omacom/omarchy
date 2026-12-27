# Topplinjen

Stripen langs toppen av skjermen er topplinjen. Den viser arbeidsområdene dine, klokken og statusen for lyd, nettverk, batteri og resten, og hvert ikon på den åpner et panel der du endrer de tingene. Det er den ene delen av skrivebordet som alltid er på skjermen, så det er verdt å vite hva alle de små symbolene gjør.

Topplinjen er en del av Omarchy-skallet, det ene programmet som også tegner menyen, varslene, popup-vinduene for volum og lysstyrke og låseskjermen. Derfor passer temaet perfekt sammen med alt annet, og derfor åpnes et panel øyeblikkelig i stedet for å starte en ny app.

## Hva som er på den som standard

Topplinjen har tre seksjoner:

- **Venstre:** Omarchy-logoen (som åpner Omarchy-menyen) og arbeidsområdeindikatorene.
- **Midten:** status[indikatorene](#indicators), klokken, Elsewhen (en verdensklokke), været og et merke for Omarchy-oppdatering.
- **Høyre:** systemstatusfeltet (ikoner fra apper som kjører), tastaturoppsettet, agenter, bluetooth, lyd, nettverk, skjerm og strøm.

![Venstre del av topplinjen: Omarchy-logoen og arbeidsområdenumrene](images/top-bar-left.webp)
![Midten av topplinjen: statusindikatorer, klokken, verdensklokken og været](images/top-bar-center.webp)

![Høyre del av topplinjen: statusfeltet, deretter agenter, bluetooth, lyd, skjerm, nettverk og strøm](images/top-bar-right.webp)

Noen av dem vises bare når de har noe å si:

- Tastaturoppsettet vises bare hvis du har konfigurert mer enn ett oppsett eller én inndatametode.
- Oppdateringsmerket vises bare når det venter en Omarchy-oppdatering.
- En kamerawidget vises til høyre mens webkameraet ditt er i bruk, med gamma, kontrast og metning for bildet.
- En Shure MV7+-widget vises til høyre mens den mikrofonen er koblet til.

## Å klikke rundt

Nesten hver widget gjør noe ved venstre-, høyre- og midtklikk, og flere reagerer på rulling. Dette er delen folk går glipp av: Det er bak høyre- og midtknappen mye av det gode skjuler seg.

| Widget | Venstre | Høyre | Midten / rulling |
| --- | --- | --- | --- |
| Meny | Omarchy-menyen | Ny terminal | — |
| Arbeidsområder | Fokuser det arbeidsområdet på denne skjermen | — | Rull: neste/forrige arbeidsområde |
| Klokke | Kalender-popup | Bytt etikettformat | Midten: tidssonevelger |
| Verdensklokke | Panel for verdensklokke | Oppdater | Midten: oppdater |
| Vær | Værmeldings-popup | Full værmelding som varsel | Midten: oppdater |
| Lyd | Lydpanel | Demp | Midten: panel · rull: volum |
| Mikrofon | Demp mikrofonen | — | Midten: lydpanel · rull: inngangsvolum |
| Nettverk | Nettverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen av/på | — |
| Skjerm | Skjermpanel | — | Rull: lysstyrke |
| Strøm | Strømpanel | Vis/skjul batteriprosent | — |
| Media | Spill av / pause | Popup med omslagsbilde | Midten: neste · rull: forrige/neste |
| Agenter | Agentpanel | Start agenten din | Midten: oppdater bruk |
| Statusfelt | Hold musepekeren over for å vise skuffen | Høyreklikk på vinkeltegnet for å administrere | — |
| Omarchy-oppdatering | Kjør oppdateringen | — | — |

Ikke alt i den tabellen er på topplinjen din rett ut av boksen. Mediawidgeten (det som spilles nå, med rullende spor og artist) og mikrofonwidgeten er begge innebygd, men av som standard. Legg dem til hvis du vil ha dem, som beskrevet under [å omorganisere linjen](#rearranging-the-bar).

## Panelene

Å klikke på et ikon på topplinjen åpner et panel, som er en ordentlig popup med glidebrytere, lister og tastaturnavigering i stedet for et verktøytips. Hvert av dem har også en hurtigtast, så du aldri trenger å sikte på et symbol på 16 piksler:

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

Panelene er ikke avlesninger. Det er der du faktisk gjør ting:

- **Lyd** har en glidebryter for hovedvolum, en velger for utgangsenhet og en mikser per app, så du kan skru ned den ene nettleserfanen uten å røre alt annet.
- **Nettverk** søker etter Wi-Fi, viser signalstyrke, kobler til og lar deg velge en DNS-leverandør.
- **Bluetooth** lister enhetene dine med tilkobling/frakobling og batterinivåer. Å pare en ny dekkes under [lyd og Bluetooth](#sound-and-bluetooth).
- **Strøm** viser batteriets ladning, størrelse og helse, og hvor mye batteri den siste hvilemodusen brukte. Den tegner et diagram over de siste 24 timene med batterinivå og tid på strøm (hold musepekeren over en time for å se hva den brukte) sammen med tiden skjermen har vært på. Den begrenser også lading for å spare batteriet (med en engangstopping til 100% for når du reiser), og bytter strømprofiler (den husker et eget valg for batteri og AC).
- **Skjerm** viser én skjerm om gangen, med lysstyrken, tekststørrelsen, skalaen, oppløsningen og oppdateringsfrekvensen dens. Med mer enn én skjerm viser et kart nedenfor alle sammen i relative størrelser: Dra én ved siden av en annen for å ordne dem, høyreklikk på én for å rotere den, eller bytt hele oppsettet mellom Extend og Mirror. Se [skjermer](34-monitors.md) for mer.
- **Klokke** åpner et månedsrutenett med ISO-ukenumre og trinnvis bytte av måned.
- **Verdensklokke** holder en rad per by, med været der og hvordan dagen går der. Søk finner byer så vel som tidssoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst navngir feil by, klikk på den og si hvor du er. Velg et sted i en annen tidssone, og systemklokken flytter dit også, noe som er hendig når du reiser. Hold musepekeren over en by og klikk på personknappen for å si hvem som bor der: vanlige navn, eller `@` GitHub-brukernavn for å ta med ansiktene deres også.

Hvert panel tar imot tastaturet så vel som musen: Pilene flytter, `Return` aktiverer, `Tab` går til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` teller paneler fra venstre til høyre i høyre seksjon, og hopper over statusfeltet siden det ikke har et eget panel. Så tallet samsvarer med ikonet du ville pekt på.

### Tailscale og Dropbox

To widgeter til vises på topplinjen bare når du installerer den tilsvarende tjenesten fra _Install > Service_, og begge gjør mer enn å rapportere status. Se [kommersielle apper og tjenester](22-commercial-apps-services.md) for selve tjenestene.

**Tailscale**-panelet kobler til og fra tailnet-et ditt (det private nettverket Tailscale lager av maskinene dine), bytter mellom kontoer og velger en exit node, en maskin internettrafikken din går ut gjennom (både dine egne maskiner og Mullvad-regioner vises i den listen).

Den lar deg også bla gjennom maskinene dine. Med én valgt sender `s` filer til den over Taildrop, Tailscales filoverføring, som er den raskeste måten å flytte en fil til telefonen din eller en annen bærbar PC på. `c` kopierer maskinens IP, `n` navnet dens og `d` det fulle DNS-navnet dens. Det finnes også en sendeknapp på hver maskinrad, hvis du heller vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [nettverk](36-networking.md) for mer.

**Dropbox**-panelet håndterer innlogging, viser hvor mye lagringsplass du har brukt, og lister nylig synkroniserte filer.

Å fjerne en av tjenestene tar widgeten dens bort fra topplinjen igjen.

## Lyd og Bluetooth

To paneler dekker alt om hva du hører og hva som hører deg: Lyd på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åpnes også fra ikonene deres i topplinjen.

### Å koble til Bluetooth-hodetelefoner, -høyttalere, -mus og -tastaturer

1. Sett enheten i paringsmodus. Det er vanligvis et langt trykk på strøm- eller Bluetooth-knappen dens til en lampe blinker.
2. Åpne Bluetooth-panelet med `Super + Ctrl + B`. Det søker så snart det åpnes. Hvis Bluetooth er av, slå det på i panelet først.
3. Finn enheten under _AVAILABLE_ og trykk _Pair_.

Det var det. Enheten flytter opp til _CONNECTED_, og fra da av kobler den til igjen av seg selv når den slås på i nærheten. Den blir i panelet under _PAIRED_ mens den er borte, der du kan _Connect_ den manuelt, _Disconnect_ den eller _Forget_ den for å starte på nytt.

Hvis lyden fortsetter å komme ut av den bærbare PC-en etter at hodetelefonene kobler til, velg dem som utgang i Lyd-panelet.

### Å velge hvor lyden kommer ut og går inn

Lyd-panelet har tre deler:

- _OUTPUT_ har volumet og alle steder lyden kan gå: høyttalere på den bærbare PC-en, hodetelefoner, en skjerm over HDMI, en Bluetooth-høyttaler. Klikk på ett for å sende alt dit, inkludert det som allerede spiller. AirPods med støydemping viser også batteriet sitt og tre lyttemoduser her: _Noiseless_ blokkerer verden ute, _Adaptive_ tilpasser seg den, og _Transparent_ slipper den inn.
- _INPUT_ gjør det samme for mikrofoner.
- _SOURCES_ lister hver app som lager lyd akkurat nå, med et eget volum, så du kan skru ned én nettleserfane eller et spill uten å røre resten. Den vises bare mens noe spiller.

På tastaturet gjør volum- og dempetastene det du forventer, og `Alt` med volum opp eller ned går i finere trinn. `Shift + Mute` hopper til neste utgang, som er den raske måten å bytte mellom høyttalere og hodetelefoner på. Dempetasten for mikrofon demper mikrofonen.

### Fra terminalen

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er på, og hva som er koblet til |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tvers av omstarter |
| `omarchy bluetooth scan` | Søk etter enheter i nærheten |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og koble til en enhet, etter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som knappene i panelet |
| `omarchy audio output switch` | Hopp til neste utgang |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, eller `+1` og `-1` for fine trinn |
| `omarchy audio input mute` | Demp eller opphev demping av mikrofonen |

Hvis lyd eller Bluetooth slutter å virke helt, se [feilsøking](50-troubleshooting.md).

## Indikatorer

Den lille klyngen i midten er indikatorwidgeten. Dette er statussymboler for moduser du har slått på: ikke forstyrr, nattlys, en [påminnelse](13-reminders.md) i kø, en aktiv skjerminnspilling og hold deg våken, pluss røde advarsler mens passordløs sudo eller [passordløs innlogging](49-security.md#passwordless-login) er på. De lyser når modusen er aktiv og holder seg ellers unna. Hold musepekeren rett ved siden av dem, der de inaktive ville sittet, og de toner inn dempet, så du kan klikke på en for å slå den på uten å kjenne hurtigtasten dens. Å klikke på en aktiv slår den av igjen. Én til er bare status: En ekstern økt lyser rødt mens noen er koblet til denne maskinen gjennom gliff. Selve modusene dekkes i [brytere](16-toggles-idle-screensaver.md).

Mens [Omarchy Dictation](15-text-extraction-dictation.md) lytter, vises en mikrofon på linjen. Klikk på den for å stoppe opptaket og lime inn teksten.

Hvis du heller vil at de alltid skal være synlige, sett `alwaysShow` til `true` på `omarchy.indicators`-oppføringen i [konfigurasjonsfilen](#the-config-file). Og hvis du bare bryr deg om noen av dem, list opp dem du vil ha, i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer enn én indikatorwidget, så forskjellige seksjoner kan vise forskjellige delmengder.

## Å omorganisere linjen

Du trenger ikke å åpne en konfigurasjonsfil for å flytte ting. Du gjør det med musen:

- **Flytt linjen.** Grip et tomt område på linjen rundt midten og dra det mot en annen skjermkant, og linjen flytter dit. Venstre, høyre, topp eller bunn fungerer alle, og hver widget tilpasser seg (vertikale linjer faller tilbake til kompakte former med bare ikoner). Et klikk-og-hold starter den samme dragingen.
- **Endre bakgrunnen dens.** Dobbeltklikk med venstre knapp på det samme tomme området for å bla gjennom bakgrunnen til linjen fra gjennomsiktig til glassaktig til ugjennomsiktig.
- **Flytt en widget.** Dra en hvilken som helst widget for å omorganisere den eller kaste den inn i en annen seksjon. De andre widgetene glir fra hverandre for å gi plass der den vil lande.

Midten av linjen er en boks: Det som er i den, forblir sentrert som én gruppe, og widgetene på hver side av den henger på kantene dens. Mens du drar en widget, vises boksen som en omriss, eller en linje på tvers av linjen når den er tom, og du kan slippe inn i den eller ved siden av den. Når et slipp ville landet i boksen, vokser boksen for å ta widgeten inn.

En widget du vil ha i nærheten, men ikke alltid i syne, kan ligge i skuffen til statusfeltet: Dra den over på statusfeltet, og skuffen åpnes for å ta den imot. Den sitter der etter appikonene, vises når skuffen gjør det, og holder skuffen sin åpen mens panelet dens er oppe. Dra den tilbake ut på linjen for å sette den tilbake.

Hvis du heller vil velge fra en meny, har _Appearance > Menu Bar_ plasseringen, og _Background_ velger hvordan linjen tegnes: _Opaque_, _Glassy_ (gjennomsiktig, med det som er bak, uskarpt) eller _Clear_.

De samme tingene har kommandoer, som er det du vil ha for et [dotfiles](44-dotfiles.md)-oppsett:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For å legge til eller fjerne en widget helt, bruk plugin-kommandoene. `omarchy plugin list` skriver ut hver widget skallet kjenner til, med id-en dens, og deretter:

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

Vinduslisten og menylinjen henter også minimerte vinduer tilbake. Uten noen av dem kommer en dokk som er av, ut mens et vindu er minimert.

Omarchy-menyen kan bære et ord ved siden av logoen sin, for eksempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Å skjule linjen

`Super + Shift + Space` slår linjen av og på igjen. Paneler og hurtigtaster fortsetter å virke, du får bare pikslene tilbake. Det finnes også i menyen under _Appearance > Menu Bar > Hide_.

## Konfigurasjonsfilen

Alt lagres i `~/.config/omarchy/shell.json`, under `bar`-nøkkelen. Her er en forkortet versjon:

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

Hver widget er én oppføring i én av de fem layoutmatrisene, og innstillingene dens sitter innebygd på den oppføringen. Det finnes ingen separat innstillingsfil og ikke noe `config`-underobjekt. Klokkens `format`, `formatAlt` (det høyreklikk blar til) og `verticalFormat` bor alle rett der på `{ "id": "omarchy.clock" }`.

`center` er boksen midt på linjen: Alt i den sentreres på skjermen som én gruppe. `centerBegin` og `centerEnd` henger på hver sin side av boksen, og det er slik klokken forblir midt i sentrum selv om været og oppdateringsmerket kommer og går. Sett mer enn én widget i `center`, og de sentreres sammen; la den være tom, og `centerBegin` og `centerEnd` møtes midt på linjen.

En regel det er verdt å internalisere: **Når du har din egen `shell.json`, er det den som teller**. Til du tilpasser noe, leser skallet standardfilen til Omarchy. I det øyeblikket du drar en widget, kjører `omarchy bar` eller redigerer filen selv, eier du den. Omarchy fletter ikke standardene sine inn i filen din, så nye standardwidgeter i fremtidige Omarchy-utgivelser dukker ikke opp på linjen din automatisk. `omarchy bar defaults` setter det medfølgende oppsettet tilbake når du vil ha blanke ark.

Den samme filen holder også inaktivitetstidene dine på toppnivå, utenfor `bar`-nøkkelen. Se [inaktivitet](16-toggles-idle-screensaver.md#idle).
