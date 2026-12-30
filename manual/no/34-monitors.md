# Skjermer

Nesten alt som har med skjermene dine å gjøre, stilles inn på ett sted: skjermpanelet i toppmenyen, som du åpner ved å klikke på skjermikonet eller trykke `Super + Ctrl + D`. Der stiller du inn hver skjerms skalering, lysstyrke, oppløsning, oppdateringsfrekvens, rotasjon og plassering, i tillegg til tekststørrelsen for hele skrivebordet. Dette kapittelet går gjennom panelet, hurtigtastene som hører til det, og konfigurasjonsfilen for de få tingene panelet ikke når.

![Skjermpanelet med en glidebryter for tekststørrelse, skaleringsknapper fra 1x til 4x og et oppsett med to skjermer](images/monitors-display-panel.webp)

### Skalering

Skalering er hvor stort alt tegnes. Omarchy lar Hyprland velge en skalering for hver skjerm, så en skjerm med lavere tetthet ikke tvinges til 2x. Hvis valget ikke faller i smak, for eksempel på en 27" eller 32" 4K, kan du endre det:

- Velg en skalering i skjermpanelet (`Super + Ctrl + D`), eller
- Gå gjennom de viktigste (1x, 1.25x, 1.5x, 2x, 3x, 4x) med `Super + /` for å gå høyere og `Super + Alt + /` for å gå lavere.

Uansett gjelder endringen bare skjermen du har fokus på, så en bærbar-skjerm og en ekstern skjerm kan hver ha sin egen skalering.

Valgene dine i panelet lagres per fysisk skjerm i `~/.local/state/omarchy/monitors/settings`, så de overlever en omstart og følger skjermen til hvilken port eller dokk den kobles til neste gang.

#### Når noen apper blir altfor store

GTK- og X11-apper deler én skalering for alle skjermer. Omarchy setter `GDK_SCALE` ut fra den laveste tilkoblede skjermskaleringen, rundet av til et helt tall, selv før du åpner skjermpanelet. På to forskjellige skjermer kan de appene se litt små ut på den tettere av dem.

Hvis den automatiske skaleringen er feil for skjermen din, velger du en skalering i panelet og starter appene som ser feil ut på nytt. Hvis apper som åpnes fra oppstarteren, fortsatt bruker den tidligere skaleringen, logger du ut og inn igjen. Du kan også sette `GDK_SCALE` med en linje som `hl.env("GDK_SCALE", "1")` i `~/.config/hypr/monitors.lua`. En skalering som er lagret i panelet for en tilkoblet skjerm, har forrang.

### Gjøre teksten større eller mindre

Skjermskalering endrer størrelsen på alt. Hvis alt du vil ha er større eller mindre _tekst_, bruker du glidebryteren for tekststørrelse i skjermpanelet, eller kommandoen bak den:

```
omarchy display text size 14
```

Den tar en pikselstørrelse mellom 9 og 20, og flytter Omarchy-skallet, GTK-applikasjoner og terminalen din sammen, så hele skrivebordet holder seg i proporsjon. Kjør den uten argument for å se hvor du ligger, og `omarchy display text size reset` for å gå tilbake til standarden. Foot er den ene etternøleren: den har ingen måte å laste konfigurasjonen sin på nytt på, så terminaler som kjører, beholder den gamle størrelsen til du åpner en ny.

### Styre lysstyrken

Skjermens lysstyrke styres med de egne funksjonstastene for lysstyrke opp/ned. Hold `Shift` inne mens du trykker på dem for å gå til maksimal eller minimal lysstyrke. Tastene styrer skjermen du har fokus på, så eksterne skjermer justeres på samme måte som skjermen på den bærbare, enten gjennom et baklys i kjernen som skjermen eksponerer, eller over DDC/CI (standarden for å styre en skjerm over kabelen dens).

### Utvide og speile skjermer på bærbare

Når du kobler en ekstern skjerm til den bærbare, utvides visningen automatisk. Du kan endre det til speiling i stedet med _Utvid_ | _Speil_ i skjermpanelet, _Utløser > Maskinvare_ i Omarchy-menyen, eller `Super + Ctrl + Alt + Delete`. Dette er spesielt nyttig hvis den eksterne skjermen er en projektor, og du vil vise noe mens du jobber.

Når du utvider, slår det å lukke lokket på den bærbare automatisk av den interne skjermen, og det å åpne lokket slår den på igjen. Du kan også styre dette manuelt med _Utløser > Maskinvare_ i Omarchy-menyen eller `Super + Ctrl + Delete`.

Hva det å lukke lokket gjør, avhenger av strøm og skjermer:

| Situasjon | Når du lukker lokket |
| --- | --- |
| Koblet til strøm, ekstern skjerm tilkoblet | Den bærbare holder seg våken, selv om den eksterne skjermen kobles fra et øyeblikk |
| Koblet til strøm, ingen ekstern skjerm | Den bærbare låser seg, men går ikke i dvale |
| På batteri | Den bærbare går i hvilemodus som vanlig |

### Ordne flere skjermer

Skjermpanelet tegner skjermene dine der de står: dra én inntil siden av en annen for å flytte den dit, og plasseringen lagres sammen med hver skjerms øvrige innstillinger.

For alt panelet ikke dekker, legger du til `hl.monitor`-oppføringer i `~/.config/hypr/monitors.lua`. Filen leveres med utkommenterte eksempler for å holde en skjerm av, moduser panelet ikke tilbyr, 10-bit farge og variabel oppdateringsfrekvens, og [dokumentasjonen for Hyprland-skjermer](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan også se på [Hyprmon](https://github.com/erans/hyprmon/), hvis du vil ha en TUI til å hjelpe deg med plasseringen av flere skjermer.

Omarchy redigerer aldri `monitors.lua`, og valg som gjøres i panelet, har forrang over enhver regel for samme skjerm i den. Hvis du heller vil stille inn skjermene dine helt og holdent i den filen, legger du til `omarchy_monitor_panel_settings = false` i den, og endringene fra panelet varer da bare til Hyprland laster på nytt.

### Flytte mellom skjermer

Piltastene fungerer på tvers av skjermer som deler en kant i oppsettet ditt. Skjermer som bare treffer hverandre i et hjørne, eller som har et gap mellom seg, er ikke naboer, så bruk `Ctrl + Alt + Tab` for å komme deg mellom dem.

| Hurtigtast | På tvers av skjermer |
| --- | --- |
| `Super + Arrow` | Flytter fokus til skjermen på den siden når det ikke er flere vinduer igjen i den retningen |
| `Super + Shift + Arrow` | Bytter med et vindu på skjermen på den siden |
| `Super + Alt + Arrow` | Flytter vinduet inn i en gruppe på skjermen på den siden |
| `Super + Shift + Ctrl + Arrow` | Flytter vinduet til skjermen på den siden, til arbeidsområdet den viser |
| `Super + Shift + Alt + Arrow` | Flytter arbeidsområdet til skjermen på den siden, og beholder nummeret hvis det er ledig |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flytter fokus til neste eller forrige skjerm, uansett oppsett |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Blir værende på skjermen du er på |

### Arbeidsområder på hver skjerm

Hver skjerm har sine egne arbeidsområder 1 til 10, så `Super + 1` betyr alltid det første arbeidsområdet på skjermen du er på.

Du trenger bare resten av dette hvis du skriver Hyprland-[arbeidsområderegler](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller vindusregler for en bestemt skjerm. Bak kulissene nummererer Hyprland fortsatt arbeidsområder på tvers av alle skjermer: skjermen på den bærbare (eller den første skjermen) får 1–10, neste skjerm 11–20, og så videre, og hver skjerm beholder blokken sin hver gang du kobler den til. Bruk de numrene i reglene dine, så arbeidsområde 12 er det andre arbeidsområdet på den andre skjermen din. `~/.local/state/omarchy/monitors/workspaces` lister opp hvilken blokk hver skjerm har.

### Apple-skjermer

Hvis du bruker en Apple-skjerm, fungerer de vanlige lysstyrketastene på tastaturet også automatisk når du har fokus på den. Dette gjøres gjennom baklyset i kjernen når skjermen eksponerer et, og gjennom `asdcontrol`-kommandoen ellers.

På Intel-maskiner kobler du til Apple-skjermer med en vanlig Thunderbolt-kabel. På andre maskiner uten Thunderbolt må du vanligvis bruke en [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) for å få det til å fungere. Den kabelen er også det som får høyttalerne og webkameraet på en Studio Display til å fungere pålitelig.

Hvis du bruker en Apple 6K XDR-skjerm, kan det hende du ser en fantomskjerm i `hyprctl monitors`-listen din. Du kan slå denne av med noe som `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Hvilken skjerm du bør kjøpe

Omarchy er på sitt beste på en retina-aktig skjerm med 2x-støtte. Dette er det du trenger for å få de fine, skarpe programmeringsfontene, og det er det nesten alle nye premium-bærbare med høyoppløselige skjermer er optimalisert for. På skrivebordet betyr det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
