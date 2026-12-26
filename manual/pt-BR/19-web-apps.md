# Aplicativos Web

Um aplicativo web é um site em sua própria janela sem moldura, com sua própria entrada no menu do Omarchy e na grade de aplicativos e, se você quiser, sua própria tecla de atalho. Ele parece um aplicativo, mas por baixo é o seu navegador. O Omarchy já vem com vários deles, e você pode adicionar qualquer site.

## Adicionando os seus próprios

Adicione um aplicativo web usando _Install > Web App_ no menu do Omarchy (`Super + Space`). Ele pedirá o nome do aplicativo, a URL do aplicativo e a URL do ícone, caso não consiga obter o ícone do próprio site. Você pode obter ótimos ícones em PNG para muitos aplicativos web populares no [Dashboard Icons](https://dashboardicons.com).

Ele ficará então acessível pelo menu do Omarchy (`Super + Space`). Para dar uma tecla de atalho a ele, ou alterar uma das existentes, vá para _Setup > Keyboard > Keybindings_.

Se quiser remover um aplicativo web, basta ir para _Remove > Web App_ no menu do Omarchy.

Duas coisas que você precisa saber:

- É melhor entrar em todas as suas contas usando um navegador comum antes de usar os aplicativos web. A janela sem moldura não funciona bem com o 1Password, então é mais fácil já estar conectado.
- Quando estiver em um aplicativo web, você pode copiar a URL atual para a área de transferência usando `Alt + Shift + L`.

## Os aplicativos web que já vêm instalados

| Aplicativo web | Tecla de atalho | O que é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para um novo e-mail) | Um serviço de e-mail que é uma ótima alternativa para quem cansou do Gmail, do Outlook ou do Apple Mail. É feito pela [37signals](https://37signals.com/), onde o Omarchy nasceu |
| HEY Calendar | `Super + Shift + C` | O calendário que vem com o HEY |
| [Basecamp](https://basecamp.com/) | Menu do Omarchy | Um serviço de gerenciamento de projetos que ajuda equipes pequenas a ir mais rápido, com tudo em um só lugar em vez de uma mistureba de Trello, Slack, Asana, Notion ou seja lá o que for. Também feito pela 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | O chatbot de IA mais popular do mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | O chatbot da xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Um dos serviços de mensagens mais populares do mundo. Ele abre com a extensão WhatsApp Slim do Omarchy, que faz ele seguir o seu tema e recolhe a lista de conversas quando a janela está estreita |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para uma nova publicação) | Onde as notícias surgem primeiro |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A plataforma de vídeos mais popular do mundo |
| [Netflix](https://www.netflix.com/) | Menu do Omarchy | Incluído em instalações novas |
| [Zoom](https://zoom.us/) | Menu do Omarchy | O sistema de videochamadas mais popular usado nos EUA. O Omarchy usa o cliente web do Zoom como base, e os links de reunião do Zoom abrem direto nele. Dá para fazer reuniões de 40 minutos sem uma conta paga |
| [Discord](https://discord.com/) | Menu do Omarchy | Onde fica a maioria das comunidades de jogos e de código aberto, incluindo [a do próprio Omarchy](https://discord.gg/tXFUdasqhY) |

O [Spotify](22-commercial-apps-services.md#spotify) também é um aplicativo web, com `Super + Shift + M`. A edição da China troca os serviços que não funcionam na China continental por serviços locais; veja [iniciando aplicativos](10-hotkeys.md#launching-apps).

## Aplicativos do Google

Instalações novas vêm com um lançador _Google Services_ no menu do Omarchy. Abra-o e ele será substituído pelos aplicativos web abaixo.

Selecione _Install > Service > Google_ para adicionar Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets e Slides como aplicativos web. Remova o pacote com _Remove > Service > Google_, ou remova aplicativos individuais com _Remove > Web App_. _Remove > Preinstalls_ mantém o pacote no lugar.

Dois deles têm teclas de atalho, que abrem o site você tenha instalado o pacote ou não: `Super + Shift + Ctrl + G` para o Messages e `Super + Shift + P` para o Photos.

## Aplicativos da Microsoft

Selecione _Install > Service > Microsoft_ para adicionar Outlook, Word, Excel, PowerPoint, Teams e OneDrive como aplicativos web. Cada aplicativo tem seu próprio lançador e abre diretamente, usando as URLs comerciais do Microsoft 365 e o seu perfil de navegador existente. Eles abrem nas mesmas janelas sem moldura que os outros aplicativos web do Omarchy; eles não instalam o cliente separado Teams for Linux.

Remova o pacote com _Remove > Service > Microsoft_, ou remova aplicativos individuais com _Remove > Web App_. Você também pode instalar apenas os aplicativos que quiser por meio de _Install > Web App_.

### Outras nuvens da Microsoft e perfis de trabalho

Para uma nuvem governamental ou soberana, edite a URL na linha `Exec=` no lançador relevante em `~/.local/share/applications/`, como `Microsoft Teams.desktop`, usando a URL fornecida pela sua organização. Escreva qualquer `%` literal nessa linha como `%%`. As alterações entram em vigor na próxima inicialização. Executar o instalador do pacote novamente substitui os lançadores dele pelas URLs padrão.

Para manter as contas de trabalho separadas, acrescente um diretório de dados do navegador à linha `Exec=` de cada lançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitua o diretório de exemplo por um caminho absoluto da sua escolha e use o mesmo caminho nos seis lançadores para compartilhar as contas de trabalho entre eles. Os aplicativos web usam o navegador compatível selecionado pelo Omarchy, recorrendo ao Chrome e depois ao Chromium quando o navegador padrão não é compatível.
