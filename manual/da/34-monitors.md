# Skærme

Næsten alt ved dine skærme indstilles ét sted: skærmpanelet i topbjælken, som du åbner ved at klikke på skærmikonet eller trykke på `Super + Ctrl + D`. Det indstiller hver skærms skala, lysstyrke, opløsning, opdateringshastighed, rotation og placering plus tekststørrelsen for hele skrivebordet. Dette kapitel dækker panelet, de genveje der hører til det, og konfigurationsfilen til de få ting, panelet ikke når.

![Skærmpanelet med en skyder til tekststørrelse, skaleringsknapper fra 1x til 4x og et layout med to skærme](images/monitors-display-panel.webp)

### Skalering

Skala er, hvor stort alting tegnes. Omarchy lader Hyprland vælge en skala for hver skærm, så en skærm med lavere tæthed ikke tvinges til 2x. Hvis valget ikke falder i din smag, f.eks. på en 27" eller 32" 4K, kan du ændre det:

- Vælg en skala i skærmpanelet (`Super + Ctrl + D`), eller
- Gå gennem de vigtigste (1x, 1.25x, 1.6x, 2x, 3x, 4x) med `Super + /` for at gå højere og `Super + Alt + /` for at gå lavere.

Uanset hvad gælder ændringen kun for den skærm, du har fokus på, så en bærbar skærm og en ekstern skærm kan hver have deres egen skala.

Dine valg i panelet gemmes pr. fysisk skærm i `~/.local/state/omarchy/monitors/settings`, så de overlever en genstart og følger skærmen til den port eller dock, den sættes i næste gang.

#### Når nogle apps bliver for store

GTK- og X11-apps er undtagelsen fra skalering pr. skærm. De deler én skala for alle skærme, som indstilles af en miljøvariabel ved navn `GDK_SCALE`, og de tegnes fra start til en 2x-skærm, indtil du vælger en skala i skærmpanelet. Så på en 1080p- eller 1440p-skærm kan de blive for store.

Løsningen er at vælge 1x for den skærm i panelet og derefter lukke og genåbne de for store apps, da ændringen kun når programmer, der startes efter den. (Du kan lukke alle vinduer på én gang med `Ctrl + Alt + Del`!)

Når du har valgt en skala, følger `GDK_SCALE` skærmen med den laveste skala, så med to forskellige skærme bliver disse apps en smule små på den tættere i stedet for for store på den anden.

### Sådan gør du teksten større eller mindre

Skærmskalering ændrer størrelsen på alting. Hvis du kun vil have større eller mindre _tekst_, skal du bruge skyderen til tekststørrelse i skærmpanelet eller kommandoen bag den:

```
omarchy display text size 14
```

Den tager en pixelstørrelse mellem 9 og 20 og flytter Omarchy-skallen, GTK-programmer og din terminal sammen, så hele skrivebordet forbliver i proportion. Kør den uden et argument for at se, hvor du er, og `omarchy display text size reset` for at gå tilbage til standarden. Foot er den ene efternøler: Den har ingen måde at genindlæse sin konfiguration på, så kørende terminaler beholder deres gamle størrelse, indtil du åbner en ny.

### Styring af lysstyrke

Skærmens lysstyrke styres med de dedikerede funktionstaster til lysstyrke op/ned. Hold `Shift` nede, mens du trykker på dem, for at gå til maksimal eller minimal lysstyrke. Tasterne styrer den skærm, du har fokus på, så eksterne skærme justeres på samme måde som den bærbare skærm, enten gennem en kernel-baggrundsbelysning, som skærmen stiller til rådighed, eller over DDC/CI (standarden for at styre en skærm via dens kabel).

### Udvidelse og spejling af bærbare skærme

Når du slutter en ekstern skærm til din bærbare, udvides skrivebordet automatisk. Du kan ændre det til spejling i stedet med _Extend_ | _Mirror_ i skærmpanelet, _Trigger > Hardware_ i Omarchy-menuen eller `Super + Ctrl + Alt + Delete`. Det er især nyttigt, hvis den eksterne skærm er en projektor, og du vil vise noget, mens du arbejder.

Når du udvider, slukker det automatisk for den interne skærm, når du lukker låget på den bærbare, og det tænder den igen, når du åbner låget. Du kan også styre dette manuelt med _Trigger > Hardware_ i Omarchy-menuen eller `Super + Ctrl + Delete`.

Hvad det gør at lukke låget afhænger af strøm og skærme:

| Situation | Når du lukker låget |
| --- | --- |
| Tilsluttet strøm, ekstern skærm tilsluttet | Den bærbare forbliver vågen, selv hvis den eksterne skærm kortvarigt afbrydes |
| Tilsluttet strøm, ingen ekstern skærm | Den bærbare låser, men går ikke i dvale |
| På batteri | Den bærbare går i dvale som sædvanligt |

### Placering af flere skærme

Skærmpanelet tegner dine skærme, hvor de står: Træk én mod siden af en anden for at flytte den dertil, og placeringen gemmes sammen med hver skærms øvrige indstillinger.

For alt det, panelet ikke dækker, skal du tilføje `hl.monitor`-poster til `~/.config/hypr/monitors.lua`. Filen leveres med kommenterede eksempler på at holde en skærm slukket, tilstande som panelet ikke tilbyder, 10-bit farve og variabel opdateringshastighed, og [dokumentationen til Hyprland-skærme](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan også se på [Hyprmon](https://github.com/erans/hyprmon/), hvis du gerne vil have en TUI til at hjælpe dig med placeringen af flere skærme.

Omarchy redigerer aldrig `monitors.lua`, og valg foretaget i panelet har forrang over enhver regel for den samme skærm i den. Hvis du hellere vil indstille dine skærme udelukkende i den fil, skal du tilføje `omarchy_monitor_panel_settings = false` til den, og panelets ændringer vil kun vare, indtil Hyprland genindlæser.

### Sådan bevæger du dig mellem skærme

Piletasterne virker på tværs af skærme, der deler en kant i dit layout. Skærme, der kun rører hinanden ved et hjørne, eller som har et mellemrum mellem sig, er ikke naboer, så brug `Ctrl + Alt + Tab` til at komme mellem dem.

| Genvej | Mellem skærme |
| --- | --- |
| `Super + Arrow` | Flytter fokus til skærmen på den side, når der ikke er flere vinduer tilbage i den retning |
| `Super + Shift + Arrow` | Bytter med et vindue på skærmen på den side |
| `Super + Alt + Arrow` | Flytter vinduet ind i en gruppe på skærmen på den side |
| `Super + Shift + Ctrl + Arrow` | Flytter vinduet til skærmen på den side, over på det arbejdsområde den viser |
| `Super + Shift + Alt + Arrow` | Flytter arbejdsområdet til skærmen på den side og beholder dets nummer, hvis det er ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flytter fokus til næste eller forrige skærm, uanset layoutet |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bliver på den skærm, du er på |

### Arbejdsområder på hver skærm

Hver skærm har sine egne arbejdsområder 1 til 10, så `Super + 1` altid betyder det første arbejdsområde på den skærm, du er på.

Du har kun brug for resten af dette, hvis du skriver Hyprland-[regler for arbejdsområder](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller vinduesregler for en bestemt skærm. Bag kulisserne nummererer Hyprland stadig arbejdsområder på tværs af alle skærme: Din bærbare skærm (eller første skærm) får 1–10, den næste skærm 11–20 og så videre, og hver skærm beholder sin blok, hver gang du slutter den til. Brug de numre i dine regler, så arbejdsområde 12 er det andet arbejdsområde på din anden skærm. `~/.local/state/omarchy/monitors/workspaces` viser, hvilken blok hver skærm har.

### Apple-skærme

Hvis du bruger en Apple-skærm, virker de almindelige lysstyrketaster på tastaturet også automatisk, når du har fokus på den. Det sker gennem kernel-baggrundsbelysningen, når skærmen stiller en til rådighed, og ellers gennem kommandoen `asdcontrol`.

På Intel-maskiner skal du slutte til Apple-skærme med et almindeligt Thunderbolt-kabel. På andre maskiner uden Thunderbolt skal du typisk bruge et [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) for at få det til at virke. Det kabel er også det, der får højttalerne og webcammet på en Studio Display til at virke pålideligt.

Hvis du bruger en Apple 6K XDR-skærm, kan du se en fantomskærm i din `hyprctl monitors`-liste. Du kan slå dette fra med noget i retning af `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Hvilken skærm skal du købe

Omarchy er bedst på en retina-klasseskærm med 2x-kapacitet. Det er det, du skal bruge for at få de pæne, skarpe programmørfonte, og det er det, næsten alle nye premium-bærbare med højtopløselige skærme er optimeret til. Til skrivebordet betyder det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
