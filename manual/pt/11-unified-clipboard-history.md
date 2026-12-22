# Área de transferência

O Omarchy dá-te um conjunto de teclas de atalho para a área de transferência que funcionam (quase) em todo o lado, incluindo no terminal, mais um histórico da área de transferência que guarda tanto texto como imagens.

| Tecla de atalho | Função |
| ------- | ----------- |
| `Super + A` | Selecionar tudo |
| `Super + C` | Copiar |
| `Super + X` | Cortar |
| `Super + V` | Colar |
| `Super + Ctrl + V` | Histórico da área de transferência |

Normalmente no Linux, precisas de `Ctrl + Shift + C/V` para copiar e colar no terminal e de `Ctrl + C/V` para fazeres o mesmo em todo o resto. Isso é difícil de interiorizar para quem não nasceu e foi criado no Linux! O mesmo acontece com a mudança de Super para Ctrl, se vieres do Mac. As teclas de atalho unificadas resolvem os dois problemas.

Usa `Super + A` e depois `Super + C` para copiares tudo num campo de texto com o foco ou noutra aplicação que suporte `Ctrl + A`. Num terminal, `Ctrl + A` move para o início da linha de comandos em vez de selecionar o texto.

_Nota que a maioria dos [agentes de programação](32-ai.md) vai usar `Ctrl + V` para colar imagens, mas `Super + V` para colar texto._

### Histórico da área de transferência

`Super + Ctrl + V` abre o histórico da área de transferência, que é fornecido pela shell do Omarchy e funciona tanto para texto como para imagens.

| Tecla | Função |
| --- | --- |
| `Return` | Colar a entrada diretamente na aplicação onde estavas |
| `Shift + Return` | Apenas copiá-la para a área de transferência |
| `Alt + Return` | Abri-la |
| `Delete` | Removê-la do histórico |
| `Shift + Delete` | Limpar todo o histórico |

![O histórico da área de transferência a listar cópias recentes com uma pré-visualização da selecionada](images/clipboard-history.webp)

Também podes pesquisar no histórico simplesmente começando a escrever:

![O histórico da área de transferência reduzido a uma entrada ao escrever "reminder"](images/clipboard-history-search.webp)
