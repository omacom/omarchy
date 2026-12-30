# Extração de Texto e Ditado

Duas maneiras de obter texto sem digitá-lo: extraí-lo de qualquer coisa na tela ou falá-lo.

### Extração de Texto

Pressione `Super + Ctrl + Print Screen` para selecionar uma região da tela para extração de texto. O Tesseract, um mecanismo de OCR (reconhecimento de texto) de código aberto, converterá rapidamente essa seleção em texto e a colocará na área de transferência. Depois, é só pressionar `Super + V` para colar. Isso também está em _Acionamento > Captura_ no menu do Omarchy, junto com o restante das [ferramentas de captura](14-screenshots-recording.md).

Isso é muito útil para pegar endereços em rodapés de imagens ou números de telefone embutidos em títulos de sites.

![Uma notificação confirmando que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Segure o `Right Alt` e fale, e o texto ditado aparece na área de entrada em foco. Ou pressione `Alt + Space` para começar a ditar e novamente para parar.

Quatro backends de ditado (os programas que fazem a transcrição) são suportados, e os mesmos atalhos funcionam com todos eles. Escolha um em _Configuração > Padrões > Ditado_ no menu do Omarchy. Selecionar um backend o instala se necessário e o torna o padrão para o ditado.

| Backend | Como funciona | Configurações |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | O padrão em instalações novas em todos os outros idiomas, usando processamento na nuvem sem downloads de modelos offline | Sua própria janela de configurações, onde você escolhe o processamento na nuvem ou local. Ele é mantido atualizado pelo `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | O padrão em instalações novas em árabe, chinês, holandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polonês, português, espanhol e vietnamita, e ele percebe sozinho qual deles você está falando. Roda inteiramente na sua máquina, sem conta nem serviço em segundo plano. Um download de 430MB, mais cerca de 440MB no Intel Panther Lake, onde roda na NPU. Também remove os "hum" e os falsos começos | Nada para configurar. Ele digita enquanto você fala, ou tudo de uma vez quando você para com `omarchy dictation live off`. Enquanto ele escuta, músicas e vídeos pausam, um ícone de microfone aparece na barra superior e um brilho acompanha a sua voz na parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Roda na sua máquina. Carrega um modelo básico em inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras configurações em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Roda na sua máquina. Baixa seu modelo de fala durante a configuração e roda como o serviço de usuário `hex.service` | Abra sua janela pelo ícone da bandeja na barra superior ou executando `hex` para alterar o modelo e outras configurações |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas para saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando usado junto com outro modificador, então use o `Left Alt` para atalhos que precisam de Alt.
- Em layouts de teclado em que o `Right Alt` é AltGr, inclusive quando esse layout é um para o qual você alterna, segure-o sozinho por um momento para ditar. O AltGr pressionado junto com outra tecla continua digitando seu caractere.
- Selecionar o Superwhisper desativa seu próprio atalho de segurar e define seu próprio alternador para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos um atalho de gravação próprio, e seu atalho de cancelamento continua disponível. Nenhuma configuração do Superwhisper é necessária em `~/.config/hypr/`.
- Se você configurou o ditado antes de o `Alt + Space` se tornar o padrão, você ainda pode ter o `F9` para apertar para falar ou o `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para liberar essas teclas para os aplicativos e o painel, remova todos os vínculos antigos de ditado em _Configuração > Teclado > Atalhos de Teclado_.

Para seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado cuida da gravação e da transcrição.

### Adicionando outro backend

Backends adicionais podem se integrar sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um status diferente de zero em caso de falha. O `stop` deve ter sucesso quando o provedor estiver ocioso ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; o `omarchy default dictation <backend>` o inicia. Ele configura o provedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e salva a seleção.
- Os nomes dos backends usam letras minúsculas, dígitos e hífens.
- Adicione uma entrada no menu Padrões por meio de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com a área de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
