# Área de transferência

O Omarchy oferece um único conjunto de teclas de atalho para a área de transferência que funciona (quase) em todos os lugares, incluindo o terminal, além de um histórico da área de transferência que guarda tanto texto quanto imagens.

| Tecla de atalho | Função |
| ------- | ----------- |
| `Super + A` | Selecionar tudo |
| `Super + C` | Copiar |
| `Super + X` | Recortar |
| `Super + V` | Colar |
| `Super + Ctrl + V` | Histórico da área de transferência |

Normalmente no Linux, você precisa de `Ctrl + Shift + C/V` para copiar e colar no terminal e de `Ctrl + C/V` para fazer isso em todos os outros lugares. Isso é difícil de acostumar para quem não nasceu e foi criado no Linux! O mesmo vale para a troca de Super para Ctrl, se você está vindo do Mac. As teclas de atalho unificadas resolvem os dois problemas.

Use `Super + A` e depois `Super + C` para copiar tudo em um campo de texto focado ou em outro aplicativo que suporte `Ctrl + A`. Em um terminal, `Ctrl + A` move para o início da linha de comando em vez de selecionar seu texto.

_Observe que a maioria dos [agentes de programação](32-ai.md) usará `Ctrl + V` para colar imagens, mas `Super + V` para colar texto._

### Histórico da área de transferência

`Super + Ctrl + V` abre o histórico da área de transferência, que é fornecido pelo shell do Omarchy e funciona tanto para texto quanto para imagens.

| Tecla | Função |
| --- | --- |
| `Return` | Cola a entrada diretamente no aplicativo em que você estava |
| `Shift + Return` | Apenas copia para a área de transferência |
| `Alt + Return` | Abre a entrada |
| `Delete` | Remove a entrada do histórico |
| `Shift + Delete` | Limpa todo o histórico |

![O histórico da área de transferência listando cópias recentes com uma prévia da entrada selecionada](images/clipboard-history.webp)

Você também pode pesquisar no histórico apenas começando a digitar:

![O histórico da área de transferência reduzido a uma entrada ao digitar "reminder"](images/clipboard-history-search.webp)
