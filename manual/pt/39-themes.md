# Temas

Um tema define as cores e o fundo de todo o sistema de uma só vez. O Omarchy traz vinte e três temas bonitos. Pode selecionar entre eles através de _Aparência > Tema > Escolher_ no menu do Omarchy (`Super + Space`) ou saltar diretamente para o seletor de temas com `Super + Ctrl + T`.

Cada tema dá estilo ao ambiente de trabalho, ao terminal, ao Neovim, ao Activity Monitor (btop), ao navegador (Chrome, Chromium, Edge ou Brave) e a toda a shell do Omarchy: barra superior, menu, notificações, janelas flutuantes de volume e brilho, e o ecrã de bloqueio. No Obsidian, tem de selecionar manualmente o tema Omarchy através de _Aparência > Temas_ dentro da aplicação.

Os temas têm um conjunto de imagens de fundo entre as quais pode escolher com `Super + Ctrl + W`. Veja [fundos](40-backgrounds.md) para adicionar as suas.

O último cartão, _Mais temas_, abre os temas criados pela comunidade em [themes.omarchy.org](https://themes.omarchy.org). Escreva para pesquisar e prima `Enter` para instalar aquele que escolheu e mudar para ele. _Aparência > Tema > Atualizar_ obtém as versões mais recentes dos temas. Também pode [criar o seu próprio tema](43-making-your-own-theme.md).

### Cursores do rato

Abra _Aparência > Cursores > Escolher_ para pré-visualizar os conjuntos nas suas cores atuais. O **Kite**, o predefinido, tem um ponteiro dobrado e um anel giratório. O **Arcade** combina arestas escalonadas e uma ampulheta em píxeis com os ícones Arcade. O **Monolith** é o sóbrio: uma cunha sem cauda, arestas direitas e cantos duros do princípio ao fim, e um anel de blocos para a espera. Os três acompanham as cores sempre que muda de tema. Escolha **Adwaita** para voltar ao cursor padrão.

Os temas de cursor que instale por sua conta, a partir de um pacote ou para `~/.local/share/icons`, aparecem no mesmo seletor com a respetiva pré-visualização. Mantêm as suas próprias cores.

Também pode executar `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Instale um conjunto a partir de um repositório Git em _Aparência > Cursores > Instalar_ ou com `omarchy cursors install <git-url>`. Para remover um, utilize _Aparência > Cursores > Remover_ ou `omarchy cursors remove <name>`. Ao remover o conjunto ativo, o Kite volta.

O ponteiro do ambiente de trabalho muda de imediato. Se uma janela continuar a mostrar o ponteiro anterior, feche a aplicação e volte a abri-la a partir do lançador. As aplicações Qt, Electron, XWayland e Flatpak podem manter o cursor que carregaram no arranque. Um terminal que já estivesse aberto pode transmitir a escolha anterior aos processos filhos.

### Ícones das aplicações

Os ícones no lançador de aplicações e na dock são desenhados nas cores do tema, por isso mudam juntamente com ele. Provêm de um conjunto de ícones, que escolhe separadamente do tema em _Aparência > Ícones > Escolher_, a partir das pré-visualizações de cada conjunto, da mesma forma que escolhe um tema:

- _Papercraft_ é o predefinido: tudo o que vem instalado, desenhado num único estilo. As aplicações conhecidas pelo logótipo, como o Chrome, a HEY ou o YouTube, mantêm a forma e adotam as cores do tema.
- _Arcade_ desenha as mesmas aplicações como pixel art de 8 bits, como faria uma consola de jogos antiga.
- _Original_ mostra cada aplicação com o ícone que o seu criador lhe deu.

#### Instalar e criar conjuntos de ícones

Pode instalar um conjunto de ícones criado por outra pessoa com _Aparência > Ícones > Instalar_ (ou `omarchy icons install <git url>`) e removê-lo novamente em _Aparência > Ícones > Remover_. _Aparência > Ícones > Atualizar_ obtém a versão mais recente dos conjuntos instalados.

Para criar o seu, coloque os ícones em `~/.config/omarchy/icons/<name>/`, um ficheiro por aplicação, com o nome correspondente à linha `Icon=` do ficheiro `.desktop` da aplicação (a respetiva entrada do lançador):

- Um ficheiro terminado em `.svg` é mostrado tal como está.
- Um ficheiro terminado em `.svg.tpl` é desenhado nas cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde vai uma cor.
- Adicione um `preview.png` para mostrar o conjunto no seletor. Sem um, o Omarchy desenha uma pré-visualização a partir dos ícones.

O conjunto predefinido em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para alterar um único ícone do conjunto predefinido, coloque a sua versão em `~/.config/omarchy/icons/papercraft/`.

### Arranque e início de sessão

O ecrã que pede a palavra-passe do disco quando o computador arranca, e o ecrã de início de sessão, também seguem o tema. Sempre que muda de tema, estes adotam o respetivo fundo, texto, cor de destaque e vermelhos, bem como a sua própria imagem em vez do logótipo do Omarchy, se o tema tiver uma, por isso não há um design de desbloqueio separado para escolher. Um tema também pode ter uma imagem para o ecrã de encerramento. Em Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy qualquer que seja o tema.

![O ecrã da palavra-passe do disco em três temas, cada um com o logótipo do Omarchy e o campo da palavra-passe nas cores desse tema](images/themes-login.webp)

### Os temas

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
