# Písma

Omarchy používá pro všechno jedno písmo s pevnou šířkou: pro terminál, horní lištu i cokoli dalšího, co nějaké potřebuje. Ve výchozím stavu je to JetBrainsMono Nerd Font, s výjimkou instalace ve zjednodušené čínštině, která začíná s Maple Mono CN (viz níže).

![Neovim zobrazující kód v Ruby v písmu JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Změníte ho v nabídce Omarchy (`Super + Space`) v části _Vzhled > Písmo_.

Další oblíbená programátorská písma nainstalujete přes _Instalace > Styl > Písmo_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN jsou všechna na jedno kliknutí. Dodávají se ve verzích Nerd Font, které přidávají glyfy ikon, na které horní lišta a terminál spoléhají. Instalace jednoho z nich na něj také přepne celý systém a kdykoli se můžete přepnout zpět v části _Vzhled > Písmo_.

## Čínština, japonština a korejština

Čínština, japonština a korejština sdílejí mnoho znaků, některé z nich ale kreslí odlišně, takže stejný znak připadá jednomu čtenáři správný a jinému cizí. Výběr jednoho z těchto jazyků v části _Nastavení > Region > Jazyk_, nebo jeho metody zadávání, nastaví odpovídající tvary za vás.

Chcete-li si je zvolit sami, spusťte v terminálu `omarchy font cjk` s jedním z těchto argumentů:

| Argument | Tvary |
| --- | --- |
| `jp` | Japonské |
| `kr` | Korejské |
| `sc` | Zjednodušená čínština |
| `tc` | Tradiční čínština (Tchaj-wan) |
| `hk` | Tradiční čínština (Hongkong) |
| `default` | Výběr systému, tedy japonské tvary |

Dvě věci si zachovávají vlastní tvary, ať nastavíte cokoli: text, který webová stránka nebo dokument označí vlastním jazykem, a celé desktopové prostředí, dokud je jeho jazykem jeden z těchto tří.

Pro terminál, který zobrazuje čínštinu, použijte Maple Mono CN. Samo kreslí znaky Han, každý široký přesně dvě buňky, ve stejném stylu jako svá latinková písmena a ikony. Omarchy nainstalované ve zjednodušené čínštině s ním začíná a pozdější přepnutí jazyka písmo nezmění.

Maple Mono CN kreslí znaky Han vždy ve tvarech pevninské Číny. Takže kdekoli je vaším písmem s pevnou šířkou, vypadá text se znaky Han v písmu s pevnou šířkou po jeho způsobu a nezmění to ani nastavení tvarů výše, ani vlastní jazyková značka stránky. Ty dosáhnou jen na ostatní písma.
