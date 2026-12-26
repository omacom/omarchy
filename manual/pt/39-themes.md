# Temas

Um tema define as cores e a imagem de fundo de todo o sistema de uma só vez. O Omarchy inclui vinte e três temas bonitos. Pode alternar entre eles através de _Appearance > Theme > Choose_ no menu do Omarchy (`Super + Space`) ou saltar diretamente para o seletor de temas com `Super + Ctrl + T`.

Cada tema aplica o estilo ao ambiente de trabalho, ao terminal, ao Neovim, ao Activity Monitor (btop), ao seu navegador (Chrome, Chromium, Edge ou Brave) e a toda a shell do Omarchy: barra superior, menu, notificações, janelas instantâneas de volume e brilho e ecrã de bloqueio. No Obsidian, tem de selecionar manualmente o tema do Omarchy através de _Appearance > Themes_ dentro da aplicação.

Os temas têm um conjunto de imagens de fundo entre as quais pode escolher com `Super + Ctrl + W`. Consulte [imagens de fundo](40-backgrounds.md) para adicionar as suas.

Pode encontrar ainda mais temas na [página de temas extra](https://omarchy.org/themes/) ou até [criar o seu próprio tema](43-making-your-own-theme.md).

### Cursores do rato

Abra _Appearance > Cursors > Choose_ para pré-visualizar os conjuntos nas suas cores atuais. **Kite**, o predefinido, tem um ponteiro dobrado e um anel giratório. **Arcade** combina extremidades em degraus e uma ampulheta em píxeis com os ícones Arcade. Ambos acompanham as suas cores quando muda de tema. Escolha **Adwaita** para voltar ao cursor padrão.

Os temas de cursor que instalar, a partir de um pacote ou em `~/.local/share/icons`, aparecem no mesmo seletor com a sua própria pré-visualização. Mantêm as suas próprias cores.

Também pode executar `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Instale um conjunto a partir de um repositório Git em _Appearance > Cursors > Install_ ou com `omarchy cursors install <git-url>`. Para remover um, use _Appearance > Cursors > Remove_ ou `omarchy cursors remove <name>`. Remover o conjunto ativo repõe o Kite.

O ponteiro do ambiente de trabalho muda imediatamente. Se uma janela continuar a mostrar o ponteiro anterior, feche e volte a abrir a aplicação a partir do lançador. As aplicações Qt, Electron, XWayland e Flatpak podem manter o cursor que carregaram no arranque. Um terminal que já estivesse aberto pode transmitir a escolha anterior aos seus processos filhos.

### Ícones das aplicações

Os ícones no lançador de aplicações e na dock são desenhados nas cores do seu tema, por isso mudam juntamente com ele. Provêm de um conjunto de ícones, que escolhe separadamente do tema em _Appearance > Icons > Choose_, a partir de pré-visualizações de cada conjunto, da mesma forma que escolhe um tema:

- _Papercraft_ é o predefinido: tudo o que vem instalado, desenhado num único estilo. As aplicações conhecidas pelo seu logótipo, como o Chrome, o HEY ou o YouTube, mantêm a sua forma e assumem as cores do tema.
- _Arcade_ desenha as mesmas aplicações como arte em píxeis de 8 bits, como faria uma consola de jogos antiga.
- _Original_ mostra cada aplicação com o ícone que o seu criador lhe deu.

#### Instalar e criar conjuntos de ícones

Pode instalar um conjunto de ícones criado por outra pessoa com _Appearance > Icons > Install_ (ou `omarchy icons install <git url>`), e removê-lo novamente em _Appearance > Icons > Remove_. _Appearance > Icons > Update_ obtém a versão mais recente dos conjuntos que instalou.

Para criar o seu próprio conjunto, coloque os seus ícones em `~/.config/omarchy/icons/<name>/`, um ficheiro por aplicação, com o nome indicado na linha `Icon=` do ficheiro `.desktop` da aplicação (a sua entrada no lançador):

- Um ficheiro com a extensão `.svg` é mostrado tal como está.
- Um ficheiro com a extensão `.svg.tpl` é desenhado nas cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde deve ir uma cor.
- Adicione um `preview.png` para mostrar o seu conjunto no seletor. Sem ele, o Omarchy desenha uma pré-visualização a partir dos seus ícones.

O conjunto predefinido em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para alterar um único ícone do conjunto predefinido, coloque a sua versão em `~/.config/omarchy/icons/papercraft/`.

### Arranque e início de sessão

O ecrã que pede a palavra-passe da unidade quando o computador arranca, e o ecrã de início de sessão, também acompanham o tema. Sempre que muda de tema, eles adotam a sua imagem de fundo, o texto, a cor de destaque e os vermelhos, por isso não há um design de desbloqueio separado para escolher. Nos Macs com Apple Silicon, o ecrã da palavra-passe da unidade mantém o aspeto predefinido do Omarchy, independentemente do tema.

![O ecrã da palavra-passe da unidade em três temas, cada um com o logótipo do Omarchy e o campo da palavra-passe nas cores desse tema](images/themes-login.webp)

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
