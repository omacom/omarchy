# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: extraí-lo de qualquer coisa no ecrã, ou dizê-lo em voz alta.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor de OCR (reconhecimento de texto) de código aberto, vai depois converter rapidamente essa seleção em texto e colocá-lo na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada quando largar. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados quatro motores de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos eles. Escolha um através de _Setup > Defaults > Dictation_ no menu do Omarchy. Selecionar um motor instala-o, se for necessário, e torna-o a predefinição para o ditado.

| Motor | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas, com processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 420MB. Também retira os "um" e os falsos arranques, apenas em inglês | Nada para configurar. Um ícone de microfone aparece na barra superior enquanto está a ouvir |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo base de inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Transfere o seu modelo de voz durante a configuração e funciona como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou executando `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- `Right Alt` também inicia o ditado quando é usado juntamente com outro modificador, por isso use `Left Alt` para teclas de atalho que precisem de Alt.
- Em esquemas de teclado em que `Right Alt` é AltGr, incluindo quando alterna para um esquema desses, mantenha-o premido isoladamente por um momento para ditar. O AltGr premido juntamente com outra tecla continua a escrever o seu carácter.
- Selecionar o Superwhisper desativa o seu próprio atalho de manter premido e define o seu próprio atalho de alternância para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos um atalho de gravação próprio, e o seu atalho de cancelamento permanece disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, ainda pode ter `F9` para push-to-talk ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações antigas de teclas de ditado em _Setup > Keyboard > Keybindings_.

Para os seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O motor selecionado trata da gravação e da transcrição.

### Adicionar outro motor

Motores adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um estado diferente de zero em caso de falha. `stop` tem de resultar quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` inicia-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o motor anterior e guarda a seleção.
- Os nomes dos motores usam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada no menu Defaults através de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
