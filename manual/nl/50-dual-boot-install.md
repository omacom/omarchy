# Installatie met dual boot

Je kunt Omarchy op één enkele partitie installeren naast Windows of andere installaties.

Deze installatiemethode wordt standaard nog steeds geleverd met LUKS-versleuteling voor de partitie, dus in feite verschilt dit niet van een volledige schijf en is er alleen vrije ruimte op de schijf nodig.

## Ruimte maken op Windows

Om naast Windows te installeren, typ je `disk management` in het startmenu en selecteer je de optie **Partities op harde schijf maken en formatteren**.

 ![dual-boot-1](images/dual-boot-1.webp)

Zoek de juiste partitie, klik er met de rechtermuisknop op en kies **Volume verkleinen**.

![dual-boot-2](images/dual-boot-2.webp)

 Voer in met hoeveel je het volume wilt verkleinen. Let op: dit wordt de grootte van je toekomstige Omarchy-installatie, inclusief de opstartpartitie.

 ![dual-boot-3](images/dual-boot-3.webp)

Als je klaar bent, zou je zoiets als dit moeten zien, waarbij het gedeelte van 50GB in dit voorbeeld de plek is waar we Omarchy installeren.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy installeren

Het installatieproces voor Omarchy is in feite hetzelfde als normaal. Nadat je je schijf hebt geselecteerd, krijg je de optie **Installatie in vrije ruimte**. Selecteer die optie om te voorkomen dat de volledige schijf wordt gewist.

 ![dual-boot-5](images/dual-boot-5.webp)

Controleer of alles er goed uitziet en wacht tot de installatie zoals normaal is voltooid.
 ![dual-boot-6](images/dual-boot-6.webp)

## Andere installaties toevoegen aan de bootloader

Als je Omarchy-installatie is voltooid, zul je merken dat de Limine-bootloader nu de standaard is. Hiermee kun je ook opties aan Limine toevoegen voor je andere installaties, zoals Windows.

Om andere besturingssystemen toe te voegen, voer je `limine-scan` uit en volg je de aanwijzingen om de gewenste items aan je Limine-configuratie toe te voegen. Het opstartmenu blijft standaard verborgen en start Omarchy na één seconde. Om Windows of een ander item te kiezen, druk je op een willekeurige toets zodra Limine start; wanneer het menu verschijnt, gebruik je de pijltjestoetsen om een item te selecteren en druk je op Enter. Als Omarchy start voordat je op een toets drukt, start je opnieuw op en probeer je het opnieuw.

## Bitlocker

Let op: deze installatiemethode is niet compatibel met Bitlocker, omdat dat de volledige schijf versleutelt, niet alleen de partitie. Als je een foutmelding krijgt dat Bitlocker is ingeschakeld, start je op in Windows, ga je naar **Settings -> Privacy & Security -> Device encryption** en schakel je Bitlocker uit. Het kan enige tijd duren om de schijf te ontsleutelen.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows opnieuw installeren

Als deze computer met Windows is geleverd, is de productcode ervan opgeslagen in de firmware. Voer `omarchy windows key` uit om die weer te geven, zodat je Windows opnieuw kunt activeren als je het ooit opnieuw op deze machine installeert.
