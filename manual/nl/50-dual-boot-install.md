# Installatie met dual boot

Je kunt Omarchy op één enkele partitie installeren naast Windows of andere installaties.

Deze installatiemethode wordt standaard nog steeds geleverd met LUKS-versleuteling voor de partitie, dus in feite verschilt deze niet van een installatie op de volledige schijf en is er alleen vrije ruimte op de schijf voor nodig.

## Ruimte vrijmaken op Windows

Om Omarchy naast Windows te installeren, typ je `disk management` in het startmenu en selecteer je de optie **Harde schijfpartities maken en formatteren**.

 ![dual-boot-1](images/dual-boot-1.webp)

Als Windows BitLocker gebruikt, [schakel dit dan eerst uit](#bitlocker). Klik vervolgens met de rechtermuisknop op de partitie en kies **Volume verkleinen**.

![dual-boot-2](images/dual-boot-2.webp)

 Voer de hoeveelheid in waarmee je het volume wilt verkleinen. Let op: dit wordt de grootte van je toekomstige Omarchy-installatie, inclusief de opstartpartitie.

 ![dual-boot-3](images/dual-boot-3.webp)

Als je klaar bent, zou je zoiets als dit moeten zien, waarbij het gedeelte van 50GB in dit voorbeeld de plek is waar we Omarchy installeren.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy installeren

Het installatieproces voor Omarchy is in feite hetzelfde als normaal. Nadat je je schijf hebt geselecteerd, krijg je de optie **Installatie in vrije ruimte**. Selecteer die optie om te voorkomen dat de volledige schijf wordt gewist.

 ![dual-boot-5](images/dual-boot-5.webp)

Bevestig dat alles er goed uitziet en wacht zoals normaal tot de installatie is voltooid.
 ![dual-boot-6](images/dual-boot-6.webp)

## Je besturingssysteem kiezen bij het opstarten

Voer `omarchy-boot-backend` uit om te zien welk opstartmenu je hebt:

- **`systemd-boot`:** Windows verschijnt vanzelf in het menu. Als het menu niet verschijnt, houd je `Space` ingedrukt terwijl de computer opstart. Als Windows niet in de lijst staat, kies je in plaats daarvan Windows Boot Manager in het eigen opstartmenu van je computer.
- **`limine`:** Voer `limine-scan` uit om Windows aan het menu toe te voegen. Druk op een willekeurige toets zodra Limine start om het menu te openen.

## BitLocker

Het installatieprogramma stopt als de schijf nog BitLocker gebruikt. Schakel in Windows BitLocker uit voor elk station op die schijf via **Configuratiescherm > BitLocker-schijfversleuteling**, of schakel **Instellingen > Privacy en beveiliging > Apparaatversleuteling** uit. Wacht tot de ontsleuteling is voltooid voordat je het volume verkleint. BitLocker onderbreken is niet genoeg.

 ![dual-boot-7](images/dual-boot-7.webp)

Als je BitLocker later weer inschakelt, [onderbreek het dan](48-security.md#windows-and-bitlocker) voordat je Secure Boot instelt.

## Windows opnieuw installeren

Als deze computer met Windows is geleverd, is de productcode ervan opgeslagen in de firmware. Voer `omarchy windows key` uit om deze weer te geven, zodat je Windows opnieuw kunt activeren als je het ooit opnieuw op deze machine installeert.
