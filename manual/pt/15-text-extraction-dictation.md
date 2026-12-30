# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: retirá-lo de qualquer coisa no ecrã, ou dizê-lo em voz alta.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, converterá então rapidamente essa seleção em texto e colocá-la-á na área de transferência. Depois, basta premir `Super + V` para colar. Também se encontra em _Trigger > Capture_ no menu do Omarchy, com o resto das [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de websites.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada. Ou prima `Alt + Space` para começar a ditar e outra vez para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos eles. Escolha um através de _Setup > Dictation > Engine_ no menu do Omarchy. Ao selecionar um backend, ele é instalado se for necessário e passa a ser o predefinido para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição nas instalações novas em todas as outras línguas, com processamento na nuvem sem downloads de modelos offline | A sua própria janela de definições, onde escolhe processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição nas instalações novas em árabe, chinês, neerlandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polaco, português, espanhol e vietnamita, e percebe sozinho em qual delas está a falar. Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Um download de 430MB, mais cerca de 440MB no Intel Panther Lake, onde corre na NPU. Também retira os "hum"s e os falsos arranques | Nada para configurar. Escreve tudo de uma só vez quando para, ou à medida que vai falando com _Setup > Dictation > Live_. Os nomes na janela para onde dita saem certos, pois lê a janela enquanto fala, sem guardar nem enviar nada. Indique outros nomes e termos que ele perceba mal em _Setup > Dictation > Words_, um por linha. Enquanto está a ouvir, a música e os vídeos fazem pausa, aparece um ícone de microfone na barra superior e um brilho acompanha a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo base de inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Faz o download do seu modelo de fala durante a configuração e corre como o serviço de utilizador `hex.service` | Abra a janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas que deve saber sobre as teclas:

- `Right Alt` também inicia o ditado quando é usado em conjunto com outro modificador, por isso use `Left Alt` para teclas de atalho que precisem de Alt.
- Em esquemas de teclado em que `Right Alt` é AltGr, incluindo quando esse esquema é um para o qual alterna, mantenha-o premido sozinho durante um momento para ditar. O AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Ao selecionar o Superwhisper, a sua própria tecla de atalho de manter premido é desativada e a sua própria tecla de alternância é definida para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos uma tecla de atalho de gravação própria, e a sua tecla de atalho de cancelamento continua disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, pode ainda ter `F9` para premir para falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações antigas de ditado em _Setup > Keyboard > Keybindings_.

Para as suas próprias teclas de atalho e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Os backends adicionais podem integrar-se sem alterar o Omarchy:

- Disponibilize um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um código de saída diferente de zero em caso de falha. `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Disponibilize `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` inicia-o. Ele configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends usam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada de menu em `setup.dictation.engine` através de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
