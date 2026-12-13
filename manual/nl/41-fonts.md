# Lettertypen

Omarchy gebruikt één monospace-lettertype voor alles: de terminal, de bovenbalk en alles wat er verder om een vraagt. Standaard is dat JetBrainsMono Nerd Font, behalve bij een installatie in Vereenvoudigd Chinees, die begint met Maple Mono CN (zie hieronder).

![Neovim met Ruby-code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Wijzig het onder _Appearance > Font_ in het Omarchy-menu (`Super + Space`).

Installeer andere populaire programmeerlettertypen via _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka en Maple Mono CN zijn allemaal één klik verwijderd. Ze komen in hun Nerd Font-versies, die de pictogramtekens toevoegen waarop de bovenbalk en de terminal vertrouwen. Als je er een installeert, schakelt ook het hele systeem ernaar over, en je kunt op elk moment terugschakelen onder _Appearance > Font_.

## Chinees, Japans en Koreaans

Chinees, Japans en Koreaans delen veel tekens, maar tekenen sommige ervan anders, zodat hetzelfde teken er voor de ene lezer correct uitziet en voor de andere vreemd. Als je een van deze talen kiest onder _Setup > Region > Language_, of de invoermethode ervan, worden de bijpassende vormen voor je ingesteld.

Om ze zelf te kiezen, voer je `omarchy font cjk` uit in een terminal met een van deze:

| Argument | Vormen |
| --- | --- |
| `jp` | Japans |
| `kr` | Koreaans |
| `sc` | Vereenvoudigd Chinees |
| `tc` | Traditioneel Chinees (Taiwan) |
| `hk` | Traditioneel Chinees (Hong Kong) |
| `default` | De keuze van het systeem, wat Japanse vormen zijn |

Twee dingen behouden hun eigen vormen, wat je ook instelt: tekst die een webpagina of document met zijn eigen taal markeert, en het hele bureaublad terwijl de taal ervan een van deze drie is.

Gebruik voor een terminal die Chinees weergeeft Maple Mono CN. Het tekent Han-tekens zelf, elk precies twee cellen breed, in dezelfde stijl als zijn Latijnse letters en pictogrammen. Omarchy dat in Vereenvoudigd Chinees is geïnstalleerd, begint ermee, en later van taal wisselen verandert het lettertype niet.

Maple Mono CN tekent Han-tekens altijd in de vormen van het vasteland van China. Dus overal waar het je monospace-lettertype is, ziet monospace Han-tekst er op zijn manier uit, en noch de bovenstaande instelling voor vormen, noch de eigen taalmarkering van een pagina verandert dat. Die bereiken alleen de andere lettertypen.
