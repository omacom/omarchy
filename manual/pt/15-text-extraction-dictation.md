# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: extraí-lo de qualquer coisa no ecrã, ou falá-lo.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor de OCR (reconhecimento de texto) de código aberto, converterá depois rapidamente essa seleção em texto e colocá-lo-á na área de transferência. Depois basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para apanhar moradas em rodapés de imagens ou números de telefone inseridos em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados dois backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com ambos. Escolha um através de _Setup > Dictation > Engine_ no menu do Omarchy. Ao selecionar um backend, este é instalado se necessário e torna-se a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas em todas as outras línguas, em que premir `Alt + Space` pela primeira vez o instala (uma transferência de 65MB). Utiliza processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição em instalações novas em árabe, chinês, neerlandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polaco, português, espanhol e vietnamita, e percebe por si só qual delas está a falar. Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB em Intel Panther Lake, onde corre na NPU. Também remove os "hum" e os falsos arranques | Nada para configurar. Escreve tudo de uma vez quando para, ou enquanto está a falar com _Setup > Dictation > Live_. Os nomes na janela para a qual está a ditar saem certos, pois lê a janela enquanto está a falar, sem armazenar nem enviar nada. Liste outros nomes e termos que ele interpreta mal em _Setup > Dictation > Words_, um por linha. Enquanto está a escutar, a música e os vídeos fazem pausa, um ícone de microfone aparece na barra superior e um brilho acompanha a sua voz ao longo da parte inferior da janela |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- `Right Alt` também inicia o ditado quando é usado em conjunto com outro modificador, por isso use `Left Alt` para teclas de atalho que precisem de Alt.
- Em disposições de teclado em que `Right Alt` é AltGr, incluindo quando essa disposição é uma para a qual alterna, mantenha-o premido sozinho por um momento para ditar. AltGr premido em conjunto com outra tecla continua a escrever o seu carácter.
- Ao selecionar o Superwhisper, desativa a sua própria tecla de atalho de manter premido e define o seu próprio alternador para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper requer pelo menos uma tecla de atalho de gravação própria, e a sua tecla de atalho de cancelamento permanece disponível. Não é necessária qualquer configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, pode ainda ter `F9` para falar ao premir ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações de teclas de ditado antigas em _Setup > Keyboard > Keybindings_.

Para as suas próprias teclas de atalho e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um estado diferente de zero em caso de falha. `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` lança-o. Configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes de backend usam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada de menu em `setup.dictation.engine` através de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
