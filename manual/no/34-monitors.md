# Skjermer

Nesten alt om skjermene dine stilles inn på ett sted: skjermpanelet i topplinjen, som du åpner ved å klikke på skjermikonet eller trykke `Super + Ctrl + D`. Det stiller inn hver skjerms skalering, lysstyrke, oppløsning, oppdateringsfrekvens, rotasjon og posisjon, pluss tekststørrelsen for hele skrivebordet. Dette kapittelet går gjennom panelet, hurtigtastene som hører til, og konfigurasjonsfilen for de få tingene panelet ikke dekker.

![Skjermpanelet med en glidebryter for tekststørrelse, skaleringsknapper fra 1x til 4x og en layout med to skjermer](images/monitors-display-panel.webp)

### Skalering

Skalering er hvor stort alt tegnes. Omarchy lar Hyprland velge en skalering for hver skjerm, slik at en skjerm med lavere pikseltetthet ikke tvinges til 2x. Hvis valget ikke faller i smak, for eksempel på en 27" eller 32" 4K-skjerm, endrer du det slik:

- Velg en skalering i skjermpanelet (`Super + Ctrl + D`), eller
- Gå gjennom de viktigste (1x, 1.25x, 1.5x, 2x, 3x, 4x) med `Super + /` for å gå høyere og `Super + Alt + /` for å gå lavere.

Uansett gjelder endringen bare skjermen du har i fokus, så en bærbar skjerm og en ekstern skjerm kan hver ha sin egen skalering.

Valgene dine i panelet lagres per fysiske skjerm i `~/.local/state/omarchy/monitors/settings`, så de overlever en omstart og følger skjermen til den porten eller dokken den kobles til neste gang.

#### Når noen apper blir for store

GTK- og X11-apper er unntaket fra skalering per skjerm. De deler én skalering for alle skjermer, satt av en miljøvariabel kalt `GDK_SCALE`, og de tegnes i utgangspunktet for en 2x-skjerm til du velger en skalering i skjermpanelet. Så på en 1080p- eller 1440p-skjerm kan de bli for store.

Løsningen er å velge 1x for den skjermen i panelet, og så lukke og åpne de for store appene på nytt, siden endringen bare når applikasjoner som startes etterpå. (Du kan lukke alle vinduer samtidig med `Ctrl + Alt + Del`!)

Når du har valgt en skalering, følger `GDK_SCALE` skjermen med lavest skalering, så med to forskjellige skjermer blir disse appene litt små på den tettere skjermen i stedet for for store på den andre.

### Gjøre tekst større eller mindre

Skjermskalering endrer størrelsen på alt. Hvis du bare vil ha større eller mindre _tekst_, bruker du glidebryteren for tekststørrelse i skjermpanelet, eller kommandoen bak den:

```
omarchy display text size 14
```

Den tar en pikselstørrelse mellom 9 og 20, og flytter Omarchy-skallet, GTK-applikasjoner og terminalen din sammen, så hele skrivebordet holder proporsjonene. Kjør den uten et argument for å se hvor du er, og `omarchy display text size reset` for å gå tilbake til standarden. Foot er den ene etternøleren: den har ingen måte å laste konfigurasjonen sin på nytt på, så terminaler som allerede kjører, beholder den gamle størrelsen til du åpner en ny.

### Styre lysstyrke

Lysstyrken på skjermen styres med de dedikerte funksjonstastene for lysstyrke opp/ned. Hold `Shift` inne mens du trykker på dem for å gå til maksimal eller minimal lysstyrke. Tastene styrer skjermen du har i fokus, så eksterne skjermer justeres på samme måte som den bærbare skjermen, enten gjennom et kernel-baklys som skjermen eksponerer, eller over DDC/CI (standarden for å styre en skjerm over kabelen).

### Utvide og speile bærbare skjermer

Når du kobler en ekstern skjerm til den bærbare maskinen, utvides skjermen automatisk. Du kan endre det til speiling i stedet med _Extend_ | _Mirror_ i skjermpanelet, _Trigger > Hardware_ i Omarchy-menyen, eller `Super + Ctrl + Alt + Delete`. Dette er spesielt nyttig hvis den eksterne skjermen er en projektor, og du vil vise noe mens du jobber.

Når du utvider, slår det å lukke lokket på den bærbare maskinen automatisk av den interne skjermen, og det å åpne lokket slår den på igjen. Du kan også styre dette manuelt med _Trigger > Hardware_ i Omarchy-menyen eller `Super + Ctrl + Delete`.

Hva det å lukke lokket gjør, avhenger av strøm og skjermer:

| Situasjon | Å lukke lokket |
| --- | --- |
| Koblet til strøm, ekstern skjerm tilkoblet | Den bærbare maskinen holder seg våken, selv om den eksterne skjermen kobles fra et øyeblikk |
| Koblet til strøm, ingen ekstern skjerm | Den bærbare maskinen låses, men sover ikke |
| På batteri | Den bærbare maskinen går i hvilemodus som vanlig |

### Ordne flere skjermer

Skjermpanelet tegner skjermene dine der de står: dra én inntil siden av en annen for å flytte den dit, og arrangementet lagres sammen med de andre innstillingene for hver skjerm.

For alt panelet ikke dekker, legger du `hl.monitor`-oppføringer til i `~/.config/hypr/monitors.lua`. Filen leveres med kommenterte eksempler for å holde en skjerm av, moduser panelet ikke tilbyr, 10-biters farger og variabel oppdateringsfrekvens, og [Hyprland-dokumentasjonen om skjermer](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan også sjekke ut [Hyprmon](https://github.com/erans/hyprmon/), hvis du vil ha et TUI til å hjelpe deg med plasseringen av flere skjermer.

Omarchy redigerer aldri `monitors.lua`, og valg gjort i panelet går foran enhver regel for samme skjerm i den. Hvis du heller vil sette opp skjermene dine helt i den filen, legger du `omarchy_monitor_panel_settings = false` til i den, og endringene fra panelet varer da bare til Hyprland laster på nytt.

### Flytte mellom skjermer

Piltastene fungerer på tvers av skjermer som deler en kant i layouten din. Skjermer som bare treffer hverandre i et hjørne, eller som har et gap mellom seg, er ikke naboer, så bruk `Ctrl + Alt + Tab` for å komme deg mellom dem.

| Hurtigtast | På tvers av skjermer |
| --- | --- |
| `Super + Arrow` | Flytter fokus til skjermen på den siden når det ikke er noe vindu igjen i den retningen |
| `Super + Shift + Arrow` | Bytter med et vindu på skjermen på den siden |
| `Super + Alt + Arrow` | Flytter vinduet inn i en gruppe på skjermen på den siden |
| `Super + Shift + Ctrl + Arrow` | Flytter vinduet til skjermen på den siden, til arbeidsområdet den viser |
| `Super + Shift + Alt + Arrow` | Flytter arbeidsområdet til skjermen på den siden, og beholder nummeret hvis det er ledig |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flytter fokus til neste eller forrige skjerm, uansett layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Blir på skjermen du er på |

### Arbeidsområder på hver skjerm

Hver skjerm har sine egne arbeidsområder 1 til 10, så `Super + 1` betyr alltid det første arbeidsområdet på skjermen du er på.

Du trenger bare resten av dette hvis du skriver Hyprland [regler for arbeidsområder](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller vindusregler for en bestemt skjerm. Bak kulissene nummererer Hyprland fortsatt arbeidsområder på tvers av alle skjermer: den bærbare skjermen din (eller første skjerm) får 1–10, neste skjerm 11–20, og så videre, og hver skjerm beholder blokken sin hver gang du kobler den til. Bruk de numrene i reglene dine, så arbeidsområde 12 er det andre arbeidsområdet på den andre skjermen din. `~/.local/state/omarchy/monitors/workspaces` lister hvilken blokk hver skjerm har.

### Apple-skjermer

Hvis du bruker en Apple-skjerm, fungerer de vanlige tastene for lysstyrke på tastaturet også automatisk når du har fokus på den. Dette gjøres gjennom kernel-baklyset når skjermen eksponerer ett, og gjennom `asdcontrol`-kommandoen ellers.

På Intel-maskiner kobler du til Apple-skjermer med en vanlig Thunderbolt-kabel. På andre maskiner uten Thunderbolt må du typisk bruke en [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) for å få det til å fungere. Den kabelen er også det som får høyttalerne og webkameraet på en Studio Display til å fungere pålitelig.

Hvis du bruker en Apple 6K XDR-skjerm, kan du se en fantomskjerm i `hyprctl monitors`-listen din. Du kan slå dette av med noe sånt som `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Hvilken skjerm du bør kjøpe

Omarchy er på sitt beste på en retina-klasseskjerm som klarer 2x. Dette er det du trenger for å få de fine, skarpe programmererfontene, og det er det nesten alle nye premium-bærbare med høyoppløselige skjermer er optimalisert for. På skrivebordet betyr det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
