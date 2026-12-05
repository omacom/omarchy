# FAQ

### Hur växlar jag mellan tangentbordslayouter?

Välj de layouter du vill ha under _Inställningar > Tangentbord > Tangentbordsinmatningar_ i Omarchy-menyn, tryck sedan på `Super + I` för att bläddra igenom dem och `Super + Shift + I` för att gå tillbaka. Panelen visar din aktuella layout när du har mer än en, och du kan klicka på den för att växla också. Se [Tangentbord, mus, styrplatta](34-keyboard-mouse-trackpad.md) för mer.

### Hur ändrar jag klockformatet till 12-timmars?

Högerklicka på klockan i panelen för att bläddra igenom de vanliga formaten, inklusive 12-timmarsformaten. Du kan också ställa in formatet direkt:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Detta kommer att visa Söndag 10:55 AM.

### Hur ändrar jag min tidszon?

Kör _Inställningar > Region > Tidszon_ i Omarchy-menyn och välj från listan. Om tidszonen är rätt men själva klockan har dragit sig startar _Uppdatera > Tid_ om tidssynkroniseringen åt dig.

### Hur ändrar jag min DNS, delar mitt Wi-Fi eller kontrollerar hastigheten på min anslutning?

Allt det finns i [nätverk](35-networking.md).

### Hur kontrollerar jag hur snabb min disk är?

_Utlösare > Hastighetstest > Diskhastighetstest_ mäter läs- och skrivhastighet i realtid på din disk, eller `omarchy disk speedtest` från terminalen.

### Hur lägger jag till en skrivare?

Utskrift är konfigurerad och igång direkt från start, och du lägger själv till varje skrivare från _Utskriftsinställningar_ i appstartaren (`Super + Alt + Space`).

Välj _Lägg till_ och ge det en stund att leta: en skrivare som är inkopplad via USB, och de flesta nätverksskrivare, hittas åt dig. Om din inte finns i listan väljer du _Nätverksskrivare > Internet Printing Protocol (ipp)_ och anger dess adress — skrivarens egen display eller dess webbsida talar om vad den är, vanligtvis något i stil med `192.168.1.50` med en kö på `ipp/print`. _Framåt_ erbjuder sedan en drivrutin, där en modern skrivare fungerar bäst med den drivrutinslösa profilen _IPP Everywhere_ och en äldre vill ha modellens egen drivrutin.

Högerklicka på en skrivare och välj _Ange som standard_ för att välja vilken dina appar ska använda först, och _Egenskaper_ för att ställa in pappersstorlek, duplex och kvalitet.

Automatisk upptäckt, där skrivare på nätverket dyker upp utan att de läggs till, är tillfälligt avstängd medan den görs om, vilket är anledningen till att det första steget ovan är ditt snarare än automatiskt. Att skriva ut till en PDF-fil fungerar helt utan någon skrivare.

### Hur ändrar jag var skärmbilder eller skärminspelningar sparas?

Sparade skärmbilder hamnar som standard i `~/Pictures/Screenshots`. Om du vill använda en annan katalog lägger du till detta i en fil under `~/.config/uwsm/env.d/` (till exempel `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan göra samma sak för skärminspelningar med `OMARCHY_SCREENRECORD_DIR`.

Omasnap skapar sin katalog för skärmbilder automatiskt. Skapa katalogen för skärminspelningar själv och starta sedan om Omarchy för att någon av miljöändringarna ska börja gälla.

### Hur får jag högtalarna + webbkameran att fungera på min Apple Studio Display?

Du skulle kunna tro att allt bara ska fungera när du kopplar in USB C, men så är det tyvärr inte. Lösningen jag har hittat för att få det att fungera pålitligt är att använda [WJESOG DisplayPort + USB-A => USB-C-kabeln](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Då fungerar högtalare och webbkamera som en dröm.

Kom ihåg att du har inbyggd kontroll av ljusstyrka i Omarchy för Apple-skärmarna (både Studio och XDR) med de vanliga knapparna för ljusstyrka på tangentbordet.

### Hur blir jag av med all extra programvara?

Om du inte vill ha program som Obsidian eller LibreOffice eller något av det andra förinstallerade kan du väldigt enkelt ta bort det.

Kör _Ta bort > Paket_ för att se varje paket som är installerat. Sedan kan du markera vilket paket du vill ta bort med tab och börja ta bort allt du har markerat med return.

Och du kan använda _Ta bort > Webbapp_ från Omarchy-menyn för att ta bort någon av de förinstallerade webbapparna som du inte vill ha.

Eller kör _Ta bort > Förinstallerade_ för att i ett svep rensa ut alla förinstallerade extrafunktioner — webbappar, TUI:er och valfria applikationer. Kortkommandona som startade dem försvinner med dem, så du lämnas med en ren uppsättning bindningar att fylla med dina egna i `~/.config/hypr/bindings.lua`.

---

För fel och trasiga delar, se [avsnittet Felsökning](45-troubleshooting.md).
