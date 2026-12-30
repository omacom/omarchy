# Písma

Omarchy používá pro všechno jedno neproporcionální písmo: terminál, horní lištu i cokoli dalšího, co nějaké potřebuje. Ve výchozím nastavení je to JetBrainsMono Nerd Font, s výjimkou instalace ve zjednodušené čínštině, která začíná s Maple Mono CN (viz níže).

![Neovim zobrazující kód v Ruby v písmu JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Změňte ho v nabídce Omarchy v části _Vzhled > Písmo_ (`Super + Space`).

Další oblíbená programátorská písma nainstalujete přes _Vzhled > Písmo > Instalovat_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN jsou všechna na jedno kliknutí. Dodávají se ve svých verzích Nerd Font, které přidávají glyfy ikon, na které horní lišta a terminál spoléhají. Nainstalování jednoho z nich na ně také přepne celý systém a kdykoli se můžete přepnout zpět v části _Vzhled > Písmo_.

## Čínština, japonština a korejština

Čínština, japonština a korejština sdílejí mnoho znaků, ale některé z nich kreslí odlišně, takže stejný znak vypadá pro jednoho čtenáře správně a pro jiného cize. Výběr jednoho z těchto jazyků v části _Nastavení > Oblast > Jazyk_ nebo jeho metody zadávání nastaví odpovídající tvary za vás.

Chcete-li si je zvolit sami, spusťte v terminálu `omarchy font cjk` s jedním z těchto argumentů:

| Argument | Tvary |
| --- | --- |
| `jp` | Japonské |
| `kr` | Korejské |
| `sc` | Zjednodušená čínština |
| `tc` | Tradiční čínština (Tchaj-wan) |
| `hk` | Tradiční čínština (Hongkong) |
| `default` | Volba systému, kterou jsou japonské tvary |

Dvě věci si zachovávají vlastní tvary, ať nastavíte cokoli: text, který webová stránka nebo dokument označí vlastním jazykem, a celá plocha, pokud je jejím jazykem jeden z těchto tří.

Pro terminál, který zobrazuje čínštinu, použijte Maple Mono CN. Sám kreslí znaky Han, každý přesně dvě buňky široký, ve stejném stylu jako svá latinská písmena a ikony. Omarchy nainstalované ve zjednodušené čínštině s ním začíná a pozdější přepnutí jazyka písmo nezmění.

Maple Mono CN vždy kreslí znaky Han ve tvarech pevninské Číny. Takže kdekoli je vaším neproporcionálním písmem, neproporcionální text ve znacích Han vypadá po jeho, a nezmění to ani výše uvedené nastavení tvarů, ani vlastní jazyková značka stránky. Ty se projeví jen u ostatních písem.
