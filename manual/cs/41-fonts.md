# Písma

Omarchy používá pro všechno jeden monospace font: terminál, horní lištu i cokoli dalšího, co nějaký potřebuje. Ve výchozím nastavení je to JetBrainsMono Nerd Font, kromě instalace ve zjednodušené čínštině, která začíná s Maple Mono CN (viz níže).

![Neovim zobrazující kód v Ruby v JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Změníte ho v nabídce Omarchy v části _Appearance > Font_ (`Super + Space`).

Na seznamu jsou i další oblíbené programátorské fonty: Cascadia Mono (jako CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (jako BitstromWera), Iosevka a Maple Mono CN. Vyberete-li takový, který ještě nemáte, Omarchy ho před přepnutím stáhne. Dodávají se ve svých verzích Nerd Font, které přidávají glyfy ikon, na které horní lišta a terminál spoléhají.

## Čínština, japonština a korejština

Čínština, japonština a korejština sdílejí mnoho znaků, některé z nich ale kreslí jinak, takže stejný znak může jednomu čtenáři připadat správný a jinému cizí. Výběr jednoho z těchto jazyků v části _Setup > Region > Language_, nebo jeho metody zadávání, za vás nastaví odpovídající formy.

Chcete-li si je zvolit sami, spusťte v terminálu `omarchy font cjk` s jedním z těchto argumentů:

| Argument | Formy |
| --- | --- |
| `jp` | Japonské |
| `kr` | Korejské |
| `sc` | Zjednodušená čínština |
| `tc` | Tradiční čínština (Tchaj-wan) |
| `hk` | Tradiční čínština (Hongkong) |
| `default` | Volba systému, tedy japonské formy |

Dvě věci si uchovávají vlastní formy, ať nastavíte cokoli: text, který webová stránka nebo dokument označí vlastním jazykem, a celé desktopové prostředí, dokud je jeho jazykem jeden z těchto tří.

Pro terminál, který zobrazuje čínštinu, použijte Maple Mono CN. Znaky Han kreslí sám, každý přesně na šířku dvou buněk, ve stejném stylu jako svá latinská písmena a ikony. Omarchy nainstalované ve zjednodušené čínštině s ním začíná a pozdější změna jazyka font nezmění.

Maple Mono CN kreslí znaky Han vždy ve formách pevninské Číny. Takže všude, kde je vaším monospace fontem, vypadá monospace text ve znacích Han podle něj a nemění to ani výše uvedené nastavení forem, ani vlastní jazyková značka stránky. Ty ovlivňují jen ostatní fonty.
