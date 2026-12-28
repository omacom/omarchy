# Växlar, inaktivitet och skärmsläckaren

Mycket av det du ändrar till vardags är egentligen ingen inställning. Det är ett läge du slår på i en timme och sedan slår av igen: nattljus medan du jobbar sent, stör ej medan du presenterar, håll dig vaken medan du tittar på något. Omarchy kallar dem för växlar, och de fungerar alla på samma sätt: en snabbtangent, ett menyval och ett kommando, som alla slår på samma omkopplare.

Det här kapitlet tar också upp vad som händer när du går iväg: skärmsläckaren, låsning vid inaktivitet och låsskärmen.

### Menyn för växlar

`Super + Ctrl + O` öppnar _Utlösare > Växel_ direkt, eller så kan du gå dit via Omarchy-menyn (`Super + Space`). Växlar för hur skrivbordet ser ut sitter bredvid, under _Utseende_.

Från terminalen är samma växlar `omarchy toggle <thing>`. Kör `omarchy toggle` för sig själv för att se hela gruppen.

| Växel | Snabbtangent | Kommando |
| ------ | ------ | ------- |
| Nattljus | — | `omarchy toggle nightlight` |
| Tysta aviseringar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Håll dig vaken (ingen låsning vid inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kraschinsamling | — | `omarchy toggle crash-capture` |
| Skärmsläckare | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) synk av tema | — | `omarchy toggle theme sync` |
| Övre raden | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrivbord i helskärm (ingen rad, inga mellanrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, oskärpa och skuggor | — | `omarchy toggle animations` |
| Styrplatta | tangenten `Touchpad Toggle` | `omarchy device touchpad` |
| Pekskärm | — | `omarchy device touchscreen` |
| Vänteläge | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Växlarna för styrplatta, pekskärm och hybrid-GPU finns under _Utlösare > Hårdvara_ (`Super + Ctrl + H`) snarare än under Växel, eftersom de bara visas när du faktiskt har den hårdvaran. En styrplatta eller pekskärm som du stänger av förblir avstängd efter en omstart.

Under _Utseende_ finns den övre raden (under _Menyrad_) och animationer, plus några saker som inte är `omarchy toggle`-kommandon men beter sig på samma sätt: batteriprocent i den övre raden, standardlayouten för arbetsytor, och under _Fönster_, fönstermellanrum (`Super + Shift + Backspace`) och det kvadratiska bildförhållandet med 1 fönster (`Super + Ctrl + Backspace`).

När skrivbordet inte har någon GPU att rita med och måste rita med CPU:n i stället, som på Mac-datorer vars GPU ännu inte stöds, i de flesta virtuella maskiner, eller när en grafikdrivrutin inte laddas, stänger Omarchy av animationer, oskärpa och skuggor för den sessionen och meddelar dig en gång med en avisering. _Utseende > Animationer på_ tar tillbaka dem igen, och Omarchy kommer ihåg det även för senare sessioner.

För att kontrollera en växel från ett skript använder du `omarchy toggle enabled`, som svarar med sin slutkod:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De flesta växlar är en flaggfil under `~/.local/state/omarchy/toggles/`. Flaggorna är namngivna efter av-läget (`screensaver-off`, `suspend-off`, `bar-off`), så deras närvaro betyder att funktionen är inaktiverad.

### Indikatorer i den övre raden

När ett läge är på får du en liten glyf i mitten av den övre raden bredvid klockan. Klicka på den för att stänga av läget igen. Se [indikatorer](09-the-top-bar.md#indicators) för vad var och en betyder och hur du håller dem alltid synliga.

### Nattljus

Nattljus värmer skärmen till 4000K, och om du växlar igen går den tillbaka till 6500K. Slå om det från menyn för växlar (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Den drivs av ett program som heter hyprsunset, som växeln startar åt dig om det inte redan körs.

Som standard förblir skärmen orörd tills du ber om värme. Om du hellre vill att den växlar efter klockan öppnar du _Inställningar > Konfiguration > Hyprsunset_ och ersätter profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Starta sedan hyprsunset vid inloggning genom att lägga till `o.launch_on_start("hyprsunset")` i `~/.config/hypr/autostart.lua`. Paret 4000K/6500K som växeln använder är fast, så _Inställningar > Konfiguration > Hyprsunset_ är också dit du går om du vill ha en annan temperatur.

### Stör ej

`Super + Ctrl + Alt + ,` tystar aviseringar, och indikatorn med den överstrukna klockan sitter i den övre raden medan det är på. Ingenting går förlorat: tystade aviseringar hålls tillbaka, och `Super + Shift + Alt + ,` sätter tillbaka de senaste på skärmen igen. Se [tysta aviseringar](12-notices.md#silencing-notifications) för vad som ändå släpps igenom.

### Inaktivitet

När du slutar använda datorn startar skärmsläckaren efter två och en halv minut och skärmen låses efter fem. Tiderna är ett `idle`-block på toppnivå i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Båda talen är sekunder räknade från det ögonblick du blev inaktiv, inte från varandra. Så med standardvärdena tar låsskärmen över efter fem minuter, oavsett om skärmsläckaren kördes eller inte. Spara filen så plockar skalet upp de nya tiderna direkt.

Om du avfärdar skärmsläckaren före låsningstiden räknas det som aktivitet och den väntande låsningen avbryts. Du blir inte utelåst för att du kastar en blick på datorn.

För att helt sluta låsa vid inaktivitet slår `Super + Ctrl + I` (eller `omarchy toggle idle`) på håll dig vaken, och indikatorn med kaffekoppen visas i den övre raden. Det är den du ska trycka på före en lång presentation eller ett bygge du vill titta på. Tryck på den igen för att gå tillbaka till normalt. `omarchy toggle idle status` skriver ut det aktuella tillståndet som JSON om du behöver det från ett skript.

Det här handlar om låsning och skärmsläckaren, inte om ström. Vänteläge och dvala har sin egen konfigurering i [systemets viloläge](37-system-sleep.md).

### Skärmsläckaren

Omarchys skärmsläckare är ASCII-konst som körs genom slumpmässiga texteffekter, en instans per bildskärm. Vilken tangent som helst, klick, scrollning eller musrörelse stänger den.

Du kan starta den på begäran från _System > Skärmsläckare_ (`Super + Esc` öppnar System-menyn), vilket tvingar fram den även om du har stängt av skärmsläckaren vid inaktivitet. Den har ingen egen snabbtangent som standard.

`omarchy toggle screensaver` är det som stänger av den vid inaktivitet, om du hellre vill gå direkt från arbete till låst.

Logotypen den ritar kan du ändra själv, under _Utseende > Varumärkesprofil > Skärmsläckare_. Ladda upp en png eller svg så konverterar Omarchy den till ASCII. Se [varumärkesprofil](42-branding.md).

Den heter Terminal Effects, och den är standard, men den är inte den enda. Välj _Medusa_ under _Utseende > Skärmsläckare_ för genomskinliga maneter som simmar mot ljuset, i ditt temas färger. När du väljer en visas den direkt.

_Installera_ under listan lägger till en från ett git-arkiv (`omarchy screensaver install <url>`), och _Uppdatera_ och _Ta bort_ visas när du har några egna. Eller låt din agent skapa en från grunden: be om flygande brödrostar, ett stjärnfält eller vad du än minns med värme, så tar färdigheten omarchy-make-screensaver det därifrån. En skärmsläckare som någon annan har gjort är kod som körs på din dator, som ett [plugin](46-shell-plugins.md), så installera bara från personer du litar på. På en dator utan GPU att rita med, som de flesta virtuella maskiner, visar Omarchy Terminal Effects oavsett vad du valde.

### Låsskärmen

`Super + Ctrl + L` låser datorn. Det kör låsskärmen från Omarchy-skalet, släcker skärmen, återställer din tangentbordslayout till den första så att du inte skriver ditt lösenord med fel alfabet, och låser, om du har det igång, 1Password på vägen ut.

Låsskärmen tar ett lösenord, och den tar ett fingeravtryck också när du väl har ställt in ett. Det, och de andra sätten att autentisera, tas upp i [hårdvaruautentisering](38-hardware-authentication.md).

`omarchy lock screen layout` väljer hur den ser ut: `field` för bara lösenordsfältet, `clock` för en stor klocka över det, `corner` för en liten klocka i hörnet, eller `splash` för samma skärm som låser upp din disk. `omarchy lock screen blur off` lämnar bakgrundsbilden skarp, och `omarchy-shell lock preview` visar resultatet utan att låsa. Vissa teman tar med en egen låsskärm, och din är tillbaka när du byter till nästa tema.
