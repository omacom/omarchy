# Písma

Omarchy používa na všetko jedno písmo s pevnou šírkou: terminál, hornú lištu a čokoľvek iné, čo si také písmo pýta. Hneď po inštalácii je to JetBrainsMono Nerd Font, s výnimkou inštalácie v zjednodušenej čínštine, ktorá začína s Maple Mono CN (pozri nižšie).

![Neovim zobrazujúci kód v Ruby v písme JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Zmeníte ho v ponuke Omarchy v časti _Vzhľad > Písmo_ (`Super + Space`).

Ďalšie obľúbené programátorské písma nainštalujete cez _Vzhľad > Písmo > Inštalovať_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN máte všetky na jedno kliknutie. Dodávajú sa vo svojich verziách Nerd Font, ktoré pridávajú glyfy ikon, na ktoré sa spolieha horná lišta aj terminál. Nainštalovaním jedného z nich sa naň prepne celý systém a kedykoľvek sa môžete vrátiť späť v časti _Vzhľad > Písmo_.

## Čínština, japončina a kórejčina

Čínština, japončina a kórejčina zdieľajú mnohé znaky, ale niektoré z nich kreslia odlišne, takže ten istý znak vyzerá pre jedného čitateľa správne a pre druhého cudzo. Výberom jedného z týchto jazykov v časti _Nastavenie > Región > Jazyk_ alebo jeho metódy vstupu sa vám nastavia zodpovedajúce tvary.

Ak si ich chcete vybrať sami, spustite v termináli `omarchy font cjk` s jedným z týchto argumentov:

| Argument | Tvary |
| --- | --- |
| `jp` | Japonské |
| `kr` | Kórejské |
| `sc` | Zjednodušená čínština |
| `tc` | Tradičná čínština (Taiwan) |
| `hk` | Tradičná čínština (Hongkong) |
| `default` | Voľba systému, ktorou sú japonské tvary |

Dve veci si zachovávajú vlastné tvary bez ohľadu na to, čo nastavíte: text, ktorý webová stránka alebo dokument označí vlastným jazykom, a celé pracovné prostredie, kým je jeho jazykom jeden z týchto troch.

Pre terminál, ktorý zobrazuje čínštinu, použite Maple Mono CN. Znaky Han kreslí samo, každý presne na šírku dvoch buniek, v rovnakom štýle ako svoje latinské písmená a ikony. Omarchy nainštalované v zjednodušenej čínštine s ním začína a neskoršia zmena jazyka písmo nezmení.

Maple Mono CN kreslí znaky Han vždy v tvaroch pevninskej Číny. Takže všade, kde je vaším písmom s pevnou šírkou, vyzerá text Han s pevnou šírkou po jeho a nezmení to ani nastavenie tvarov vyššie, ani vlastná jazyková značka stránky. Tie ovplyvňujú len ostatné písma.
