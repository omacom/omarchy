# Extração de Texto e Ditado

Duas formas de obter texto sem ter de o escrever: extraia-o de qualquer coisa que esteja no ecrã, ou fale.

### Extração de Texto

Prima `Super + Ctrl + Print Screen` para selecionar uma região no ecrã para extração de texto. O Tesseract, um motor OCR (reconhecimento de texto) de código aberto, converte rapidamente essa seleção em texto e coloca-o na área de transferência. Depois basta premir `Super + V` para colar. Também está em _Acionamento > Captura_ no menu do Omarchy, com o resto das [ferramentas de captura](14-screenshots-recording.md).

Isto é muito útil para retirar moradas de rodapés de imagens ou números de telefone incorporados em títulos de sítios web.

![Uma notificação a confirmar que o texto da seleção foi copiado para a área de transferência](images/text-extraction.webp)

### Ditado

Mantenha premido o `Right Alt` e fale, e o texto ditado aparece na área de introdução ativa quando largar a tecla. Ou prima `Alt + Space` para começar a ditar e novamente para parar.

São suportados quatro backends de ditado (os programas que fazem a transcrição), e os mesmos atalhos funcionam com todos eles. Escolha um através de _Configuração > Predefinições > Ditado_ no menu do Omarchy. Selecionar um backend instala-o se for necessário e torna-o na predefinição para o ditado.

| Backend | Como funciona | Definições |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | A predefinição em instalações novas em todos os outros idiomas, com processamento na nuvem sem transferências de modelos offline | A sua própria janela de definições, onde escolhe o processamento na nuvem ou local. Mantém-se atualizado com o `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | A predefinição em instalações novas em árabe, chinês, neerlandês, inglês, francês, alemão, grego, italiano, japonês, coreano, polaco, português, espanhol e vietnamita, e percebe por si próprio em qual deles está a falar. Funciona totalmente na sua máquina, sem conta nem serviço em segundo plano. Uma transferência de 430MB, mais cerca de 440MB no Intel Panther Lake, onde funciona na NPU. Também retira os "hum" e os falsos arranques | Nada para configurar. Enquanto está a ouvir, a música e os vídeos entram em pausa, um ícone de microfone aparece na barra superior e um brilho acompanha a sua voz ao longo da parte inferior da janela |
| [Voxtype](https://voxtype.io/) | Funciona na sua máquina. Carrega um modelo base de inglês que ocupa 150MB | Altere o modelo com `voxtype setup model`, e outras definições em `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona na sua máquina. Transfere o seu modelo de voz durante a configuração e funciona como o serviço de utilizador `hex.service` | Abra a sua janela a partir do ícone da bandeja na barra superior ou executando `hex` para alterar o modelo e outras definições |

Execute `omarchy default dictation` para ver qual está selecionado.

Algumas coisas a saber sobre as teclas:

- O `Right Alt` também inicia o ditado quando é usado em conjunto com outro modificador, por isso use o `Left Alt` para atalhos que precisem do Alt.
- Em esquemas de teclado em que o `Right Alt` é AltGr, incluindo quando esse esquema é um para o qual alterna, mantenha-o premido sozinho durante um momento para ditar. O AltGr premido em conjunto com outra tecla continua a escrever o seu caráter.
- Selecionar o Superwhisper desativa o seu próprio atalho de manter premido e define o seu próprio atalho de alternância para `Ctrl + Alt + Space`, mantendo-o separado das teclas de gravação do Omarchy. O Superwhisper requer pelo menos um atalho de gravação próprio, e o seu atalho de cancelamento permanece disponível. Não é necessária nenhuma configuração do Superwhisper em `~/.config/hypr/`.
- Se configurou o ditado antes de o `Alt + Space` se tornar a predefinição, pode ainda ter o `F9` para premir para falar ou o `Super + Ctrl + X` para alternar o ditado. O painel de agentes também usa o `Super + Ctrl + X`. Para libertar essas teclas para as aplicações e para o painel, remova quaisquer associações de teclas antigas do ditado em _Configuração > Teclado > Associações de Teclas_.

Para os seus próprios atalhos e scripts, use `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. O backend selecionado trata da gravação e da transcrição.

### Adicionar outro backend

Backends adicionais podem integrar-se sem alterar o Omarchy:

- Forneça um executável com o nome `omarchy-dictation-<backend>` no `PATH` que aceite `start`, `stop` e `toggle` e responda prontamente, com um estado diferente de zero em caso de falha. O `stop` tem de ter sucesso quando o fornecedor está inativo ou indisponível.
- Forneça `omarchy-install-dictation-<backend>` para a configuração; o `omarchy default dictation <backend>` inicia-o. Este configura o fornecedor e chama `omarchy-dictation-use <backend>` após uma configuração bem-sucedida, o que para o backend anterior e guarda a seleção.
- Os nomes dos backends usam letras minúsculas, algarismos e hífenes.
- Adicione uma entrada ao menu Predefinições através de uma extensão do menu do Omarchy para chamar esse seletor.
- A integração opcional com o ambiente de trabalho pode ficar em `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
