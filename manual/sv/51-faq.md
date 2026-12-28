# FAQ

Korta svar på frågorna folk ställer under sina första veckor, med en länk till kapitlet som har hela historien. Om något är trasigt snarare än okänt, se [Felsökning](50-troubleshooting.md).

## Första dagen

### Hur öppnar jag menyn eller startar en app?

Tryck på `Super + Space`. Det öppnar Omarchy-menyn, som också är appstartaren: börja skriva namnet på en app och tryck på `Enter`. `Super + Alt + Space` visar varje app som ett rutnät. Se [fönster och arbetsytor](08-navigation.md).

### Hur stänger jag ett fönster?

`Super + W`. Se [fönster och arbetsytor](08-navigation.md) för att flytta, ändra storlek och resten.

### Hur ser jag alla snabbtangenter?

`Super + K` visar alla de viktigaste på skärmen. Se [snabbtangenter](10-hotkeys.md) för den fullständiga referensen.

### Hur installerar jag en app?

Välj _Installera > Paket_ i Omarchy-menyn och skriv dess namn. Om den inte finns där, prova _Installera > AUR_. Se [installera och ta bort programvara](17-other-packages.md).

### Hur blir jag av med all extra programvara?

Om du inte vill ha program som Obsidian eller LibreOffice eller något av det andra förinstallerade materialet kan du mycket enkelt ta bort det:

- **Ett paket i taget:** kör _Ta bort > Paket_ för att se varje paket som är installerat. Markera det du vill ta bort med `Tab`, och ta sedan bort allt du har markerat med `Return`.
- **Webbappar:** använd _Ta bort > Webbapp_ för att ta bort någon av de förinstallerade webbappar du inte vill ha.
- **Allt på en gång:** kör _Ta bort > Förinstallerat_ för att rensa ut alla förinstallerade extraprogram (webbappar, TUI:er och valfria program) på en gång. Snabbtangenterna som startade dem försvinner med dem, så du lämnas med en ren uppsättning bindningar att fylla med dina egna under _Inställningar > Tangentbord > Tangentbindningar_.

### Hur ångrar jag en uppdatering som gick fel?

Starta tillbaka till ögonblicksbilden som Omarchy tog före uppdateringen. Se [systemögonblicksbilder](48-system-snapshots.md).

### Hur ändrar jag mitt lösenord?

_Uppdatera > Lösenord_ i Omarchy-menyn ändrar ditt inloggningslösenord och disklösenordet tillsammans. Se [säkerhet](49-security.md#changing-your-passwords).

### Hur kör jag Omarchy bredvid Windows?

Se [dubbelstart med Windows](04-dual-boot-install.md). För att köra Windows inuti Omarchy i stället, se [Windows VM](24-windows-vm.md).

## Tangentbord, klocka och region

### Hur växlar jag mellan tangentbordslayouter?

Välj layouterna du vill ha under _Inställningar > Tangentbord > Layouter_ i Omarchy-menyn, tryck sedan på `Super + I` för att växla mellan dem, och `Super + Shift + I` för att gå tillbaka. Den övre listen visar din aktuella layout när du har mer än en, och du kan klicka på den för att byta också. Se [Tangentbord, mus, styrplatta](35-keyboard-mouse-trackpad.md).

### Hur ändrar jag klockformatet till 12 timmar?

Högerklicka på klockan i den övre listen för att växla mellan de vanliga formaten, inklusive 12-timmarsformaten. Du kan också ange formatet direkt:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Det här visar Söndag 10:55 AM.

### Hur ändrar jag min tidszon?

Kör _Inställningar > Region > Tidszon_ i Omarchy-menyn och välj från listan. Om tidszonen stämmer men själva klockan har dragit sig, startar _Uppdatera > Tid_ om tidssynkroniseringen åt dig.

## Nätverk och diskar

### Hur ändrar jag min DNS, delar mitt Wi-Fi eller kontrollerar min anslutningshastighet?

DNS finns under _Inställningar > Nätverk > DNS_, _Inställningar > Nätverk > QR-kod_ visar en kod som en telefon kan skanna för att ansluta till ditt Wi-Fi, och _Utlösare > Hastighetstest > Nätverk_ mäter din anslutning. Se [nätverk](36-networking.md).

### Hur kontrollerar jag hur snabb min disk är?

_Utlösare > Hastighetstest > Disk_ mäter läs- och skrivhastighet i realtid på din disk, eller `omarchy disk speedtest` från terminalen.

## Skrivare och skärmar

### Hur lägger jag till en skrivare?

Utskrift är konfigurerad och igång direkt från start, men skrivare på nätverket dyker inte upp av sig själva, så du lägger till varje skrivare själv:

1. Öppna _Utskriftsinställningar_ från apprutnätet (`Super + Alt + Space`).
2. Välj _Lägg till_, och ge det en stund att leta. En skrivare som är ansluten via USB, och de flesta nätverksskrivare, hittas åt dig.
3. Om din inte finns i listan, välj _Nätverksskrivare > Internet Printing Protocol (ipp)_ och ange dess adress. Skrivarens egen skärm eller dess webbsida berättar vad det är, vanligtvis något som `192.168.1.50` med en kö på `ipp/print`.
4. Välj _Framåt_ och välj en drivrutin. En modern skrivare fungerar bäst med den drivrutinslösa profilen _IPP Everywhere_, och en äldre vill ha modellens egen drivrutin.

Högerklicka på en skrivare och välj _Ange som standard_ för att välja vilken dina appar ska använda först, och _Egenskaper_ för att ange pappersstorlek, duplex och kvalitet.

Att skriva ut till en PDF-fil fungerar helt utan skrivare.

### Hur får jag högtalarna + webbkameran att fungera på min Apple Studio Display?

Man kan tycka att allt borde fungera bara genom att koppla in USB-C, men så är det tyvärr inte. Lösningen jag har hittat för att få det att fungera pålitligt är att använda [WJESOG DisplayPort + USB-A => USB-C-kabeln](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Då fungerar högtalare och webbkamera klockrent.

Ljusstyrkereglering för Apple-skärmar (både Studio och XDR) är inbyggd, på de vanliga tangenterna för ljusstyrka på tangentbordet. Se [skärmar](34-monitors.md#apple-displays).

## Filer

### Hur ändrar jag var skärmbilder eller skärminspelningar sparas?

Sparade skärmbilder hamnar som standard i `~/Pictures/Screenshots`. För att använda en annan katalog lägger du till detta i en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan göra samma sak för skärminspelningar med `OMARCHY_SCREENRECORD_DIR`.

Omasnap, skärmbildsverktyget, skapar sin skärmbildskatalog automatiskt. Skapa katalogen för skärminspelningar själv, och starta sedan om Omarchy för att någon av ändringarna ska börja gälla.
