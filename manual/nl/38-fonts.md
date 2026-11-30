# Lettertypen

Omarchy gebruikt standaard JetBrainsMono Nerd Font als zowel het terminal- als het systeemlettertype, behalve bij een installatie voor het vasteland van China (de regio `cn`), die begint met Maple Mono CN (zie hieronder).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Je kunt dit wijzigen via het menu _Vormgeving > Lettertype_ in het Omarchy-menu (`Super + Space`). Dat stelt het monospace-lettertype overal in: de terminal, de balk en alles wat er verder om vraagt.

Je kunt andere populaire programmeerlettertypen installeren via _Installeren > Stijl > Lettertype_ in het Omarchy-menu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka en Maple Mono CN zijn allemaal één klik verwijderd, in hun Nerd Font-versies, zodat de glyphs in de balk en terminal blijven werken. Als je er een installeert, schakelt het hele systeem er ook naar over, en je kunt op elk moment terugschakelen via _Vormgeving > Lettertype_.

## Chinees, Japans en Koreaans

Chinees, Japans en Koreaans delen veel tekens, maar tekenen sommige ervan anders, zodat hetzelfde teken voor de ene lezer correct oogt en voor de andere vreemd. Als je een van deze talen kiest via _Instellingen > Regio > Taal_, of de bijbehorende invoermethode, worden de bijpassende vormen ingesteld. Om ze zelf te kiezen, voer je `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) of `hk` (Hong Kong) uit in een terminal; `omarchy font cjk default` keert terug naar de keuze van het systeem, wat de Japanse vormen zijn. Tekst die een webpagina of document met een eigen taal markeert, en het hele bureaublad zolang het in een van deze talen staat, behoudt de vormen van die taal.

Voor een terminal die Chinees weergeeft, tekent Maple Mono CN de Han-tekens zelf, elk precies twee cellen breed, in dezelfde stijl als zijn Latijnse letters en pictogrammen. Een installatie voor het vasteland van China begint ermee. Omdat het Han zelf tekent, in de vormen van het vasteland van China, bereiken de hierboven beschreven instelling voor de vormen, en de taal waarmee een pagina of document zijn tekst tagt, alleen de terugvallettertypen: overal waar Maple Mono het monospace-lettertype is, wordt Han in monospace-tekst op zijn manier getekend.
