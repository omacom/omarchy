# Typsnitt

Omarchy använder ett enda monospace-typsnitt till allt: terminalen, den övre panelen och allt annat som ber om ett. Direkt från start är det JetBrainsMono Nerd Font, utom på en installation på förenklad kinesiska, som börjar med Maple Mono CN (se nedan).

![Neovim som visar Ruby-kod i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ändra det under _Utseende > Typsnitt_ i Omarchy-menyn (`Super + Space`).

Listan innehåller också andra populära programmeringstypsnitt: Cascadia Mono (som CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (som BitstromWera), Iosevka och Maple Mono CN. Välj ett som du inte har ännu, så laddar Omarchy ner det innan det byter till det. De kommer i sina Nerd Font-versioner, som lägger till de ikonglyfer som den övre panelen och terminalen är beroende av.

## Kinesiska, japanska och koreanska

Kinesiska, japanska och koreanska delar många tecken men ritar en del av dem olika, så samma tecken ser rätt ut för en läsare och främmande ut för en annan. När du väljer ett av dessa språk under _Konfiguration > Region > Språk_, eller dess inmatningsmetod, ställs de matchande formerna in åt dig.

Om du vill välja dem själv kör du `omarchy font cjk` i en terminal med ett av dessa:

| Argument | Former |
| --- | --- |
| `jp` | Japanska |
| `kr` | Koreanska |
| `sc` | Förenklad kinesiska |
| `tc` | Traditionell kinesiska (Taiwan) |
| `hk` | Traditionell kinesiska (Hongkong) |
| `default` | Systemets val, vilket är japanska former |

Två saker behåller sina egna former oavsett vad du ställer in: text som en webbsida eller ett dokument markerar med sitt eget språk, och hela skrivbordet medan dess språk är ett av dessa tre.

För en terminal som visar kinesiska använder du Maple Mono CN. Det ritar Han-tecken självt, varje tecken exakt två celler brett, i samma stil som dess latinska bokstäver och ikoner. Omarchy som installerats på förenklad kinesiska börjar med det, och att byta språk senare ändrar inte typsnittet.

Maple Mono CN ritar alltid Han-tecken i Fastlandskinas former. Så var det än är ditt monospace-typsnitt ser monospace-text med Han-tecken ut på dess sätt, och varken inställningen för former ovan eller en sidas egen språketikett ändrar det. De gäller bara de andra typsnitten.
