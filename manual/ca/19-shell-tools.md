# Eines de l'intèrpret d'ordres

A més de les eines estàndard de Linux, Omarchy també inclou un munt d'eines de l'intèrpret d'ordres millorades. Aquestes són les principals.

## fzf

[fzf](https://junegunn.github.io/fzf/) et ofereix cerca difusa de fitxers mitjançant l'àlies `ff`. Vés a qualsevol directori, escriu `ff`, i podràs trobar de manera difusa qualsevol fitxer d'aquell arbre, mentre veus una vista prèvia dels fitxers que vas acotant a la part dreta.

Pots fer servir `Ctrl + R` per utilitzar fzf per cercar de manera difusa dins del teu historial d'ordres.

Neovim té integrat el mateix tipus de cercador difús de fitxers amb `Space Space`.

Pots trobar el manual complet mitjançant `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) és un substitut de cd. Recorda els directoris on has estat, de manera que hi pots saltar més fàcilment la propera vegada. Posem que fas `cd ~/.config/omarchy` una vegada. La propera vegada, pots fer simplement `cd omarchy` (o fins i tot només `cd oma`), i Zoxide t'hi portarà directament.

Pots trobar el manual complet mitjançant `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) cerca el contingut dels fitxers fent servir `rg <pattern> <path>`, com ara `rg Controller app/` per trobar totes les mencions de `Controller` al directori app.

Neovim també fa servir aquesta eina quan escrius `Space S G`.

Pots trobar el manual complet mitjançant `man rg`.

## eza

[eza](https://eza.rocks/) és un substitut de ls. Et dóna llistats de directoris amb més informació, color i icones. Per defecte, eza té l'àlies ls. També pots fer servir `lt` per obtenir un llistat amb dos nivells de profunditat d'anidament. `lsa` et dóna un llistat que inclou els fitxers ocults. I `lta` un llistat anidat amb fitxers ocults.

Pots trobar el manual complet mitjançant `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) és un substitut de `find` més fàcil de fer servir. Fes servir `fd person.rb` per trobar un fitxer anomenat `person.rb` dins de l'arbre actual. `fd person.rb /` cercarà a tot el sistema de fitxers. `fd person.rb / -H` cerca a tot el sistema de fitxers, incloent-hi els directoris ocults.

Pots trobar el manual complet mitjançant `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) és `cat` amb ressaltat de sintaxi, números de línia i paginació. Executa `bat somefile.rb` i veuràs per què costa tornar enrere. També treballa per a tu discretament en altres llocs: és el que dóna color a les teves pàgines man, i el que renderitza les vistes prèvies a `ff`.

Pots trobar el manual complet mitjançant `man bat`.

## tldr

[tldr](https://tldr.sh/) és l'antídot contra les pàgines man que comencen amb tres pantalles d'història abans de mostrar-te un sol exemple. `tldr tar` et dóna el grapat d'invocacions que realment volies.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) descarrega vídeo de YouTube i de centenars d'altres llocs. `yt-dlp <url>` descarrega la millor qualitat disponible al directori actual.

Pots trobar el manual complet mitjançant `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilita la gestió d'experiments de programació amb directoris amb marca de data. Tots els experiments viuen a `~/Work/tries` i hi pots accedir mitjançant `try`.

Omarchy no afegeix automàticament el directori `bin/` d'un projecte a `PATH`. Executa les eines locals de confiança del projecte amb una ruta relativa explícita, com ara `bin/rails` o `./bin/dev`.
