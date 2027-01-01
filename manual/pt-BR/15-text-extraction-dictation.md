# Extração de Texto e Ditado

Duas maneiras de obter texto sem digitá-lo: extraí-lo de qualquer coisa na tela ou falar.

### Extração de texto

Pressione `Super + Ctrl + Print Screen` para selecionar uma região na tela para extração de texto. O Tesseract, um mecanismo de OCR (reconhecimento de texto) de código aberto, converterá rapidamente essa seleção em texto e a colocará na área de transferência. Depois, é só pressionar `Super + V` para colar. Ele também está em _Acionador > Captura_ no menu do Omarchy, com o restante das [ferramentas de captura](14-screenshots-recording.md).

Isso é muito útil para pegar endereços em rodapés de imagens ou números de telefone incorporados em manchetes de sites.

![Uma notificação confirmando que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Segure o `Right Alt` e fale, e o texto ditado aparece na área de entrada em foco. Ou pressione `Alt + Space` para começar a ditar e novamente para parar.

Dois backends de ditado (os programas que fazem a transcrição) são compatíveis, e os mesmos atalhos funcionam com ambos. Escolha um em _Configuração > Ditado > Mecanismo_ no menu do Omarchy. Selecionar um backend o instala, se necessário, e o torna o padrão para o ditado.

| Backend | Como funciona | Configurações |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | O padrão em instalações novas em todos os outros idiomas, em que pressionar `Alt + Space` pela primeira vez o instala (um download de 65MB). Usa processamento em nuvem sem downloads de modelos offline | Sua própria janela de configurações, onde você escolhe o processamento em nuvem ou local. Ele é mantido atualizado pelo `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | O padrão em instalações novas em árabe, chinês, holandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polonês, português, espanhol e vietnamita, e ele reconhece sozinho qual deles você está falando. Roda inteiramente na sua máquina, sem conta nem serviço em segundo plano. Um download de 430MB, mais cerca de 440MB no Intel Panther Lake, onde ele roda na NPU. Também remove os "hum"s e os falsos começos | Nada para configurar. Ele digita tudo de uma vez quando você para, ou enquanto você fala com _Configuração > Ditado > Ao vivo_. Os nomes na janela em que você dita saem corretos, pois ele lê a janela enquanto você fala, sem armazenar nem enviar nada. Liste outros nomes e termos que ele erra em _Configuração > Ditado > Palavras_, um por linha. Enquanto ele escuta, músicas e vídeos pausam, um ícone de microfone aparece na barra superior e um brilho acompanha a sua voz ao longo da parte inferior da janela |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas para saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando usado junto com outro modificador, então use o `Left Alt` para atalhos que precisam do Alt.
- Em layouts de teclado em que o `Right Alt` é o AltGr, incluindo quando esse layout é um para o qual você alterna, segure-o sozinho por um momento para ditar. O AltGr pressionado junto com outra tecla ainda digita o seu caractere.
- Selecionar o Superwhisper desativa seu próprio atalho de segurar para falar e define seu próprio atalho de alternância como `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos um atalho de gravação próprio, e seu atalho de cancelamento continua disponível. Nenhuma configuração do Superwhisper é necessária em `~/.config/hypr/`.
- Se você configurou o ditado antes de o `Alt + Space` se tornar o padrão, você ainda pode ter o `F9` para apertar para falar ou o `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para liberar essas teclas para os aplicativos e o painel, remova quaisquer vínculos legados de ditado em _Configuração > Teclado > Atalhos de teclado_.

Para seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado cuida da gravação e da transcrição.

### Adicionando outro backend

Backends adicionais podem se integrar sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um status diferente de zero em caso de falha. O `stop` deve ser bem-sucedido quando o provedor estiver ocioso ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` o inicia. Ele configura o provedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que interrompe o backend anterior e salva a seleção.
- Os nomes dos backends usam letras minúsculas, dígitos e hífens.
- Adicione uma entrada de menu em `setup.dictation.engine` por meio de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com a área de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
