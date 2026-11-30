# Teckensnitt

Omarchy använder JetBrainsMono Nerd Font som både terminal- och systemteckensnitt som standard, förutom vid en installation för Kinas fastland (regionen `cn`), som börjar med Maple Mono CN (se nedan).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kan ändra detta via menyn _Appearance > Font_ i Omarchy-menyn (`Super + Space`). Det ställer in monospace-teckensnittet överallt: i terminalen, i panelen och i allt annat som ber om det.

Du kan installera andra populära programmeringsteckensnitt via _Install > Style > Font_ i Omarchy-menyn: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka och Maple Mono CN finns alla ett klick bort, i sina Nerd Font-versioner så att glyferna i panelen och terminalen fortsätter att fungera. Att installera ett byter också hela systemet till det, och du kan byta tillbaka när som helst under _Appearance > Font_.

## Kinesiska, japanska och koreanska

Kinesiska, japanska och koreanska delar många tecken men ritar vissa av dem på olika sätt, så samma tecken ser rätt ut för en läsare och främmande ut för en annan. Att välja ett av dessa språk under _Setup > Region > Language_, eller dess inmatningsmetod, ställer in de matchande formerna. För att välja dem själv, kör `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) eller `hk` (Hong Kong) i en terminal; `omarchy font cjk default` går tillbaka till systemets val, som är japanska former. Text som en webbsida eller ett dokument markerar med sitt eget språk, och hela skrivbordet medan det är på ett av dessa språk, behåller det språkets former.

För en terminal som visar kinesiska ritar Maple Mono CN Han-tecken själv, vart och ett exakt två celler brett, i samma stil som dess latinska bokstäver och ikoner. En installation för Kinas fastland börjar med det. Eftersom det ritar Han själv, i Kinas fastlands former, når forminställningen ovan, och det språk som en sida eller ett dokument taggar sin text med, endast reservteckensnitten: varhelst Maple Mono är monospace-teckensnittet ritas Han i monospace-text på dess sätt.
