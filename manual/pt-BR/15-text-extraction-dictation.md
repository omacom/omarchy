# Extração de Texto e Ditado

Duas maneiras de obter texto sem digitá-lo: extraia-o de qualquer coisa na tela ou fale.

### Extração de Texto

Pressione `Super + Ctrl + Print Screen` para selecionar uma região na tela para extração de texto. O Tesseract, um mecanismo de OCR (reconhecimento de texto) de código aberto, converterá rapidamente essa seleção em texto e o colocará na área de transferência. Depois é só pressionar `Super + V` para colar. Também está em _Acionador > Captura_ no menu do Omarchy, com o restante das [ferramentas de captura](14-screenshots-recording.md).

Isso é muito útil para pegar endereços em rodapés de imagens ou números de telefone incorporados em títulos de sites.

![Uma notificação confirmando que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Segure `Right Alt` e fale, e o texto ditado aparece na área de entrada em foco quando você soltar. Ou pressione `Alt + Space` para começar a ditar e novamente para parar.

Três backends de ditado (os programas que fazem a transcrição) são suportados, e os mesmos atalhos funcionam com todos eles. Escolha um em _Configuração > Padrões > Ditado_ no menu do Omarchy. Selecionar um backend o instala se necessário e o torna o padrão para o ditado.

| Backend | Como funciona | Configurações |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | O padrão em instalações novas, usando processamento em nuvem sem downloads de modelos offline | Sua própria janela de configurações, onde você escolhe processamento em nuvem ou local. Ele é mantido atualizado pelo `omarchy update` |
| [Voxtype](https://voxtype.io/) | Executa na sua máquina. Carrega um modelo base em inglês que ocupa 150MB | Altere o modelo com `voxtype setup model` e outras configurações em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Executa na sua máquina. Baixa seu modelo de fala durante a configuração e executa como o serviço de usuário `hex.service` | Abra sua janela pelo ícone da bandeja na barra superior ou executando `hex` para alterar o modelo e outras configurações |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas que você deve saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando usado junto com outro modificador, então use o `Left Alt` para atalhos que precisam de Alt.
- Em layouts de teclado em que o `Right Alt` é AltGr, incluindo quando esse layout é um para o qual você alterna, segure-o sozinho por um instante para ditar. AltGr pressionado junto com outra tecla ainda digita seu caractere.
- Selecionar o Superwhisper desativa seu próprio atalho de segurar e define seu próprio alternador para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper exige pelo menos um atalho de gravação próprio, e seu atalho de cancelamento continua disponível. Nenhuma configuração do Superwhisper é necessária em `~/.config/hypr/`.
- Se você configurou o ditado antes de `Alt + Space` se tornar o padrão, talvez ainda tenha `F9` para pressionar para falar ou `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa `Super + Ctrl + X`. Para liberar essas teclas para os aplicativos e para o painel, remova quaisquer associações legadas de ditado em _Configuração > Teclado > Atalhos de teclado_.

Para seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado cuida da gravação e da transcrição.

### Adicionando outro backend

Backends adicionais podem se integrar sem alterar o Omarchy:

- Forneça um executável chamado `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e retorne prontamente, com um status diferente de zero em caso de falha. `stop` deve ter sucesso quando o provedor estiver ocioso ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; `omarchy default dictation <backend>` o executa. Ele configura o provedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e salva a seleção.
- Os nomes de backend usam letras minúsculas, dígitos e hífens.
- Adicione uma entrada no menu Padrões por meio de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com a área de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
