# Skærme

Omarchy er bedst på en retina-klasseskærm med 2x-kapacitet. Det er det, du skal bruge for at få de lækre, skarpe programmørskrifttyper. Det er det, næsten alle nye premium-bærbare med høj opløsning er optimeret til. Det er det, du vil køre på en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy lader Hyprland vælge en skala for hver skærm, så en skærm med lavere tæthed ikke tvinges til 2x. Hvis valget ikke falder i din smag, f.eks. på en 27" eller 32" 4K, så vælg en fraktioneret skala fra skærmpanelet i topbjælken (`Super + Ctrl + D`), eller angiv standarden for hver skærm ved at åbne `~/.config/hypr/monitors.lua` og skifte til anbefalingen for den kombination:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK- og X11-apps er undtagelsen: de starter tegnet til en 2x-skærm, indtil du vælger en skala i skærmpanelet. Hvis du bruger en 1080p- eller 1440p-skærm, og de bliver for store, så vælg 1x i panelet, eller angiv det selv:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Ændringer til `GDK_SCALE` gælder for programmer, der startes efter ændringen (og GTK respekterer kun hele tal, så hold den på det nærmeste heltal af din skærmskala). Sørg derfor for at lukke de vinduer, du har, som er for store, efter ændringen (eller luk alle vinduer med `Ctrl + Alt + Del`!).

Du kan også hurtigt gennemgå de vigtigste skaleringforhold for skærme (1x, 1.25x, 1.6x, 2x, 3x, 4x) med `Super + /` for at gå højere og `Super + Alt + /` for at gå lavere, eller vælge en fra skærmpanelet i topbjælken. Disse ændrer kun den skærm, du har fokus på, så en bærbar skærm og en ekstern skærm kan hver have deres egen skala. Panelet indstiller også hver skærms lysstyrke, opløsning, opdateringshastighed og rotation og har skyderen til tekststørrelse, som er beskrevet nedenfor. Dine valg gemmes for den fysiske skærm i `~/.local/state/omarchy/monitors/settings`, så de overlever en genstart og følger skærmen til den port eller dock, den sluttes til næste gang. De har forrang frem for enhver regel for den samme skærm i `~/.config/hypr/monitors.lua`, som Omarchy aldrig redigerer. Hvis du hellere vil indstille dine skærme helt i den fil, så tilføj `omarchy_monitor_panel_settings = false` til den, og panelets ændringer vil kun vare, indtil Hyprland genindlæses. Da `GDK_SCALE` er én værdi for alle skærme, sættes den ud fra skærmen med den laveste skala, når du vælger en skala, så X11-apps bliver en smule små på den tættere skærm frem for for store på den anden.

### Sådan gør du tekst større eller mindre

Skærmskalering ændrer størrelsen på alting. Hvis alt, hvad du vil, er større eller mindre _tekst_, er der en enkelt knap til det:

```
omarchy display text size 14
```

Den tager en pixelstørrelse mellem 9 og 20 og flytter Omarchy-skallen, GTK-programmer og din terminal sammen, så hele skrivebordet forbliver i proportion. Kør den uden et argument for at se, hvor du er, og `omarchy display text size reset` for at gå tilbage til standarden. Foot er den ene efternøler: den har ingen måde at genindlæse sin konfiguration på, så kørende terminaler beholder deres gamle størrelse, indtil du åbner en ny.

### Udvidelse og spejling af bærbare skærme

Når du slutter en ekstern skærm til din bærbare, udvides skrivebordet automatisk. Men du kan ændre det til spejling i stedet med _Udvid_ | _Spejl_ i skærmpanelet i topbjælken, _Trigger > Hardware_ i Omarchy-menuen eller `Super + Ctrl + Alt + Delete`. Det er især nyttigt, hvis den eksterne skærm er en projektor, og du vil vise noget, mens du arbejder.

Når du udvider, slukker det automatisk for den interne skærm, når du lukker låget på den bærbare. Når du åbner låget, tænder den igen. Du kan også styre det manuelt med _Trigger > Hardware_ i Omarchy-menuen eller `Super + Ctrl + Delete`.

Mens den bærbare er sluttet til strøm, sætter det den aldrig i dvale at lukke låget, så en docked bærbar forbliver vågen, selv hvis den eksterne skærm kortvarigt afbrydes. Med ingen ekstern skærm tilsluttet låser det den bare at lukke låget på strøm. På batteri går den i dvale som sædvanligt, når du lukker låget.

### Arrangering af flere skærme

Hyprland fungerer godt med flere skærme. Skærmpanelet i topbjælken tegner dem, hvor de står: træk en ind mod siden af en anden for at flytte den derhen, og arrangementet gemmes sammen med hver skærms øvrige indstillinger. Til alt det, panelet ikke dækker, kan du læse mere om, hvordan du lægger dem ud, i [Hyprland-dokumentationen om skærme](https://wiki.hypr.land/Configuring/Basics/Monitors/). I Omarchy hører disse hjemme i `~/.config/hypr/monitors.lua` som `hl.monitor`-poster — filen leveres med kommenterede eksempler på at holde en skærm slukket, tilstande panelet ikke tilbyder, 10-bit farve og variabel opdateringshastighed.

Hver skærm har sine egne arbejdsområder 1 til 10, så `Super + 1` altid betyder det første arbejdsområde på den skærm, du er på. Bag kulisserne nummererer Hyprland stadig arbejdsområder på tværs af alle skærme: din bærbare skærm (eller første skærm) får 1–10, den næste skærm 11–20 og så videre, og hver skærm beholder sin blok, hver gang du slutter den til. Brug de numre, hvis du skriver [regler for arbejdsområder](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller vinduesregler for en bestemt skærm, så arbejdsområde 12 er det andet arbejdsområde på din anden skærm. `~/.local/state/omarchy/monitors/workspaces` viser, hvilken blok hver skærm har.

Piletasterne fungerer på tværs af skærme, der deler en kant i dit layout. Skærme, der kun rører hinanden ved et hjørne, eller som har et mellemrum mellem sig, er ikke naboer, så brug `Ctrl + Alt + Tab` til at komme mellem dem.

| Genvejstast | På tværs af skærme |
| --- | --- |
| `Super + Arrow` | Flytter fokus til skærmen på den side, når der ikke er flere vinduer tilbage i den retning |
| `Super + Shift + Arrow` | Bytter med et vindue på skærmen på den side |
| `Super + Alt + Arrow` | Flytter vinduet ind i en gruppe på skærmen på den side |
| `Super + Shift + Ctrl + Arrow` | Flytter vinduet til skærmen på den side, til det arbejdsområde den viser |
| `Super + Shift + Alt + Arrow` | Flytter arbejdsområdet til skærmen på den side og beholder dets nummer, hvis det er ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flytter fokus til den næste eller forrige skærm, uanset layoutet |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bliver på den skærm, du er på |

Du kan også tjekke [Hyprmon](https://github.com/erans/hyprmon/), hvis du gerne vil have en TUI til at hjælpe dig med placeringen af flere skærme.

### Styring af lysstyrke

Skærmens lysstyrke styres med de dedikerede funktionstaster til lysstyrke op/ned. Hvis du holder shift nede, mens du trykker på dem, går du til maksimal eller minimal lysstyrke. Tasterne styrer den skærm, du har fokus på, så eksterne skærme, der taler DDC/CI, justeres på samme måde som den bærbare skærm.

### Apple-skærme

Hvis du bruger en Apple-skærm, vil de almindelige lysstyrketaster på tastaturet også automatisk fungere, hvis du har fokus på Apple-skærmen. Det sker via kommandoen `asdcontrol`.

Bemærk, at hvis du bruger en Apple 6K XDR-skærm, kan du se en fantomskærm i din `hyprctl monitors`-liste. Du kan slå det fra med noget i retning af `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

På Intel-maskiner bør du slutte til Apple-skærme med et almindeligt Thunderbolt-kabel. På andre maskiner uden Thunderbolt skal du typisk bruge et [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) for at få det til at fungere.
