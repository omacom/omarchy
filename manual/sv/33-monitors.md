# Bildskärmar

Omarchy gör sig bäst på en skärm i retina-klass med stöd för 2x. Det är vad du behöver för att få de där fina, skarpa programmerartypsnitten. Det är vad nästan alla nya premiumbärbara datorer med högupplösta skärmar är optimerade för. Det är vad du vill köra på en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy låter Hyprland välja en skala för varje bildskärm, så en skärm med lägre densitet tvingas inte till 2x. Om valet inte faller dig i smaken, säg på en 27" eller 32" 4K, välj en fraktionell skala från skärmpanelen i den övre raden (`Super + Ctrl + D`), eller ställ in standarden för varje bildskärm genom att öppna `~/.config/hypr/monitors.lua` och byta till rekommendationen för den kombinationen:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK- och X11-appar är undantaget: de ritas till en början för en 2x-skärm tills du väljer en skala i skärmpanelen. Om du använder en 1080p- eller 1440p-skärm och de blir överdimensionerade, välj 1x i panelen, eller ställ in det själv:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Ändringar av `GDK_SCALE` gäller för program som startas efter ändringen (och GTK accepterar bara heltal, så håll det vid närmaste heltal till din bildskärmsskala). Så se till att du stänger de fönster du har som är överdimensionerade efter ändringen (eller stäng alla fönster med `Ctrl + Alt + Del`!).

Du kan också snabbt stega igenom de stora skalningsförhållandena för bildskärmar (1x, 1.25x, 1.6x, 2x, 3x, 4x) med `Super + /` för att gå högre och `Super + Alt + /` för att gå lägre, eller välja ett från skärmpanelen i den övre raden. Dessa ändrar bara den bildskärm du har fokus på, så en bärbar dators skärm och en extern skärm kan var och en ha sin egen skala. Panelen ställer också in varje bildskärms ljusstyrka, upplösning, uppdateringsfrekvens och rotation, och har textstorleksreglaget som beskrivs nedan. Dina val sparas för den fysiska bildskärmen i `~/.local/state/omarchy/monitors/settings`, så de finns kvar efter omstart och följer med bildskärmen till vilken port eller docka den ansluts till nästa gång. De har företräde framför varje regel för samma bildskärm i `~/.config/hypr/monitors.lua`, som Omarchy aldrig redigerar. Om du hellre ställer in dina bildskärmar helt och hållet i den filen, lägg till `omarchy_monitor_panel_settings = false` i den, så varar panelens ändringar bara tills Hyprland laddas om. Eftersom `GDK_SCALE` är ett värde för alla skärmar sätts en vald skala utifrån bildskärmen med lägst skala, så X11-appar blir lite små på den tätare skärmen i stället för överdimensionerade på den andra.

### Göra text större eller mindre

Bildskärmsskalning ändrar storleken på allt. Om allt du vill ha är större eller mindre _text_ finns det en enda ratt för det:

```
omarchy display text size 14
```

Det tar en pixelstorlek mellan 9 och 20, och flyttar Omarchy-skalet, GTK-program och din terminal tillsammans, så hela skrivbordet håller proportionerna. Kör det utan argument för att se var du ligger, och `omarchy display text size reset` för att gå tillbaka till standarden. Foot är den enda eftersläntraren: den har inget sätt att läsa in sin konfiguration igen, så terminaler som redan körs behåller sin gamla storlek tills du öppnar en ny.

### Utöka och spegla bärbara datorers skärmar

När du ansluter en extern skärm till din bärbara dator utökas skärmen automatiskt. Men du kan ändra det till spegling i stället med _Extend_ | _Mirror_ i skärmpanelen i den övre raden, _Trigger > Hardware_ i Omarchy-menyn, eller `Super + Ctrl + Alt + Delete`. Detta är särskilt praktiskt om den externa skärmen är en projektor, och du vill visa något medan du arbetar.

När du utökar stängs den interna skärmen automatiskt av när du stänger locket på den bärbara datorn. När du öppnar locket slås den på igen. Du kan också styra detta manuellt med _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Delete`.

Medan den bärbara datorn är ansluten till ström försätts den aldrig i vila när du stänger locket, så en dockad bärbar dator förblir vaken även om den externa skärmen kortvarigt kopplas bort. Med ingen extern skärm ansluten låser den sig bara om du stänger locket när den är ansluten till ström. På batteri försätts den i viloläge som vanligt när du stänger locket.

### Ordna flera skärmar

Hyprland fungerar utmärkt med flera skärmar. Skärmpanelen i den övre raden ritar dem där de sitter: dra en mot sidan av en annan för att flytta den dit, och arrangemanget sparas tillsammans med varje bildskärms övriga inställningar. För allt som panelen inte täcker, läs mer om hur du lägger ut dem i [dokumentationen för Hyprland-bildskärmar](https://wiki.hypr.land/Configuring/Basics/Monitors/). I Omarchy läggs dessa i `~/.config/hypr/monitors.lua` som `hl.monitor`-poster — filen levereras med kommenterade exempel för att hålla en bildskärm avstängd, lägen som panelen inte erbjuder, 10-bitars färg och variabel uppdateringsfrekvens.

Varje bildskärm har sina egna arbetsytor 1 till 10, så `Super + 1` betyder alltid den första arbetsytan på den bildskärm du befinner dig på. Bakom kulisserna numrerar Hyprland ändå arbetsytor över alla bildskärmar: din bärbara dators skärm (eller första bildskärm) får 1–10, nästa bildskärm 11–20, och så vidare, och varje bildskärm behåller sitt block varje gång du ansluter den. Använd de numren om du skriver [arbetsytsregler](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller fönsterregler för en specifik bildskärm, så arbetsyta 12 är den andra arbetsytan på din andra bildskärm. `~/.local/state/omarchy/monitors/workspaces` listar vilket block varje bildskärm har.

Piltangenterna fungerar över bildskärmar som delar en kant i din layout. Skärmar som bara möts i ett hörn, eller som har ett glapp mellan sig, är inte grannar, så använd `Ctrl + Alt + Tab` för att ta dig mellan dem.

| Snabbtangent | Mellan bildskärmar |
| --- | --- |
| `Super + Arrow` | Flyttar fokus till bildskärmen på den sidan när det inte finns något fönster kvar i den riktningen |
| `Super + Shift + Arrow` | Byter plats med ett fönster på bildskärmen på den sidan |
| `Super + Alt + Arrow` | Flyttar fönstret till en grupp på bildskärmen på den sidan |
| `Super + Shift + Ctrl + Arrow` | Flyttar fönstret till bildskärmen på den sidan, till arbetsytan den visar |
| `Super + Shift + Alt + Arrow` | Flyttar arbetsytan till bildskärmen på den sidan, och behåller dess nummer om det är ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flyttar fokus till nästa eller föregående bildskärm, oavsett layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Stannar på den bildskärm du befinner dig på |

Du kan också kolla in [Hyprmon](https://github.com/erans/hyprmon/), om du vill ha en TUI som hjälper dig med placeringen av flera skärmar.

### Styra ljusstyrka

Bildskärmens ljusstyrka styrs med de dedikerade funktionstangenterna för ljusstyrka upp/ner. Om du håller nere Shift medan du trycker på dessa går du till maximal eller minimal ljusstyrka. Tangenterna styr den skärm du har fokus på, så externa bildskärmar som talar DDC/CI justeras på samma sätt som den bärbara datorns skärm.

### Apple-skärmar

Om du använder en Apple-skärm fungerar de vanliga tangenterna för ljusstyrka på tangentbordet också automatiskt, om du har fokus på Apple-skärmen. Detta görs via kommandot `asdcontrol`.

Observera att om du använder en Apple 6K XDR-skärm kan du se en fantomskärm i din `hyprctl monitors`-listning. Du kan stänga av den med något i stil med `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

På Intel-maskiner ska du ansluta till Apple-skärmar med en vanlig Thunderbolt-kabel. På andra maskiner utan Thunderbolt måste du vanligtvis använda en [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) för att få det att fungera.
