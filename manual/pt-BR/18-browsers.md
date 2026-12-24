# Navegadores

O Omarchy vem com o [Google Chrome](https://www.google.com/chrome/) como navegador padrão. `Super + Shift + Return` (ou `Super + Shift + B`) abre o navegador, e `Super + Shift + Alt + B` abre uma janela privativa. Ele recebe o tema para combinar com o resto do seu sistema, e é dentro dele que todos os [aplicativos web](19-web-apps.md) são executados.

![Google Chrome no tema do Omarchy exibindo omarchy.org](images/browsers-chrome.webp)

O Chrome abre direto em uma janela do navegador: não há tela de boas-vindas nem solicitação de login, estatísticas de uso e relatórios de falhas não são enviados ao Google, e as solicitações de privacidade de anúncios estão desativadas. Você ainda pode entrar na sua conta do Google pelo botão de perfil sempre que quiser sincronizar.

Se o Chrome não é do seu gosto, você não está preso a ele. Em _Instalar > Navegador_ no menu do Omarchy, você encontra o [Chromium](https://www.chromium.org/) (a versão simples de código aberto a partir da qual o Chrome é feito), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) e [Ladybird](https://ladybird.org/) (Edge somente em máquinas x86). Escolha um e o Omarchy o instala, configura com configurações padrão que fazem sentido e aplica seu tema atual a ele.

## Definindo um como padrão

Instalar um navegador não o promove. Para trocar, vá para _Configuração > Padrões > Navegador_ e escolha um. O padrão atual fica marcado com uma marca de seleção, e escolher um navegador que você ainda não tem o instala primeiro.

Pelo terminal, é:

```bash
omarchy default browser firefox
```

Execute-o sem nenhum argumento e ele informa o padrão atual. Isso define o padrão para todo o sistema, então não são apenas as teclas de atalho do Omarchy que acompanham. Qualquer coisa que abra um link, de um aplicativo de bate-papo a um comando no terminal, vai para o navegador que você escolheu.

## Copiar URL e baixar vídeo

Os navegadores da família Chromium (o próprio Chromium, Chrome, Edge, Brave e Brave Origin) vêm com três extensões do Omarchy: duas que saem do navegador e alcançam o resto do seu sistema, e uma que organiza o WhatsApp.

**Copy URL** coloca o endereço da guia atual na sua área de transferência com `Alt + Shift + L`. Isso é mais rápido do que clicar na barra de endereço e copiar, e como passa pela área de transferência do sistema, e não pela do navegador, você recebe uma notificação do Omarchy confirmando e o URL fica imediatamente disponível no [histórico da área de transferência](11-unified-clipboard-history.md) e em todos os outros aplicativos. Há também um botão na barra de ferramentas, se você preferir clicar.

**Download Video** pega o vídeo em reprodução na página que você está vendo com `Alt + Shift + D`. Ele entrega o URL ao [yt-dlp](https://github.com/yt-dlp/yt-dlp), então funciona em muito mais do que só no YouTube, e o download vai parar em `~/Videos`. O progresso aparece na mesma exibição na tela que o volume e o brilho usam, atualizando no mesmo lugar em vez de empilhar notificações. Defina `OMARCHY_YTDLP_DIR` se preferir que os arquivos vão para outro lugar. Consulte o [FAQ](51-faq.md) para saber onde colocar variáveis de ambiente.

Ambas as extensões se comunicam com o Omarchy por meio de um pequeno auxiliar que é instalado para você junto com o navegador. É essa peça que permite que o vídeo de uma página web acabe no seu diretório pessoal e que um URL acabe no seu histórico da área de transferência, algo que uma extensão normal não consegue fazer sozinha.

**WhatsApp Slim** faz o WhatsApp Web seguir o tema do seu sistema e recolhe sua lista de conversas quando a janela está estreita.

Essas são exclusivas da família Chromium. Firefox e Zen não as recebem.

## Firefox e Zen

Firefox e Zen são de outra família, então recebem um tratamento diferente: o Omarchy os configura com configurações padrão que fazem sentido e os coloca no modo Wayland nativo (Wayland é o sistema de exibição em que o Omarchy roda), que você quer para dimensionamento fracionário e rolagem suave no trackpad.

Eles não recebem as extensões Chromium acima, e não recebem tema do Omarchy, então essas partes da experiência ficam por sua conta para configurar.

## Ladybird

O Ladybird é um navegador escrito do zero, com seu próprio mecanismo em vez do do Chromium ou do Firefox. Ele ainda está em alpha, então espere sites que ainda não funcionam, e o Omarchy o instala como ele vem: sem extensões, sem tema, sem políticas. Ele também não tem janela privativa, então `Super + Shift + Alt + B` o abre com um perfil temporário que é excluído quando você o fecha. Os [aplicativos web](19-web-apps.md) continuam sendo executados no Chrome ou no Chromium.

## Removendo de novo

Qualquer um desses navegadores, incluindo o Chrome, pode ser removido de novo em _Remover > Navegador_. Os links então vão para o Chrome ou o Chromium, se o outro ainda estiver instalado.
