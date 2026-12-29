# Branding

Pauseskærmen og Om-skærmen viser begge Omarchy-logoet, tegnet med teksttegn. Du kan erstatte det med dit firmalogo, din egen kunst eller et par ord. Begge dele ændres under _Appearance > Branding_ i Omarchy-menuen (`Super + Space`).

### Pauseskærm

Skift pauseskærmens logo under _Appearance > Branding > Screensaver_. Det er et ASCII-logo, så du kan redigere teksten direkte, men du kan også give den et png- eller svg-billede, og så konverterer Omarchy det til ASCII. Det ser ret fedt ud.

![Pauseskærmen, der animerer Omarchy-logoet med teksttegn](images/branding-screensaver.webp)

Der er tre punkter i den menu:

- **Edit Text** åbner `~/.config/omarchy/branding/screensaver.txt` i din editor. Skriv eller indsæt, hvad du har lyst til: ASCII-kunst, dit navn, et grimt ord. Gem og luk, så starter pauseskærmen med det samme, så du kan se det.
- **Set From Image** åbner en filvælger til en png eller svg, konverterer den til ASCII og viser dig resultatet. Logoer med en tydelig silhuet fungerer langt bedre end fotos.
- **Restore Default** sætter Omarchy-logoet tilbage.

### Om-skærm

De samme tre muligheder findes under _Appearance > Branding > About_ til den _About_-skærm, du får fra Omarchy-menuen, og de fungerer på præcis samme måde. Filen er `~/.config/omarchy/branding/about.txt`, og Om-vinduet dukker op efter hver ændring. Om-kunsten konverteres til en mindre størrelse end pauseskærmens, da den skal passe i et vindue i stedet for at fylde hele din skærm.

Mens vinduet er åbent, fejer et bånd af skarpt hvidt lys hen over kunsten med få sekunders mellemrum. Din egen kunst får det også, så længe hvert tegn i den er én kolonne bredt, hvilket alt, hvad _Set From Image_ laver, er. Kunst bygget af emoji eller tegn med dobbelt bredde står stille, og det gør skærmen også, hvis du beholder din egen fastfetch-konfiguration. Det er med vilje, ikke en fejl.

![Om-skærmen med Omarchy-logoet ved siden af oplysninger om hardware og software](images/branding-about.webp)

### Konvertér selv billeder

Begge _Set From Image_-muligheder kalder bare `omarchy transcode ascii`, som du kan køre direkte, hvis du vil have kontrol over konverteringen:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Den tager `--width` og `--height` i terminalkolonner og -rækker, en `--mode` på enten `braille` (standarden og meget finere) eller `block`, en `--threshold`-procentdel til at afgøre, hvilke pixel der tæller som en del af logoet, og `--invert`, når dit logo er lyst på en mørk baggrund. Hvis en konvertering ender som en klat, er det som regel threshold, du skal skrue på.

### Ord i stedet for et logo

`omarchy ascii` tegner tekst i Delta Corps Priest 1, den FIGlet-font, som selve Omarchy-ordmærket er tegnet i, så en pauseskærm kan sige noget i stedet for at vise et billede:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Den tager teksten som argumenter eller læser den fra en pipe, når den ikke får nogen. Fonten har kun bogstaver og mellemrum, ingen tal eller tegnsætning, så alt andet udelades, og kommandoen fortæller dig, hvilke tegn den har droppet.
