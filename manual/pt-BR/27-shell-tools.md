# Ferramentas do Shell

Além das ferramentas padrão do Linux, o Omarchy também traz um monte de ferramentas aprimoradas para o shell, a linha de comando em que você digita no terminal. Aqui estão as principais.

| Ferramenta | O que faz |
| --- | --- |
| `ff` (fzf) | Encontrar arquivos com busca fuzzy |
| `cd` (Zoxide) | Pular para diretórios em que você já esteve |
| `rg` (ripgrep) | Pesquisar o conteúdo de arquivos |
| `ls` (eza) | Listar diretórios |
| `fd` | Encontrar arquivos pelo nome |
| `bat` | Mostrar um arquivo com destaque de sintaxe |
| `tldr` | Exemplos curtos para qualquer comando |
| `yt-dlp` | Baixar vídeo |
| `try` | Manter experimentos de programação em ordem |

## fzf

[fzf](https://junegunn.github.io/fzf/) oferece busca fuzzy de arquivos pelo alias `ff`. Vá para qualquer diretório, digite `ff`, e você poderá encontrar qualquer arquivo naquela árvore com busca fuzzy, enquanto vê uma prévia dos arquivos que está filtrando no lado direito.

Você pode usar `Ctrl + R` para usar o fzf e buscar com busca fuzzy no seu histórico de comandos.

O Neovim tem o mesmo tipo de buscador fuzzy de arquivos embutido em `Space Space`.

O manual completo pode ser encontrado com `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) é um substituto para o cd. Ele lembra os diretórios em que você já esteve, para você poder pular para eles com mais facilidade na próxima vez. Digamos que você faça `cd ~/.config/omarchy` uma vez. Na próxima, basta fazer `cd omarchy` (ou até só `cd oma`), e o Zoxide vai levá-lo direto para lá.

O manual completo pode ser encontrado com `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) pesquisa o conteúdo de arquivos usando `rg <pattern> <path>`, como `rg Controller app/` para encontrar todas as menções a `Controller` no diretório app.

Essa ferramenta também é usada pelo Neovim quando você digita `Space S G`.

O manual completo pode ser encontrado com `man rg`.

## eza

[eza](https://eza.rocks/) é um substituto para o ls. Ele oferece listagens de diretórios com mais informações, cores e ícones. Por padrão, o eza recebeu o alias de ls. Você também pode usar `lt` para obter uma listagem com dois níveis de profundidade. `lsa` oferece uma listagem incluindo arquivos ocultos. E `lta`, uma listagem aninhada com arquivos ocultos.

O manual completo pode ser encontrado com `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) é um substituto mais fácil de usar para o `find`. Use `fd person.rb` para encontrar um arquivo chamado `person.rb` na árvore atual. `fd person.rb /` vai pesquisar em todo o sistema de arquivos. `fd person.rb / -H` pesquisa em todo o sistema de arquivos, incluindo diretórios ocultos.

O manual completo pode ser encontrado com `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) é o `cat` com destaque de sintaxe, números de linha e paginação. Execute `bat somefile.rb` e você vai entender por que é difícil voltar atrás. Ele também trabalha discretamente para você em outros lugares: é ele que colore suas man pages (os manuais que você abre com `man`) e que renderiza as prévias no `ff`.

O manual completo pode ser encontrado com `man bat`.

## tldr

[tldr](https://tldr.sh/) é o antídoto para man pages que começam com três telas de história antes de mostrar um único exemplo. `tldr tar` oferece o punhado de invocações que você realmente queria.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) baixa vídeo do YouTube e de centenas de outros sites. `yt-dlp <url>` pega a melhor qualidade disponível e salva no diretório atual.

O manual completo pode ser encontrado com `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilita o gerenciamento de experimentos de programação com diretórios marcados com data. Todos os experimentos ficam em `~/Work/tries` e você pode acessá-los com `try`.

## Diretórios bin de projetos

O Omarchy não adiciona automaticamente o diretório `bin/` de um projeto ao `PATH`. Execute ferramentas locais confiáveis do projeto com um caminho relativo explícito, como `bin/rails` ou `./bin/dev`.
