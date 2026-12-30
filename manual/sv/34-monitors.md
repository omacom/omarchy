# Bildskärmar

Nästan allt som rör dina skärmar ställs in på ett och samma ställe: bildskärmspanelen i den övre listen, som du öppnar genom att klicka på bildskärmsikonen eller trycka på `Super + Ctrl + D`. Där ställer du in varje skärms skala, ljusstyrka, upplösning, uppdateringsfrekvens, rotation och position, plus textstorleken för hela skrivbordet. Det här kapitlet går igenom panelen, snabbtangenterna som hör till den och konfigurationsfilen för de få saker som panelen inte når.

![Bildskärmspanelen med ett reglage för textstorlek, skalknappar från 1x till 4x och en layout med två skärmar](images/monitors-display-panel.webp)

### Skalning

Skala är hur stort allting ritas. Omarchy låter Hyprland välja en skala för varje skärm, så en skärm med lägre pixeltäthet tvingas inte till 2x. Om valet inte faller dig i smaken, säg på en 27" eller 32" 4K, ändra det så här:

- Välj en skala i bildskärmspanelen (`Super + Ctrl + D`), eller
- Stega igenom de viktigaste (1x, 1.25x, 1.5x, 2x, 3x, 4x) med `Super + /` för att gå högre och `Super + Alt + /` för att gå lägre.

Hur du än gör gäller ändringen bara skärmen du har i fokus, så en laptopskärm och en extern skärm kan var och en ha sin egen skala.

Dina val i panelen sparas per fysisk skärm i `~/.local/state/omarchy/monitors/settings`, så de finns kvar efter en omstart och följer med skärmen till vilken port eller docka den kopplas in i nästa gång.

#### När vissa appar blir för stora

GTK- och X11-appar delar en skala för alla skärmar. Omarchy sätter `GDK_SCALE` utifrån den lägsta skalan bland de anslutna skärmarna, avrundat till ett heltal, redan innan du öppnar bildskärmspanelen. På två olika skärmar kan de apparna se lite små ut på den med högre täthet.

Om den automatiska skalan är fel för din skärm, välj en skala i panelen och starta om apparna som ser fel ut. Om appar som öppnats från startprogrammet fortfarande använder den tidigare skalan, logga ut och in igen. Du kan också sätta `GDK_SCALE` med en rad som `hl.env("GDK_SCALE", "1")` i `~/.config/hypr/monitors.lua`. En skala som sparats i panelen för en ansluten skärm har företräde.

### Att göra texten större eller mindre

Skärmskalning ändrar storleken på allting. Om du bara vill ha större eller mindre _text_ använder du reglaget för textstorlek i bildskärmspanelen, eller kommandot bakom det:

```
omarchy display text size 14
```

Det tar en pixelstorlek mellan 9 och 20 och flyttar Omarchy-skalet, GTK-applikationer och din terminal tillsammans, så hela skrivbordet håller proportionerna. Kör det utan argument för att se var du ligger, och `omarchy display text size reset` för att gå tillbaka till standardvärdet. Foot är den enda eftersläntraren: den har inget sätt att läsa in sin konfiguration igen, så terminaler som redan körs behåller sin gamla storlek tills du öppnar en ny.

### Styra ljusstyrkan

Skärmens ljusstyrka styrs med de dedikerade funktionstangenterna för ljusstyrka upp/ner. Håll `Shift` intryckt medan du trycker på dem för att gå till maximal eller minimal ljusstyrka. Tangenterna styr skärmen du har i fokus, så externa skärmar justeras på samma sätt som laptopskärmen, antingen via en kernel-bakgrundsbelysning som skärmen exponerar eller över DDC/CI (standarden för att styra en skärm via dess kabel).

### Utvidga och spegla laptopskärmar

När du ansluter en extern skärm till din laptop utvidgas skrivbordet automatiskt. Du kan ändra det till spegling i stället med _Extend_ | _Mirror_ i bildskärmspanelen, _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Alt + Delete`. Det är särskilt hjälpsamt om den externa skärmen är en projektor och du vill visa något medan du arbetar.

När du utvidgar stängs den interna skärmen av automatiskt när du fäller ner locket, och slås på igen när du fäller upp det. Du kan också styra detta manuellt via _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Delete`.

Vad som händer när du fäller ner locket beror på ström och skärmar:

| Situation | När du fäller ner locket |
| --- | --- |
| Ström inkopplad, extern skärm ansluten | Laptoppen förblir vaken, även om den externa skärmen kort kopplas bort |
| Ström inkopplad, ingen extern skärm | Laptoppen låses, men sover inte |
| På batteri | Laptoppen går i viloläge som vanligt |

### Arrangera flera skärmar

Bildskärmspanelen ritar dina skärmar där de sitter: dra en mot sidan av en annan för att flytta den dit, så sparas arrangemanget tillsammans med varje skärms övriga inställningar.

För allt som panelen inte täcker lägger du till `hl.monitor`-poster i `~/.config/hypr/monitors.lua`. Filen levereras med kommenterade exempel för att hålla en skärm avstängd, lägen som panelen inte erbjuder, 10-bitars färg och variabel uppdateringsfrekvens, och [dokumentationen för Hyprland-skärmar](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan också kolla in [Hyprmon](https://github.com/erans/hyprmon/), om du vill ha ett TUI som hjälper dig med positioneringen av flera skärmar.

Omarchy redigerar aldrig `monitors.lua`, och val som görs i panelen har företräde framför varje regel för samma skärm i den. Om du hellre ställer in dina skärmar helt och hållet i den filen lägger du till `omarchy_monitor_panel_settings = false` i den, så varar panelens ändringar bara tills Hyprland läser in på nytt.

### Flytta mellan skärmar

Piltangenterna fungerar över skärmar som delar en kant i din layout. Skärmar som bara möts i ett hörn, eller som har ett glapp mellan sig, är inte grannar, så använd `Ctrl + Alt + Tab` för att ta dig mellan dem.

| Snabbtangent | Över skärmar |
| --- | --- |
| `Super + Arrow` | Flyttar fokus till skärmen på den sidan när det inte finns något fönster kvar i den riktningen |
| `Super + Shift + Arrow` | Byter plats med ett fönster på skärmen på den sidan |
| `Super + Alt + Arrow` | Flyttar fönstret till en grupp på skärmen på den sidan |
| `Super + Shift + Ctrl + Arrow` | Flyttar fönstret till skärmen på den sidan, till arbetsytan den visar |
| `Super + Shift + Alt + Arrow` | Flyttar arbetsytan till skärmen på den sidan och behåller dess nummer om det är ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flyttar fokus till nästa eller föregående skärm, oavsett layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Stannar kvar på skärmen du är på |

### Arbetsytor på varje skärm

Varje skärm har arbetsytorna 1 till och med 10 för sig själv, så `Super + 1` betyder alltid den första arbetsytan på skärmen du är på.

Resten av detta behöver du bara om du skriver [arbetsytsregler](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) för Hyprland eller fönsterregler för en specifik skärm. Bakom kulisserna numrerar Hyprland fortfarande arbetsytor över alla skärmar: din laptopskärm (eller första skärm) får 1–10, nästa skärm 11–20 och så vidare, och varje skärm behåller sitt block varje gång du kopplar in den. Använd de numren i dina regler, så arbetsyta 12 är den andra arbetsytan på din andra skärm. `~/.local/state/omarchy/monitors/workspaces` listar vilket block varje skärm har.

### Apple-skärmar

Om du använder en Apple-skärm fungerar de vanliga tangenterna för ljusstyrka på tangentbordet också automatiskt när du har den i fokus. Det sker via kernel-bakgrundsbelysningen när skärmen exponerar en sådan, och via kommandot `asdcontrol` i annat fall.

På Intel-maskiner ansluter du till Apple-skärmar med en vanlig Thunderbolt-kabel. På andra maskiner utan Thunderbolt måste du vanligtvis använda en [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) för att få det att fungera. Den kabeln är också det som får högtalarna och webbkameran i en Studio Display att fungera tillförlitligt.

Om du använder en Apple 6K XDR-skärm kan du se en fantomskärm i din `hyprctl monitors`-lista. Du kan stänga av den med något i stil med `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Vilken skärm du ska köpa

Omarchy är som bäst på en retina-klassad skärm med stöd för 2x. Det är vad du behöver för att få de där fina, skarpa programmerartypsnitten, och det är vad nästan alla nya premium-laptops med högupplösta skärmar är optimerade för. På skrivbordet betyder det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
