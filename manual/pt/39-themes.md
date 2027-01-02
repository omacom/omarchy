# Temas

Um tema define as cores e o fundo de todo o sistema de uma só vez. O Omarchy traz trinta temas lindíssimos. Pode selecionar entre eles através de _Aparência > Tema > Escolher_ no menu do Omarchy (`Super + Space`) ou saltar diretamente para o seletor de temas com `Super + Ctrl + T`.

Cada tema dá estilo ao ambiente de trabalho, ao terminal, ao Neovim, ao Activity Monitor (btop), ao seu navegador (Chrome, Chromium, Edge ou Brave) e a toda a shell do Omarchy: barra superior, menu, notificações, janelas flutuantes de volume e brilho e ecrã de bloqueio. No Obsidian, tem de selecionar manualmente o tema do Omarchy através de _Aparência > Temas_ dentro da aplicação.

Os temas têm um conjunto de imagens de fundo entre as quais pode escolher com `Super + Ctrl + W`. Consulte [fundos](40-backgrounds.md) para adicionar as suas.

_Vintage Machines_ é um cartão próprio perto do fim. Prima `Enter` para o abrir e escolha entre _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ e _Omarchy XP_, que transformam todo o ambiente de trabalho noutro computador, com os seus próprios ícones, ponteiros, barras de título, barra, proteção de ecrã e ecrã de bloqueio. `Escape` volta atrás.

O último cartão, _Mais temas_, abre os temas criados pela comunidade em [themes.omarchy.org](https://themes.omarchy.org). Escreva para pesquisar e prima `Enter` para instalar o que escolheu e mudar para ele. _Aparência > Tema > Atualizar_ obtém as versões mais recentes dos mesmos. Também pode [criar o seu próprio tema](43-making-your-own-theme.md).

### Cursores do rato

Abra _Aparência > Cursores > Escolher_ para pré-visualizar os conjuntos nas suas cores atuais. O **Kite**, o predefinido, tem um ponteiro dobrado e um anel a girar. O **Arcade** combina contornos em escada e uma ampulheta em píxeis com os ícones Arcade. O **Monolith** é o sóbrio: uma cunha sem cauda, contornos retos e cantos duros em todo o lado, e um anel de blocos para a espera. Os três acompanham as suas cores quando muda de tema. Escolha **Adwaita** para voltar ao cursor padrão.

Os temas de cursor que instalar por si, a partir de um pacote ou em `~/.local/share/icons`, aparecem no mesmo seletor com a sua própria pré-visualização. Mantêm as suas próprias cores.

Também pode executar `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Instale um conjunto a partir de um repositório Git em _Aparência > Cursores > Instalar_ ou com `omarchy cursors install <git-url>`. Para remover um, utilize _Aparência > Cursores > Remover_ ou `omarchy cursors remove <name>`. Ao remover o conjunto ativo, o Kite volta.

O ponteiro do ambiente de trabalho muda de imediato. Se uma janela ainda mostrar o ponteiro anterior, feche e volte a abrir a aplicação a partir do lançador. As aplicações Qt, Electron, XWayland e Flatpak podem manter o cursor que carregaram no arranque. Um terminal que já tinha aberto pode passar a escolha anterior para os seus processos filhos.

### Ícones das aplicações

Os ícones no lançador de aplicações e na dock são desenhados nas cores do seu tema, por isso mudam juntamente com ele. Vêm de um conjunto de ícones, que escolhe separadamente do tema em _Aparência > Ícones > Escolher_, a partir de pré-visualizações de cada conjunto, da mesma forma que escolhe um tema:

- O _Papercraft_ é o predefinido: tudo o que vem instalado, desenhado num único estilo. As aplicações conhecidas pelo seu logótipo, como o Chrome, o HEY ou o YouTube, mantêm a sua forma e ganham as cores do tema.
- O _Arcade_ desenha as mesmas aplicações como arte em píxeis de 8 bits, como faria uma consola de jogos antiga.
- O _Cutout_ desenha-as como impressões marcantes recortadas à mão, com uma margem de papel. É o conjunto que acompanha o _Bound_.
- O _Original_ mostra cada aplicação com o ícone que o seu criador lhe deu.

#### Instalar e criar conjuntos de ícones

Pode instalar um conjunto de ícones criado por outra pessoa com _Aparência > Ícones > Instalar_ (ou `omarchy icons install <git url>`) e removê-lo novamente em _Aparência > Ícones > Remover_. _Aparência > Ícones > Atualizar_ vai buscar a versão mais recente dos conjuntos que instalou.

Para criar o seu, coloque os seus ícones em `~/.config/omarchy/icons/<name>/`, um ficheiro por aplicação, com o nome da linha `Icon=` do ficheiro `.desktop` da aplicação (a sua entrada no lançador):

- Um ficheiro terminado em `.svg` é mostrado tal como está.
- Um ficheiro terminado em `.svg.tpl` é desenhado nas cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde vai uma cor.
- Adicione um `preview.png` para mostrar o seu conjunto no seletor. Sem um, o Omarchy desenha uma pré-visualização a partir dos seus ícones.

O conjunto predefinido em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para mudar um único ícone do conjunto predefinido, coloque a sua versão em `~/.config/omarchy/icons/papercraft/`.

### Arranque e início de sessão

O ecrã que pede a palavra-passe do disco quando o computador arranca e o ecrã de início de sessão também acompanham o tema. Sempre que muda de tema, eles ganham o seu fundo, as suas cores de texto, de destaque e vermelha, e a sua própria imagem no lugar do logótipo do Omarchy, se tiver uma, por isso não há um design de desbloqueio separado para escolher. Um tema também pode ter uma imagem para o ecrã de encerramento. Nos Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy, seja qual for o tema.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
