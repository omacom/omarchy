# Lettertypen

Omarchy gebruikt één monospace-lettertype voor alles: de terminal, de bovenbalk en alles wat er verder om een vraagt. Standaard is dat JetBrainsMono Nerd Font, behalve bij een installatie in Vereenvoudigd Chinees, die begint met Maple Mono CN (zie hieronder).

![Neovim met Ruby-code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Wijzig het onder _Uiterlijk > Lettertype_ in het Omarchy-menu (`Super + Space`).

De lijst bevat ook andere populaire programmeerlettertypen: Cascadia Mono (als CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (als BitstromWera), Iosevka en Maple Mono CN. Kies er een die je nog niet hebt, en Omarchy downloadt het voordat het ernaar overschakelt. Ze zijn er in hun Nerd Font-versies, die de pictogramglyphen toevoegen waar de bovenbalk en terminal op vertrouwen.

## Chinees, Japans en Koreaans

Chinees, Japans en Koreaans delen veel tekens, maar tekenen sommige ervan anders, dus hetzelfde teken ziet er voor de ene lezer goed uit en voor de andere vreemd. Als je een van deze talen kiest onder _Setup > Region > Language_, of de bijbehorende invoermethode, worden de bijpassende vormen voor je ingesteld.

Om ze zelf te kiezen, voer je `omarchy font cjk` uit in een terminal met een van deze opties:

| Argument | Vormen |
| --- | --- |
| `jp` | Japans |
| `kr` | Koreaans |
| `sc` | Vereenvoudigd Chinees |
| `tc` | Traditioneel Chinees (Taiwan) |
| `hk` | Traditioneel Chinees (Hongkong) |
| `default` | De keuze van het systeem, en dat zijn Japanse vormen |

Twee dingen behouden hun eigen vormen, wat je ook instelt: tekst die een webpagina of document met een eigen taal markeert, en het hele bureaublad zolang de taal ervan een van deze drie is.

Gebruik voor een terminal die Chinees weergeeft Maple Mono CN. Het tekent Han-tekens zelf, elk precies twee cellen breed, in dezelfde stijl als de Latijnse letters en pictogrammen. Omarchy die in Vereenvoudigd Chinees is geïnstalleerd, begint ermee, en later van taal wisselen verandert het lettertype niet.

Maple Mono CN tekent Han-tekens altijd in de vormen van het vasteland van China. Dus overal waar het je monospace-lettertype is, ziet monospace Han-tekst er op zijn manier uit, en noch de bovenstaande instelling voor vormen, noch de eigen taalmarkering van een pagina verandert dat. Die bereiken alleen de andere lettertypen.
