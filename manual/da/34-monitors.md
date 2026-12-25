# Skærme

Næsten alt ved dine skærme indstilles ét sted: skærmpanelet i topbjælken, som du åbner ved at klikke på skærmikonet eller trykke på `Super + Ctrl + D`. Det indstiller hver skærms skalering, lysstyrke, opløsning, opdateringshastighed, rotation og position, plus tekststørrelsen for hele skrivebordet. Dette kapitel dækker panelet, de genvejstaster der hører til det, og konfigurationsfilen til de få ting, panelet ikke kan nå.

![Skærmpanelet med en skyder til tekststørrelse, skaleringsknapper fra 1x til 4x og et layout med to skærme](images/monitors-display-panel.webp)

### Skalering

Skalering er, hvor stort alting tegnes. Omarchy lader Hyprland vælge en skalering for hver skærm, så en skærm med lavere pixeltæthed ikke tvinges til 2x. Hvis valget ikke falder i din smag, f.eks. på en 27" eller 32" 4K, kan du ændre det:

- Vælg en skalering i skærmpanelet (`Super + Ctrl + D`), eller
- Gå gennem de vigtigste (1x, 1.25x, 1.5x, 2x, 3x, 4x) med `Super + /` for at gå højere og `Super + Alt + /` for at gå lavere.

Uanset hvad gælder ændringen kun for den skærm, du har fokus på, så en bærbar skærm og en ekstern skærm kan hver have deres egen skalering.

Dine valg i panelet gemmes pr. fysisk skærm i `~/.local/state/omarchy/monitors/settings`, så de overlever en genstart og følger skærmen til den port eller dock, den sluttes til næste gang.

#### Når nogle apps bliver for store

GTK- og X11-apps er undtagelsen fra skalering pr. skærm. De deler én skalering for alle skærme, som indstilles af en miljøvariabel kaldet `GDK_SCALE`, og de starter med at være tegnet til en 2x-skærm, indtil du vælger en skalering i skærmpanelet. Så på en 1080p- eller 1440p-skærm kan de blive for store.

Løsningen er at vælge 1x for den skærm i panelet og derefter lukke og genåbne de for store apps, da ændringen kun når applikationer, der startes efter den. (Du kan lukke alle vinduer på én gang med `Ctrl + Alt + Del`!)

Når du har valgt en skalering, følger `GDK_SCALE` skærmen med den laveste skalering, så med to forskellige skærme bliver disse apps lidt små på den med højere pixeltæthed i stedet for for store på den anden.

### Sådan gør du tekst større eller mindre

Skærmskalering ændrer størrelsen på alting. Hvis du kun vil have større eller mindre _tekst_, skal du bruge skyderen til tekststørrelse i skærmpanelet eller kommandoen bag den:

```
omarchy display text size 14
```

Den tager en pixelstørrelse mellem 9 og 20 og flytter Omarchy-skallen, GTK-applikationer og din terminal sammen, så hele skrivebordet forbliver i proportion. Kør den uden et argument for at se, hvor du er, og `omarchy display text size reset` for at gå tilbage til standarden. Foot er den ene efternøler: den har ingen måde at genindlæse sin konfiguration på, så kørende terminaler beholder deres gamle størrelse, indtil du åbner en ny.

### Styring af lysstyrke

Skærmens lysstyrke styres af de dedikerede funktionstaster til lysstyrke op/ned. Hold `Shift` nede, mens du trykker på dem, for at gå til maksimal eller minimal lysstyrke. Tasterne styrer den skærm, du har fokus på, så eksterne skærme justeres på samme måde som den bærbare skærm, enten gennem en kernel-baggrundsbelysning, som skærmen eksponerer, eller over DDC/CI (standarden til at styre en skærm over dens kabel).

### Udvidelse og spejling af bærbare skærme

Når du slutter en ekstern skærm til din bærbare, udvides skrivebordet automatisk. Du kan ændre det til spejling i stedet med _Extend_ | _Mirror_ i skærmpanelet, _Trigger > Hardware_ i Omarchy-menuen eller `Super + Ctrl + Alt + Delete`. Det er især nyttigt, hvis den eksterne skærm er en projektor, og du vil vise noget, mens du arbejder.

Når du udvider, slukker det automatisk for den interne skærm at lukke låget på den bærbare, og den tændes igen, når du åbner låget. Du kan også styre dette manuelt ved hjælp af _Trigger > Hardware_ i Omarchy-menuen eller `Super + Ctrl + Delete`.

Hvad der sker, når du lukker låget, afhænger af strøm og skærme:

| Situation | Når du lukker låget |
| --- | --- |
| Sluttet til strøm, ekstern skærm tilsluttet | Den bærbare forbliver vågen, selv hvis den eksterne skærm kortvarigt afbrydes |
| Sluttet til strøm, ingen ekstern skærm | Den bærbare låser, men går ikke i dvale |
| På batteri | Den bærbare går i hviletilstand som sædvanligt |

### Arrangering af flere skærme

Skærmpanelet tegner dine skærme, hvor de sidder: træk en mod siden af en anden for at flytte den derhen, og arrangementet gemmes sammen med hver skærms øvrige indstillinger.

Til alt det, panelet ikke dækker, skal du tilføje `hl.monitor`-poster til `~/.config/hypr/monitors.lua`. Filen leveres med kommenterede eksempler på at holde en skærm slukket, tilstande som panelet ikke tilbyder, 10-bit farve og variabel opdateringshastighed, og [Hyprland-dokumentationen om skærme](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan også se nærmere på [Hyprmon](https://github.com/erans/hyprmon/), hvis du gerne vil have en TUI til at hjælpe dig med placeringen af flere skærme.

Omarchy redigerer aldrig `monitors.lua`, og valg foretaget i panelet har forrang over enhver regel for den samme skærm i den. Hvis du hellere vil indstille dine skærme udelukkende i den fil, skal du tilføje `omarchy_monitor_panel_settings = false` til den, og panelets ændringer vil da kun vare, indtil Hyprland genindlæses.

### Sådan flytter du mellem skærme

Piletasterne virker på tværs af skærme, der deler en kant i dit layout. Skærme, der kun rører hinanden ved et hjørne, eller som har et mellemrum mellem sig, er ikke naboer, så brug `Ctrl + Alt + Tab` til at komme mellem dem.

| Genvejstast | På tværs af skærme |
| --- | --- |
| `Super + Arrow` | Flytter fokus til skærmen på den side, når der ikke er flere vinduer tilbage i den retning |
| `Super + Shift + Arrow` | Bytter med et vindue på skærmen på den side |
| `Super + Alt + Arrow` | Flytter vinduet ind i en gruppe på skærmen på den side |
| `Super + Shift + Ctrl + Arrow` | Flytter vinduet til skærmen på den side, til det arbejdsområde den viser |
| `Super + Shift + Alt + Arrow` | Flytter arbejdsområdet til skærmen på den side og beholder dets nummer, hvis det er ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flytter fokus til den næste eller forrige skærm, uanset layoutet |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Forbliver på den skærm, du er på |

### Arbejdsområder på hver skærm

Hver skærm har sine egne arbejdsområder 1 til 10, så `Super + 1` altid betyder det første arbejdsområde på den skærm, du er på.

Du har kun brug for resten af dette, hvis du skriver Hyprland-[regler for arbejdsområder](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller vinduesregler for en bestemt skærm. Bag kulisserne nummererer Hyprland stadig arbejdsområder på tværs af alle skærme: din bærbare skærm (eller første skærm) får 1–10, den næste skærm 11–20 og så videre, og hver skærm beholder sin blok, hver gang du slutter den til. Brug de numre i dine regler, så arbejdsområde 12 er det andet arbejdsområde på din anden skærm. `~/.local/state/omarchy/monitors/workspaces` viser, hvilken blok hver skærm har.

### Apple-skærme

Hvis du bruger en Apple-skærm, virker de almindelige lysstyrketaster på tastaturet også automatisk, når du har fokus på den. Det sker gennem kernel-baggrundsbelysningen, når skærmen eksponerer en, og ellers gennem kommandoen `asdcontrol`.

På Intel-maskiner skal du slutte til Apple-skærme med et almindeligt Thunderbolt-kabel. På andre maskiner uden Thunderbolt skal du typisk bruge et [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) for at få det til at virke. Det kabel er også det, der får højttalerne og webkameraet i en Studio Display til at virke pålideligt.

Hvis du bruger en Apple 6K XDR-skærm, kan du se en fantomskærm i din `hyprctl monitors`-liste. Du kan slå den fra med noget i retning af `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Hvilken skærm skal du købe

Omarchy er bedst på en retina-klasseskærm med 2x-kapacitet. Det er det, du skal bruge for at få de lækre, skarpe programmørskrifttyper, og det er det, næsten alle nye premium-bærbare med højtopløselige skærme er optimeret til. På skrivebordet betyder det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
