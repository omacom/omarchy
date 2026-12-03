# Lettertypen

Omarchy gebruikt standaard JetBrainsMono Nerd Font als zowel terminal- als systeemlettertype, behalve bij een installatie in Vereenvoudigd Chinees, die begint met Maple Mono CN (zie hieronder).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Je kunt dit wijzigen via het menu _Appearance > Font_ in het Omarchy-menu (`Super + Space`). Daarmee stel je het monospace-lettertype overal in: de terminal, de balk en alles wat er verder om vraagt.

Je kunt andere populaire programmeerlettertypen installeren via _Install > Style > Font_ in het Omarchy-menu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka en Maple Mono CN zijn allemaal één klik verwijderd, in hun Nerd Font-versies, zodat de glyphs in de balk en terminal blijven werken. Eén daarvan installeren schakelt ook het hele systeem ernaar over, en je kunt op elk moment terugschakelen onder _Appearance > Font_.

## Chinees, Japans en Koreaans

Chinees, Japans en Koreaans delen veel tekens, maar tekenen sommige daarvan anders, zodat hetzelfde teken er voor de ene lezer goed en voor de andere vreemd uitziet. Een van deze talen kiezen onder _Setup > Region > Language_, of de bijbehorende invoermethode, stelt de passende vormen in. Om ze zelf te kiezen, voer je `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) of `hk` (Hong Kong) uit in een terminal; met `omarchy font cjk default` ga je terug naar de keuze van het systeem, wat de Japanse vormen zijn. Tekst die een webpagina of document met een eigen taal markeert, en het hele bureaublad zolang het in een van deze talen staat, behouden de vormen van die taal.

Voor een terminal die Chinees weergeeft, tekent Maple Mono CN Han-tekens zelf, elk precies twee cellen breed, in dezelfde stijl als zijn Latijnse letters en pictogrammen. Omarchy dat in Vereenvoudigd Chinees is geïnstalleerd, begint ermee; later van taal wisselen verandert het lettertype niet. Omdat het Han zelf tekent, in de vormen van het Chinese vasteland, bereiken de bovenstaande instelling voor vormen en de taal waarmee een pagina of document zijn tekst tagt alleen de fallback-lettertypen: overal waar Maple Mono het monospace-lettertype is, wordt Han in monospace-tekst op zijn manier getekend.
