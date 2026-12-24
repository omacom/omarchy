# Neovim

[Neovim](https://neovim.io/) é um editor de texto controlado por teclado que roda no terminal. Ele não é o editor padrão em instalações novas (esse é o [Plain](20-guis.md#plain)), mas vem instalado com uma configuração completa, o pacote `omarchy-nvim`, que foi cuidadosamente ajustado para mostrar o melhor do que é possível logo de cara. Sem você precisar escrever uma única linha de configuração! Ele é baseado no [LazyVim](https://www.lazyvim.org/), uma distribuição de plugins e configurações do Neovim. É incrível.

O Neovim é uma implementação moderna do [editor vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) criado por Bill Joy lá em 1976. É um editor modal em que o modo de inserção e o modo de comando são separados, e é meio que um superpoder quando você aprende nem que seja só uma parte do conjunto incrivelmente profundo de comandos por teclas. Mas a curva de aprendizado também é bem íngreme!

## Iniciando o Neovim

Normalmente, a maneira mais fácil de usar o Neovim é a partir do terminal, navegando até o diretório em que você quer trabalhar e digitando `n`. O `n` é o alias de `nvim`, que abre o diretório atual por padrão. Você pode abrir um único arquivo com `n myfile.txt`.

`Super + Shift + N` abre o seu editor padrão, que é o Plain em instalações novas. Escolha Neovim em _Setup > Defaults > Editor_ para que ele abra o Neovim em vez disso.

## Aprendendo vim

Se você é totalmente novo na edição no estilo vim, recomendo conferir a [série Vim As Your Editor, do ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) no YouTube. Isso vai te ensinar o básico. Só saiba que, diferente dos editores mainstream mais familiares, vai levar mais tempo para você atingir uma proficiência básica com o vim. Mas, quando você conseguir, a recompensa também é maior.

Se você quer aprender a linguagem básica do vim, eu escrevi sobre [a sintaxe em três partes](https://world.hey.com/dhh/wonderful-vi-a1d034d3) e como executar aqueles movimentos em combo incríveis!

O Neovim é basicamente infinitamente configurável. Se você realmente quer pirar, pode criar sua própria configuração do Neovim do zero. Tem um curso ótimo do [Typecraft sobre como configurar o Neovim do zero](https://www.youtube.com/watch?v=zHTeCSVAFNY). E [o ThePrimeagen também tem um](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Noções básicas do LazyVim

Não vou te ensinar vim nesta introdução curta, mas posso mostrar algumas noções básicas do LazyVim e como se virar.

Primeiro, o Neovim tem o conceito da tecla leader. Ela é basicamente a porta de entrada para todos os comandos. O LazyVim definiu ela como `Space`. Então é só pressionar, esperar um segundo, e você verá um monte de opções explicadas ali mesmo.

Aqui estão alguns comandos básicos que uso o tempo todo:

- `Space Space` - Encontrar qualquer arquivo no diretório atual com busca fuzzy.
- `Space S G` - Pesquisar em todos os arquivos usando grep, com uma pré-visualização.
- `Space E` - Mostrar/ocultar a árvore de arquivos.
- `Ctrl + W W` - Pular da árvore de arquivos para o editor e voltar.
- `Shift + H` - Mover para a esquerda entre as abas abertas (o vim as chama de buffers).
- `Shift + L` - Mover para a direita entre as abas abertas.
- `Space B D` - Fechar uma aba.
- `Space B O` - Fechar todas as outras abas, exceto a atual.
- `Space G G` - Abrir o LazyGit em um painel flutuante a partir do diretório atual.
- `Space U W` - Alternar a quebra suave de linhas.

Quando você estiver na árvore de arquivos (`Space E` para revelar, `Ctrl + W W` para pular até lá), pode adicionar um novo arquivo com `a` ou um novo diretório com `A`. Pressione `?` enquanto estiver na árvore para ver todos os comandos.

Você pode ver todos os comandos possíveis na [página de Keymaps do LazyVim](https://www.lazyvim.org/keymaps), e os comandos acima também estão na referência de [atalhos de teclado](10-hotkeys.md#neovim-w-lazyvim).

## Usando o Neovim para edições com sudo

Se você precisar editar arquivos que só podem ser alterados como administrador (root), execute `sudoedit /etc/sudoers.d/00-sudo-only-file`. Ele abre o seu editor padrão, então defina Neovim em _Setup > Defaults > Editor_ se você quiser ele lá com todos os seus plugins.
