# Toppfältet

Remsan längs överkanten på skärmen är toppfältet. Den visar dina arbetsytor, klockan och statusen för ljud, nätverk, batteri och resten, och varje ikon på den öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de små glyferna gör.

Toppfältet är en del av Omarchy-skalet, det enda programmet som också ritar menyn, aviseringarna, popup-fönstren för volym och ljusstyrka och låsskärmen. Det är därför den matchar allt annat perfekt i tema och varför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns på den som standard

Toppfältet har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsytsindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett märke för Omarchy-uppdatering.
- **Höger:** systemfältet (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, skärm och ström.

![Den vänstra delen av toppfältet: Omarchy-logotypen och arbetsytsnumren](images/top-bar-left.webp)
![Den mittersta delen av toppfältet: statusindikatorerna, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Den högra delen av toppfältet: systemfältet, sedan agenter, bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.
- En kamerawidget visas till höger medan webbkameran används, med gamma, kontrast och mättnad för bilden.
- En Shure MV7+-widget visas till höger medan den mikrofonen är ansluten.

## Klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittenklick, och flera reagerar på skrollning. Det här är delen folk missar: det är på höger- och mittenknapparna som mycket av det goda gömmer sig.

| Widget | Vänster | Höger | Mitten / skroll |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Skroll: nästa/föregående arbetsyta |
| Klocka | Popup för kalender | Växla etikettformatet | Mitten: tidszonsväljare |
| Världsklocka | Panel för världsklocka | Uppdatera | Mitten: uppdatera |
| Väder | Popup för prognos | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Ljud av | Mitten: panel · skroll: volym |
| Mikrofon | Stäng av mikrofonen | — | Mitten: ljudpanel · skroll: indatavolym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Växla radion | — |
| Skärm | Skärmpanel | — | Skroll: ljusstyrka |
| Ström | Strömpanel | Växla batteriprocenten | — |
| Media | Spela/pausa | Popup för omslagsbild | Mitten: nästa · skroll: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Systemfält | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på ditt toppfält från början. Mediawidgeten (vad som spelas just nu, med ett skrollande spår och artist) och mikrofonwidgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, så som det beskrivs under [ordna om i toppfältet](#rearranging-the-bar).

## Panelerna

När du klickar på en ikon i toppfältet öppnas en panel, som är en riktig popup med reglage, listor och tangentbordsnavigering snarare än en verktygstipsruta. Varje panel har också ett kortkommando, så du aldrig behöver sikta på en glyf på 16 pixlar:

| Kortkommando | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ljud |
| `Super + Ctrl + N` | Nätverk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skärm |
| `Super + Ctrl + P` | Ström |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Världsklocka |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Växla den n:te panelen i den högra sektionen |

Bluetooth, Ljud, Skärm och Ström finns också i Omarchy-menyn under _Setup > Hardware_, och Wi-Fi under _Setup > Network_, var och en så länge dess ikon finns på fältet.

Panelerna är inte bara avläsningar. Det är där du faktiskt gör saken:

- **Ljud** har ett huvudvolymreglage, en väljare för utenhet och en mixer per app, så att du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** skannar efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para ihop en ny enhet beskrivs under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar batteriets laddning, storlek och hälsa, och hur mycket batteri den senaste viloperioden använde. Den visar ett diagram över de senaste 24 timmarna med batterinivå och tid på nätström (hovra över en timme för att se vad den använde) tillsammans med din tid med skärmen på. Den begränsar också laddning för att skona batteriet (med en engångspåfyllning till 100 % för när du reser), och växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem allihop i deras relativa storlekar: dra en bredvid en annan för att ordna dem, högerklicka på en för att rotera den, eller växla hela konfigurationen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett månadsschema med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** håller en rad per stad, med dess väder och hur dess dag fortskrider. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden längst upp anger fel stad klickar du på den och säger var du är. Välj någonstans i en annan tidszon så flyttar systemklockan dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: vanliga namn, eller `@` GitHub-användarnamn för att ta med deras ansikten.

Varje panel tar tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` går till grannpanelen och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen, och hoppar över systemfältet eftersom det inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Ytterligare två widgetar visas på toppfältet först när du installerar den matchande tjänsten från _Install > Service_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk som Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit-nod, en maskin som din internettrafik går ut genom (både dina egna maskiner och Mullvad-regioner visas i den listan).

Den bläddrar också bland dina maskiner. Med en maskin vald skickar `s` filer till den via Taildrop, Tailscales filöverföring, som är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns en skicka-knapp på varje maskinrad också, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagringsutrymme du har använt och listar nyligen synkade filer.

Om du tar bort någon av tjänsterna försvinner dess widget från toppfältet igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Ljud på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i toppfältet.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den skannar så snart den öppnas. Om Bluetooth är avstängt slår du på det i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det är allt. Enheten flyttar upp till _CONNECTED_, och från och med då återansluter den av sig själv när den slås på i närheten. Den stannar i panelen under _PAIRED_ medan den är borta, där du kan _Connect_ den för hand, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter komma ut ur den bärbara datorn efter att hörlurarna har anslutit väljer du dem som utgång i Ljud-panelen.

### Välja var ljud kommer ut och går in

Ljud-panelen har tre delar:

- _OUTPUT_ har volymen, och varje plats ljud kan gå till: den bärbara datorns högtalare, hörlurar, en skärm via HDMI, en Bluetooth-högtalare. Klicka på en för att skicka allt dit, inklusive det som redan spelas. AirPods med brusreducering visar också sitt batteri och tre lyssningslägen här: _Noiseless_ stänger ute världen, _Adaptive_ anpassar sig efter den och _Transparent_ släpper in den.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som gör ljud just nu med en egen volym, så att du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och ljudav-knapparna vad du förväntar dig, och `Alt` med volym upp eller ner flyttar i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens ljudav-knapp stänger av mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på, och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Leta efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma sak som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Stäng av eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt, se [felsökning](50-troubleshooting.md).

## Indikatorer

Den lilla klungan i mitten är indikatorwidgeten. Det här är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser upp när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, så tonas de fram nedtonade, så att du kan klicka på en för att slå på den utan att känna till dess kortkommando. Om du klickar på en aktiv stängs den av igen. Ytterligare en är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena beskrivs i [växlar](16-toggles-idle-screensaver.md).

Om du hellre vill att de alltid ska synas ställer du in `alwaysShow` på `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem listar du de du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikatorwidget, så olika sektioner kan visa olika delmängder.

## Ordna om i toppfältet

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta fältet.** Ta tag i en tom yta på fältet runt mitten och dra den mot en annan skärmkant, så flyttar fältet dit. Vänster, höger, överst eller nederst fungerar allihop, och varje widget anpassar sig (vertikala fält faller tillbaka till kompakta former med bara ikoner). Ett klick-och-håll börjar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma yta för att växla fältets bakgrund från genomskinlig till glasig till ogenomskinlig.
- **Flytta en widget.** Dra en widget för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av fältet är en låda: det som finns i den stannar centrerat som en grupp, och widgetarna på var sida om den hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller som en linje tvärs över fältet när den är tom, och du kan släppa i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha i närheten men inte alltid i sikte kan hamna i systemfältets låda: dra den till systemfältet, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra tillbaka den till fältet för att sätta tillbaka den.

Om du hellre väljer från en meny har _Appearance > Menu Bar_ positionen, och _Background_ väljer hur fältet ritas: _Opaque_, _Glassy_ (genomskinlig, med det som ligger bakom oskarpt) eller _Clear_.

Samma saker har kommandon, vilket är vad du vill ha för en [dotfiles](44-dotfiles.md)-konfiguration:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

För att lägga till eller ta bort en widget helt använder du plugin-kommandona. `omarchy plugin list` skriver ut varje widget som skalet känner till med dess id, och sedan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Ett aktivitetsfält eller ett menyfält

Ytterligare tre widgetar är inbyggda och avstängda som standard, för ett fält som fungerar som det på datorn du kom ifrån. De visas på ett fält längs överkanten eller underkanten.

| Widget | Vad det är | Slå på den |
| --- | --- | --- |
| Fönsterlista | Arbetsytans fönster efter ikon och titel. Klicka på ett för att fokusera det, eller för att minimera det du är i; mittenklick stänger det | `omarchy plugin enable omarchy.window-list` |
| Menyfält | Menyer för appen du är i och dess fönster, och en för systemet när Omarchy-menyn inte finns på fältet | `omarchy plugin enable omarchy.menu-bar` |
| Skärmtitel | Omarchy-versionen och det minne som är fritt | `omarchy plugin enable omarchy.screen-title` |

Fönsterlistan och menyfältet tar också tillbaka minimerade fönster, så med någon av dem på kan du stänga av dockan och ändå minimera.

Omarchy-menyn kan bära ett ord bredvid sin logotyp, till exempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Dölja fältet

`Super + Shift + Space` växlar fältet av och på igen. Paneler och kortkommandon fortsätter fungera, du får bara tillbaka pixlarna. Det finns också i menyn under _Appearance > Menu Bar > Hide_.

## Konfigurationsfilen

Allt lagras i `~/.config/omarchy/shell.json`, under nyckeln `bar`. Här är en trimmad version:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Varje widget är en post i en av de fem layoutmatriserna, och dess inställningar sitter inline på den posten. Det finns ingen separat inställningsfil och inget underobjekt `config`. Klockans `format`, `formatAlt` (vad högerklick växlar till) och `verticalFormat` finns allihop just där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av fältet: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på var sida om lådan, vilket är hur klockan stannar exakt i mitten även när vädret och uppdateringsmärket kommer och går. Sätt mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av fältet.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Fram till dess att du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standardvärden i din fil, så nya standardwidgetar i framtida Omarchy-utgåvor kommer inte att visas på ditt fält automatiskt. `omarchy bar defaults` sätter tillbaka den levererade layouten närhelst du vill ha ett rent blad.

Samma fil håller också dina vilotider på toppnivå, utanför nyckeln `bar`. Se [viloläge](16-toggles-idle-screensaver.md#idle).
