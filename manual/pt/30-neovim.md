# Neovim

[Neovim](https://neovim.io/) é um editor de texto controlado por teclado que corre no terminal. Não é o editor predefinido nas instalações novas (esse é o [Plain](20-guis.md#plain)), mas vem instalado com uma configuração completa, o pacote `omarchy-nvim`, afinado com todo o carinho para mostrar o melhor do que é possível logo de início. Sem teres de escrever uma única linha de configuração! É construído sobre o [LazyVim](https://www.lazyvim.org/), uma distribuição de plugins e configurações para o Neovim. É fantástico.

O Neovim é uma implementação moderna do [editor vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) criado por Bill Joy já em 1976. É um editor modal em que o modo de inserção e o modo de comando estão separados, e é uma espécie de superpoder quando aprendes sequer um subconjunto do conjunto incrivelmente profundo de comandos de teclas. Mas também tem uma curva de aprendizagem considerável!

## Arrancar o Neovim

Normalmente, a forma mais fácil de usar o Neovim é a partir do terminal, navegando até ao diretório onde queres trabalhar e escrevendo `n`. O `n` é o alias de `nvim`, que abre o diretório atual por predefinição. Podes abrir um único ficheiro com `n myfile.txt`.

`Super + Shift + N` arranca o teu editor predefinido, que é o Plain nas instalações novas. Escolhe o Neovim em _Setup > Defaults > Editor_ para que arranque o Neovim em vez dele.

## Aprender vim

Se és completamente novo na edição ao estilo do vim, recomendo que vejas a [série Vim As Your Editor do ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) no YouTube. Isso vai ensinar-te o básico. Fica só a saber que, ao contrário dos editores mais familiares e convencionais, vais demorar mais tempo a ganhar uma proficiência básica com o vim. Mas quando lá chegares, a recompensa também é maior.

Se queres aprender a linguagem básica do vim, escrevi sobre [a sintaxe em três partes](https://world.hey.com/dhh/wonderful-vi-a1d034d3) e sobre como fazer aquelas combinações brutais!

O Neovim é basicamente infinitamente configurável. Se queres mesmo ir ao extremo, podes criar a tua própria configuração do Neovim de raiz. Há um excelente curso do [Typecraft sobre como configurar o Neovim de raiz](https://www.youtube.com/watch?v=zHTeCSVAFNY). E [o ThePrimeagen também tem um](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Noções básicas do LazyVim

Não vou ensinar-te vim nesta breve introdução, mas posso mostrar-te algumas noções básicas do LazyVim e como te orientares.

Primeiro, o Neovim tem a ideia da tecla leader. É basicamente a porta de entrada para todos os comandos. O LazyVim definiu-a como `Space`. Por isso, basta premires essa tecla, esperares um segundo, e vais ver uma série de opções explicadas no próprio ecrã.

Aqui estão alguns comandos básicos que uso a toda a hora:

- `Space Space` - Pesquisar de forma aproximada qualquer ficheiro no diretório atual.
- `Space S G` - Pesquisar em todos os ficheiros com grep e com pré-visualização.
- `Space E` - Mostrar ou ocultar a árvore de ficheiros.
- `Ctrl + W W` - Saltar da árvore de ficheiros para o editor e vice-versa.
- `Shift + H` - Mover para a esquerda entre os separadores abertos (o vim chama-lhes buffers).
- `Shift + L` - Mover para a direita entre os separadores abertos.
- `Space B D` - Fechar um separador.
- `Space B O` - Fechar todos os outros separadores exceto o atual.
- `Space G G` - Arrancar o LazyGit num painel flutuante a partir do diretório atual.
- `Space U W` - Alternar a quebra suave de linha.

Enquanto estás na árvore de ficheiros (`Space E` para a mostrar, `Ctrl + W W` para saltares para lá), podes adicionar um novo ficheiro com `a` ou um novo diretório com `A`. Prime `?` enquanto estás na árvore para veres todos os comandos.

Podes ver todos os comandos possíveis na [página de Keymaps do LazyVim](https://www.lazyvim.org/keymaps), e os de cima também estão na referência de [atalhos de teclado](10-hotkeys.md#neovim-w-lazyvim).

## Usar o Neovim para edições com sudo

Se precisares de editar ficheiros que só podes alterar como administrador (root), executa `sudoedit /etc/sudoers.d/00-sudo-only-file`. Isto abre o teu editor predefinido, por isso define o Neovim em _Setup > Defaults > Editor_ se o queres lá com todos os teus plugins.
