# Typsnitt

Omarchy använder JetBrainsMono Nerd Font som både terminal- och systemtypsnitt som standard, förutom vid en installation på förenklad kinesiska, som börjar med Maple Mono CN (se nedan).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kan ändra det via menyn _Utseende > Typsnitt_ i Omarchy-menyn (`Super + Space`). Det ställer in monospace-typsnittet överallt: i terminalen, i panelen och i allt annat som efterfrågar det.

Du kan installera andra populära programmeringstypsnitt via _Installera > Stil > Typsnitt_ i Omarchy-menyn: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka och Maple Mono CN finns alla ett klick bort, i sina Nerd Font-versioner så att glyferna i panelen och terminalen fortsätter att fungera. Att installera ett av dem växlar också hela systemet till det, och du kan växla tillbaka när som helst under _Utseende > Typsnitt_.

## Kinesiska, japanska och koreanska

Kinesiska, japanska och koreanska delar många tecken men ritar en del av dem på olika sätt, så samma tecken ser rätt ut för en läsare och främmande ut för en annan. Att välja ett av dessa språk under _Konfiguration > Region > Språk_, eller dess inmatningsmetod, ställer in de matchande formerna. För att välja dem själv kör du `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) eller `hk` (Hongkong) i en terminal; `omarchy font cjk default` går tillbaka till systemets val, vilket är japanska former. Text som en webbsida eller ett dokument markerar med sitt eget språk, och hela skrivbordet medan det är på ett av dessa språk, behåller det språkets former.

För en terminal som visar kinesiska ritar Maple Mono CN själv Han-tecken, vart och ett exakt två celler brett, i samma stil som dess latinska bokstäver och ikoner. Omarchy som installerats på förenklad kinesiska börjar med det; att byta språk senare ändrar inte typsnittet. Eftersom det ritar Han själv, i Fastlandskinas former, når forminställningen ovan, och språket som en sida eller ett dokument taggar sin text med, bara reservtypsnitten: överallt där Maple Mono är monospace-typsnittet ritas Han i monospace-text på dess sätt.
