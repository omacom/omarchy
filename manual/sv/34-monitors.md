# Bildskärmar

Nästan allt om dina skärmar ställs in på ett och samma ställe: bildskärmspanelen i den övre panelen, som du öppnar genom att klicka på bildskärmsikonen eller trycka på `Super + Ctrl + D`. Den ställer in varje bildskärms skala, ljusstyrka, upplösning, uppdateringsfrekvens, rotation och position, plus textstorleken för hela skrivbordet. Det här kapitlet går igenom panelen, snabbtangenterna som hör till den och konfigurationsfilen för de få saker som panelen inte når.

![Bildskärmspanelen med ett skjutreglage för textstorlek, skalknappar från 1x till 4x och en layout med två bildskärmar](images/monitors-display-panel.webp)

### Skalning

Skalan är hur stort allting ritas. Omarchy låter Hyprland välja en skala för varje bildskärm, så en skärm med lägre densitet tvingas inte till 2x. Om valet inte faller dig i smaken, säg på en 27" eller 32" 4K-skärm, ändrar du det så här:

- Välj en skala i bildskärmspanelen (`Super + Ctrl + D`), eller
- Stega igenom de stora stegen (1x, 1.25x, 1.6x, 2x, 3x, 4x) med `Super + /` för att gå högre och `Super + Alt + /` för att gå lägre.

Hur du än gör gäller ändringen bara den bildskärm du har i fokus, så en bärbar dators skärm och en extern skärm kan var och en ha sin egen skala.

Dina val i panelen sparas per fysisk bildskärm i `~/.local/state/omarchy/monitors/settings`, så de finns kvar efter en omstart och följer med bildskärmen till vilken port eller docka den kopplas in i nästa gång.

#### När vissa appar blir för stora

GTK- och X11-appar är undantaget från skalning per bildskärm. De delar en enda skala för alla skärmar, som sätts av en miljövariabel som heter `GDK_SCALE`, och de ritas från början för en 2x-skärm tills du väljer en skala i bildskärmspanelen. På en 1080p- eller 1440p-skärm kan de därför bli för stora.

Lösningen är att välja 1x för den bildskärmen i panelen och sedan stänga och öppna de för stora apparna igen, eftersom ändringen bara når program som startas efter den. (Du kan stänga alla fönster på en gång med `Ctrl + Alt + Del`!)

När du väl har valt en skala följer `GDK_SCALE` bildskärmen med lägst skala, så med två olika skärmar blir de här apparna lite små på den tätare skärmen i stället för för stora på den andra.

### Göra texten större eller mindre

Bildskärmsskalningen ändrar storleken på allt. Om det enda du vill ha är större eller mindre _text_ använder du skjutreglaget för textstorlek i bildskärmspanelen, eller kommandot bakom det:

```
omarchy display text size 14
```

Det tar en pixelstorlek mellan 9 och 20 och ändrar Omarchy-skalet, GTK-programmen och din terminal samtidigt, så hela skrivbordet håller proportionerna. Kör det utan argument för att se var du ligger, och `omarchy display text size reset` för att gå tillbaka till standardvärdet. Foot är den enda eftersläntraren: det finns inget sätt att läsa in dess konfiguration på nytt, så terminaler som redan kör behåller sin gamla storlek tills du öppnar en ny.

### Styra ljusstyrkan

Bildskärmens ljusstyrka styrs med de dedikerade funktionstangenterna för ljusstyrka upp/ner. Håll nere `Shift` medan du trycker på dem för att gå till högsta eller lägsta ljusstyrka. Tangenterna styr den bildskärm du har i fokus, så externa bildskärmar justeras på samma sätt som den bärbara datorns skärm, antingen via en bakgrundsbelysning i kärnan som bildskärmen exponerar eller via DDC/CI (standarden för att styra en bildskärm via dess kabel).

### Utöka och spegla den bärbara datorns skärmar

När du ansluter en extern skärm till din bärbara dator utökas skrivbordet automatiskt. Du kan ändra det till spegling i stället med _Extend_ | _Mirror_ i bildskärmspanelen, _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Alt + Delete`. Det är särskilt användbart om den externa skärmen är en projektor och du vill visa något medan du arbetar.

När du utökar stängs den interna skärmen automatiskt av när du stänger locket på den bärbara datorn, och den slås på igen när du öppnar locket. Du kan också styra det manuellt via _Trigger > Hardware_ i Omarchy-menyn eller `Super + Ctrl + Delete`.

Vad som händer när du stänger locket beror på ström och skärmar:

| Läge | När du stänger locket |
| --- | --- |
| Ansluten till ström, extern skärm ansluten | Den bärbara datorn håller sig vaken, även om den externa skärmen kopplas bort en kort stund |
| Ansluten till ström, ingen extern skärm | Den bärbara datorn låses, men går inte i vila |
| På batteri | Den bärbara datorn går i viloläge som vanligt |

### Ordna flera skärmar

Bildskärmspanelen ritar dina skärmar där de står: dra en mot sidan av en annan för att flytta den dit, så sparas arrangemanget tillsammans med varje bildskärms övriga inställningar.

För allt som panelen inte täcker lägger du till `hl.monitor`-poster i `~/.config/hypr/monitors.lua`. Filen levereras med kommenterade exempel för att hålla en bildskärm avstängd, lägen som panelen inte erbjuder, 10-bitars färg och variabel uppdateringsfrekvens, och [dokumentationen för Hyprland-bildskärmar](https://wiki.hypr.land/Configuring/Basics/Monitors/) har resten. Du kan också kolla in [Hyprmon](https://github.com/erans/hyprmon/), om du vill ha ett TUI som hjälper dig med placeringen av flera skärmar.

Omarchy redigerar aldrig `monitors.lua`, och val som görs i panelen har företräde framför varje regel för samma bildskärm i den. Om du hellre ställer in dina bildskärmar helt och hållet i den filen lägger du till `omarchy_monitor_panel_settings = false` i den, så varar panelens ändringar bara tills Hyprland läser in på nytt.

### Flytta mellan skärmar

Piltangenterna fungerar över bildskärmar som delar en kant i din layout. Skärmar som bara nuddar varandra i ett hörn, eller som har ett mellanrum mellan sig, är inte grannar, så använd `Ctrl + Alt + Tab` för att ta dig mellan dem.

| Snabbtangent | Mellan bildskärmar |
| --- | --- |
| `Super + Arrow` | Flyttar fokus till bildskärmen på den sidan när det inte finns något fönster kvar i den riktningen |
| `Super + Shift + Arrow` | Byter plats med ett fönster på bildskärmen på den sidan |
| `Super + Alt + Arrow` | Flyttar fönstret till en grupp på bildskärmen på den sidan |
| `Super + Shift + Ctrl + Arrow` | Flyttar fönstret till bildskärmen på den sidan, till den arbetsyta den visar |
| `Super + Shift + Alt + Arrow` | Flyttar arbetsytan till bildskärmen på den sidan och behåller dess nummer om det är ledigt |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Flyttar fokus till nästa eller föregående bildskärm, oavsett layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Stannar kvar på den bildskärm du är på |

### Arbetsytor på varje bildskärm

Varje bildskärm har sina egna arbetsytor 1 till 10, så `Super + 1` betyder alltid den första arbetsytan på den bildskärm du är på.

Resten här behöver du bara om du skriver Hyprland-[arbetsytsregler](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eller fönsterregler för en specifik bildskärm. Bakom kulisserna numrerar Hyprland ändå arbetsytor över alla bildskärmar: din bärbara dators skärm (eller första bildskärm) får 1–10, nästa bildskärm 11–20 och så vidare, och varje bildskärm behåller sitt block varje gång du kopplar in den. Använd de numren i dina regler, så arbetsyta 12 är den andra arbetsytan på din andra bildskärm. `~/.local/state/omarchy/monitors/workspaces` listar vilket block varje bildskärm har.

### Apple-skärmar

Om du använder en Apple-skärm fungerar de vanliga tangenterna för ljusstyrka på tangentbordet också automatiskt när du har den i fokus. Det sker via bakgrundsbelysningen i kärnan när skärmen exponerar en sådan, och via kommandot `asdcontrol` annars.

På Intel-maskiner ansluter du till Apple-skärmar med en vanlig Thunderbolt-kabel. På andra maskiner utan Thunderbolt måste du vanligtvis använda en [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) för att få det att fungera. Den kabeln är också det som får högtalarna och webbkameran i en Studio Display att fungera tillförlitligt.

Om du använder en Apple 6K XDR-skärm kan du se en fantomskärm i listan från `hyprctl monitors`. Du kan stänga av den med något i stil med `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

### Vilken bildskärm du ska köpa

Omarchy är som bäst på en retina-klassad skärm med stöd för 2x. Det är vad du behöver för att få de där fina, skarpa typsnitten för programmerare, och det är vad nästan alla nya bärbara datorer i premiumklassen med högupplösta skärmar är optimerade för. På skrivbordet betyder det en 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eller en 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
