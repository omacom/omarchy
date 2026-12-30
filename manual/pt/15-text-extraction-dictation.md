# Extração de Texto e Ditado

Duas formas de obter texto sem teres de o escrever: tirá-lo de qualquer coisa no ecrã, ou falá-lo.

### Extração de Texto

Carrega em `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, vai depois converter rapidamente essa seleção em texto e colocá-lo na área de transferência. Depois basta carregares em `Super + V` para colar. Também está em _Trigger > Capture_ no menu do Omarchy, com as restantes [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para apanhar moradas em rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantém premido `Right Alt` e fala, e o texto ditado aparece na área de introdução focada. Ou carrega em `Alt + Space` para começar a ditar e outra vez para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e os mesmos atalhos funcionam com todos eles. Escolhe um através de _Setup > Defaults > Dictation_ no menu do Omarchy. Ao selecionares um backend, este é instalado se for necessário e passa a ser a predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas em todas as outras línguas, com processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhes o processamento na nuvem ou local. É mantido atualizado pelo `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição em instalações novas em Árabe, Chinês, Neerlandês, Inglês, Francês, Alemão, Grego, Italiano, Japonês, Coreano, Polaco, Português, Espanhol e Vietnamita, e percebe sozinho qual delas estás a falar. Funciona inteiramente na tua máquina, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB no Intel Panther Lake, onde corre na NPU. Também remove os "hum"s e os falsos arranques | Nada para configurar. Escreve tudo de uma vez quando paras, ou enquanto estás a falar com `omarchy dictation live on`. Enquanto está a ouvir, a música e os vídeos ficam em pausa, um ícone de microfone aparece na barra superior e um brilho acompanha a tua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na tua máquina. Carrega um modelo base de inglês que ocupa 150MB | Muda o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na tua máquina. Faz a transferência do seu modelo de voz durante a configuração e corre como o serviço de utilizador `hex.service` | Abre a sua janela a partir do ícone da bandeja na barra superior ou ao executar `hex` para mudar o modelo e outras definições |

Executa `omarchy default dictation` para ver qual está selecionado.

Algumas coisas que deves saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando é usado em conjunto com outro modificador, por isso usa o `Left Alt` para atalhos que precisem de Alt.
- Em disposições de teclado em que o `Right Alt` é AltGr, incluindo quando essa disposição é uma para a qual alternas, mantém-no premido sozinho durante um momento para ditares. O AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Ao selecionares o Superwhisper, este desativa o seu próprio atalho de manter premido e define o seu próprio atalho de alternância para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos um atalho de gravação próprio, e o seu atalho de cancelamento continua disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configuraste o ditado antes de o `Alt + Space` se tornar a predefinição, ainda podes ter o `F9` para premir para falar ou o `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa o `Super + Ctrl + X`. Para libertares essas teclas para as aplicações e para o painel, remove quaisquer associações de teclas antigas do ditado em _Setup > Keyboard > Keybindings_.

Para os teus próprios atalhos e scripts, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Fornece um executável com o nome `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e termine de imediato, com um código de estado diferente de zero em caso de falha. O `stop` tem de ser bem-sucedido quando o fornecedor está inativo ou indisponível.
- Fornece `omarchy-install-dictation-<backend>` para a configuração; o `omarchy default dictation <backend>` lança-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` depois de a configuração ser bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends usam letras minúsculas, algarismos e hífenes.
- Adiciona uma entrada ao menu Defaults através de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
