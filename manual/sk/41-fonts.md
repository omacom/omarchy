# Písma

Omarchy používa na všetko jeden monospace font: terminál, horný panel aj čokoľvek ďalšie, čo si ho vyžiada. Hneď po inštalácii je to JetBrainsMono Nerd Font, s výnimkou inštalácie v zjednodušenej čínštine, ktorá začína s Maple Mono CN (pozri nižšie).

![Neovim zobrazujúci kód v Ruby v JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Zmeníte ho v časti _Appearance > Font_ v ponuke Omarchy (`Super + Space`).

Ďalšie populárne programátorské fonty si nainštalujete cez _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka a Maple Mono CN sú všetky na jedno kliknutie. Dodávajú sa vo svojich verziách Nerd Font, ktoré pridávajú ikonové glyfy, na ktoré sa spoliehajú horný panel a terminál. Nainštalovaním jedného z nich sa naň prepne aj celý systém a kedykoľvek sa môžete vrátiť späť v časti _Appearance > Font_.

## Čínština, japončina a kórejčina

Čínština, japončina a kórejčina zdieľajú mnoho znakov, niektoré z nich však kreslia odlišne, takže ten istý znak vyzerá pre jedného čitateľa správne a pre iného cudzo. Výberom jedného z týchto jazykov v časti _Setup > Region > Language_ alebo jeho metódy vstupu sa zodpovedajúce tvary nastavia za vás.

Ak si ich chcete vybrať sami, spustite v termináli `omarchy font cjk` s jedným z týchto argumentov:

| Argument | Tvary |
| --- | --- |
| `jp` | Japonské |
| `kr` | Kórejské |
| `sc` | Zjednodušená čínština |
| `tc` | Tradičná čínština (Taiwan) |
| `hk` | Tradičná čínština (Hongkong) |
| `default` | Voľba systému, ktorou sú japonské tvary |

Dve veci si zachovávajú vlastné tvary bez ohľadu na vaše nastavenie: text, ktorý webová stránka alebo dokument označí vlastným jazykom, a celé pracovné prostredie, kým je jeho jazykom jeden z týchto troch.

Pre terminál, ktorý zobrazuje čínštinu, použite Maple Mono CN. Znaky Han kreslí sám, každý s presnou šírkou dvoch buniek, v rovnakom štýle ako svoje latinské písmená a ikony. Omarchy nainštalované v zjednodušenej čínštine s ním začína a neskoršia zmena jazyka font nemení.

Maple Mono CN kreslí znaky Han vždy vo tvaroch pevninskej Číny. Takže všade tam, kde je vaším monospace fontom, vyzerá monospace text Han po jeho, a nezmení to ani vyššie uvedené nastavenie tvarov, ani vlastná jazyková značka stránky. Tie ovplyvňujú iba ostatné fonty.
