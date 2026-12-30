# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: extraí-lo de qualquer coisa no ecrã, ou ditá-lo.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor de OCR (reconhecimento de texto) de código aberto, converterá depois rapidamente essa seleção em texto e colocá-lo-á na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de sites.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos eles. Escolha um através de _Setup > Defaults > Dictation_ no menu do Omarchy. Ao selecionar um backend, este é instalado se necessário e torna-se a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas em todas as outras línguas, a usar processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição em instalações novas em árabe, chinês, neerlandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polaco, português, espanhol e vietnamita, e deteta por si só qual delas está a falar. Funciona inteiramente no seu computador, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB em Intel Panther Lake, onde é executado na NPU. Também retira os "um"s e os falsos arranques | Nada para configurar. Escreve enquanto está a falar, ou tudo de uma vez quando para com `omarchy dictation live off`. Enquanto está a escutar, a música e os vídeos entram em pausa, é apresentado um ícone de microfone na barra superior e um brilho acompanha a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona no seu computador. Carrega um modelo base de inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona no seu computador. Transfere o seu modelo de voz durante a configuração e é executado como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- `Right Alt` também inicia o ditado quando usado em conjunto com outro modificador, por isso use `Left Alt` para teclas de atalho que precisam de Alt.
- Em disposições de teclado em que `Right Alt` é AltGr, incluindo quando essa disposição é uma para a qual muda, mantenha-o premido sozinho por um momento para ditar. O AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Ao selecionar o Superwhisper, desativa a sua própria tecla de atalho de manter premido e define o seu próprio alternador para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper requer pelo menos uma tecla de atalho de gravação própria, e a sua tecla de atalho de cancelamento continua disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, pode ainda ter `F9` para premir-para-falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações de teclas de ditado antigas em _Setup > Keyboard > Keybindings_.

Para os seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um estado diferente de zero em caso de falha. O `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` inicia-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends usam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada ao menu Defaults através de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
