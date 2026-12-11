# Aplicações Web

Uma aplicação web é um site na sua própria janela sem moldura, com a sua própria entrada no menu do Omarchy e na grelha de aplicações e, se quiser, a sua própria tecla de atalho. Parece uma aplicação, mas por baixo é o seu navegador. O Omarchy vem com um conjunto delas, e pode adicionar qualquer site.

## Adicionar as suas próprias

Adicione uma aplicação web utilizando _Install > Web App_ no menu do Omarchy (`Super + Space`). Vai pedir-lhe o nome da aplicação, o URL da aplicação e o URL do ícone, se não conseguir obter o ícone do próprio site. Pode obter excelentes ícones PNG para muitas aplicações web populares em [Dashboard Icons](https://dashboardicons.com).

Ficará depois acessível através do menu do Omarchy (`Super + Space`). Para lhe atribuir uma tecla de atalho, ou alterar uma das existentes, vá a _Setup > Keyboard > Keybindings_.

Se quiser remover uma aplicação web, basta ir a _Remove > Web App_ no menu do Omarchy.

Duas coisas que deve saber:

- É melhor iniciar sessão em todas as suas contas utilizando um navegador normal antes de utilizar as aplicações web. A janela sem moldura não funciona bem com o 1Password, por isso é mais fácil já ter a sessão iniciada.
- Quando estiver numa aplicação web, pode copiar o URL atual para a área de transferência utilizando `Alt + Shift + L`.

## As aplicações web que vêm instaladas

| Aplicação web | Tecla de atalho | O que é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para um novo e-mail) | Um serviço de e-mail que é uma excelente alternativa para quem está farto do Gmail, do Outlook ou do Apple Mail. É feito pela [37signals](https://37signals.com/), onde o Omarchy teve origem |
| HEY Calendar | `Super + Shift + C` | O calendário que vem com o HEY |
| [Basecamp](https://basecamp.com/) | Menu do Omarchy | Um serviço de gestão de projetos que ajuda pequenas equipas a avançar mais depressa, com tudo num só lugar em vez de uma salgalhada de Trello, Slack, Asana, Notion ou o que quer que seja. Também feito pela 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | O chatbot de IA mais popular do mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | O chatbot da xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Um dos serviços de mensagens mais populares do mundo. Abre com a extensão WhatsApp Slim do Omarchy, que o faz seguir o seu tema e recolhe a lista de conversas quando a janela é estreita |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu do Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para uma nova publicação) | Onde as notícias surgem primeiro |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A plataforma de vídeo mais popular do mundo |
| [Netflix](https://www.netflix.com/) | Menu do Omarchy | Incluído nas instalações novas |
| [Zoom](https://zoom.us/) | Menu do Omarchy | O sistema de videochamada mais popular usado nos EUA. O Omarchy envolve o cliente web do Zoom, e as ligações de reuniões do Zoom abrem diretamente nele. Podem realizar-se reuniões de 40 minutos sem uma conta paga |
| [Discord](https://discord.com/) | Menu do Omarchy | Onde se reúne a maioria das comunidades de gaming e de código aberto, incluindo [a do próprio Omarchy](https://discord.gg/tXFUdasqhY) |

O [Spotify](22-commercial-apps-services.md#spotify) também é uma aplicação web, em `Super + Shift + M`. A edição para a China troca os serviços que não funcionam na China continental por serviços locais; consulte [iniciar aplicações](10-hotkeys.md#launching-apps).

## Aplicações da Microsoft

Selecione _Install > Service > Microsoft_ para adicionar o Outlook, o Word, o Excel, o PowerPoint, o Teams e o OneDrive como aplicações web. Cada aplicação tem o seu próprio lançador e abre diretamente, utilizando os URLs comerciais do Microsoft 365 e o seu perfil de navegador existente. Abrem nas mesmas janelas sem moldura que as outras aplicações web do Omarchy; não instalam o cliente separado Teams for Linux.

Remova o pacote com _Remove > Services > Microsoft_, ou remova aplicações individuais com _Remove > Web App_. Também pode instalar apenas as aplicações que quiser através de _Install > Web App_.

### Outras nuvens Microsoft e perfis de trabalho

Para uma nuvem governamental ou soberana, edite o URL na linha `Exec=` no lançador relevante em `~/.local/share/applications/`, como `Microsoft Teams.desktop`, utilizando o URL fornecido pela sua organização. Escreva qualquer `%` literal nessa linha como `%%`. As alterações aplicam-se no próximo arranque. Executar novamente o instalador do pacote substitui os seus lançadores pelos URLs predefinidos.

Para manter as sessões de trabalho separadas, acrescente um diretório de dados do navegador à linha `Exec=` de cada lançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitua o diretório de exemplo por um caminho absoluto à sua escolha e utilize o mesmo caminho nos seis lançadores para partilhar as sessões de trabalho entre eles. As aplicações web utilizam o navegador suportado selecionado do Omarchy, recorrendo ao Chrome, depois ao Chromium, quando o navegador predefinido não é suportado.
