# Aplicativos e Serviços Comerciais

Omarchy é focado principalmente em fornecer software gratuito e de código aberto, mas não é religioso quanto a isso. Às vezes, a melhor solução é uma oferta comercial, e tudo bem. Aqui estão algumas das opções para as quais o Omarchy oferece uma instalação fácil. A maioria está em _Install > Service_ no menu do Omarchy (`Super + Space`).

## 1Password

Manter suas senhas em um gerenciador de senhas é uma prática recomendada. Ainda mais se você trabalha com uma equipe. E o [1Password](https://1password.com/) é uma ótima solução, que também vem com uma ferramenta de linha de comando para integrar buscas de chaves em scripts.

Você inicia o 1Password com `Super + Shift + /`. Se ele ainda não estiver instalado, essa tecla de atalho inicia a instalação primeiro (você também pode usar _Install > Service > 1Password_ no menu do Omarchy). O instalador também traz a ferramenta de linha de comando do 1Password e configura a extensão do 1Password para o Chrome e o Chromium; reinicie seu navegador para carregá-la.

## Bitwarden

O [Bitwarden](https://bitwarden.com/) é a alternativa de código aberto no espaço dos gerenciadores de senhas, com um plano gratuito que cobre a maior parte do uso pessoal. Instale-o com _Install > Service > Bitwarden_ no menu do Omarchy, que traz também a ferramenta de linha de comando do Bitwarden.

## Spotify

O [Spotify](https://spotify.com/) é o serviço de streaming de música mais popular do mundo. O Omarchy o distribui como um [aplicativo web](19-web-apps.md), que oferece o player completo, teclas de mídia e o Spotify Connect, mas não downloads offline. Inicie-o com `Super + Shift + M`.

## Slack

O [Slack](https://slack.com/) é onde muitas equipes conversam, tanto dentro da empresa quanto com colaboradores externos. Instale-o com _Install > Service > Slack_ no menu do Omarchy, e ele abrirá assim que estiver pronto.

## Notion

O [Notion](https://www.notion.com/) é um espaço de trabalho para notas, documentos e projetos. Instale seu aplicativo para desktop com _Install > Service > Notion_ no menu do Omarchy.

## WeChat

O [WeChat](https://www.wechat.com/) é o aplicativo de mensagens que a maior parte da China usa, para conversas, chamadas e para manter contato com qualquer pessoa que more lá. Instale o cliente oficial para Linux da Tencent com _Install > Service > WeChat_ no menu do Omarchy, e ele abrirá assim que estiver pronto. Ele está disponível apenas em computadores x86.

## Dropbox

O [Dropbox](https://www.dropbox.com/) é uma ótima maneira de sincronizar arquivos entre máquinas, mantendo um backup na nuvem. Para configurá-lo, selecione _Install > Service > Dropbox_ no menu do Omarchy. Ele adiciona um ícone do Dropbox à barra superior: clique nele para fazer login, depois use o mesmo painel para verificar seu armazenamento e abrir arquivos sincronizados recentemente.

## Tailscale

O [Tailscale](https://tailscale.com/) é uma VPN em malha: ele une todos os seus computadores e servidores em uma única rede privada, sua tailnet, para que eles possam se conectar uns aos outros com segurança pela internet. Para configurá-lo, selecione _Install > Service > Tailscale_ no menu do Omarchy.

Ele ganha um [painel na barra superior](09-the-top-bar.md#tailscale-and-dropbox), um aplicativo web para o console de administração e o Taildrop para enviar arquivos entre suas máquinas. Veja [redes](36-networking.md).

## ONCE

O [ONCE](https://once.com/) é a linha de software da 37signals que você compra uma vez e executa no seu próprio servidor, como o sistema de chat Campfire. Selecione _Install > Service > ONCE_ no menu do Omarchy para instalá-lo, o que ativa seu serviço em segundo plano e o leva à interface de terminal do ONCE para continuar a partir daí.

## NordVPN

O [NordVPN](https://nordvpn.com/) é um serviço de VPN padrão que permite que seu tráfego de internet saia na maioria das regiões ao redor do mundo. Para configurá-lo, selecione _Install > Service > NordVPN_ no menu do Omarchy. Após a reinicialização que ele solicita, execute `nordvpn login` para se autenticar.
