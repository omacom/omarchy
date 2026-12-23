# Bildskärmar

Nästan allt om dina skärmar ställs in på ett ställe: skärmpanelen i listen överst, som du öppnar genom att klicka på skärmikonen eller trycka på `Super + Ctrl + D`. Den ställer in varje skärms skala, ljusstyrka, upplösning, uppdateringsfrekvens, rotation och position, plus textstorleken för hela skrivbordet. Det här kapitlet går igenom panelen, snabbtangenterna som hör till den och konfigurationsfilen för det fåtal saker som panelen inte når.

![Skärmpanelen med ett reglage för textstorlek, skalknappar från 1x till 4x och en layout med två skärmar](images/monitors-display-panel.webp)

### Skalning

Skala är hur stort allt ritas. Omarchy låter Hyprland välja en skala för varje skärm, så en skärm med lägre densitet tvingas inte till 2x. Om valet inte faller dig i smaken, säg på en 27" eller 32" 4K, ändrar du det så här:

- Välj en skala i skärmpanelen (`Super + Ctrl + D`), eller
- Stega igenom de större skalorna (1x, 1.25x, 1.5x, 2x, 3x, 4x) med `Super + /` för att gå högre och `Super + Alt + /` för att gå lägre.

Hur du än gör det gäller ändringen bara skärmen du har i fokus, så en laptopskärm och en extern skärm kan var och en ha sin egen skala.

Dina val i panelen sparas per fysisk skärm i `~/.local/state/omarchy/monitors/settings`, så de finns kvar efter en omstart och följer med skärmen till vilken port eller docka den kopplas in i nästa gång.

#### När vissa appar blir överdimensionerade

GTK- och X11-appar är undantaget från skalning per skärm. De delar en skala för alla skärmar, som sätts av en miljövariabel som heter `GDK_SCALE`, och de ritas från början för en 2x-skärm tills du väljer en skala i skärmpanelen. På en 1080p- eller 1440p-skärm kan de därför bli överdimensionerade.

Lösningen är att välja 1x för den skärmen i panelen och sedan stänga och öppna de överdimensionerade apparna igen, eftersom ändringen bara når program som startas efter den. (Du kan stänga alla fönster på en gång med `Ctrl + Alt + Del`!)

När du väl har valt en skala följer `GDK_SCALE` skärmen med lägst skala, så med två olika skärmar blir de här apparna lite små på den tätare skärmen i stället för överdimensionerade på den andra.

### Göra text större eller mindre

Skärmskalning ändrar storleken på allt. Om du bara vill ha större eller mindre _text_ använder du reglaget för textstorlek i skärmpanelen, eller kommandot bakom det:

```
omarchy display text size 14
```

Det tar en pixelstorlek mellan 9 och 20 och flyttar Omarchy-skalet, GTK-program och din terminal tillsammans, så hela skrivbordet behåller sina proportioner. Kör det utan argument för att se var du ligger, och `omarchy display text size reset` för att gå tillbaka till standardvärdet. Foot är den enda eftersläntraren: den har inget sätt att läsa om sin konfiguration, så terminaler som redan kör behåller sin gamla storlek tills du öppnar en ny.

### Styra ljusstyrka

Skärmens ljusstyrka styrs med de dedikerade funktionstangenterna för ljusstyrka upp och ner. Håll `Shift` intryckt medan du trycker på dem för att gå till maximal eller minimal ljusstyrka. Tangenterna styr skärmen du har i fokus, så externa skärmar justeras på samma sätt som laptopskärmen, antingen via en bakgrundsbelysning i kärnan som skärmen exponerar eller via DDC/CI (standarden för att styra en skärm via dess kabel).

### Utöka och spegla laptopskärmar

När du ansluter en extern skärm till din laptop utökas skrivbordet automatiskt. Du kan ändra det till spegling i stället med _Extend_ | _Mirror_ i skärmpanelen, _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Alt + Delete`. Det här är särskilt hjälpsamt om den externa skärmen är en projektor och du vill visa något medan du arbetar.

När du utökar stängs den interna skärmen automatiskt av när du stänger locket på laptopen, och den slås på igen när du öppnar locket. Du kan också styra detta manuellt med _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Delete`.

Vad som händer när du stänger locket beror på ström och skärmar:

| Situation | Stänga locket |
| --- | --- |
| Inkopplad, extern skärm ansluten | Laptopen förblir vaken, även om den externa skärmen kort kopplas bort |
| Inkopplad, ingen extern skärm | Laptopen låses, men går inte i viloläge |
| På batteri | Laptopen går i viloläge som vanligt |

### Ordna flera skärmar

Skärmpanelen ritar dina skärmar där de sitter: dra en mot sidan av en annan för att flytta den dit, och arrangemanget sparas tillsammans med varje skärms övriga inställningar.

För allt som panelen inte täcker lägger du till `hl.monitor`-poster i `~/.config/hypr/monitors.lua`. Filen levereras med kommenterade exempel för att hålla en skärm avstängd, lägen som panelen inte erbjuder, 10-bitars färg och variabel uppdateringsfrekvens, och [dokumentationen för Hyprland-skärmar](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan också kolla in [Hyprmon](https://github.com/erans/hyprmon/), om du vill ha ett TUI som hjälper dig med placeringen av flera skärmar.

Omarchy redigerar aldrig `monitors.lua`, och val som görs i panelen har företräde framför varje regel för samma skärm i den. Om du hellre ställer in dina skärmar helt i den filen lägger du till `omarchy_monitor_panel_settings = false` i den, och panelens ändringar varar då bara tills Hyprland läser om.

### Flytta mellan skärmar

Piltangenterna fungerar över skärmar som delar en kant i din layout. Skärmar som bara nuddar varandra i ett hörn, eller som har ett glapp mellan sig, är inte grannar, så använd `Ctrl + Alt + Tab` för att ta dig mellan dem.

| Snabbtangent | Mellan skärmar |
| --- | --- |
| `Super + Arrow` | Flyttar fokus till skärmen på den sidan när det inte finns något fönster kvar i den riktningen |
| `Super + Shift + Arrow` | Byter med ett fönster på skärmen på den sidan |
| `Super + Alt + Arrow` | Flyttar fönstret till en grupp på skärmen på den sidan |
| `Super + Shift + Ctrl + Arrow` | Flyttar fönstret till skärmen på den sidan, till arbetsytan den visar |
| `Super + Shift + Alt + Arrow` | Flyttar arbetsytan till skärmen på den sidan och behåller dess nummer om det är ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flyttar fokus till nästa eller föregående skärm, oavsett layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Stannar på skärmen du är på |

### Arbetsytor på varje skärm

Varje skärm har sina egna arbetsytor 1 till 10, så `Super + 1` betyder alltid den första arbetsytan på skärmen du är på.

Resten behöver du bara om du skriver [arbetsyteregler](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) för Hyprland eller fönsterregler för en specifik skärm. Bakom kulisserna numrerar Hyprland fortfarande arbetsytor över alla skärmar: din laptopskärm (eller första skärm) får 1–10, nästa skärm 11–20, och så vidare, och varje skärm behåller sitt block varje gång du kopplar in den. Använd de numren i dina regler, så arbetsyta 12 är den andra arbetsytan på din andra skärm. `~/.local/state/omarchy/monitors/workspaces` listar vilket block varje skärm har.

### Apple-skärmar

Om du använder en Apple-skärm fungerar de vanliga tangenterna för ljusstyrka på tangentbordet också automatiskt när du har den i fokus. Det sker via bakgrundsbelysningen i kärnan när skärmen exponerar en sådan, och via kommandot `asdcontrol` annars.

På Intel-maskiner ansluter du till Apple-skärmar med en vanlig Thunderbolt-kabel. På andra maskiner utan Thunderbolt måste du vanligtvis använda en [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) för att få det att fungera. Den kabeln är också det som får högtalarna och webbkameran i en Studio Display att fungera pålitligt.

Om du använder en Apple 6K XDR-skärm kan du se en fantomskärm i din `hyprctl monitors`-listning. Du kan stänga av detta med något i stil med `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Vilken skärm du ska köpa

Omarchy är som bäst på en skärm i retina-klassen med stöd för 2x. Det är vad du behöver för att få de där fina, skarpa programmerartypsnitten, och det är vad nästan alla nya premiumlaptops med högupplösta skärmar är optimerade för. På skrivbordet betyder det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
