# Toppbaren

Stripen langs toppen av skjermen din er toppbaren. Den viser arbeidsområdene dine, klokken og tilstanden for lyd, nettverk, batteri og resten, og hvert ikon på den åpner et panel der du endrer disse tingene. Det er den eneste delen av skrivebordet som alltid er på skjermen, så det er verdt å vite hva alle de små symbolene gjør.

Toppbaren er en del av Omarchy-skallet, det ene programmet som også tegner menyen, varslene, popup-ene for volum og lysstyrke og låseskjermen. Derfor passer den perfekt i tema med alt annet, og derfor åpner et panel seg øyeblikkelig i stedet for å starte en ny app.

## Hva som er på den som standard

Toppbaren har tre seksjoner:

- **Venstre:** Omarchy-logoen (som åpner Omarchy-menyen) og arbeidsområdeindikatorene.
- **Midten:** status[indikatorene](#indicators), klokken, Elsewhen (et verdensur), været og et Omarchy-oppdateringsmerke.
- **Høyre:** systemstatusfeltet (ikoner fra kjørende apper), tastaturoppsettet, agenter, bluetooth, lyd, nettverk, skjerm og strøm.

![Venstre del av toppbaren: Omarchy-logoen og arbeidsområdenumrene](images/top-bar-left.webp)
![Midtre del av toppbaren: statusindikatorer, klokken, verdensuret og været](images/top-bar-center.webp)

![Høyre del av toppbaren: statusfeltet, deretter agenter, bluetooth, lyd, skjerm, nettverk og strøm](images/top-bar-right.webp)

Noen få av disse vises bare når de har noe å si:

- Tastaturoppsettet vises bare hvis du har konfigurert mer enn ett oppsett eller en inndatametode.
- Oppdateringsmerket vises bare når en Omarchy-oppdatering venter.
- En kamerawidget vises på høyre side mens webkameraet ditt er i bruk, med gamma, kontrast og metning for bildet.
- En Shure MV7+-widget vises på høyre side mens den mikrofonen er koblet til.

## Å klikke seg rundt

Nesten hver widget gjør noe på venstre-, høyre- og midtre klikk, og flere reagerer på rulling. Dette er delen folk overser: høyre og midtre knapp er der mye av det gode skjuler seg.

| Widget | Venstre | Høyre | Midtre / rull |
| --- | --- | --- | --- |
| Menu | Omarchy-meny | Ny terminal | — |
| Workspaces | Fokuser det arbeidsområdet på denne skjermen | — | Rull: neste/forrige arbeidsområde |
| Clock | Kalender-popup | Veksle etikettformatet | Midtre: tidssonevelger |
| World clock | Verdensurpanel | Oppdater | Midtre: oppdater |
| Weather | Værmelding-popup | Full værmelding som varsel | Midtre: oppdater |
| Audio | Lydpanel | Demp | Midtre: panel · rull: volum |
| Microphone | Demp mikrofonen | — | Midtre: lydpanel · rull: inngangsvolum |
| Network | Nettverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Veksle radioen | — |
| Display | Skjermpanel | — | Rull: lysstyrke |
| Power | Strømpanel | Veksle batteriprosenten | — |
| Media | Spill av/pause | Popup for omslagskunst | Midtre: neste · rull: forrige/neste |
| Agents | Agentpanel | Start agenten din | Midtre: oppdater bruk |
| Tray | Hold over for å avsløre skuffen | Høyre på chevronen for å administrere | — |
| Omarchy update | Kjør oppdateringen | — | — |

Ikke alt i tabellen er på toppbaren din rett ut av esken. Mediawidgeten (det som spiller nå, med rullende spor og artist) og mikrofonwidgeten er begge innebygd, men av som standard. Legg dem til hvis du vil ha dem, som beskrevet under [å omorganisere linjen](#rearranging-the-bar).

## Panelene

Å klikke på et ikon på toppbaren åpner et panel, som er en ordentlig popup med glidebrytere, lister og tastaturnavigasjon i stedet for et verktøytips. Hvert av dem har også en hurtigtast, så du aldri trenger å sikte på et 16-pikslers symbol:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Veksle det n-te panelet i høyre seksjon |

Bluetooth, Audio, Display og Power finnes også i Omarchy-menyen under _Setup > Hardware_, og Wi-Fi under _Setup > Network_, hver så lenge ikonet er på linjen.

Panelene er ikke avlesninger. De er der du faktisk gjør tingen:

- **Audio** har en hovedvolumglidebryter, en utgangsenhetsvelger og en mikser per app, så du kan skru ned den ene nettleserfanen uten å røre alt annet.
- **Network** skanner etter Wi-Fi, viser signalstyrke, kobler til og lar deg velge en DNS-leverandør.
- **Bluetooth** lister enhetene dine med tilkoble/frakoble og batterinivåer. Å pare en ny dekkes under [lyd og Bluetooth](#sound-and-bluetooth).
- **Power** viser batteriets ladning, størrelse og helse, og hvor mye batteri den siste hvilen brukte. Den tegner de siste 24 timene med batterinivå og tid på strøm (hold over en time for å se hva den brukte) sammen med skjerm-på-tiden din. Den begrenser også lading for å spare batteriet (med en engangs opplading til 100 % til når du reiser), og bytter strømprofiler (den husker et separat valg for batteri og AC).
- **Display** viser én skjerm om gangen, med lysstyrke, tekststørrelse, skala, oppløsning og oppdateringsfrekvens. Med mer enn én skjerm viser et kart nedenfor dem alle i relative størrelser: dra en ved siden av en annen for å arrangere dem, høyreklikk på en for å rotere den, eller bytt hele oppsettet mellom Extend og Mirror. Se [skjermer](34-monitors.md) for mer.
- **Clock** åpner et månedsrutenett med ISO-ukenumre og månedsbytte.
- **World clock** holder en rad per by, med været der og hvordan dagen går. Søk finner småsteder så vel som tidssoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst navngir feil by, klikk på den og si hvor du er. Velg et sted i en annen tidssone, og systemklokken flytter seg dit også, noe som er nyttig når du reiser. Hold over en by og klikk på personknappen for å si hvem som bor der: vanlige navn, eller `@` GitHub-brukernavn for å ta med ansiktene deres.

Hvert panel tar tastaturet så vel som musen: pilene flytter, `Return` aktiverer, `Tab` går til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` teller paneler fra venstre til høyre i høyre seksjon, og hopper over statusfeltet siden det ikke har et eget panel. Så tallet samsvarer med ikonet du ville pekt på.

### Tailscale og Dropbox

To flere widgets vises på toppbaren først når du installerer den matchende tjenesten fra _Install > Service_, og begge gjør mer enn å rapportere status. Se [kommersielle apper & tjenester](22-commercial-apps-services.md) for selve tjenestene.

**Tailscale**-panelet kobler til og fra tailnettet ditt (det private nettverket Tailscale lager av maskinene dine), bytter mellom kontoer og velger en exit node, en maskin internettrafikken din går ut gjennom (både dine egne maskiner og Mullvad-regioner vises i den listen).

Den blar også i maskinene dine. Med en valgt sender `s` filer til den over Taildrop, Tailscales filoverføring, som er den raskeste måten å flytte en fil til telefonen din eller en annen bærbar på. `c` kopierer maskinens IP, `n` navnet dens, og `d` det fulle DNS-navnet dens. Det finnes en send-knapp på hver maskinrad også, hvis du heller vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [nettverk](36-networking.md) for mer.

**Dropbox**-panelet håndterer pålogging, viser hvor mye lagring du har brukt, og lister nylig synkroniserte filer.

Å fjerne en av tjenestene tar widgeten av toppbaren igjen.

## Lyd og Bluetooth

To paneler dekker alt om hva du hører, og hva som hører deg: Audio på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åpner også fra ikonene sine i toppbaren.

### Koble til Bluetooth-hodetelefoner, -høyttalere, -mus og -tastaturer

1. Sett enheten i paringsmodus. Det er vanligvis et langt trykk på strøm- eller Bluetooth-knappen dens til et lys blinker.
2. Åpne Bluetooth-panelet med `Super + Ctrl + B`. Det skanner så snart det åpner. Hvis Bluetooth er av, slå den på i panelet først.
3. Finn enheten under _AVAILABLE_ og trykk _Pair_.

Det er det. Enheten flytter seg opp til _CONNECTED_, og fra da av kobler den seg til igjen av seg selv når den er slått på i nærheten. Den blir i panelet under _PAIRED_ mens den er borte, der du kan _Connect_ den for hånd, _Disconnect_ den, eller _Forget_ den for å starte på nytt.

Hvis lyden fortsetter å komme ut av den bærbare etter at hodetelefonene kobler til, velg dem som utgang i Audio-panelet.

### Velge hvor lyd kommer ut og går inn

Audio-panelet har tre deler:

- _OUTPUT_ har volumet, og alle steder lyd kan gå: bærbare høyttalere, hodetelefoner, en skjerm over HDMI, en Bluetooth-høyttaler. Klikk på ett for å sende alt dit, inkludert det som allerede spiller. AirPods med støykansellering viser også batteriet sitt og tre lyttemoduser her: _Noiseless_ blokkerer verden ute, _Adaptive_ tilpasser seg den, og _Transparent_ slipper den inn.
- _INPUT_ gjør det samme for mikrofoner.
- _SOURCES_ lister hver app som lager lyd akkurat nå, med et eget volum, så du kan skru ned en nettleserfane eller et spill uten å røre resten. Den vises bare mens noe spiller.

På tastaturet gjør volum- og dempeknappene det du forventer, og `Alt` med volum opp eller ned beveger seg i finere trinn. `Shift + Mute` hopper til neste utgang, som er den raske måten å veksle mellom høyttalere og hodetelefoner på. Mikrofondempeknappen demper mikrofonen.

### Fra terminalen

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er på, og hva som er tilkoblet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket over omstarter |
| `omarchy bluetooth scan` | Se etter enheter i nærheten |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og koble til en enhet, etter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som knappene i panelet |
| `omarchy audio output switch` | Hopp til neste utgang |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, eller `+1` og `-1` for fine trinn |
| `omarchy audio input mute` | Demp eller opphev demping av mikrofonen |

Hvis lyd eller Bluetooth slutter å virke helt, se [feilsøking](50-troubleshooting.md).

## Indikatorer

Den lille klyngen i midten er indikatorwidgeten. Disse er statussymboler for moduser du har slått på: ikke forstyrr, nattlys, en køet [påminnelse](13-reminders.md), et aktivt skjermopptak og hold deg våken, pluss advarsler, røde i de fleste temaer, mens passordløs sudo eller [passordløs pålogging](49-security.md#passwordless-login) er på. De lyser opp når modusen er aktiv, og holder seg ellers unna. Hold over rett ved siden av dem, der de inaktive ville sittet, og de toner inn nedtonet, så du kan klikke på en for å slå den på uten å kjenne hurtigtasten dens. Å klikke på en aktiv slår den av igjen. En til er kun status: en fjernøkt lyser rødt mens noen er koblet til denne maskinen gjennom gliff. Selve modusene dekkes i [brytere](16-toggles-idle-screensaver.md).

Mens [Omarchy Dictation](15-text-extraction-dictation.md) lytter, vises en mikrofon i linjen. Klikk på den for å stoppe opptaket og lime inn teksten.

Hvis du heller vil at de alltid skal være synlige, sett `alwaysShow` til `true` på `omarchy.indicators`-oppføringen i [konfigurasjonsfilen](#the-config-file). Og hvis du bare bryr deg om noen av dem, list opp dem du vil ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer enn én indikatorwidget, så forskjellige seksjoner kan vise forskjellige delsett.

## Omorganisere linjen

Du trenger ikke å åpne en konfigurasjonsfil for å flytte ting. Du gjør det med musen:

- **Flytt linjen.** Ta tak i et tomt felt på linjen rundt midten og dra det mot en annen skjermkant, og linjen flytter seg dit. Venstre, høyre, topp eller bunn fungerer alle, og hver widget tilpasser seg (vertikale linjer faller tilbake til kompakte kun-ikon-former). Et klikk-og-hold starter den samme draingen.
- **Endre bakgrunnen dens.** Dobbelvenstreklikk på det samme tomme området for å veksle linjens bakgrunn fra klar til glassaktig til ugjennomsiktig.
- **Flytt en widget.** Dra en hvilken som helst widget for å omorganisere den eller kaste den inn i en annen seksjon. De andre widgetene glir fra hverandre for å gi plass der den vil lande.

Midten av linjen er en boks: det som er i den holder seg sentrert som én gruppe, og widgetene på hver side av den henger av kantene dens. Mens du drar en widget, vises boksen som et omriss, eller en linje over linjen når den er tom, og du kan slippe inn i den eller ved siden av den. Når et slipp ville lande i boksen, vokser boksen for å ta widgeten inn.

En widget du vil ha rundt, men ikke alltid i syne, kan gå i statusfeltets skuff: dra den på statusfeltet, og skuffen åpner seg for å ta den. Den sitter der etter appikonene, vises hver gang skuffen gjør det, og holder skuffen sin åpen mens panelet dens er oppe. Dra den tilbake ut på linjen for å sette den tilbake.

Hvis du heller vil velge fra en meny, har _Appearance > Menu Bar_ posisjonen, og _Background_ velger hvordan linjen tegnes: _Opaque_, _Glassy_ (gjennomsiktig, med det som er bak uskarpt), eller _Clear_.

De samme tingene har kommandoer, som er det du vil ha for et [dotfiles](44-dotfiles.md)-oppsett:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For å legge til eller fjerne en widget helt, bruk plugin-kommandoene. `omarchy plugin list` skriver ut hver widget skallet kjenner til med ID-en sin, og deretter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### En oppgavelinje eller en menylinje

Tre flere widgets er innebygd og av som standard, for en linje som fungerer som den på datamaskinen du kom fra. De vises på en linje langs toppen eller bunnen.

| Widget | What it is | Turn it on |
| --- | --- | --- |
| Window list | Arbeidsområdets vinduer etter ikon og tittel. Klikk på ett for å fokusere det, eller for å minimere det du er i; midtreklikk lukker det | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menyer for appen du er i og vinduene dens, og en for systemet når Omarchy-menyen ikke er på linjen | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Omarchy-versjonen og minnet som er ledig | `omarchy plugin enable omarchy.screen-title` |

Vinduslisten og menylinjen tar også minimerte vinduer tilbake. Uten noen av dem kommer en dokk som er av fram mens et vindu er minimert.

Omarchy-menyen kan bære et ord ved siden av logoen sin, for eksempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skjule linjen

`Super + Shift + Space` veksler linjen av og tilbake på igjen. Paneler og hurtigtaster fortsetter å virke, du får bare pikslene tilbake. Den er også i menyen under _Appearance > Menu Bar > Hide_.

## Konfigurasjonsfilen

Alt lagres i `~/.config/omarchy/shell.json`, under `bar`-nøkkelen. Her er en trimmet versjon:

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

Hver widget er én oppføring i ett av de fem oppsettsarrayene, og innstillingene sine sitter innebygd på den oppføringen. Det finnes ingen separat innstillingsfil og ingen `config`-underobjekt. Klokkens `format`, `formatAlt` (det høyreklikk veksler til), og `verticalFormat` lever alle rett der på `{ "id": "omarchy.clock" }`.

`center` er boksen i midten av linjen: alt i den sentreres på skjermen som én gruppe. `centerBegin` og `centerEnd` henger av hver side av boksen, som er hvordan klokken holder seg dødt i sentrum selv når været og oppdateringsmerket kommer og går. Sett mer enn én widget i `center`, og de sentreres sammen; la den stå tom, og `centerBegin` og `centerEnd` møtes i midten av linjen.

En regel verdt å internalisere: **når du har din egen `shell.json`, er det den som teller**. Til du tilpasser noe, leser skallet Omarchys standardfil. I det øyeblikket du drar en widget, kjører `omarchy bar`, eller redigerer filen selv, eier du den. Omarchy fletter ikke standardene sine inn i filen din, så nye standardwidgets i fremtidige Omarchy-utgivelser vil ikke vises på linjen din automatisk. `omarchy bar defaults` setter det medfølgende oppsettet tilbake når du vil ha et rent ark.

Den samme filen holder også inaktivitetstidene dine på øverste nivå, utenfor `bar`-nøkkelen. Se [inaktiv](16-toggles-idle-screensaver.md#idle).
