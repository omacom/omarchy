# Apvalka rīki

Papildus standarta Linux rīkiem Omarchy nāk komplektā arī ar virkni uzlabotu apvalka rīku. Šie ir svarīgākie.

## fzf

[fzf](https://junegunn.github.io/fzf/) ļauj izplūduši meklēt failus ar `ff` aizstājvārdu. Dodies uz jebkuru direktoriju, ieraksti `ff`, un varēsi izplūduši atrast jebkuru failu šajā kokā, labajā pusē redzot to failu priekšskatījumu, pie kuriem sašaurini atlasi.

Vari izmantot `Ctrl + R`, lai ar fzf izplūduši meklētu savā komandu vēsturē.

Neovim ir tāds pats izplūdušais failu meklētājs, iebūvēts uz `Space Space`.

Pilnu rokasgrāmatu var atrast ar `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ir cd aizstājējs. Tas atceras direktorijus, kuros esi bijis, lai nākamreiz varētu uz tiem vieglāk pāriet. Pieņemsim, ka vienreiz izpildi `cd ~/.config/omarchy`. Nākamreiz vari vienkārši izpildīt `cd omarchy` (vai pat tikai `cd oma`), un Zoxide tevi aizvedīs tieši turp.

Pilnu rokasgrāmatu var atrast ar `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) meklē failu saturā, izmantojot `rg <pattern> <path>`, piemēram, `rg Controller app/`, lai atrastu visas `Controller` pieminēšanas reizes direktorijā app.

Šo rīku izmanto arī Neovim, kad ieraksti `Space S G`.

Pilnu rokasgrāmatu var atrast ar `man rg`.

## eza

[eza](https://eza.rocks/) ir ls aizstājējs. Tas sniedz direktoriju sarakstus ar vairāk informācijas, krāsām un ikonām. Pēc noklusējuma eza ir aizstājvārda veidā iestatīts kā ls. Vari izmantot arī `lt`, lai iegūtu sarakstu divu līmeņu ligzdojuma dziļumā. `lsa` sniedz sarakstu, ieskaitot slēptos failus. Un `lta` ligzdotu sarakstu ar slēptajiem failiem.

Pilnu rokasgrāmatu var atrast ar `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ir vieglāk lietojams `find` aizstājējs. Izmanto `fd person.rb`, lai atrastu failu ar nosaukumu `person.rb` pašreizējā kokā. `fd person.rb /` meklēs visā failu sistēmā. `fd person.rb / -H` meklē visā failu sistēmā, ieskaitot slēptos direktorijus.

Pilnu rokasgrāmatu var atrast ar `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ir `cat` ar sintakses izcelšanu, rindu numuriem un lapošanu. Palaid `bat somefile.rb`, un sapratīsi, kāpēc ir grūti atgriezties. Tas nemanāmi dara darbu tavā vietā arī citur: tas ir tas, kas iekrāso tavas man lapas un kas attēlo priekšskatījumus `ff`.

Pilnu rokasgrāmatu var atrast ar `man bat`.

## tldr

[tldr](https://tldr.sh/) ir pretinde man lapām, kas sākas ar trīs ekrāniem vēstures, pirms parāda kaut vienu piemēru. `tldr tar` sniedz tās nedaudzās izsaukšanas komandas, kuras patiesībā vēlējies.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) lejupielādē video no YouTube un simtiem citu vietņu. `yt-dlp <url>` iegūst labāko pieejamo kvalitāti pašreizējā direktorijā.

Pilnu rokasgrāmatu var atrast ar `man yt-dlp`.

## try

[try](https://github.com/tobi/try) ļauj viegli pārvaldīt programmēšanas eksperimentus ar datuma zīmogu direktorijiem. Visi eksperimenti dzīvo `~/Work/tries`, un tiem var piekļūt ar `try`.

Omarchy automātiski nepievieno projekta `bin/` direktoriju `PATH`. Palaid uzticamus projekta lokālos rīkus ar skaidru relatīvu ceļu, piemēram, `bin/rails` vai `./bin/dev`.
