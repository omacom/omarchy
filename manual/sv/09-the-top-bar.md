# Den övre listen

Listen längs överkanten på skärmen är den övre listen. Den visar dina arbetsytor, klockan och tillståndet för ljud, nätverk, batteri och resten, och varje ikon på den öppnar en panel där du ändrar de sakerna. Den är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de där små glyferna gör.

Den övre listen är en del av Omarchy-skalet, det enda program som också ritar menyn, aviseringarna, popup-fönstren för volym och ljusstyrka och låsskärmen. Det är därför den matchar temat perfekt med allt annat och därför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns där som standard

Den övre listen har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett märke för Omarchy-uppdateringar.
- **Höger:** systemfältet (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, skärm och ström.

![Den vänstra delen av den övre listen: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Mitten av den övre listen: statusindikatorer, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Den högra delen av den övre listen: systemfältet, sedan agenter, bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.
- En kamera-widget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En Shure MV7+-widget visas till höger medan den mikrofonen är inkopplad.

## Att klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittenklick, och flera svarar på skrollning. Det här är delen folk missar: det är på höger- och mittenknapparna som mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / skroll |
| --- | --- | --- | --- |
| Menu | Omarchy-menyn | Ny terminal | — |
| Workspaces | Fokusera den arbetsytan på den här skärmen | — | Skroll: nästa/föregående arbetsyta |
| Clock | Kalender-popup | Växla etikettformatet i turordning | Mitten: tidszonsväljare |
| World clock | Panel för världsklocka | Uppdatera | Mitten: uppdatera |
| Weather | Prognos-popup | Fullständigt väder som en avisering | Mitten: uppdatera |
| Audio | Ljudpanel | Tysta | Mitten: panel · skroll: volym |
| Microphone | Tysta mikrofonen | — | Mitten: ljudpanel · skroll: ingångsvolym |
| Network | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå av/på radion | — |
| Display | Skärmpanel | — | Skroll: ljusstyrka |
| Power | Strömpanel | Slå av/på batteriprocenten | — |
| Media | Spela/pausa | Popup med omslagsbild | Mitten: nästa · skroll: föregående/nästa |
| Agents | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Tray | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy update | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på din övre list från början. Media-widgeten (vad som spelas nu, med ett skrollande spår och artist) och mikrofon-widgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, så som det beskrivs under [att ordna om listen](#rearranging-the-bar).

## Panelerna

När du klickar på en ikon i den övre listen öppnas en panel, vilket är en ordentlig popup med skjutreglage, listor och tangentbordsnavigering snarare än en tooltip. Varje panel har också en snabbtangent, så du aldrig behöver sikta på en glyf på 16 pixlar:

| Snabbtangent | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Slå av/på den n:te panelen i den högra sektionen |

Bluetooth, Audio, Display och Power finns också i Omarchy-menyn under _Setup > Hardware_, och Wi-Fi under _Setup > Network_, var och en så länge dess ikon finns på listen.

Panelerna är inte bara avläsningar. Det är där du faktiskt gör saken:

- **Audio** har ett huvudvolymreglage, en väljare för utenhet och en mixer per app, så du kan sänka just den där webbläsarfliken utan att röra allt annat.
- **Network** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para ihop en ny enhet täcks under [ljud och Bluetooth](#sound-and-bluetooth).
- **Power** visar ditt batteris laddning, storlek och hälsa, och hur mycket batteri den senaste vilan använde. Den ritar ett diagram över de senaste 24 timmarnas batterinivå och tid på ström (hovra över en timme för att se vad den använde) tillsammans med din skärmtid. Den begränsar också laddning för att spara batteriet (med en engångspåfyllning till 100 % för när du reser), och växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Display** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem allihop i deras relativa storlekar: dra en bredvid en annan för att arrangera dem, högerklicka på en för att rotera den, eller växla hela uppsättningen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Clock** öppnar ett månadsgaller med ISO-veckonummer och stegning mellan månader.
- **World clock** har en rad per stad, med dess väder och hur dess dag går. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden längst upp namnger fel stad, klicka på den och säg var du är. Välj någonstans i en annan tidszon och systemklockan flyttar dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: vanliga namn, eller `@` GitHub-handtag för att ta med deras ansikten.

Varje panel tar emot tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` stegar till grannpanelen, och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen, och hoppar över systemfältet eftersom det inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Ytterligare två widgets visas på den övre listen först när du installerar motsvarande tjänst från _Install > Service_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit-nod, en maskin som din internettrafik lämnar igenom (både dina egna maskiner och Mullvad-regioner dyker upp i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den över Taildrop, Tailscales filöverföring, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns också en skicka-knapp på varje maskinrad, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagring du har använt och listar nyligen synkade filer.

Om du tar bort någon av tjänsterna försvinner dess widget från den övre listen igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Audio på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i den övre listen.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den skannar så snart den öppnas. Om Bluetooth är avstängt, slå på det i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det är allt. Enheten flyttar upp till _CONNECTED_, och från och med då återansluter den av sig själv när den slås på i närheten. Den stannar kvar i panelen under _PAIRED_ medan den är borta, där du kan _Connect_ den för hand, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter komma ut ur den bärbara datorn efter att hörlurarna har anslutits, välj dem som utgång i Audio-panelen.

### Välja var ljudet kommer ut och går in

Audio-panelen har tre delar:

- _OUTPUT_ har volymen, och varje plats ljud kan gå till: den bärbara datorns högtalare, hörlurar, en skärm över HDMI, en Bluetooth-högtalare. Klicka på en för att skicka allt dit, inklusive det som redan spelas.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som gör ljud just nu med en egen volym, så du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och tysta-tangenterna vad du förväntar dig, och `Alt` med volym upp eller ner flyttar i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens tysta-tangent tystar mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på, och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Leta efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para ihop, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Tysta eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt och hållet, se [felsökning](50-troubleshooting.md).

## Indikatorer

Den lilla klungan i mitten är indikator-widgeten. Det här är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser upp när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, och de tonar in nedtonade, så du kan klicka på en för att slå på den utan att känna till dess snabbtangent. Att klicka på en aktiv slår av den igen. En till är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena täcks i [växlar](16-toggles-idle-screensaver.md).

Om du hellre vill att de alltid ska synas, sätt `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem, lista dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikator-widget, så olika sektioner kan visa olika delmängder.

## Ordna om listen

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta listen.** Ta tag i en tom fläck av listen runt mitten och dra den mot en annan skärmkant, och listen flyttar dit. Vänster, höger, uppe eller nere fungerar allihop, och varje widget anpassar sig (vertikala lister faller tillbaka till kompakta former med bara ikoner). Ett klick-och-håll startar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma yta för att växla listbakgrunden i turordning från genomskinlig till glasig till ogenomskinlig.
- **Flytta en widget.** Dra valfri widget för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av listen är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan om den hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje tvärs över listen när den är tom, och du kan släppa in i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget du vill ha runtomkring men inte alltid i sikte kan hamna i systemfältets låda: dra den till systemfältet, och lådan öppnas för att ta emot den. Den sitter där efter appikonerna, dyker upp närhelst lådan gör det, och håller sin låda öppen medan dess panel är uppe. Dra tillbaka den ut på listen för att sätta tillbaka den.

Om du hellre vill välja från en meny har _Appearance > Menu Bar_ positionen, och _Background_ väljer hur listen ritas: _Opaque_, _Glassy_ (genomskinlig, med det som ligger bakom suddigt), eller _Clear_.

Samma saker har kommandon, vilket är vad du vill ha för en [dotfiles](44-dotfiles.md)-uppsättning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

För att lägga till eller ta bort en widget helt och hållet, använd plugin-kommandona. `omarchy plugin list` skriver ut varje widget skalet känner till med dess id, och sedan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Dölja listen

`Super + Shift + Space` slår av listen och slår på den igen. Paneler och snabbtangenter fortsätter fungera, du får bara tillbaka pixlarna. Det finns också i menyn under _Appearance > Menu Bar > Hide_.

## Konfigurationsfilen

Allt lagras i `~/.config/omarchy/shell.json`, under nyckeln `bar`. Här är en nedkortad version:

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

Varje widget är en post i en av de fem layout-arrayerna, och dess inställningar sitter infogade på den posten. Det finns ingen separat inställningsfil och inget underobjekt `config`. Klockans `format`, `formatAlt` (vad högerklick växlar till i turordning) och `verticalFormat` bor alla precis där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av listen: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan av lådan, vilket är hur klockan förblir exakt i mitten även när vädret och uppdateringsmärket kommer och går. Sätt mer än en widget i `center` och de centreras tillsammans; lämna den tom och `centerBegin` och `centerEnd` möts i mitten av listen.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Tills du anpassar någonting läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar`, eller redigerar filen själv, äger du den. Omarchy slår inte ihop sina standardvärden i din fil, så nya standardwidgets i framtida Omarchy-utgåvor kommer inte att dyka upp på din list automatiskt. `omarchy bar defaults` sätter tillbaka den levererade layouten närhelst du vill ha ett rent blad.

Samma fil håller också dina idle-tider på toppnivån, utanför nyckeln `bar`. Se [idle](16-toggles-idle-screensaver.md#idle).
