# Ferramentas de Shell

Além das ferramentas padrão do Linux, o Omarchy também vem com um monte de ferramentas de shell aprimoradas. Aqui estão as principais.

## fzf

[fzf](https://junegunn.github.io/fzf/) oferece busca difusa de arquivos pelo alias `ff`. Vá para qualquer diretório, digite `ff`, e você poderá encontrar qualquer arquivo naquela árvore por busca difusa, enquanto vê uma prévia dos arquivos que está filtrando no lado direito.

Você pode usar `Ctrl + R` para usar o fzf para fazer uma busca difusa no seu histórico de comandos.

O Neovim tem o mesmo tipo de buscador difuso de arquivos integrado em `Space Space`.

O manual completo pode ser encontrado via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) é um substituto para o cd. Ele lembra os diretórios em que você já esteve, para que você possa pular para eles com mais facilidade na próxima vez. Digamos que você faça `cd ~/.config/omarchy` uma vez. Na próxima vez, você pode simplesmente fazer `cd omarchy` (ou até apenas `cd oma`), e o Zoxide levará você diretamente para lá.

O manual completo pode ser encontrado via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) busca o conteúdo de arquivos usando `rg <pattern> <path>`, como `rg Controller app/` para encontrar todas as menções a `Controller` no diretório app.

Essa ferramenta também é usada pelo Neovim quando você digita `Space S G`.

O manual completo pode ser encontrado via `man rg`.

## eza

[eza](https://eza.rocks/) é um substituto para o ls. Ele oferece listagens de diretórios com mais informações, cores e ícones. Por padrão, o eza foi aliado como ls. Você também pode usar `lt` para obter uma listagem com dois níveis de aninhamento. `lsa` oferece uma listagem incluindo arquivos ocultos. E `lta`, uma listagem aninhada com arquivos ocultos.

O manual completo pode ser encontrado via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) é um substituto mais fácil de usar para o `find`. Use `fd person.rb` para encontrar um arquivo chamado `person.rb` na árvore atual. `fd person.rb /` vai buscar em todo o sistema de arquivos. `fd person.rb / -H` busca em todo o sistema de arquivos, incluindo diretórios ocultos.

O manual completo pode ser encontrado via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) é o `cat` com destaque de sintaxe, números de linha e paginação. Execute `bat somefile.rb` e você vai entender por que é difícil voltar atrás. Ele também está trabalhando discretamente para você em outros lugares: é o que dá cor às suas páginas man e o que renderiza as prévias no `ff`.

O manual completo pode ser encontrado via `man bat`.

## tldr

[tldr](https://tldr.sh/) é o antídoto para páginas man que abrem com três telas de história antes de mostrar um único exemplo. `tldr tar` oferece o punhado de invocações que você realmente queria.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) baixa vídeos do YouTube e de centenas de outros sites. `yt-dlp <url>` baixa a melhor qualidade disponível para o diretório atual.

O manual completo pode ser encontrado via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilita o gerenciamento de experimentos de programação com diretórios carimbados com a data. Todos os experimentos ficam em `~/Work/tries` e você pode acessá-los via `try`.

O Omarchy não adiciona o diretório `bin/` de um projeto ao `PATH` automaticamente. Execute ferramentas locais confiáveis do projeto com um caminho relativo explícito, como `bin/rails` ou `./bin/dev`.
