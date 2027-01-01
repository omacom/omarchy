# Fonty

Omarchy používa jeden monospace font na všetko: na terminál, na hornú lištu a na čokoľvek ďalšie, čo si ho vyžiada. V predvolenom stave je to JetBrainsMono Nerd Font, okrem inštalácie v zjednodušenej čínštine, ktorá začína s Maple Mono CN (pozri nižšie).

![Neovim zobrazujúci kód v Ruby vo fonte JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Zmeníte ho v časti _Appearance > Font_ v menu Omarchy (`Super + Space`).

V zozname sú aj ďalšie obľúbené programátorské fonty: Cascadia Mono (ako CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (ako BitstromWera), Iosevka a Maple Mono CN. Vyberte si jeden, ktorý ešte nemáte, a Omarchy ho stiahne skôr, než naň prepne. Dodávajú sa vo svojich verziách Nerd Font, ktoré pridávajú glyfy ikon, na ktoré sa spolieha horná lišta aj terminál.

## Čínština, japončina a kórejčina

Čínština, japončina a kórejčina zdieľajú mnohé znaky, niektoré z nich však kreslia odlišne, takže ten istý znak vyzerá pre jedného čitateľa správne a pre druhého cudzo. Výber jedného z týchto jazykov v časti _Setup > Region > Language_ alebo jeho metódy vstupu nastaví zodpovedajúce formy za vás.

Ak si ich chcete vybrať sami, spustite v termináli `omarchy font cjk` s jedným z týchto argumentov:

| Argument | Formy |
| --- | --- |
| `jp` | Japonské |
| `kr` | Kórejské |
| `sc` | Zjednodušená čínština |
| `tc` | Tradičná čínština (Taiwan) |
| `hk` | Tradičná čínština (Hongkong) |
| `default` | Voľba systému, ktorou sú japonské formy |

Dve veci si zachovávajú svoje vlastné formy, nech nastavíte čokoľvek: text, ktorý webová stránka alebo dokument označí vlastným jazykom, a celé pracovné prostredie, pokiaľ je jeho jazykom jeden z týchto troch.

Pre terminál, ktorý zobrazuje čínštinu, použite Maple Mono CN. Znaky Han kreslí sám, každý presne na šírku dvoch buniek, v rovnakom štýle ako svoje latinské písmená a ikony. Omarchy nainštalované v zjednodušenej čínštine s ním začína a neskoršia zmena jazyka font nezmení.

Maple Mono CN kreslí znaky Han vždy vo formách pevninskej Číny. Takže všade, kde je vaším monospace fontom, vyzerá monospace text v Han podľa neho a nezmení to ani nastavenie foriem vyššie, ani vlastná jazyková značka stránky. Tie dosiahnu len na ostatné fonty.
