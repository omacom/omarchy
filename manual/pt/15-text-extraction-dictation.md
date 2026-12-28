# Extração de Texto & Ditado

Duas formas de obter texto sem o escrever: retirá-lo de qualquer coisa no ecrã ou dizê-lo em voz alta.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, converterá depois rapidamente essa seleção em texto e colocá-lo-á na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu Omarchy, com o resto das [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premida a tecla `Right Alt` e fale, e o texto ditado aparece na área de introdução focada quando a soltar. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos eles. Escolha um através de _Setup > Defaults > Dictation_ no menu Omarchy. Selecionar um backend instala-o, se for necessário, e torna-o a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas, com processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 420MB. Também retira os "um"s e os falsos arranques, apenas em inglês | Nada para configurar. Enquanto escuta, um ícone de microfone aparece na barra superior e um brilho segue a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo base em inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Transfere o seu modelo de voz durante a configuração e funciona como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- A `Right Alt` também inicia o ditado quando é usada em conjunto com outro modificador, por isso utilize a `Left Alt` para teclas de atalho que precisem de Alt.
- Em disposições de teclado em que a `Right Alt` é AltGr, incluindo quando essa disposição é uma para a qual alterna, mantenha-a premida sozinha por um momento para ditar. A AltGr premida em conjunto com outra tecla continua a escrever o seu caráter.
- Selecionar o Superwhisper desativa a sua própria tecla de atalho de manter premida e define a sua própria tecla de alternância para `Ctrl + Alt + Space`, mantendo-a separada das teclas de gravação do Omarchy. O Superwhisper requer pelo menos uma tecla de atalho de gravação própria, e a sua tecla de atalho de cancelamento continua disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, pode ainda ter `F9` para premir para falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também utiliza `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações de teclas antigas de ditado em _Setup > Keyboard > Keybindings_.

Para as suas próprias teclas de atalho e scripts, utilize `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável com o nome `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um estado diferente de zero em caso de falha. O `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` inicia-o. Configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends utilizam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada ao menu Defaults através de uma extensão do menu Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
