# Extração de Texto e Ditado

Duas formas de obter texto sem o escrever: extraí-lo de qualquer coisa no ecrã, ou dizê-lo em voz alta.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, converterá depois rapidamente essa seleção em texto e colocá-lo-á na área de transferência. Depois, basta premir `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para apanhar moradas em rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido `Right Alt` e fale, e o texto ditado aparece na área de introdução focada. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e as mesmas teclas de atalho funcionam com todos. Escolha um através de _Setup > Dictation > Engine_ no menu do Omarchy. Ao selecionar um backend, este é instalado se for necessário e passa a ser a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas em todas as outras línguas, com processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. É mantido atualizado por `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição em instalações novas em Árabe, Chinês, Neerlandês, Inglês, Francês, Alemão, Grego, Italiano, Japonês, Coreano, Polaco, Português, Espanhol e Vietnamita, e percebe sozinho em qual delas está a falar. Funciona inteiramente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB no Intel Panther Lake, onde corre no NPU. Também retira os "hum" e os falsos começos | Nada para configurar. Escreve tudo de uma só vez quando para, ou à medida que fala com _Setup > Dictation > Live_. Indique os nomes e os termos em que ele falha em _Setup > Dictation > Words_, um por linha. Enquanto está a escutar, a música e os vídeos fazem pausa, um ícone de microfone aparece na barra superior e um brilho acompanha a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo base em inglês que ocupa 150MB | Mude o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Transfere o seu modelo de voz durante a configuração e corre como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para mudar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- `Right Alt` também inicia o ditado quando é usado em conjunto com outro modificador, por isso use `Left Alt` para atalhos que precisem de Alt.
- Em disposições de teclado em que `Right Alt` é AltGr — mesmo quando essa disposição é uma para a qual alterna — mantenha-o premido sozinho durante um momento para ditar. O AltGr premido em conjunto com outra tecla continua a escrever o respetivo caráter.
- Selecionar o Superwhisper desativa o seu próprio atalho de manter premido e define o seu próprio alternador como `Ctrl + Alt + Space`, e mantém-no separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos um atalho de gravação próprio, e o seu atalho de cancelamento continua disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de `Alt + Space` se tornar a predefinição, pode ainda ter `F9` para premir para falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações antigas de ditado em _Setup > Keyboard > Keybindings_.

Para os seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável com o nome `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e responda prontamente, com um estado diferente de zero em caso de falha. `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` lança-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends usam letras minúsculas, dígitos e hífenes.
- Adicione uma entrada de menu em `setup.dictation.engine` através de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
