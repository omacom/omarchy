# Písma

Omarchy ve výchozím nastavení používá JetBrainsMono Nerd Font jako písmo terminálu i systému, s výjimkou instalace pro pevninskou Čínu (oblast `cn`), která začíná s Maple Mono CN (viz níže).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Změnit to můžete přes nabídku _Vzhled > Písmo_ v nabídce Omarchy (`Super + Space`). Tím se neproporcionální písmo nastaví všude: v terminálu, na liště a ve všem ostatním, co si o něj řekne.

Další oblíbená programátorská písma můžete nainstalovat přes _Instalovat > Styl > Písmo_ v nabídce Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN jsou všechna na jedno kliknutí, ve svých verzích Nerd Font, takže glyfy na liště a v terminálu dál fungují. Nainstalování jednoho z nich na něj také přepne celý systém a kdykoli se můžete přepnout zpět v nabídce _Vzhled > Písmo_.

## Čínština, japonština a korejština

Čínština, japonština a korejština sdílejí mnoho znaků, ale některé z nich kreslí odlišně, takže tentýž znak připadá jednomu čtenáři správný a jinému cizí. Výběr jednoho z těchto jazyků v nabídce _Nastavení > Oblast > Jazyk_, nebo jeho metody zadávání, nastaví odpovídající podoby. Chcete-li si je zvolit sami, spusťte v terminálu `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tchaj-wan) nebo `hk` (Hongkong); `omarchy font cjk default` se vrátí k volbě systému, kterou jsou japonské podoby. Text, který webová stránka nebo dokument označí svým vlastním jazykem, a celá plocha, dokud je v jednom z těchto jazyků, si zachovává podoby daného jazyka.

Pro terminál, který zobrazuje čínštinu, kreslí Maple Mono CN znaky Han samo, každý o šířce přesně dvou buněk, ve stejném stylu jako jeho latinková písmena a ikony. Instalace pro pevninskou Čínu s ním začíná. Protože kreslí Han samo, v podobách pevninské Číny, dostanou se výše uvedené nastavení podob a jazyk, kterým stránka nebo dokument svůj text označí, jen k záložním písmům: všude, kde je neproporcionálním písmem Maple Mono, se Han v neproporcionálním textu kreslí jeho způsobem.
