# FAQ

Korta svar på frågorna folk ställer under sina första veckor, med en länk till kapitlet som har hela historien. Om något är trasigt snarare än okänt, se [Felsökning](50-troubleshooting.md).

## Första dagen

### Hur öppnar jag menyn eller startar en app?

Tryck på `Super + Space`. Det öppnar Omarchy-menyn, som även är appstartaren: börja skriva namnet på en app och tryck på `Enter`. `Super + Alt + Space` visar varje app som ett rutnät. Se [fönster och arbetsytor](08-navigation.md).

### Hur stänger jag ett fönster?

`Super + W`. Se [fönster och arbetsytor](08-navigation.md) för hur du flyttar, ändrar storlek och resten.

### Hur ser jag alla snabbtangenter?

`Super + K` visar alla de viktigaste på skärmen. Se [snabbtangenter](10-hotkeys.md) för hela referensen.

### Hur installerar jag en app?

Välj _Install > Package_ i Omarchy-menyn och skriv dess namn. Om den inte finns där, prova _Install > AUR_. Se [installera och ta bort programvara](17-other-packages.md).

### Hur blir jag av med all extra programvara?

Om du inte vill ha program som Obsidian eller LibreOffice eller något av det andra förinstallerade, kan du väldigt enkelt ta bort det:

- **Ett paket i taget:** kör _Remove > Package_ för att se varje paket som är installerat. Välj det du vill ta bort med `Tab`, och ta sedan bort allt du har valt med `Return`.
- **Webbappar:** använd _Remove > Web App_ för att ta bort någon av de förinstallerade webbapparna du inte vill ha.
- **Allt på en gång:** kör _Remove > Preinstalls_ för att sopa ut alla förinstallerade extragrejer (webbappar, TUI:er och valfria applikationer) i ett svep. Snabbtangenterna som startade dem försvinner med dem, så du lämnas med en ren tavla av bindningar att fylla med dina egna under _Setup > Keyboard > Keybindings_.

### Hur ångrar jag en uppdatering som gick fel?

Starta tillbaka till ögonblicksbilden Omarchy tog före uppdateringen. Se [systemögonblicksbilder](48-system-snapshots.md).

### Hur ändrar jag mitt lösenord?

_Update > Password_ i Omarchy-menyn ändrar ditt inloggningslösenord och disklösenordet tillsammans. Se [säkerhet](49-security.md#changing-your-passwords).

### Hur kör jag Omarchy bredvid Windows?

Se [dual boot med Windows](04-dual-boot-install.md). För att köra Windows inuti Omarchy i stället, se [Windows VM](24-windows-vm.md).

## Tangentbord, klocka och region

### Hur växlar jag mellan tangentbordslayouter?

Välj layouterna du vill ha under _Setup > Keyboard > Keyboard Inputs_ i Omarchy-menyn, tryck sedan på `Super + I` för att cykla igenom dem, och `Super + Shift + I` för att gå tillbaka. Den övre listen visar din aktuella layout när du har mer än en, och du kan klicka på den för att växla också. Se [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Hur ändrar jag klockformatet till 12-timmars?

Högerklicka på klockan i den övre listen för att cykla igenom de vanliga formaten, inklusive 12-timmarsformaten. Du kan också ställa in formatet direkt:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Detta kommer att visa söndag 10:55 AM.

### Hur ändrar jag min tidszon?

Kör _Setup > Region > Timezone_ i Omarchy-menyn och välj från listan. Om tidszonen är rätt men själva klockan har drivit iväg, startar _Update > Time_ om tidssynkroniseringen åt dig.

## Nätverk och diskar

### Hur ändrar jag min DNS, delar mitt Wi-Fi, eller kontrollerar min anslutningshastighet?

DNS finns under _Setup > Network > DNS_, _Setup > Network > QR Code_ visar en kod som en telefon kan skanna för att ansluta till ditt Wi-Fi, och _Trigger > Speed Test > Network Speed Test_ mäter din anslutning. Se [nätverk](36-networking.md).

### Hur kontrollerar jag hur snabb min disk är?

_Trigger > Speed Test > Disk Speed Test_ mäter live läs- och skrivhastighet på din enhet, eller `omarchy disk speedtest` från terminalen.

## Skrivare och skärmar

### Hur lägger jag till en skrivare?

Utskrift är konfigurerat och igång direkt ur lådan, men skrivare på nätverket dyker inte upp av sig själva, så du lägger till varje själv:

1. Öppna _Print Settings_ från apprutnätet (`Super + Alt + Space`).
2. Välj _Add_, och ge det ett ögonblick att leta. En skrivare inkopplad via USB, och de flesta nätverksskrivare, hittas åt dig.
3. Om din inte finns i listan, välj _Network Printer > Internet Printing Protocol (ipp)_ och ange dess adress. Skrivarens egen display eller dess webbsida talar om vad det är, vanligtvis något som `192.168.1.50` med en kö på `ipp/print`.
4. Välj _Forward_ och välj en drivrutin. En modern skrivare fungerar bäst på den drivrutinlösa _IPP Everywhere_-profilen, och en äldre vill ha modellens egen drivrutin.

Högerklicka på en skrivare och välj _Set as Default_ för att välja vilken dina appar når efter först, och _Properties_ för att ställa in pappersstorlek, duplex och kvalitet.

Att skriva ut till en PDF-fil fungerar helt utan skrivare.

### Hur får jag högtalarna + webbkameran att fungera på min Apple Studio Display?

Man skulle tro att allt bara skulle fungera genom att koppla in USB-C, men det är tyvärr inte fallet. Lösningen jag har hittat för att få det att fungera tillförlitligt är att använda [WJESOG DisplayPort + USB-A => USB-C-kabeln](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Då fungerar högtalare och webbkamera som en dröm.

Ljusstyrning för Apple-skärmar (både Studio och XDR) är inbyggd, på de vanliga tangenterna för ljusstyrka på tangentbordet. Se [skärmar](34-monitors.md#apple-displays).

## Filer

### Hur ändrar jag var skärmbilder eller skärminspelningar sparas?

Sparade skärmbilder går till `~/Pictures/Screenshots` som standard. För att använda en annan katalog, lägg till detta i en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan göra samma sak för skärminspelningar med `OMARCHY_SCREENRECORD_DIR`.

Omasnap, skärmbildsverktyget, skapar sin skärmbildskatalog automatiskt. Skapa skärminspelningskatalogen själv, starta sedan om Omarchy för att någon av ändringarna ska börja gälla.
