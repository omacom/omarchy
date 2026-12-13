# Ferramentas da Shell

Para além das ferramentas padrão do Linux, o Omarchy também inclui um conjunto de ferramentas melhoradas para a shell, a linha de comandos onde escreve no terminal. Aqui estão as principais.

| Ferramenta | O que faz |
| --- | --- |
| `ff` (fzf) | Procurar ficheiros de forma difusa |
| `cd` (Zoxide) | Saltar para diretórios onde já esteve |
| `rg` (ripgrep) | Pesquisar o conteúdo de ficheiros |
| `ls` (eza) | Listar diretórios |
| `fd` | Encontrar ficheiros pelo nome |
| `bat` | Mostrar um ficheiro com realce de sintaxe |
| `tldr` | Exemplos curtos para qualquer comando |
| `yt-dlp` | Transferir vídeo |
| `try` | Manter as experiências de programação organizadas |

## fzf

O [fzf](https://junegunn.github.io/fzf/) oferece-lhe a pesquisa difusa de ficheiros através do alias `ff`. Vá a qualquer diretório, escreva `ff` e vai conseguir ir encontrando qualquer ficheiro nessa árvore de forma difusa, enquanto vê uma pré-visualização dos ficheiros que está a reduzir no lado direito.

Pode usar `Ctrl + R` para usar o fzf para pesquisar de forma difusa no seu histórico de comandos.

O Neovim tem o mesmo tipo de localizador difuso de ficheiros incorporado em `Space Space`.

O manual completo pode ser consultado através de `man fzf`.

## Zoxide

O [Zoxide](https://github.com/ajeetdsouza/zoxide) é um substituto do cd. Lembra-se dos diretórios onde já esteve, para poder saltar mais facilmente para eles da próxima vez. Imagine que faz `cd ~/.config/omarchy` uma vez. Da próxima vez, pode simplesmente fazer `cd omarchy` (ou mesmo apenas `cd oma`), e o Zoxide leva-o diretamente até lá.

O manual completo pode ser consultado através de `man zoxide`.

## ripgrep

O [ripgrep](https://github.com/BurntSushi/ripgrep) pesquisa o conteúdo de ficheiros utilizando `rg <pattern> <path>`, como `rg Controller app/` para encontrar todas as menções a `Controller` no diretório app.

Esta ferramenta também é utilizada pelo Neovim quando escreve `Space S G`.

O manual completo pode ser consultado através de `man rg`.

## eza

O [eza](https://eza.rocks/) é um substituto do ls. Oferece-lhe listagens de diretórios com mais informação, cor e ícones. Por predefinição, o eza foi definido como alias de ls. Também pode usar `lt` para obter uma listagem de dois níveis de aninhamento. O `lsa` oferece-lhe uma listagem que inclui ficheiros ocultos. E o `lta` uma listagem aninhada com ficheiros ocultos.

O manual completo pode ser consultado através de `man eza`.

## fd

O [fd](https://github.com/sharkdp/fd) é um substituto do `find` mais fácil de utilizar. Use `fd person.rb` para encontrar um ficheiro chamado `person.rb` dentro da árvore atual. `fd person.rb /` vai pesquisar todo o sistema de ficheiros. `fd person.rb / -H` pesquisa todo o sistema de ficheiros, incluindo diretórios ocultos.

O manual completo pode ser consultado através de `man fd`.

## bat

O [bat](https://github.com/sharkdp/bat) é o `cat` com realce de sintaxe, números de linha e paginação. Execute `bat somefile.rb` e vai perceber porque é difícil voltar atrás. Também está a trabalhar discretamente para si noutros locais: é o que dá cor às suas páginas man (os manuais que abre com `man`) e o que apresenta as pré-visualizações em `ff`.

O manual completo pode ser consultado através de `man bat`.

## tldr

O [tldr](https://tldr.sh/) é o antídoto para as páginas man que abrem com três ecrãs de história antes de lhe mostrarem um único exemplo. `tldr tar` dá-lhe o punhado de invocações que realmente queria.

## yt-dlp

O [yt-dlp](https://github.com/yt-dlp/yt-dlp) transfere vídeo do YouTube e de centenas de outros sites. `yt-dlp <url>` obtém a melhor qualidade disponível para o diretório atual.

O manual completo pode ser consultado através de `man yt-dlp`.

## try

O [try](https://github.com/tobi/try) facilita a gestão de experiências de programação com diretórios com registo de data. Todas as experiências vivem em `~/Work/tries` e pode aceder-lhes através de `try`.

## Diretórios bin de projetos

O Omarchy não adiciona automaticamente o diretório `bin/` de um projeto ao `PATH`. Execute ferramentas locais de projetos de confiança com um caminho relativo explícito, como `bin/rails` ou `./bin/dev`.
