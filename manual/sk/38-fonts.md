# Písma

Omarchy štandardne používa JetBrainsMono Nerd Font ako písmo terminálu aj systému, okrem inštalácie pre pevninskú Čínu (región `cn`), ktorá začína s Maple Mono CN (pozri nižšie).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Zmeniť to môžete cez ponuku _Vzhľad > Písmo_ v ponuke Omarchy (`Super + Space`). Tým nastavíte monospace písmo všade: v termináli, na lište a všade inde, kde sa používa.

Cez _Inštalovať > Štýl > Písmo_ v ponuke Omarchy si môžete nainštalovať ďalšie populárne programátorské písma: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN sú všetky na jedno kliknutie, vo verziách Nerd Font, takže glyfy na lište a v termináli budú fungovať aj naďalej. Nainštalovaním jedného z nich sa naň prepne aj celý systém a kedykoľvek sa môžete vrátiť späť v ponuke _Vzhľad > Písmo_.

## Čínština, japončina a kórejčina

Čínština, japončina a kórejčina zdieľajú veľa znakov, ale niektoré z nich kreslia odlišne, takže ten istý znak vyzerá pre jedného čitateľa správne a pre druhého cudzo. Výber jedného z týchto jazykov v ponuke _Nastavenie > Región > Jazyk_ alebo jeho metódy vstupu nastaví zodpovedajúce tvary. Ak si ich chcete vybrať sami, spustite v termináli `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) alebo `hk` (Hong Kong); príkaz `omarchy font cjk default` sa vráti k voľbe systému, ktorou sú japonské tvary. Text, ktorý webová stránka alebo dokument označí vlastným jazykom, a celé pracovné prostredie, kým je v jednom z týchto jazykov, si zachová tvary daného jazyka.

Pre terminál, ktorý zobrazuje čínštinu, kreslí Maple Mono CN znaky Han samo, každý presne na šírku dvoch buniek, v rovnakom štýle ako jeho latinské písmená a ikony. Inštalácia pre pevninskú Čínu s ním začína. Keďže znaky Han kreslí samo, vo tvaroch pevninskej Číny, nastavenie tvarov vyššie a jazyk, ktorým stránka alebo dokument označí svoj text, ovplyvňujú len záložné písma: všade, kde je Maple Mono monospace písmom, sa znaky Han v monospace texte kreslia jeho spôsobom.
