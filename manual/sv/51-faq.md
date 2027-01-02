# FAQ

Korta svar på de frågor som folk ställer under sina första veckor, med en länk till kapitlet som har hela berättelsen. Om något är trasigt snarare än okänt, se [Felsökning](50-troubleshooting.md).

## Första dagen

### Hur öppnar jag menyn eller startar en app?

Tryck på `Super + Space`. Det öppnar Omarchy-menyn, som också är appstartaren: börja skriva namnet på en app och tryck på `Enter`. `Super + Alt + Space` visar varje app som ett rutnät. Se [fönster och arbetsytor](08-navigation.md).

### Hur stänger jag ett fönster?

`Super + W`. Se [fönster och arbetsytor](08-navigation.md) för att flytta, ändra storlek och resten.

### Hur ser jag alla kortkommandon?

`Super + K` visar alla de viktigaste på skärmen. Se [kortkommandon](10-hotkeys.md) för den fullständiga referensen.

### Hur installerar jag en app?

Välj _Installera > Paket_ i Omarchy-menyn och skriv dess namn. Om den inte finns där, prova _Installera > AUR_. Se [installera och ta bort programvara](17-other-packages.md).

### Hur blir jag av med all extra programvara?

Om du inte vill ha program som Obsidian eller LibreOffice eller något av det andra förinstallerade materialet kan du väldigt enkelt ta bort det:

- **Ett paket i taget:** kör _Ta bort > Paket_ för att se varje paket som är installerat. Välj det du vill ta bort med `Tab` och ta sedan bort allt du har valt med `Return`.
- **Webbappar:** använd _Ta bort > Webbapp_ för att ta bort någon av de förinstallerade webbapparna som du inte vill ha.
- **Allt på en gång:** kör _Ta bort > Förinstallerat_ för att svepa ut alla förinstallerade extragrejer (webbappar, TUI:er och valfria applikationer) i ett svep. Kortkommandona som startade dem försvinner med dem, så du lämnas med en helt ren uppsättning bindningar att fylla med dina egna under _Inställningar > Tangentbord > Tangentbindningar_.

### Hur ångrar jag en uppdatering som gick fel?

Starta tillbaka till ögonblicksbilden som Omarchy tog före uppdateringen. Se [systemögonblicksbilder](48-system-snapshots.md).

### Hur ändrar jag mitt lösenord?

_Uppdatera > Lösenord_ i Omarchy-menyn ändrar ditt inloggningslösenord och disklösenordet tillsammans. Se [säkerhet](49-security.md#changing-your-passwords).

### Hur kör jag Omarchy bredvid Windows?

Se [dubbelstart med Windows](04-dual-boot-install.md). För att köra Windows inuti Omarchy i stället, se [Windows VM](24-windows-vm.md).

## Tangentbord, klocka och region

### Hur växlar jag mellan tangentbordslayouter?

Välj layouterna du vill ha under _Inställningar > Tangentbord > Layouter_ i Omarchy-menyn och tryck sedan på `Super + I` för att cykla igenom dem och `Super + Shift + I` för att gå tillbaka. Den övre listen visar din aktuella layout när du har mer än en, och du kan klicka på den för att byta också. Se [Tangentbord, mus, styrplatta](35-keyboard-mouse-trackpad.md).

### Hur ändrar jag klockformatet till 12-timmars?

Högerklicka på klockan i den övre listen för att cykla igenom de vanliga formaten, inklusive 12-timmarsformaten. Du kan också ställa in formatet direkt:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Detta kommer att visa söndag 10:55 AM.

### Hur ändrar jag min tidszon?

Kör _Inställningar > Region > Tidszon_ i Omarchy-menyn och välj från listan. När du reser märker Omarchy att den lokala tiden är annorlunda och erbjuder sig att byta. Om tidszonen är rätt men själva klockan har drivit iväg startar _Uppdatera > Tid_ om tidssynkroniseringen åt dig.

## Nätverk och diskar

### Hur ändrar jag min DNS, delar mitt Wi-Fi eller kontrollerar min anslutningshastighet?

DNS finns under _Inställningar > Nätverk > DNS_, _Inställningar > Nätverk > QR-kod_ visar en kod som en telefon kan skanna för att ansluta till ditt Wi-Fi, och _Utlösare > Hastighetstest > Nätverk_ mäter din anslutning. Se [nätverk](36-networking.md).

### Hur kontrollerar jag hur snabb min disk är?

_Utlösare > Hastighetstest > Disk_ mäter läs- och skrivhastighet i realtid på din enhet, eller `omarchy disk speedtest` från terminalen.

## Skrivare och skärmar

### Hur lägger jag till en skrivare?

Utskrift är inställd och igång direkt från start, men skrivare på nätverket dyker inte upp av sig själva, så du lägger till varje sådan själv:

1. Öppna _Utskriftsinställningar_ från apprutnätet (`Super + Alt + Space`).
2. Välj _Lägg till_ och ge den en stund att leta. En skrivare som anslutits via USB och de flesta nätverksskrivare hittas åt dig.
3. Om din inte finns i listan, välj _Nätverksskrivare > Internet Printing Protocol (ipp)_ och ange dess adress. Skrivarens egen skärm eller dess webbsida talar om vad den är, vanligtvis något som `192.168.1.50` med en kö på `ipp/print`.
4. Välj _Framåt_ och välj en drivrutin. En modern skrivare fungerar bäst på den drivrutinslösa profilen _IPP Everywhere_, och en äldre vill ha modellens egen drivrutin.

Högerklicka på en skrivare och välj _Ange som standard_ för att välja vilken dina appar når först, och _Egenskaper_ för att ställa in pappersstorlek, duplex och kvalitet.

Att skriva ut till en PDF-fil fungerar helt utan någon skrivare.

### Hur får jag högtalarna + webbkameran att fungera på min Apple Studio Display?

Man skulle kunna tro att allt bara ska fungera när man ansluter USB-C, men tyvärr är det inte så. Lösningen som jag har hittat för att få det att fungera pålitligt är att använda [WJESOG DisplayPort + USB-A => USB-C-kabeln](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Då fungerar högtalare och webbkamera utmärkt.

Ljusstyrkekontroll för Apple-skärmar (både Studio och XDR) är inbyggd, på de vanliga tangentbordstangenterna för ljusstyrka. Se [skärmar](34-monitors.md#apple-displays).

## Filer

### Hur ändrar jag var skärmdumpar eller skärminspelningar sparas?

Sparade skärmdumpar hamnar i `~/Pictures/Screenshots` som standard. För att använda en annan katalog, lägg till detta i en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan göra samma sak för skärminspelningar med `OMARCHY_SCREENRECORD_DIR`.

Omasnap, skärmdumpsverktyget, skapar sin skärmdumpskatalog automatiskt. Skapa skärminspelningskatalogen själv och starta sedan om Omarchy för att någon av ändringarna ska börja gälla.
