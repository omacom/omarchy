# Písma

Omarchy používá ve výchozím nastavení JetBrainsMono Nerd Font jako terminálové i systémové písmo, s výjimkou instalace ve zjednodušené čínštině, která začíná s Maple Mono CN (viz níže).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

To můžete změnit prostřednictvím nabídky _Appearance > Font_ v nabídce Omarchy (`Super + Space`). Tím se nastaví písmo s pevnou šířkou všude: v terminálu, v liště a ve všem ostatním, co o něj požádá.

Další oblíbená programovací písma můžete nainstalovat prostřednictvím _Install > Style > Font_ v nabídce Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN jsou všechna na jedno kliknutí, ve svých verzích Nerd Font, takže glyfy v liště a terminálu dál fungují. Instalace některého z nich také přepne celý systém na toto písmo a kdykoli se můžete přepnout zpět v nabídce _Appearance > Font_.

## Čínština, japonština a korejština

Čínština, japonština a korejština sdílejí mnoho znaků, ale některé z nich kreslí odlišně, takže stejný znak vypadá pro jednoho čtenáře správně a pro jiného cize. Výběr některého z těchto jazyků v _Setup > Region > Language_ nebo jeho metody zadávání nastaví odpovídající formy. Chcete-li si je vybrat sami, spusťte v terminálu `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tchaj-wan) nebo `hk` (Hongkong); `omarchy font cjk default` se vrátí k volbě systému, kterou jsou japonské formy. Text, který webová stránka nebo dokument označuje svým vlastním jazykem, a celé desktopové prostředí, když je v některém z těchto jazyků, si zachovává formy daného jazyka.

Pro terminál, který zobrazuje čínštinu, kreslí Maple Mono CN znaky Han samo, každý přesně na šířku dvou buněk, ve stejném stylu jako svá latinková písmena a ikony. Omarchy nainstalované ve zjednodušené čínštině s ním začíná; pozdější přepnutí jazyka písmo nezmění. Protože Han kreslí samo, a to ve formách pevninské Číny, výše uvedené nastavení forem a jazyk, kterým stránka nebo dokument svůj text označuje, dosáhnou pouze na záložní písma: všude, kde je Maple Mono písmem s pevnou šířkou, se Han v textu s pevnou šířkou kreslí jeho způsobem.
