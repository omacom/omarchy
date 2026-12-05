# Ferramentas da Shell

Além das ferramentas padrão do Linux, o Omarchy também inclui uma série de ferramentas da shell melhoradas. Eis as principais.

## fzf

O [fzf](https://junegunn.github.io/fzf/) oferece-lhe pesquisa difusa de ficheiros através do alias `ff`. Vá a qualquer diretório, escreva `ff` e poderá encontrar qualquer ficheiro nessa árvore através de pesquisa difusa, enquanto vê uma pré-visualização dos ficheiros que está a filtrar no lado direito.

Pode usar `Ctrl + R` para usar o fzf para pesquisar de forma difusa no seu histórico de comandos.

O Neovim tem o mesmo tipo de localizador difuso de ficheiros incorporado em `Space Space`.

Pode consultar o manual completo através de `man fzf`.

## Zoxide

O [Zoxide](https://github.com/ajeetdsouza/zoxide) é um substituto do cd. Memoriza os diretórios onde já esteve, para poder saltar mais facilmente para eles da próxima vez. Imagine que faz `cd ~/.config/omarchy` uma vez. Da próxima vez, pode simplesmente fazer `cd omarchy` (ou mesmo apenas `cd oma`) e o Zoxide leva-o diretamente até lá.

Pode consultar o manual completo através de `man zoxide`.

## ripgrep

O [ripgrep](https://github.com/BurntSushi/ripgrep) pesquisa o conteúdo dos ficheiros através de `rg <pattern> <path>`, como `rg Controller app/` para encontrar todas as menções a `Controller` no diretório app.

Esta ferramenta também é usada pelo Neovim quando escreve `Space S G`.

Pode consultar o manual completo através de `man rg`.

## eza

O [eza](https://eza.rocks/) é um substituto do ls. Oferece-lhe listagens de diretórios com mais informação, cor e ícones. Por predefinição, o eza tem ls como alias. Também pode usar `lt` para obter uma listagem com dois níveis de profundidade. `lsa` oferece-lhe uma listagem que inclui ficheiros ocultos. E `lta` uma listagem aninhada com ficheiros ocultos.

Pode consultar o manual completo através de `man eza`.

## fd

O [fd](https://github.com/sharkdp/fd) é um substituto do `find` mais fácil de usar. Use `fd person.rb` para encontrar um ficheiro chamado `person.rb` na árvore atual. `fd person.rb /` pesquisará todo o sistema de ficheiros. `fd person.rb / -H` pesquisa todo o sistema de ficheiros, incluindo diretórios ocultos.

Pode consultar o manual completo através de `man fd`.

## bat

O [bat](https://github.com/sharkdp/bat) é o `cat` com realce de sintaxe, números de linha e paginação. Execute `bat somefile.rb` e perceberá por que razão é difícil voltar atrás. Também está discretamente a trabalhar para si noutros locais: é o que dá cor às suas páginas man e o que apresenta as pré-visualizações em `ff`.

Pode consultar o manual completo através de `man bat`.

## tldr

O [tldr](https://tldr.sh/) é o antídoto para páginas man que abrem com três ecrãs de história antes de lhe mostrarem um único exemplo. `tldr tar` dá-lhe o punhado de invocações que realmente queria.

## yt-dlp

O [yt-dlp](https://github.com/yt-dlp/yt-dlp) descarrega vídeo do YouTube e de centenas de outros sites. `yt-dlp <url>` obtém a melhor qualidade disponível para o diretório atual.

Pode consultar o manual completo através de `man yt-dlp`.

## try

O [try](https://github.com/tobi/try) facilita a gestão de experiências de programação com diretórios marcados com a data. Todas as experiências vivem em `~/Work/tries` e pode aceder-lhes através de `try`.

O Omarchy não adiciona automaticamente o diretório `bin/` de um projeto a `PATH`. Execute ferramentas locais de um projeto em que confia com um caminho relativo explícito, como `bin/rails` ou `./bin/dev`.
