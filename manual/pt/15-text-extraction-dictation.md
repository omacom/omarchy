# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: retirá-lo de qualquer coisa que esteja no ecrã, ou dizê-lo em voz alta.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, converterá rapidamente essa seleção em texto e colocá-lo-á na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com o resto das [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de páginas web.

![Uma notificação que confirma que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução com o foco. Ou prima `Alt + Space` para começar a ditar e outra vez para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e os mesmos atalhos funcionam com todos eles. Escolha um através de _Setup > Dictation > Engine_ no menu do Omarchy. Selecionar um backend instala-o, se for necessário, e torna-o a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas em todas as outras línguas, em que premir `Alt + Space` pela primeira vez o instala (uma transferência de 65MB). Usa processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição em instalações novas em Árabe, Chinês, Neerlandês, Inglês, Francês, Alemão, Grego, Italiano, Japonês, Coreano, Polaco, Português, Espanhol e Vietnamita, e ele próprio percebe qual delas está a falar. Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB no Intel Panther Lake, onde corre na NPU. Também retira os "um"s e os falsos arranques | Nada para configurar. Escreve tudo de uma só vez quando para, ou enquanto está a falar com _Setup > Dictation > Live_. Os nomes na janela para onde está a ditar saem certos, pois lê a janela enquanto está a falar, sem guardar nem enviar nada. Indique outros nomes e termos que ele perceba mal em _Setup > Dictation > Words_, um por linha. Enquanto está a ouvir, a música e os vídeos fazem pausa, um ícone de microfone aparece na barra superior e um brilho segue a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo base de Inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Transfere o seu modelo de fala durante a configuração e corre como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando é usado em conjunto com outro modificador, por isso use `Left Alt` para atalhos que precisem de Alt.
- Nos esquemas de teclado em que o `Right Alt` é AltGr, incluindo quando esse esquema é um para o qual alterna, mantenha-o premido sozinho por um momento para ditar. O AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Selecionar o Superwhisper desativa o seu próprio atalho de manter premido e define o seu próprio atalho de alternância para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper requer pelo menos um atalho de gravação próprio, e o seu atalho de cancelamento continua disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, ainda pode ter o `F9` para premir para falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações antigas de ditado em _Setup > Keyboard > Keybindings_.

Para os seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Disponibilize um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e responda prontamente, com um estado diferente de zero em caso de falha. O `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Disponibilize `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` inicia-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends usam letras minúsculas, algarismos e hífenes.
- Adicione uma entrada de menu em `setup.dictation.engine` através de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
