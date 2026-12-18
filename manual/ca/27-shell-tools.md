# Eines de la shell

A més de les eines estàndard de Linux, Omarchy també inclou un munt d'eines millorades per a la shell, la línia d'ordres on escrius al terminal. Aquestes són les principals.

| Tool | What it does |
| --- | --- |
| `ff` (fzf) | Cerca fitxers de manera difusa |
| `cd` (Zoxide) | Salta als directoris on ja has estat |
| `rg` (ripgrep) | Cerca el contingut dels fitxers |
| `ls` (eza) | Llista directoris |
| `fd` | Troba fitxers per nom |
| `bat` | Mostra un fitxer amb ressaltat de sintaxi |
| `tldr` | Exemples breus per a qualsevol ordre |
| `yt-dlp` | Baixa vídeo |
| `try` | Mantén en ordre els experiments de programació |

## fzf

[fzf](https://junegunn.github.io/fzf/) et ofereix la cerca difusa de fitxers mitjançant l'àlies `ff`. Vés a qualsevol directori, escriu `ff`, i podràs cercar de manera difusa fins a arribar a qualsevol fitxer d'aquell arbre, mentre veus a la dreta una vista prèvia dels fitxers que vas acotant.

Pots fer servir `Ctrl + R` per utilitzar fzf per cercar de manera difusa en el teu historial d'ordres.

Neovim té integrat el mateix tipus de cercador difús de fitxers amb `Space Space`.

Pots trobar el manual complet amb `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) és un substitut de cd. Recorda els directoris on has estat, perquè la propera vegada hi puguis saltar més fàcilment. Posem que fas `cd ~/.config/omarchy` una vegada. La propera vegada, pots fer simplement `cd omarchy` (o fins i tot només `cd oma`), i Zoxide et portarà directament allà.

Pots trobar el manual complet amb `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) cerca el contingut dels fitxers utilitzant `rg <pattern> <path>`, com ara `rg Controller app/` per trobar totes les mencions de `Controller` al directori app.

Aquesta eina també la fa servir Neovim quan escrius `Space S G`.

Pots trobar el manual complet amb `man rg`.

## eza

[eza](https://eza.rocks/) és un substitut de ls. Et dona llistats de directoris amb més informació, color i icones. Per defecte, s'ha creat un àlies d'eza com a ls. També pots fer servir `lt` per obtenir un llistat de dos nivells de profunditat d'anidament. `lsa` et dona un llistat que inclou els fitxers ocults. I `lta`, un llistat anidat amb fitxers ocults.

Pots trobar el manual complet amb `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) és un substitut de `find` més fàcil de fer servir. Utilitza `fd person.rb` per trobar un fitxer anomenat `person.rb` dins de l'arbre actual. `fd person.rb /` cercarà a tot el sistema de fitxers. `fd person.rb / -H` cerca a tot el sistema de fitxers, incloent-hi els directoris ocults.

Pots trobar el manual complet amb `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) és `cat` amb ressaltat de sintaxi, números de línia i paginació. Executa `bat somefile.rb` i veuràs per què costa tornar enrere. També treballa per a tu discretament en altres llocs: és el que dona color a les teves pàgines man (els manuals que obres amb `man`), i el que renderitza les vistes prèvies a `ff`.

Pots trobar el manual complet amb `man bat`.

## tldr

[tldr](https://tldr.sh/) és l'antídot contra les pàgines man que comencen amb tres pantalles d'història abans de mostrar-te un sol exemple. `tldr tar` et dona el grapat d'invocacions que realment volies.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) baixa vídeo de YouTube i de centenars d'altres llocs. `yt-dlp <url>` baixa la millor qualitat disponible al directori actual.

Pots trobar el manual complet amb `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilita la gestió d'experiments de programació amb directoris amb la data marcada. Tots els experiments viuen a `~/Work/tries` i hi pots accedir mitjançant `try`.

## Directoris bin del projecte

Omarchy no afegeix automàticament el directori `bin/` d'un projecte a `PATH`. Executa les eines locals de confiança del projecte amb un camí relatiu explícit, com ara `bin/rails` o `./bin/dev`.
