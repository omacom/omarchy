# Topplinjen

Stripen langs toppen av skjermen din er Omarchy-linjen. Den er ikke en statuslinje som er boltet på, men en del av Omarchy-skallet, den ene langvarige Quickshell-prosessen som også tegner menyen, varslene, OSD-sprettoppvinduene og låseskjermen. Det er derfor temaet dens passer perfekt med alt det andre, og derfor et panel åpner seg umiddelbart i stedet for å starte en ny app.

Den er også den ene delen av skrivebordet som alltid er på skjermen, så det er verdt å vite hva alle de små glyfene gjør.

## Hva som er på den som standard

Linjen har tre seksjoner. Til venstre sitter Omarchy-logoen (menystarteren) og arbeidsområdeindikatorene. I midten får du statusindikatorene, klokken, Elsewhen (en verdensklokke), været og et merke for Omarchy-oppdatering. Til høyre: systemstatusfeltet, tastaturoppsettet (når mer enn ett oppsett eller én inndatametode er konfigurert), agenter, bluetooth, nettverk, lyd, skjerm og strøm.

Noen få av dem vises bare når de har noe å si. Tastaturoppsettet vises bare hvis du har konfigurert mer enn ett oppsett eller én inndatametode. Oppdateringsmerket vises bare når en Omarchy-oppdatering venter.

## Klikke rundt

Nesten hver widget gjør noe ved venstre-, høyre- og midtklikk, og flere responderer på rulling. Dette er delen folk går glipp av — høyre- og midtknappene er der mye av det gode skjuler seg.

| Widget | Venstre | Høyre | Midtre / rulling |
| --- | --- | --- | --- |
| Meny | Omarchy-meny | Ny terminal | — |
| Arbeidsområder | Fokuser det arbeidsområdet på denne skjermen | — | Rull: neste/forrige arbeidsområde |
| Klokke | Kalender-sprettoppvindu | Bytt format på etiketten | Midtre: velger for tidssone |
| Verdensklokke | Panel for verdensklokke | Oppdater | Midtre: oppdater |
| Vær | Værmelding i sprettoppvindu | Full værmelding som varsel | Midtre: oppdater |
| Lyd | Lydpanel | Demp | Midtre: panel · rull: volum |
| Mikrofon | Demp mikrofonen | — | Midtre: lydpanel · rull: inngangsvolum |
| Nettverk | Nettverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen av/på | — |
| Skjerm | Skjermpanel | — | Rull: lysstyrke |
| Strøm | Strømpanel | Vis/skjul batteriprosent | — |
| Medier | Spill av / pause | Sprettoppvindu med omslagsbilde | Midtre: neste · rull: forrige/neste |
| Agenter | Agentpanel | Start agenten din | Midtre: oppdater bruk |
| Systemstatusfelt | Hold pekeren over for å vise skuffen | Høyreklikk på chevronen for å administrere | — |
| Omarchy-oppdatering | Kjør oppdateringen | — | — |

Ikke alt i den tabellen er på linjen din rett ut av boksen. Mediewidgeten (MPRIS nå spilles, med et rullende spor og artist) og mikrofonwidgeten er begge innebygd, men av som standard — legg dem til hvis du vil ha dem, som beskrevet nedenfor.

## Panelene

Klikker du på et linjeikon, åpnes et panel, som er et ordentlig sprettoppvindu med glidebrytere, lister og tastaturnavigasjon i stedet for et verktøytips. Hvert av dem har også en hurtigtast, så du aldri trenger å sikte på en glyf på 16 piksler:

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

Panelene er ikke avlesninger. De er der du faktisk gjør tingen:

- **Lyd** har en glidebryter for hovedvolum, en velger for utgangsenhet og en mikser per app, så du kan skru ned den ene nettleserfanen uten å røre alt det andre.
- **Nettverk** søker etter Wi-Fi, viser signalstyrke, kobler til og lar deg velge en DNS-leverandør.
- **Bluetooth** lister opp enhetene dine med tilkobling/frakobling og batterinivåer.
- **Strøm** viser batteristatistikk, tegner grafer over de siste 24 timene med batterinivå og tid på strøm (hold pekeren over en time for å se hva den brukte) sammen med tiden skjermen har vært på, begrenser lading for å spare batteriet, bytter strømprofiler (den husker et eget valg for batteri og AC) og viser litt systeminformasjon.
- **Skjerm** har en glidebryter for lysstyrke, tekststørrelse, forhåndsinnstillinger for skjermskalering og — når du har mer enn én skjerm — kontroller per skjerm. Se [skjermer](33-monitors.md) for den grundigere historien.
- **Klokke** åpner et månedsrutenett med ISO-ukenumre og trinnvis bytte av måned.
- **Verdensklokke** har én rad per by, med været der og hvordan dagen går der. Søk finner småbyer så vel som tidssoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst nevner feil by, klikker du på den og sier hvor du er; velg et sted i en annen tidssone, så flytter systemklokken seg dit også, noe som er praktisk når du reiser. Hold pekeren over en by og klikk på personknappen for å si hvem som bor der — vanlige navn, eller `@` GitHub-brukernavn for å ta med ansiktene deres også.

Hvert panel tar imot tastaturet så vel som musen: piltaster flytter, Return aktiverer, Tab går til nabopanelet, og Escape lukker.

`Super + Ctrl + 1-9` teller paneler fra venstre mot høyre i høyre seksjon, og hopper over systemstatusfeltet siden det ikke har et eget panel. Så tallet samsvarer med ikonet du ville pekt på.

### Tailscale og Dropbox

To widgeter til vises på linjen først når du installerer den tilhørende tjenesten fra **Installer → Tjeneste**, og begge er verdt å kjenne til fordi de gjør mer enn å rapportere status.

**Tailscale**-panelet kobler til og fra tailnet-et, bytter mellom kontoer og velger en exit node (både dine egne maskiner og Mullvad-regioner vises i den listen). Det lar deg også bla gjennom maskinene dine — og med én valgt sender `s` filer til den over Taildrop, som er den raskeste måten å flytte en fil til telefonen eller en annen bærbar på. `c` kopierer maskinens IP, `n` navnet dens og `d` det fulle DNS-navnet dens. Det finnes en sendeknapp på hver maskinrad også, hvis du heller vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`.

**Dropbox**-panelet håndterer innlogging, viser hvor mye lagringsplass du har brukt, og lister opp nylig synkroniserte filer.

Fjerner du en av tjenestene, forsvinner widgeten dens fra linjen igjen.

## Indikatorer

Den lille klyngen i midten er indikatorwidgeten. Dette er statusglyfer for moduser du har slått på: ikke forstyrr, nattlys, en [påminnelse](09-reminders.md) i kø, et aktivt skjermopptak og hold deg våken, pluss advarsler mens passordløs sudo er på eller noen er koblet til en ekstern økt. De lyser opp når modusen er aktiv og holder seg ellers unna — hold pekeren like ved siden av dem, der de inaktive ville sittet, for å ta en titt på dem. Klikker du på en indikator, slår du den modusen av eller på. Én til er kun status: en ekstern økt lyser rødt mens noen er koblet til denne maskinen gjennom gliff.

Hvis du heller vil at de alltid skal være synlige, setter du `alwaysShow` til `true` på widgeten. Og hvis du bare bryr deg om noen av dem, lister du opp dem du vil ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer enn én indikatorwidget, så ulike seksjoner kan vise ulike delmengder.

## Flytte rundt på linjen

Linjen konfigurerer seg selv. Du trenger ikke åpne en konfigurasjonsfil for å flytte på ting.

Ta tak i et tomt område på linjen rundt midten og dra det mot en annen skjermkant, så flytter linjen seg dit — venstre, høyre, topp eller bunn fungerer alle, og hver widget tilpasser seg (vertikale linjer faller tilbake til kompakte former med bare ikoner). Et klikk-og-hold starter samme dra. Dobbelklikk med venstre knapp på det samme tomme området for å bla gjennom bakgrunnen på linjen fra klar til glassaktig til ugjennomsiktig. Og dra en hvilken som helst widget for å endre rekkefølgen på den eller kaste den inn i en annen seksjon; de andre widgetene glir fra hverandre for å gjøre plass der den vil lande.

Midten av linjen er en boks: det som er i den, holder seg sentrert som én gruppe, og widgetene på hver side av den henger ut fra kantene dens. Mens du drar en widget, vises boksen som et omriss, eller en linje tvers over linjen når den er tom, og du kan slippe inn i den eller ved siden av den. Når et slipp ville landet i boksen, vokser boksen for å ta widgeten inn.

En widget du vil ha tilgjengelig, men ikke alltid i syne, kan legges i skuffen til systemstatusfeltet: dra den oppå systemstatusfeltet, så åpner skuffen seg for å ta den imot. Den sitter der etter appikonene, vises hver gang skuffen gjør det, og holder skuffen sin åpen mens panelet dens er oppe. Dra den tilbake ut på linjen for å sette den tilbake.

Hvis du heller vil velge fra en meny, har **Utseende → Menylinje** posisjonen, og **Bakgrunn for linjen** velger hvordan linjen tegnes: **Ugjennomsiktig linje**, **Glassaktig linje** (gjennomsiktig, med det som er bak, uskarpt) eller **Klar linje**.

Det samme finnes som kommandoer, og det er det du vil ha for et [dotfiles](31-dotfiles.md)-oppsett:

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

## Skjule linjen

`Super + Shift + Space` slår linjen av og på igjen uten å drepe skallet — paneler og hurtigtaster fortsetter å fungere, du får bare pikslene tilbake. Den finnes også i menyen under **Utseende → Menylinje → Skjul linjen**.

## Konfigurasjonsfilen

Alt sammen lagres i `~/.config/omarchy/shell.json`, under `bar`-nøkkelen. Her er en forkortet versjon:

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

Hver widget er én oppføring i ett av de fem layout-arrayene, og innstillingene dens sitter innebygd på den oppføringen — det finnes ingen egen innstillingsfil og ikke noe `config`-underobjekt. Klokkens `format`, `formatAlt` (det høyreklikk blar til) og `verticalFormat` bor alle rett der på `{ "id": "omarchy.clock" }`.

`center` er boksen midt på linjen: alt i den sentreres på skjermen som én gruppe. `centerBegin` og `centerEnd` henger ut fra hver side av boksen, og det er slik klokken holder seg midt i sentrum selv mens været og oppdateringsmerket kommer og går. Legger du mer enn én widget i `center`, sentreres de sammen; lar du den stå tom, møtes `centerBegin` og `centerEnd` midt på linjen.

Én regel er verdt å internalisere: **når du først har din egen `shell.json`, er den kanonisk**. Inntil du tilpasser noe som helst, leser skallet Omarchy sin standardfil. I det øyeblikket du drar en widget, kjører `omarchy bar` eller redigerer filen selv, eier du den — det finnes ingen dyp sammenslåing, så nye standardwidgeter i fremtidige Omarchy-utgivelser dukker ikke opp på linjen din automatisk. `omarchy bar defaults` setter det medfølgende oppsettet tilbake hver gang du vil starte med blanke ark.

Den samme filen holder også inaktivitetstidene dine på toppnivå, utenfor `bar`-nøkkelen: `idle.screensaver` og `idle.lock`, begge i sekunder siden du ble inaktiv. Så standard skjermspareren slår inn etter 150 sekunder og låsen etter 300.
