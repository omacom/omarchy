# Aplicativos Web

Um aplicativo web é um site em sua própria janela sem moldura, com sua própria entrada no menu e na grade de aplicativos do Omarchy e, se você quiser, seu próprio atalho. Ele parece um aplicativo, mas é o seu navegador por baixo. O Omarchy vem com um conjunto deles, e você pode adicionar qualquer site.

## Adicionando os seus próprios

Adicione um aplicativo web usando _Instalar > Aplicativo Web_ no menu do Omarchy (`Super + Space`). Ele pedirá o nome do aplicativo, a URL do aplicativo e a URL do ícone, caso não consiga obter o ícone do próprio site. Você pode conseguir ótimos ícones em PNG para muitos aplicativos web populares no [Dashboard Icons](https://dashboardicons.com).

Ele ficará então acessível pelo menu do Omarchy (`Super + Space`). Para atribuir um atalho a ele, ou alterar um dos existentes, vá para _Configuração > Teclado > Atalhos de Teclado_.

Se quiser remover um aplicativo web, basta ir para _Remover > Aplicativo Web_ no menu do Omarchy.

Duas coisas que você precisa saber:

- É melhor entrar em todas as suas contas usando um navegador comum antes de usar os aplicativos web. A janela sem moldura não funciona bem com o 1Password, então é mais fácil já estar conectado.
- Quando você estiver em um aplicativo web, pode copiar a URL atual para a área de transferência usando `Alt + Shift + L`.

## Os aplicativos web que vêm instalados

| Aplicativo web | Atalho | O que é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para um novo e-mail) | Um serviço de e-mail que é uma ótima alternativa para quem está cansado do Gmail, do Outlook ou do Apple Mail. É feito pela [37signals](https://37signals.com/), onde o Omarchy nasceu |
| HEY Calendar | `Super + Shift + C` | O calendário que vem com o HEY |
| [Basecamp](https://basecamp.com/) | Menu do Omarchy | Um serviço de gerenciamento de projetos que ajuda equipes pequenas a ir mais rápido, com tudo em um só lugar em vez de uma mistura de Trello, Slack, Asana, Notion ou o que quer que seja. Também feito pela 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | O chatbot de IA mais popular do mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | O chatbot da xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Um dos serviços de mensagens mais populares do mundo. Ele abre com a extensão WhatsApp Slim do Omarchy, que faz com que ele siga o seu tema e recolhe a lista de conversas quando a janela está estreita |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu do Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para uma nova postagem) | Onde as notícias surgem primeiro |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A plataforma de vídeo mais popular do mundo |
| [Netflix](https://www.netflix.com/) | Menu do Omarchy | Incluído em novas instalações |
| [Zoom](https://zoom.us/) | Menu do Omarchy | O sistema de videochamadas mais popular usado nos EUA. O Omarchy encapsula o cliente web do Zoom, e os links de reunião do Zoom abrem direto nele. Reuniões de 40 minutos podem ser realizadas sem uma conta paga |
| [Discord](https://discord.com/) | Menu do Omarchy | Onde a maioria das comunidades de jogos e de código aberto se reúne, incluindo [a do próprio Omarchy](https://discord.gg/tXFUdasqhY) |

O [Spotify](22-commercial-apps-services.md#spotify) também é um aplicativo web, em `Super + Shift + M`. A edição da China troca os serviços que não funcionam na China continental por serviços locais; veja [iniciando aplicativos](10-hotkeys.md#launching-apps).

## Aplicativos da Microsoft

Selecione _Instalar > Serviço > Microsoft_ para adicionar Outlook, Word, Excel, PowerPoint, Teams e OneDrive como aplicativos web. Cada aplicativo tem seu próprio iniciador e abre diretamente, usando as URLs comerciais do Microsoft 365 e o seu perfil de navegador existente. Eles abrem nas mesmas janelas sem moldura que os outros aplicativos web do Omarchy; eles não instalam o cliente separado Teams for Linux.

Remova o pacote com _Remover > Serviço > Microsoft_, ou remova aplicativos individuais com _Remover > Aplicativo Web_. Você também pode instalar apenas os aplicativos que quiser por meio de _Instalar > Aplicativo Web_.

### Outras nuvens da Microsoft e perfis de trabalho

Para uma nuvem governamental ou soberana, edite a URL na linha `Exec=` no iniciador relevante em `~/.local/share/applications/`, como `Microsoft Teams.desktop`, usando a URL fornecida pela sua organização. Escreva qualquer `%` literal nessa linha como `%%`. As alterações entram em vigor na próxima inicialização. Executar o instalador do pacote novamente substitui seus iniciadores pelas URLs padrão.

Para manter as contas de trabalho separadas, acrescente um diretório de dados do navegador à linha `Exec=` de cada iniciador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitua o diretório de exemplo por um caminho absoluto de sua escolha e use o mesmo caminho para todos os seis iniciadores para compartilhar as contas de trabalho entre eles. Os aplicativos web usam o navegador compatível selecionado do Omarchy, recorrendo ao Chrome, depois ao Chromium, quando o navegador padrão não é compatível.
