# Čaulas rīki

Papildus standarta Linux rīkiem Omarchy komplektā ir arī vesels bars uzlabotu rīku čaulai — komandrindai, kurā tu raksti terminālī. Lūk, svarīgākie no tiem.

| Rīks | Ko tas dara |
| --- | --- |
| `ff` (fzf) | Meklēt failus pēc aptuvenas atbilstības |
| `cd` (Zoxide) | Pārlēkt uz direktorijiem, kuros jau esi bijis |
| `rg` (ripgrep) | Meklēt failu saturā |
| `ls` (eza) | Rādīt direktoriju saturu |
| `fd` | Atrast failus pēc nosaukuma |
| `bat` | Rādīt failu ar sintakses izcelšanu |
| `tldr` | Īsi piemēri jebkurai komandai |
| `yt-dlp` | Lejupielādēt video |
| `try` | Sakārtoti glabāt programmēšanas eksperimentus |

## fzf

[fzf](https://junegunn.github.io/fzf/) sniedz iespēju meklēt failus pēc aptuvenas atbilstības, izmantojot `ff` aizstājvārdu. Dodies uz jebkuru direktoriju, ieraksti `ff`, un varēsi pēc aptuvenas atbilstības atrast ceļu uz jebkuru failu šajā kokā, vienlaikus labajā pusē redzot to failu priekšskatījumu, uz kuriem sašaurini meklēšanu.

Ar `Ctrl + R` vari izmantot fzf, lai pēc aptuvenas atbilstības meklētu savā komandu vēsturē.

Neovim ir tāds pats aptuvenās atbilstības failu meklētājs, iebūvēts uz `Space Space`.

Pilnu rokasgrāmatu var atrast ar `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ir cd aizstājējs. Tas atceras direktorijus, kuros esi bijis, lai nākamreiz varētu uz tiem vieglāk pārlēkt. Pieņemsim, ka vienreiz izpildi `cd ~/.config/omarchy`. Nākamreiz vari vienkārši izpildīt `cd omarchy` (vai pat tikai `cd oma`), un Zoxide tevi aizvedīs tieši tur.

Pilnu rokasgrāmatu var atrast ar `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) meklē failu saturā, izmantojot `rg <pattern> <path>`, piemēram, `rg Controller app/`, lai atrastu visas `Controller` pieminēšanas direktorijā app.

Šo rīku izmanto arī Neovim, kad ieraksti `Space S G`.

Pilnu rokasgrāmatu var atrast ar `man rg`.

## eza

[eza](https://eza.rocks/) ir ls aizstājējs. Tas sniedz direktoriju sarakstus ar vairāk informācijas, krāsām un ikonām. Pēc noklusējuma eza ir piešķirts aizstājvārds ls. Vari izmantot arī `lt`, lai iegūtu sarakstu divu līmeņu ligzdošanas dziļumā. `lsa` sniedz sarakstu, ieskaitot slēptos failus. Un `lta` — ligzdotu sarakstu ar slēptajiem failiem.

Pilnu rokasgrāmatu var atrast ar `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ir vieglāk lietojams `find` aizstājējs. Izmanto `fd person.rb`, lai pašreizējā kokā atrastu failu ar nosaukumu `person.rb`. `fd person.rb /` meklēs visā failu sistēmā. `fd person.rb / -H` meklē visā failu sistēmā, ieskaitot slēptos direktorijus.

Pilnu rokasgrāmatu var atrast ar `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ir `cat` ar sintakses izcelšanu, rindu numuriem un lappušu skatu. Palaid `bat somefile.rb`, un sapratīsi, kāpēc ir grūti atgriezties. Tas klusi dara darbu tavā labā arī citur: tas iekrāso tavas man lapas (rokasgrāmatas, ko atver ar `man`) un atveido priekšskatījumus `ff`.

Pilnu rokasgrāmatu var atrast ar `man bat`.

## tldr

[tldr](https://tldr.sh/) ir pretinde man lapām, kas sākas ar trim ekrāniem vēstures, pirms parāda kaut vienu piemēru. `tldr tar` sniedz tās dažas izsaukšanas, kuras tev patiesībā vajadzēja.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) lejupielādē video no YouTube un simtiem citu vietņu. `yt-dlp <url>` pašreizējā direktorijā ievieto labāko pieejamo kvalitāti.

Pilnu rokasgrāmatu var atrast ar `man yt-dlp`.

## try

[try](https://github.com/tobi/try) ļauj viegli pārvaldīt programmēšanas eksperimentus ar datumiem apzīmogotos direktorijos. Visi eksperimenti glabājas `~/Work/tries`, un tiem vari piekļūt ar `try`.

## Projektu bin direktoriji

Omarchy automātiski nepievieno projekta `bin/` direktoriju `PATH`. Palaid uzticamus projektam lokālus rīkus ar skaidru relatīvu ceļu, piemēram, `bin/rails` vai `./bin/dev`.
