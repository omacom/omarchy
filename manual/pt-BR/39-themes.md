# Temas

Um tema define as cores e o plano de fundo de todo o sistema de uma só vez. O Omarchy vem com trinta temas lindos. Você pode escolher entre eles via _Appearance > Theme > Choose_ no menu do Omarchy (`Super + Space`) ou ir direto ao seletor de temas usando `Super + Ctrl + T`.

Cada tema estiliza a área de trabalho, o terminal, o Neovim, o Activity Monitor (btop), seu navegador (Chrome, Chromium, Edge ou Brave) e todo o shell do Omarchy: barra superior, menu, notificações, pop-ups de volume e brilho e a tela de bloqueio. No Obsidian, você precisa selecionar manualmente o tema do Omarchy via _Appearance > Themes_ dentro do aplicativo.

Os temas têm um conjunto de imagens de plano de fundo entre as quais você pode escolher usando `Super + Ctrl + W`. Veja [planos de fundo](40-backgrounds.md) para adicionar as suas.

_Vintage Machines_ é um cartão próprio perto do fim. Pressione `Enter` para abri-lo e escolher entre _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ e _Omac OS X_, que transformam toda a área de trabalho em outro computador, com seus próprios ícones, ponteiros, barras de título, barra, protetor de tela e tela de bloqueio. `Escape` volta.

O último cartão, _More themes_, abre os temas criados pela comunidade em [themes.omarchy.org](https://themes.omarchy.org). Digite para pesquisar e pressione `Enter` para instalar aquele que você escolheu e mudar para ele. _Appearance > Theme > Update_ obtém as versões mais recentes deles. Você também pode [criar seu próprio tema](43-making-your-own-theme.md).

### Cursores do mouse

Abra _Appearance > Cursors > Choose_ para pré-visualizar os conjuntos nas suas cores atuais. **Kite**, o padrão, tem um ponteiro dobrado e um anel giratório. **Arcade** combina bordas escalonadas e uma ampulheta de pixels com os ícones Arcade. **Monolith** é o sóbrio: uma cunha sem cauda, bordas retas e cantos duros por inteiro, e um anel de blocos para a espera. Os três acompanham suas cores quando você troca de tema. Escolha **Adwaita** para voltar ao cursor padrão.

Temas de cursor que você mesmo instala, a partir de um pacote ou em `~/.local/share/icons`, aparecem no mesmo seletor com sua própria prévia. Eles mantêm suas próprias cores.

Você também pode executar `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Instale um conjunto a partir de um repositório Git em _Appearance > Cursors > Install_ ou com `omarchy cursors install <git-url>`. Para remover um, use _Appearance > Cursors > Remove_ ou `omarchy cursors remove <name>`. Remover o conjunto ativo traz o Kite de volta.

O ponteiro da área de trabalho muda na hora. Se uma janela ainda mostrar o ponteiro anterior, feche e reabra o aplicativo pelo iniciador. Aplicativos Qt, Electron, XWayland e Flatpak podem manter o cursor que carregaram na inicialização. Um terminal que você já tinha aberto pode passar a escolha anterior para seus filhos.

### Ícones de aplicativos

Os ícones no iniciador de aplicativos e na dock são desenhados nas cores do seu tema, então mudam junto com ele. Eles vêm de um conjunto de ícones, que você escolhe separadamente do tema em _Appearance > Icons > Choose_, a partir das prévias de cada conjunto, do mesmo jeito que escolhe um tema:

- _Papercraft_ é o padrão: tudo o que vem instalado, desenhado em um único estilo. Aplicativos conhecidos pelo logotipo, como Chrome, HEY ou YouTube, mantêm seu formato e assumem as cores do tema.
- _Arcade_ desenha os mesmos aplicativos como pixel art de 8 bits, como faria um console de videogame antigo.
- _Original_ mostra cada aplicativo com o ícone que seu criador lhe deu.

#### Instalando e criando conjuntos de ícones

Você pode instalar um conjunto de ícones que outra pessoa criou com _Appearance > Icons > Install_ (ou `omarchy icons install <git url>`), e removê-lo de novo em _Appearance > Icons > Remove_. _Appearance > Icons > Update_ busca a versão mais recente dos conjuntos que você instalou.

Para criar o seu, coloque seus ícones em `~/.config/omarchy/icons/<name>/`, um arquivo por aplicativo, nomeado a partir da linha `Icon=` do arquivo `.desktop` do aplicativo (sua entrada no iniciador):

- Um arquivo terminado em `.svg` é exibido como está.
- Um arquivo terminado em `.svg.tpl` é desenhado nas cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde vai uma cor.
- Adicione um `preview.png` para mostrar seu conjunto no seletor. Sem ele, o Omarchy desenha uma prévia a partir dos seus ícones.

O conjunto padrão em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para alterar um único ícone do conjunto padrão, coloque sua versão em `~/.config/omarchy/icons/papercraft/`.

### Inicialização e login

A tela que pede a senha do seu disco quando o computador liga, e a tela de login, também acompanham o tema. Toda vez que você troca de tema, elas assumem seu plano de fundo, suas cores de texto, de destaque e vermelha, e sua própria imagem no lugar do logotipo do Omarchy, se ele tiver uma, então não há um visual de desbloqueio separado para escolher. Um tema também pode ter uma imagem para a tela de desligamento. Em Macs com Apple Silicon, a tela da senha do disco mantém o visual padrão do Omarchy seja qual for o tema.

![A tela da senha do disco em três temas, cada um com o logotipo do Omarchy e o campo de senha nas cores daquele tema](images/themes-login.webp)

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
