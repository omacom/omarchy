# Aplicativos Web

Um aplicativo web é um site em sua própria janela sem moldura, com sua própria entrada no menu do Omarchy e na grade de aplicativos e, se você quiser, seu próprio atalho. Ele parece um aplicativo, mas por baixo é o seu navegador. O Omarchy vem com um conjunto deles, e você pode adicionar qualquer site.

## Adicionando os seus próprios

Adicione um aplicativo web usando _Install > Web App_ no menu do Omarchy (`Super + Space`). Ele vai pedir o nome do aplicativo, a URL do aplicativo e a URL do ícone, se não conseguir obter o ícone do próprio site. Você pode conseguir ótimos ícones em PNG para muitos aplicativos web populares no [Dashboard Icons](https://dashboardicons.com).

Ele ficará acessível pelo menu do Omarchy (`Super + Space`). Para atribuir um atalho a ele, ou alterar um dos existentes, vá para _Setup > Keyboard > Keybindings_.

Se quiser remover um aplicativo web, basta ir para _Remove > Web App_ no menu do Omarchy.

Duas coisas para saber:

- É melhor entrar em todas as suas contas usando um navegador comum antes de usar os aplicativos web. A janela sem moldura não funciona bem com o 1Password, então é mais fácil já estar logado.
- Quando estiver em um aplicativo web, você pode copiar a URL atual para a área de transferência usando `Alt + Shift + L`.

## Os aplicativos web que vêm instalados

| Aplicativo web | Atalho | O que é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para um novo e-mail) | Um serviço de e-mail que é uma ótima alternativa para quem está cansado do Gmail, Outlook ou Apple Mail. É feito pela [37signals](https://37signals.com/), onde o Omarchy surgiu |
| HEY Calendar | `Super + Shift + C` | O calendário que vem com o HEY |
| [Basecamp](https://basecamp.com/) | Menu do Omarchy | Um serviço de gerenciamento de projetos que ajuda equipes pequenas a avançar mais rápido, com tudo em um só lugar em vez de uma mistura de Trello, Slack, Asana, Notion ou o que for. Também feito pela 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | O chatbot de IA mais popular do mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | O chatbot da xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Um dos serviços de mensagens mais populares do mundo. Ele abre com a extensão WhatsApp Slim do Omarchy, que faz com que ele siga o seu tema e recolhe a lista de conversas quando a janela está estreita |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu do Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para uma nova publicação) | Onde as notícias aparecem primeiro |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A plataforma de vídeo mais popular do mundo |
| [Netflix](https://www.netflix.com/) | Menu do Omarchy | Incluído em novas instalações |
| [Zoom](https://zoom.us/) | Menu do Omarchy | O sistema de videochamada mais popular usado nos EUA. O Omarchy encapsula o cliente web do Zoom, e os links de reuniões do Zoom abrem direto nele. Reuniões de 40 minutos podem ser feitas sem uma conta paga |
| [Discord](https://discord.com/) | Menu do Omarchy | Onde a maioria das comunidades de jogos e de código aberto se reúne, incluindo [a do próprio Omarchy](https://discord.gg/tXFUdasqhY) |

O [Spotify](22-commercial-apps-services.md#spotify) também é um aplicativo web, em `Super + Shift + M`. A edição da China troca os serviços que não funcionam na China continental por serviços locais; veja [iniciar aplicativos](10-hotkeys.md#launching-apps).

## Aplicativos da Microsoft

Selecione _Install > Service > Microsoft_ para adicionar Outlook, Word, Excel, PowerPoint, Teams e OneDrive como aplicativos web. Cada aplicativo tem seu próprio lançador e abre diretamente, usando as URLs comerciais do Microsoft 365 e o seu perfil de navegador existente. Eles abrem nas mesmas janelas sem moldura que os outros aplicativos web do Omarchy; eles não instalam o cliente separado Teams for Linux.

Remova o pacote com _Remove > Services > Microsoft_, ou remova aplicativos individuais com _Remove > Web App_. Você também pode instalar apenas os aplicativos que quiser por meio de _Install > Web App_.

### Outras nuvens da Microsoft e perfis de trabalho

Para uma nuvem governamental ou soberana, edite a URL na linha `Exec=` no lançador relevante em `~/.local/share/applications/`, como `Microsoft Teams.desktop`, usando a URL fornecida pela sua organização. Escreva qualquer `%` literal nessa linha como `%%`. As alterações são aplicadas na próxima abertura. Executar o instalador do pacote novamente substitui seus lançadores pelas URLs padrão.

Para manter os logins de trabalho separados, acrescente um diretório de dados do navegador à linha `Exec=` de cada lançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitua o diretório de exemplo por um caminho absoluto de sua escolha e use o mesmo caminho para todos os seis lançadores para compartilhar os logins de trabalho entre eles. Os aplicativos web usam o navegador compatível selecionado do Omarchy, recorrendo ao Chrome, depois ao Chromium, quando o navegador padrão não é compatível.
