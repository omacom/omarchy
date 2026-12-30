# Typsnitt

Omarchy använder ett enda monospace-typsnitt till allt: terminalen, den övre panelen och allt annat som efterfrågar ett sådant. Från start är det JetBrainsMono Nerd Font, förutom vid en installation på förenklad kinesiska, som börjar med Maple Mono CN (se nedan).

![Neovim som visar Ruby-kod i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Du ändrar det under _Utseende > Typsnitt_ i Omarchy-menyn (`Super + Space`).

Installera andra populära programmeringstypsnitt via _Utseende > Typsnitt > Installera_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka och Maple Mono CN är alla ett klick bort. De kommer i sina Nerd Font-versioner, som lägger till de ikonglyfer som den övre panelen och terminalen är beroende av. Att installera ett byter också hela systemet till det, och du kan byta tillbaka när som helst under _Utseende > Typsnitt_.

## Kinesiska, japanska och koreanska

Kinesiska, japanska och koreanska delar många tecken men ritar vissa av dem olika, så samma tecken ser rätt ut för en läsare och främmande ut för en annan. När du väljer ett av dessa språk under _Inställningar > Region > Språk_, eller dess inmatningsmetod, ställs de matchande formerna in åt dig.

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

För en terminal som visar kinesiska ska du använda Maple Mono CN. Det ritar Han-tecken själv, vart och ett exakt två celler brett, i samma stil som dess latinska bokstäver och ikoner. Omarchy som installeras på förenklad kinesiska börjar med det, och att byta språk senare ändrar inte typsnittet.

Maple Mono CN ritar alltid Han-tecken i Fastlandskinas former. Så överallt där det är ditt monospace-typsnitt ser Han-text med monospace ut på dess sätt, och varken forminställningen ovan eller en sidas egen språketikett ändrar på det. De påverkar bara de andra typsnitten.
