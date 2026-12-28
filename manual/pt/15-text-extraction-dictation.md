# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: extraí-lo de qualquer coisa no ecrã, ou ditá-lo.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, converterá então rapidamente essa seleção em texto e colocá-lo-á na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada quando soltar. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos eles. Escolha um através de _Setup > Defaults > Dictation_ no menu do Omarchy. Ao selecionar um backend, este é instalado se for necessário e passa a ser a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas, com processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB no Intel Panther Lake, onde funciona na NPU. Também retira os "hum" e os falsos arranques | Nada para configurar. Enquanto está a ouvir, um ícone de microfone aparece na barra superior e um brilho segue a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo básico de inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Transfere o seu modelo de voz durante a configuração e funciona como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou executando `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas que deve saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando é utilizado em conjunto com outro modificador, por isso utilize o `Left Alt` para teclas de atalho que precisem de Alt.
- Em esquemas de teclado em que o `Right Alt` é AltGr, incluindo quando esse esquema é um para o qual alterna, mantenha-o premido sozinho durante um momento para ditar. O AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Ao selecionar o Superwhisper, a sua própria tecla de atalho de premir e manter é desativada e o seu próprio atalho de alternância passa a ser `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper requer pelo menos uma tecla de atalho de gravação própria, e a sua tecla de atalho de cancelamento continua disponível. Não é necessária qualquer configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de o `Alt + Space` se tornar a predefinição, pode ainda ter o `F9` para premir para falar ou o `Super + Ctrl + X` para alternar o ditado. O painel de agentes também utiliza `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações de teclas de ditado antigas em _Setup > Keyboard > Keybindings_.

Para as suas próprias teclas de atalho e scripts, utilize `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e responda prontamente, com um estado diferente de zero em caso de falha. O `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; o `omarchy default dictation <backend>` lança-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends utilizam letras minúsculas, algarismos e hífenes.
- Adicione uma entrada ao menu Defaults através de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
