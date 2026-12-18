# Branding

De schermbeveiliging en het Over-scherm tonen allebei het Omarchy-logo, getekend in teksttekens. Je kunt het vervangen door je bedrijfslogo, je eigen kunst of een paar woorden. Beide wijzig je onder _Uiterlijk > Branding_ in het Omarchy-menu (`Super + Space`).

### Schermbeveiliging

Wijzig het logo van de schermbeveiliging onder _Uiterlijk > Branding > Schermbeveiliging_. Het is een ASCII-logo, dus je kunt de tekst rechtstreeks bewerken, maar je kunt het ook een png- of svg-afbeelding geven, en Omarchy zet die om naar ASCII. Het ziet er behoorlijk cool uit.

![De schermbeveiliging die het Omarchy-logo in teksttekens animeert](images/branding-screensaver.webp)

Er staan drie items in dat menu:

- **Tekst bewerken** opent `~/.config/omarchy/branding/screensaver.txt` in je editor. Typ of plak wat je maar wilt: ASCII-kunst, je naam, een grof woord. Sla op en sluit af, en de schermbeveiliging start meteen zodat je het kunt zien.
- **Instellen vanuit afbeelding** opent een bestandskiezer voor een png of svg, zet die om naar ASCII en laat je het resultaat zien. Logo's met een duidelijk silhouet werken veel beter dan foto's.
- **Standaard herstellen** zet het Omarchy-logo terug.

### Over-scherm

Dezelfde drie opties staan onder _Uiterlijk > Branding > Over_ voor het _Over_-scherm dat je vanuit het Omarchy-menu krijgt, en ze werken identiek. Het bestand is `~/.config/omarchy/branding/about.txt`, en het Over-venster verschijnt na elke wijziging. De kunst voor Over wordt omgezet naar een kleiner formaat dan die van de schermbeveiliging, omdat het in een venster moet passen in plaats van je scherm te vullen.

Terwijl het venster open is, veegt er om de paar seconden een band van fel wit licht over de kunst heen. Je eigen kunst krijgt dat ook, zolang elk teken erin één kolom breed is, wat alles wat _Instellen vanuit afbeelding_ produceert ook is. Kunst opgebouwd uit emoji of tekens met dubbele breedte blijft stilstaan, en dat geldt ook voor het scherm als je een eigen fastfetch-config behoudt. Dat is met opzet, geen bug.

![Het Over-scherm met het Omarchy-logo naast hardware- en softwaregegevens](images/branding-about.webp)

### Afbeeldingen zelf omzetten

Beide opties voor _Instellen vanuit afbeelding_ roepen eigenlijk alleen `omarchy transcode ascii` aan, wat je rechtstreeks kunt uitvoeren als je controle wilt over de omzetting:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Het neemt `--width` en `--height` in terminalkolommen en -rijen, een `--mode` van `braille` (de standaard, en veel fijner) of `block`, een `--threshold`-percentage om te bepalen welke pixels als onderdeel van het logo tellen, en `--invert` voor wanneer je logo licht is op een donkere achtergrond. Als een omzetting eruitkomt als een klodder, is de drempelwaarde meestal de knop waaraan je moet draaien.

### Woorden in plaats van een logo

`omarchy ascii` tekent tekst in Delta Corps Priest 1, het FIGlet-lettertype waarin het Omarchy-woordmerk zelf is getekend, zodat een schermbeveiliging iets kan zeggen in plaats van een afbeelding te tonen:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Het neemt de tekst als argumenten, of leest die uit een pipe als er geen zijn opgegeven. Het lettertype heeft alleen letters en spaties, geen cijfers of leestekens, dus al het andere wordt weggelaten, en het commando vertelt je welke tekens het heeft laten vallen.
