# Extração de Texto e Ditado

Duas formas de obter texto sem digitá-lo: extraí-lo de qualquer coisa na tela ou falá-lo.

### Extração de Texto

Pressione `Super + Ctrl + Print Screen` para selecionar uma região na tela para extração de texto. O Tesseract, um mecanismo OCR (reconhecimento de texto) de código aberto, converterá rapidamente essa seleção em texto e o colocará na área de transferência. Depois, é só pressionar `Super + V` para colar. Ele também está em _Acionar > Captura_ no menu do Omarchy, com o restante das [ferramentas de captura](14-screenshots-recording.md).

Isso é muito útil para pegar endereços em rodapés de imagens ou números de telefone incorporados em títulos de sites.

![Uma notificação confirmando que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha `Right Alt` pressionado e fale, e o texto ditado aparece na área de entrada em foco. Ou pressione `Alt + Space` para começar a ditar e novamente para parar.

Quatro backends de ditado (os programas que fazem a transcrição) são suportados, e as mesmas teclas de atalho funcionam com todos eles. Escolha um em _Configuração > Ditado > Mecanismo_ no menu do Omarchy. Selecionar um backend o instala, se necessário, e o torna o padrão para o ditado.

| Backend | Como funciona | Configurações |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | O padrão em instalações novas em todos os outros idiomas, usando processamento em nuvem sem downloads de modelos offline | Sua própria janela de configurações, onde você escolhe o processamento em nuvem ou local. Ele é mantido atualizado pelo `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | O padrão em instalações novas em árabe, chinês, holandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polonês, português, espanhol e vietnamita, e ele reconhece sozinho qual deles você está falando. Executa inteiramente na sua máquina, sem conta nem serviço em segundo plano. Um download de 430MB, mais cerca de 440MB em Intel Panther Lake, onde ele executa na NPU. Também remove os "hum" e os falsos começos | Nada para configurar. Ele digita tudo de uma vez quando você para, ou conforme você fala com _Configuração > Ditado > Ao Vivo_. Liste nomes e termos que ele entende errado em _Configuração > Ditado > Palavras_, um por linha. Enquanto ele escuta, músicas e vídeos pausam, um ícone de microfone aparece na barra superior e um brilho acompanha sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Executa na sua máquina. Carrega um modelo base em inglês que ocupa 150MB | Altere o modelo com `voxtype setup model` e outras configurações em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Executa na sua máquina. Baixa seu modelo de fala durante a configuração e executa como o serviço de usuário `hex.service` | Abra sua janela a partir do ícone da bandeja na barra superior ou executando `hex` para alterar o modelo e outras configurações |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas que você deve saber sobre as teclas:

- `Right Alt` também inicia o ditado quando usado junto com outro modificador, então use `Left Alt` para teclas de atalho que precisam de Alt.
- Em layouts de teclado em que `Right Alt` é AltGr, inclusive quando esse layout é um para o qual você alterna, mantenha-o pressionado sozinho por um momento para ditar. AltGr pressionado junto com outra tecla ainda digita seu caractere.
- Selecionar o Superwhisper desativa sua própria tecla de atalho de pressionar e manter e define sua própria tecla de alternância como `Ctrl + Alt + Space`, mantendo-a separada das teclas de gravação do Omarchy. O Superwhisper exige pelo menos uma tecla de atalho de gravação própria, e sua tecla de atalho de cancelamento continua disponível. Nenhuma configuração do Superwhisper é necessária em `~/.config/hypr/`.
- Se você configurou o ditado antes de `Alt + Space` se tornar o padrão, você ainda pode ter `F9` para falar ao pressionar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para liberar essas teclas para aplicativos e para o painel, remova qualquer associação legada de ditado em _Configuração > Teclado > Atalhos_.

Para suas próprias teclas de atalho e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado cuida da gravação e da transcrição.

### Adicionando outro backend

Backends adicionais podem se integrar sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um status diferente de zero em caso de falha. `stop` deve ter sucesso quando o provedor estiver ocioso ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` o inicia. Ele configura o provedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e salva a seleção.
- Os nomes de backend usam letras minúsculas, dígitos e hífens.
- Adicione uma entrada de menu em `setup.dictation.engine` por meio de uma extensão de menu do Omarchy para chamar esse seletor.
- A integração opcional com a área de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
