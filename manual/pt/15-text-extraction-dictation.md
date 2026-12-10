# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: extraí-lo de qualquer coisa no ecrã, ou falá-lo.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, irá então converter rapidamente essa seleção em texto e colocá-lo na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada quando o soltar. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados três backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos eles. Escolha um através de _Setup > Defaults > Dictation_ no menu do Omarchy. Ao selecionar um backend, este é instalado se necessário e passa a ser o predefinido para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | O predefinido em instalações novas, a utilizar processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. É mantido atualizado pelo `omarchy update` |
| [Voxtype](https://voxtype.io/) | Executa-se na sua máquina. Carrega um modelo base em inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Executa-se na sua máquina. Transfere o seu modelo de voz durante a configuração e executa-se como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- `Right Alt` também inicia o ditado quando é utilizado em conjunto com outro modificador, por isso utilize `Left Alt` para teclas de atalho que precisem de Alt.
- Nos esquemas de teclado em que `Right Alt` é AltGr, incluindo quando esse esquema é um para o qual alterna, mantenha-o premido sozinho durante um momento para ditar. AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Ao selecionar o Superwhisper, o seu próprio atalho de manter premido é desativado e o seu atalho de alternância é definido para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper requer pelo menos uma tecla de atalho de gravação própria, e a sua tecla de atalho de cancelamento continua disponível. Não é necessária qualquer configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar o predefinido, pode ainda ter `F9` para premir para falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também utiliza `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações de ditado antigas em _Setup > Keyboard > Keybindings_.

Para as suas próprias teclas de atalho e scripts, utilize `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Podem ser integrados backends adicionais sem alterar o Omarchy:

- Disponibilize um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um estado diferente de zero em caso de falha. `stop` tem de ter sucesso quando o fornecedor está inativo ou indisponível.
- Disponibilize `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` lança-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes de backend utilizam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada no menu Defaults através de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
