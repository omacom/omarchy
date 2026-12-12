# Typsnitt

Omarchy använder ett enda monospace-typsnitt för allt: terminalen, toppfältet och allt annat som ber om ett. Direkt från start är det JetBrainsMono Nerd Font, utom på en installation på förenklad kinesiska, som börjar med Maple Mono CN (se nedan).

![Neovim som visar Ruby-kod i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ändra det under _Appearance > Font_ i Omarchy-menyn (`Super + Space`).

Installera andra populära programmeringstypsnitt via _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka och Maple Mono CN finns alla ett klick bort. De kommer i sina Nerd Font-versioner, som lägger till ikonglyferna som toppfältet och terminalen förlitar sig på. Att installera ett byter också hela systemet till det, och du kan byta tillbaka när som helst under _Appearance > Font_.

## Kinesiska, japanska och koreanska

Kinesiska, japanska och koreanska delar många tecken men ritar vissa av dem olika, så samma tecken ser rätt ut för en läsare och främmande för en annan. Att välja ett av dessa språk under _Setup > Region > Language_, eller dess inmatningsmetod, ställer in de matchande formerna åt dig.

För att välja dem själv kör du `omarchy font cjk` i en terminal med ett av dessa:

| Argument | Former |
| --- | --- |
| `jp` | Japanska |
| `kr` | Koreanska |
| `sc` | Förenklad kinesiska |
| `tc` | Traditionell kinesiska (Taiwan) |
| `hk` | Traditionell kinesiska (Hongkong) |
| `default` | Systemets val, vilket är japanska former |

Två saker behåller sina egna former oavsett vad du ställer in: text som en webbsida eller ett dokument markerar med sitt eget språk, och hela skrivbordet medan dess språk är ett av dessa tre.

För en terminal som visar kinesiska använder du Maple Mono CN. Det ritar Han-tecken själv, vart och ett exakt två celler brett, i samma stil som dess latinska bokstäver och ikoner. Omarchy installerat på förenklad kinesiska börjar med det, och att byta språk senare ändrar inte typsnittet.

Maple Mono CN ritar alltid Han-tecken i Fastlandskinas former. Så var det än är ditt monospace-typsnitt ser monospace-text med Han-tecken ut på dess sätt, och varken forminställningen ovan eller en sidas egen språketikett ändrar det. De når bara de andra typsnitten.
