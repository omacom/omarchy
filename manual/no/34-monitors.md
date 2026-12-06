# Skjermer

Nesten alt med skjermene dine stilles inn på ett sted: skjermpanelet i topplinjen, som du åpner ved å klikke på skjermikonet eller trykke `Super + Ctrl + D`. Det stiller inn hver skjerms skalering, lysstyrke, oppløsning, oppdateringsfrekvens, rotasjon og posisjon, pluss tekststørrelsen for hele skrivebordet. Dette kapittelet går gjennom panelet, hurtigtastene som hører til det, og konfigurasjonsfilen for de få tingene panelet ikke dekker.

![Skjermpanelet med en glidebryter for tekststørrelse, skaleringsknapper fra 1x til 4x og en layout med to skjermer](images/monitors-display-panel.webp)

### Skalering

Skalering er hvor stort alt tegnes. Omarchy lar Hyprland velge en skalering for hver skjerm, så en skjerm med lavere tetthet tvinges ikke til 2x. Hvis valget ikke faller i smak, for eksempel på en 27" eller 32" 4K, endrer du det:

- Velg en skalering i skjermpanelet (`Super + Ctrl + D`), eller
- Gå gjennom de viktigste (1x, 1.25x, 1.6x, 2x, 3x, 4x) med `Super + /` for å gå høyere og `Super + Alt + /` for å gå lavere.

Uansett gjelder endringen bare skjermen du har fokus på, så skjermen på den bærbare og en ekstern skjerm kan hver ha sin egen skalering.

Valgene dine i panelet lagres per fysiske skjerm i `~/.local/state/omarchy/monitors/settings`, så de overlever en omstart og følger skjermen til hvilken port eller dokk den kobles til neste gang.

#### Når noen apper blir for store

GTK- og X11-apper er unntaket fra skalering per skjerm. De deler én skalering for alle skjermer, satt av en miljøvariabel kalt `GDK_SCALE`, og de tegnes i utgangspunktet for en 2x-skjerm til du velger en skalering i skjermpanelet. Så på en 1080p- eller 1440p-skjerm kan de bli for store.

Løsningen er å velge 1x for den skjermen i panelet, og så lukke og åpne de for store appene på nytt, siden endringen bare når applikasjoner som startes etter den. (Du kan lukke alle vinduer samtidig med `Ctrl + Alt + Del`!)

Når du har valgt en skalering, følger `GDK_SCALE` skjermen med lavest skalering, så med to forskjellige skjermer blir disse appene litt små på den tettere i stedet for for store på den andre.

### Gjøre teksten større eller mindre

Skjermskalering endrer størrelsen på alt. Hvis du bare vil ha større eller mindre _tekst_, bruker du glidebryteren for tekststørrelse i skjermpanelet, eller kommandoen bak den:

```
omarchy display text size 14
```

Den tar en pikselstørrelse mellom 9 og 20, og endrer Omarchy-skallet, GTK-applikasjoner og terminalen din i takt, så hele skrivebordet holder proporsjonene. Kjør den uten argument for å se hvor du ligger, og `omarchy display text size reset` for å gå tilbake til standarden. Foot er den ene etternøleren: den har ingen måte å laste konfigurasjonen sin på nytt, så terminaler som kjører, beholder den gamle størrelsen til du åpner en ny.

### Styre lysstyrken

Lysstyrken på skjermen styres med de egne funksjonstastene for lysstyrke opp/ned. Hold `Shift` mens du trykker på dem for å gå til maksimal eller minimal lysstyrke. Tastene styrer skjermen du har fokus på, så eksterne skjermer som snakker DDC/CI (standarden for å styre en skjerm over kabelen dens) justeres på samme måte som skjermen på den bærbare.

### Utvide og speile skjermer på bærbare

Når du kobler en ekstern skjerm til den bærbare, utvides skrivebordet automatisk. Du kan endre det til speiling i stedet med _Utvid_ | _Speil_ i skjermpanelet, _Utløser > Maskinvare_ i Omarchy-menyen eller `Super + Ctrl + Alt + Delete`. Dette er spesielt nyttig hvis den eksterne skjermen er en projektor, og du vil vise noe mens du jobber.

Når du utvider, slås den interne skjermen automatisk av når du lukker lokket på den bærbare, og den slås på igjen når du åpner lokket. Du kan også styre dette manuelt med _Utløser > Maskinvare_ i Omarchy-menyen eller `Super + Ctrl + Delete`.

Hva som skjer når du lukker lokket, avhenger av strøm og skjermer:

| Situasjon | Når du lukker lokket |
| --- | --- |
| Koblet til strøm, ekstern skjerm tilkoblet | Den bærbare holder seg våken, selv om den eksterne skjermen kobles fra et øyeblikk |
| Koblet til strøm, ingen ekstern skjerm | Den bærbare låses, men går ikke i hvilemodus |
| På batteri | Den bærbare går i hvilemodus som vanlig |

### Ordne flere skjermer

Skjermpanelet tegner skjermene dine der de står: dra én inntil siden av en annen for å flytte den dit, og arrangementet lagres sammen med de andre innstillingene for hver skjerm.

For alt panelet ikke dekker, legger du til `hl.monitor`-oppføringer i `~/.config/hypr/monitors.lua`. Filen leveres med kommenterte eksempler for å holde en skjerm av, moduser panelet ikke tilbyr, 10-biters farger og variabel oppdateringsfrekvens, og [dokumentasjonen for Hyprland-skjermer](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan også sjekke ut [Hyprmon](https://github.com/erans/hyprmon/), hvis du vil ha en TUI til å hjelpe deg med plasseringen av flere skjermer.

Omarchy redigerer aldri `monitors.lua`, og valg gjort i panelet går foran enhver regel for samme skjerm i den. Hvis du heller vil stille inn skjermene dine helt i den filen, legger du til `omarchy_monitor_panel_settings = false` i den, og endringene fra panelet varer bare til Hyprland laster på nytt.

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

Du trenger bare resten av dette hvis du skriver [arbeidsområderegler](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) for Hyprland eller vindusregler for en bestemt skjerm. Bak kulissene nummererer Hyprland fortsatt arbeidsområder på tvers av alle skjermer: skjermen på den bærbare (eller den første skjermen) får 1–10, neste skjerm 11–20, og så videre, og hver skjerm beholder blokken sin hver gang du kobler den til. Bruk de numrene i reglene dine, så arbeidsområde 12 er det andre arbeidsområdet på den andre skjermen din. `~/.local/state/omarchy/monitors/workspaces` viser hvilken blokk hver skjerm har.

### Apple-skjermer

Hvis du bruker en Apple-skjerm, fungerer også de vanlige lysstyrketastene på tastaturet automatisk når du har fokus på den. Dette gjøres gjennom `asdcontrol`-kommandoen.

På Intel-maskiner kobler du til Apple-skjermer med en vanlig Thunderbolt-kabel. På andre maskiner uten Thunderbolt må du vanligvis bruke en [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) for å få det til å fungere. Den kabelen er også det som får høyttalerne og webkameraet i en Studio Display til å fungere pålitelig.

Hvis du bruker en Apple 6K XDR-skjerm, kan du se en fantomskjerm i `hyprctl monitors`-listen din. Du kan slå dette av med noe slikt som `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Hvilken skjerm du bør kjøpe

Omarchy er på sitt beste på en retina-klasse skjerm med støtte for 2x. Dette er det du trenger for å få de fine, skarpe programmeringsfontene, og det er det nesten alle nye premium-bærbare med høyoppløselige skjermer er optimalisert for. På skrivebordet betyr det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
