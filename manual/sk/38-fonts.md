# Písma

Omarchy predvolene používa JetBrainsMono Nerd Font ako písmo terminálu aj systému, okrem inštalácie v zjednodušenej čínštine, ktorá začína s Maple Mono CN (pozri nižšie).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Môžete to zmeniť cez menu _Vzhľad > Písmo_ v menu Omarchy (`Super + Space`). Tým sa nastaví monospace písmo všade: v termináli, na lište a vo všetkom ostatnom, čo ho požaduje.

Ďalšie obľúbené programátorské písma si môžete nainštalovať cez _Inštalovať > Štýl > Písmo_ v menu Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN sú všetky na jedno kliknutie, vo svojich verziách Nerd Font, takže glyfy na lište a v termináli budú fungovať ďalej. Nainštalovaním jedného z nich sa naň prepne aj celý systém a kedykoľvek sa môžete vrátiť späť v časti _Vzhľad > Písmo_.

## Čínština, japončina a kórejčina

Čínština, japončina a kórejčina zdieľajú mnoho znakov, ale niektoré z nich kreslia odlišne, takže ten istý znak vyzerá pre jedného čitateľa správne a pre druhého cudzo. Výber jedného z týchto jazykov v časti _Nastavenie > Región > Jazyk_ alebo jeho metódy vstupu nastaví zodpovedajúce tvary. Ak si ich chcete vybrať sami, spustite v termináli `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) alebo `hk` (Hong Kong); príkaz `omarchy font cjk default` sa vráti k voľbe systému, ktorou sú japonské tvary. Text, ktorý webová stránka alebo dokument označí vlastným jazykom, a celé pracovné prostredie, kým je v jednom z týchto jazykov, si zachová tvary daného jazyka.

Pre terminál, ktorý zobrazuje čínštinu, kreslí Maple Mono CN znaky Han samo, každý presne na šírku dvoch buniek, v rovnakom štýle ako jeho latinské písmená a ikony. Omarchy nainštalované v zjednodušenej čínštine s ním začína; neskoršia zmena jazyka písmo nezmení. Keďže znaky Han kreslí samo, a to vo tvaroch pevninskej Číny, nastavenie tvarov uvedené vyššie a jazyk, ktorým stránka alebo dokument označuje svoj text, sa dostanú iba k záložným písmam: všade, kde je Maple Mono monospace písmom, sa Han v monospace texte kreslí jeho spôsobom.
