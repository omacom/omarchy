# Navegadores

O Omarchy vem com o [Google Chrome](https://www.google.com/chrome/) como navegador padrão. `Super + Shift + Return` (ou `Super + Shift + B`) o abre, e `Super + Shift + Alt + B` abre uma janela privativa. Ele recebe um tema para combinar com o resto do seu sistema, e é nele que todos os [aplicativos web](19-web-apps.md) são executados.

![Google Chrome no tema do Omarchy exibindo omarchy.org](images/browsers-chrome.webp)

O Chrome abre direto em uma janela do navegador: não há tela de boas-vindas nem solicitação de login, as estatísticas de uso e os relatórios de falha não são enviados ao Google, e as solicitações de privacidade de anúncios estão desativadas. Você ainda pode entrar na sua conta do Google pelo botão de perfil quando quiser sincronizar.

Se o Chrome não faz o seu estilo, você não está preso a ele. Em _Install > Browser_, no menu do Omarchy, você encontra o [Chromium](https://www.chromium.org/) (a compilação simples e de código aberto da qual o Chrome é feito), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) e [Ladybird](https://ladybird.org/) (Edge apenas em máquinas x86). Escolha um e o Omarchy o instala, configura com padrões sensatos e aplica nele o seu tema atual.

## Definindo um como padrão

Instalar um navegador não o torna o padrão. Para trocar, vá para _Setup > Defaults > Browser_ e escolha um. O padrão atual está marcado com uma marca de seleção, e escolher um navegador que você ainda não tem o instala primeiro.

Pelo terminal, é assim:

```bash
omarchy default browser firefox
```

Execute-o sem nenhum argumento e ele informa o padrão atual. Isso define o padrão para todo o sistema, então não são apenas as teclas de atalho do Omarchy que acompanham. Qualquer coisa que abra um link, de um aplicativo de bate-papo a um comando no terminal, vai para o navegador que você escolheu.

## Copy URL and Download Video

Os navegadores da família Chromium (o próprio Chromium, Chrome, Edge, Brave e Brave Origin) vêm com três extensões do Omarchy: duas que saem do navegador e alcançam o resto do seu sistema, e uma que organiza o WhatsApp.

**Copy URL** coloca o endereço da aba atual na sua área de transferência com `Alt + Shift + L`. Isso é mais rápido do que clicar na barra de endereços e copiar, e, como passa pela área de transferência do sistema em vez da do navegador, você recebe uma notificação do Omarchy confirmando, e a URL fica imediatamente disponível no [histórico da área de transferência](11-unified-clipboard-history.md) e em todos os outros aplicativos. Também há um botão na barra de ferramentas, se você preferir clicar.

**Download Video** captura o vídeo em reprodução na página que você está vendo com `Alt + Shift + D`. Ele entrega a URL ao [yt-dlp](https://github.com/yt-dlp/yt-dlp), então funciona em muito mais do que só no YouTube, e o download vai parar em `~/Videos`. Uma notificação acompanha o download com seu nome e tamanho, e reproduz o vídeo quando você clica nela no final. Se o download falhar, ela diz o porquê e oferece tentar de novo. Defina `OMARCHY_YTDLP_DIR` se preferir que os arquivos vão para outro lugar. Consulte o [FAQ](51-faq.md) para saber onde colocar variáveis de ambiente.

Ambas as extensões se comunicam com o Omarchy por meio de um pequeno ajudante que é instalado para você junto com o navegador. É essa peça que permite que o vídeo de uma página web vá parar no seu diretório pessoal e que uma URL vá parar no seu histórico da área de transferência, algo que uma extensão normal não consegue fazer sozinha.

**WhatsApp Slim** faz o WhatsApp Web seguir o tema do seu sistema e recolhe sua lista de conversas quando a janela está estreita.

Elas são exclusivas da família Chromium. Firefox e Zen não as recebem.

## Firefox and Zen

Firefox e Zen são de outra família, então recebem um tratamento diferente: o Omarchy os configura com padrões sensatos e os coloca no modo Wayland nativo (Wayland é o sistema de exibição em que o Omarchy roda), que é o que você quer para dimensionamento fracionário e rolagem suave no trackpad.

Eles não recebem as extensões Chromium acima e não recebem tema do Omarchy, então essas partes da experiência ficam por sua conta para configurar.

## Ladybird

O Ladybird é um navegador escrito do zero, com seu próprio mecanismo em vez do do Chromium ou do Firefox. Ele ainda está em alpha, então espere sites que ainda não funcionam, e o Omarchy o instala como ele vem: sem extensões, sem tema, sem políticas. Ele também não tem janela privativa, então `Super + Shift + Alt + B` o abre com um perfil temporário que é excluído quando você o fecha. Os [aplicativos web](19-web-apps.md) continuam rodando no Chrome ou no Chromium.

## Removendo um de novo

Qualquer um desses navegadores, incluindo o Chrome, pode ser removido de novo em _Remove > Browser_. Os links então vão para o Chrome ou o Chromium, se o outro ainda estiver instalado.
