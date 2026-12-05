# Installation med dubbelstart

Du kan installera Omarchy på en enda partition bredvid Windows eller andra installationer.

Den här installationsmetoden krypterar fortfarande partitionen med LUKS, så den skiljer sig i praktiken inte från en installation på hela disken och kräver helt enkelt att det finns ledigt utrymme på disken.

## Göra plats i Windows

För att installera bredvid Windows skriver du `disk management` i startmenyn och väljer alternativet **Skapa och formatera hårddiskpartitioner**.

 ![dual-boot-1](images/dual-boot-1.webp)

Om Windows använder BitLocker ska du [stänga av det](#bitlocker) först. Högerklicka sedan på partitionen och välj **Krymp volym**.

![dual-boot-2](images/dual-boot-2.webp)

 Ange hur mycket du vill krympa volymen med. Observera att detta blir storleken på din framtida Omarchy-installation inklusive startpartitionen.

 ![dual-boot-3](images/dual-boot-3.webp)

När du är klar bör du se något liknande detta, där avsnittet på 50GB är där vi kommer att installera Omarchy i det här exemplet.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installera Omarchy

Installationsprocessen för Omarchy är i praktiken densamma som vanligt. När du har valt din disk får du alternativet **Installation på ledigt utrymme**. Välj det alternativet för att undvika att hela disken raderas.

 ![dual-boot-5](images/dual-boot-5.webp)

Bekräfta att allt ser bra ut och vänta tills installationen är klar som vanligt.
 ![dual-boot-6](images/dual-boot-6.webp)

## Välja operativsystem vid start

Kör `omarchy-boot-backend` för att se vilken startmeny du har:

- **`systemd-boot`:** Windows visas i menyn av sig själv. Om menyn inte visas håller du ned `Space` medan datorn startar. Om Windows inte finns med i listan väljer du i stället Windows Boot Manager från datorns egen startmeny.
- **`limine`:** Kör `limine-scan` för att lägga till Windows i menyn. Tryck på valfri tangent så snart Limine startar för att öppna menyn.

## BitLocker

Installationsprogrammet stoppar om disken fortfarande använder BitLocker. I Windows stänger du av BitLocker för varje enhet på den disken i **Kontrollpanelen > BitLocker Drive Encryption**, eller stänger av **Inställningar > Sekretess och säkerhet > Enhetskryptering**. Vänta tills dekrypteringen är klar innan du krymper volymen. Att pausa BitLocker räcker inte.

 ![dual-boot-7](images/dual-boot-7.webp)

Om du slår på BitLocker igen senare ska du starta Windows från datorns egen startmeny i stället för Omarchys. Om det startas från Omarchys meny ber Windows om sin återställningsnyckel för BitLocker. Och [pausa BitLocker](48-security.md#windows-and-bitlocker) innan du konfigurerar Secure Boot.

## Installera om Windows

Om den här datorn levererades med Windows lagras dess produktnyckel i den fasta programvaran. Kör `omarchy windows key` för att skriva ut den, så att du kan aktivera Windows igen om du någonsin installerar om det på den här datorn.
