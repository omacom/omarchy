# Aplicações Web

Uma aplicação web é um site na sua própria janela sem moldura, com a sua própria entrada no menu Omarchy e na grelha de aplicações e, se quiser, o seu próprio atalho de teclado. Parece uma aplicação, mas por baixo é o seu browser. O Omarchy já traz um conjunto delas, e pode adicionar qualquer site.

## Adicionar as suas próprias

Adicione uma aplicação web através de _Install > Web App_ no menu Omarchy (`Super + Space`). Vai pedir-lhe o nome da aplicação, o URL da aplicação e o URL do ícone, caso não consiga obter o ícone a partir do próprio site. Pode obter excelentes ícones PNG para muitas aplicações web populares em [Dashboard Icons](https://dashboardicons.com).

Ficará depois acessível através do menu Omarchy (`Super + Space`). Para lhe atribuir um atalho de teclado, ou alterar um dos existentes, vá a _Setup > Keyboard > Keybindings_.

Se quiser remover uma aplicação web, basta ir a _Remove > Web App_ no menu Omarchy.

Duas coisas a saber:

- É melhor iniciar sessão em todas as suas contas num browser normal antes de utilizar as aplicações web. A janela sem moldura não funciona bem com o 1Password, por isso é mais fácil já ter a sessão iniciada.
- Quando estiver numa aplicação web, pode copiar o URL atual para a área de transferência com `Alt + Shift + L`.

## As aplicações web que vêm instaladas

| Aplicação web | Atalho de teclado | O que é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para um novo e-mail) | Um serviço de e-mail que é uma excelente alternativa para quem está farto do Gmail, do Outlook ou do Apple Mail. É feito pela [37signals](https://37signals.com/), onde o Omarchy nasceu |
| HEY Calendar | `Super + Shift + C` | O calendário que vem com o HEY |
| [Basecamp](https://basecamp.com/) | menu Omarchy | Um serviço de gestão de projetos que ajuda as pequenas equipas a avançar mais depressa, com tudo num só lugar em vez de uma miscelânea de Trello, Slack, Asana, Notion ou seja lá o que for. Também feito pela 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | O chatbot de IA mais popular do mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | O chatbot da xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Um dos serviços de mensagens mais populares do mundo. Abre com a extensão WhatsApp Slim do Omarchy, que o faz seguir o seu tema e recolhe a lista de conversas quando a janela é estreita |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para uma nova publicação) | Onde surgem as notícias |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A plataforma de vídeo mais popular do mundo |
| [Netflix](https://www.netflix.com/) | menu Omarchy | Incluído nas novas instalações |
| [Zoom](https://zoom.us/) | menu Omarchy | O sistema de videochamadas mais popular nos EUA. O Omarchy integra o cliente web do Zoom, e os links de reuniões do Zoom abrem diretamente nele. É possível realizar reuniões de 40 minutos sem uma conta paga |
| [Discord](https://discord.com/) | menu Omarchy | Onde se juntam a maioria das comunidades de gaming e de open source, incluindo [a do próprio Omarchy](https://discord.gg/tXFUdasqhY) |

O [Spotify](22-commercial-apps-services.md#spotify) também é uma aplicação web, em `Super + Shift + M`. A edição da China troca os serviços que não funcionam na China continental por serviços locais; veja [iniciar aplicações](10-hotkeys.md#launching-apps).

## Aplicações Microsoft

Selecione _Install > Service > Microsoft_ para adicionar o Outlook, o Word, o Excel, o PowerPoint, o Teams e o OneDrive como aplicações web. Cada aplicação tem o seu próprio lançador e abre diretamente, com os URLs comerciais do Microsoft 365 e o seu perfil de browser existente. Abrem nas mesmas janelas sem moldura que as outras aplicações web do Omarchy; não instalam o cliente separado Teams for Linux.

Remova o pacote com _Remove > Service > Microsoft_, ou remova aplicações individuais com _Remove > Web App_. Também pode instalar apenas as aplicações que quer através de _Install > Web App_.

### Outras clouds Microsoft e perfis de trabalho

Para uma cloud governamental ou soberana, edite o URL na linha `Exec=` do lançador relevante em `~/.local/share/applications/`, como `Microsoft Teams.desktop`, com o URL fornecido pela sua organização. Escreva qualquer `%` literal nessa linha como `%%`. As alterações aplicam-se no próximo arranque. Se executar novamente o instalador do pacote, este substitui os respetivos lançadores pelos URLs predefinidos.

Para manter separados os inícios de sessão de trabalho, adicione um diretório de dados do browser à linha `Exec=` de cada lançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitua o diretório de exemplo por um caminho absoluto à sua escolha e utilize o mesmo caminho em todos os seis lançadores para partilhar entre eles os inícios de sessão de trabalho. As aplicações web utilizam o browser suportado selecionado pelo Omarchy e, quando o browser predefinido não é suportado, recorrem ao Chrome e depois ao Chromium.
