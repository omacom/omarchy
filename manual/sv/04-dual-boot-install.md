# Dubbelstart med Windows

Du kan installera Omarchy bredvid Windows (eller ett annat operativsystem) på samma disk och välja mellan dem när datorn startar. Omarchy behöver bara oallokerat utrymme, som du skapar genom att krympa Windows. Omarchy-sidan krypteras precis som vid en installation på hela disken, med LUKS, standardkrypteringen för diskar i Linux.

Det hela går till i fyra steg:

1. Stäng av [BitLocker](#bitlocker) i Windows, om det är på.
2. [Frigör utrymme](#making-space-on-windows) genom att krympa Windows-partitionen.
3. [Installera Omarchy](#installing-omarchy) i det lediga utrymmet.
4. [Välj ditt operativsystem](#choosing-your-os-at-boot) vid uppstart.

Säkerhetskopiera allt du inte har råd att förlora innan du börjar. Att ändra storlek på partitioner är rutin, men det är ändå kirurgi på din disk.

## BitLocker

BitLocker är Windows diskkryptering, och Omarchy-installationsprogrammet stannar om disken fortfarande använder det. Så stäng av det först:

1. I Windows, stäng av BitLocker för alla enheter på den disken i **Kontrollpanelen > BitLocker-diskkryptering**, eller stäng av **Inställningar > Sekretess och säkerhet > Enhetskryptering**.
2. Vänta tills dekrypteringen är klar innan du krymper volymen.

Att pausa BitLocker räcker inte här. (Pausning är det du gör innan du [konfigurerar Secure Boot](49-security.md#windows-and-bitlocker), vilket är ett annat jobb.)

![Windows Inställningar med Enhetskryptering avstängd](images/dual-boot-7.webp)

## Frigöra utrymme i Windows

1. Skriv `disk management` i Start-menyn och välj alternativet för **Skapa och formatera hårddiskpartitioner**.

   ![Söka efter "disk management" i Windows startmeny](images/dual-boot-1.webp)

2. Högerklicka på Windows-partitionen och välj **Krymp volym**.

   ![Högerklicka på C:-partitionen i Diskhantering och välja Krymp volym](images/dual-boot-2.webp)

3. Ange hur mycket du vill krympa volymen med. Det kommer att bli storleken på din framtida Omarchy-installation, inklusive dess startpartition.

   ![Krymp-dialogrutan med 51200 MB angivet som mängd att krympa](images/dual-boot-3.webp)

När du är klar bör du se något i stil med detta, där avsnittet på 50GB är där Omarchy kommer att installeras i det här exemplet.

![Diskhantering som visar 50 GB oallokerat utrymme efter C:-partitionen](images/dual-boot-4.webp)

## Installera Omarchy

Starta från Omarchy-USB-minnet och gå igenom installationsprogrammet som i [Installera Omarchy](02-getting-started.md). Den enda skillnaden kommer efter att du har valt din disk: du får alternativet **Free space install**. Välj det för att hindra installationsprogrammet från att radera hela disken.

![Installationsprogrammet med "Free space install (alongside existing data)" valt](images/dual-boot-5.webp)

Bekräfta att allt ser bra ut och vänta tills installationen är klar som vanligt.

![Installationsprogrammet som ber om bekräftelse för att installera Omarchy i de 50 GB lediga utrymmet](images/dual-boot-6.webp)

## Välja operativsystem vid uppstart

Hur du väljer mellan Omarchy och Windows beror på din bootloader, det lilla programmet som startar operativsystemet. Kör `omarchy boot backend` för att se vilken du har:

| Det skrivs ut | Så här kommer du till Windows |
| --- | --- |
| `systemd-boot` | Windows visas av sig själv i startmenyn. Om menyn inte visas, håll ned `Space` medan datorn startar. Om Windows inte finns med i listan, välj Windows Boot Manager från datorns egen startmeny i stället. |
| `limine` | Kör `limine-scan` för att lägga till Windows i menyn. Tryck på valfri tangent så snart Limine startar för att öppna menyn. |

## Slå på BitLocker igen

Om du slår på BitLocker igen senare, starta Windows från datorns egen startmeny i stället för från Omarchys. När Windows startas från Omarchys meny frågar det efter sin återställningsnyckel för BitLocker.

Och om du konfigurerar Secure Boot efteråt, [pausa BitLocker](49-security.md#windows-and-bitlocker) innan du gör det.

## Installera om Windows

Om den här datorn levererades med Windows lagras dess produktnyckel i firmware. Kör `omarchy windows key` för att skriva ut den, så att du kan aktivera Windows igen om du någonsin installerar om det på den här datorn.
