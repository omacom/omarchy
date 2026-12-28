# Aplicações Web

Uma aplicação web é um site numa janela própria sem moldura, com a sua própria entrada no menu do Omarchy e na grelha de aplicações e, se quiser, o seu próprio atalho de teclado. Parece uma aplicação, mas por baixo está o seu navegador. O Omarchy inclui um conjunto delas, e pode adicionar qualquer site.

## Adicionar as suas próprias

Adicione uma aplicação web através de _Instalar > Aplicação Web_ no menu do Omarchy (`Super + Space`). Vai pedir-lhe o nome da aplicação, o URL da aplicação e o URL do ícone, se não conseguir obter o ícone a partir do próprio site. Pode encontrar excelentes ícones PNG para muitas aplicações web populares em [Dashboard Icons](https://dashboardicons.com).

Ficará depois acessível através do menu do Omarchy (`Super + Space`). Para lhe atribuir um atalho de teclado, ou alterar um dos existentes, aceda a _Configuração > Teclado > Atalhos de teclado_.

Se quiser remover uma aplicação web, basta aceder a _Remover > Aplicação Web_ no menu do Omarchy.

Duas coisas a saber:

- É preferível iniciar sessão em todas as suas contas com um navegador normal antes de utilizar as aplicações web. A janela sem moldura não funciona bem com o 1Password, por isso é mais fácil já ter sessão iniciada.
- Quando estiver numa aplicação web, pode copiar o URL atual para a área de transferência com `Alt + Shift + L`.

## As aplicações web incluídas na instalação

| Aplicação Web | Atalho de teclado | O que é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para um novo e-mail) | Um serviço de e-mail que é uma excelente alternativa para quem está cansado do Gmail, do Outlook ou do Apple Mail. É desenvolvido pela [37signals](https://37signals.com/), onde o Omarchy teve origem |
| HEY Calendar | `Super + Shift + C` | O calendário incluído no HEY |
| [Basecamp](https://basecamp.com/) | Menu do Omarchy | Um serviço de gestão de projetos que ajuda as pequenas equipas a avançar mais rapidamente, com tudo num só lugar em vez de uma mistura confusa de Trello, Slack, Asana, Notion ou o que quer que seja. Também desenvolvido pela 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | O chatbot de IA mais popular do mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | O chatbot da xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Um dos serviços de mensagens mais populares do mundo. Abre com a extensão WhatsApp Slim do Omarchy, que o faz seguir o seu tema e recolhe a lista de conversas quando a janela é estreita |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para uma nova publicação) | Onde as notícias surgem primeiro |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A plataforma de vídeo mais popular do mundo |
| [Netflix](https://www.netflix.com/) | Menu do Omarchy | Incluído nas novas instalações |
| [Zoom](https://zoom.us/) | Menu do Omarchy | O sistema de videochamadas mais popular utilizado nos EUA. O Omarchy integra o cliente web do Zoom, e as ligações para reuniões do Zoom abrem diretamente nele. É possível realizar reuniões de 40 minutos sem uma conta paga |
| [Discord](https://discord.com/) | Menu do Omarchy | Onde se reúnem a maioria das comunidades de jogos e de código aberto, incluindo [a própria comunidade do Omarchy](https://discord.gg/tXFUdasqhY) |

O [Spotify](22-commercial-apps-services.md#spotify) também é uma aplicação web, em `Super + Shift + M`. A edição para a China troca os serviços que não funcionam na China continental por serviços locais; consulte [iniciar aplicações](10-hotkeys.md#launching-apps).

## Aplicações Google

As novas instalações incluem um lançador _Google Services_ no menu do Omarchy. Ao abri-lo, ele é substituído pelas aplicações web abaixo.

Selecione _Instalar > Serviço > Google_ para adicionar o Gmail, o Calendar, os Contacts, o Docs, o Drive, o Meet, o Messages, o Photos, o Sheets e o Slides como aplicações web. Remova o pacote com _Remover > Serviço > Google_, ou remova aplicações individuais com _Remover > Aplicação Web_. _Remover > Pré-instalações_ mantém o pacote no lugar.

Duas delas têm atalhos de teclado, que abrem o site quer tenha ou não instalado o pacote: `Super + Shift + Ctrl + G` para o Messages e `Super + Shift + P` para o Photos.

## Aplicações Microsoft

Selecione _Instalar > Serviço > Microsoft_ para adicionar o Outlook, o Word, o Excel, o PowerPoint, o Teams e o OneDrive como aplicações web. Cada aplicação tem o seu próprio lançador e abre diretamente, utilizando os URL comerciais do Microsoft 365 e o seu perfil de navegador existente. Abrem nas mesmas janelas sem moldura que as outras aplicações web do Omarchy; não instalam o cliente separado Teams for Linux.

Remova o pacote com _Remover > Serviço > Microsoft_, ou remova aplicações individuais com _Remover > Aplicação Web_. Também pode instalar apenas as aplicações que pretende através de _Instalar > Aplicação Web_.

### Outras nuvens da Microsoft e perfis de trabalho

Para uma nuvem governamental ou soberana, edite o URL na linha `Exec=` no lançador relevante em `~/.local/share/applications/`, como `Microsoft Teams.desktop`, utilizando o URL fornecido pela sua organização. Escreva qualquer `%` literal nessa linha como `%%`. As alterações aplicam-se no próximo arranque. Se executar novamente o instalador do pacote, ele substitui os respetivos lançadores pelos URL predefinidos.

Para manter as sessões de trabalho separadas, acrescente um diretório de dados do navegador à linha `Exec=` de cada lançador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Substitua o diretório de exemplo por um caminho absoluto à sua escolha e utilize o mesmo caminho para os seis lançadores, para partilhar as sessões de trabalho entre eles. As aplicações web utilizam o navegador suportado selecionado do Omarchy e, quando o navegador predefinido não é suportado, recorrem ao Chrome e depois ao Chromium.
