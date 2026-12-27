# Arquivos de configuração (Dotfiles)

Quase tudo no Omarchy é definido em arquivos de texto simples, e alterar sua configuração significa editar um deles. No Linux, eles são chamados de dotfiles, porque ficam em pastas ocultas cujos nomes começam com um ponto. Há dois lugares que você precisa conhecer:

- `~/.config` guarda os seus arquivos, para as suas alterações. As atualizações não mexem neles, exceto na rara ocasião em que uma atualização precisa restaurar uma configuração ao original, e então sua versão é mantida ao lado dela como um arquivo `.bak.<timestamp>`.
- `/usr/share/omarchy` guarda os padrões do próprio Omarchy. Não edite estes arquivos: eles pertencem ao pacote do Omarchy, então suas alterações são simplesmente sobrescritas na próxima atualização. Para alterar um padrão, substitua seu valor em `~/.config`.

A maneira mais fácil de acessá-los é pelo menu do Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ e _Setup > Config > [file]_ abrem as principais configurações no seu editor (Plain em instalações novas, Neovim em máquinas instaladas antes da 4.6; altere isso em _Setup > Defaults > Editor_). Quando você edita um arquivo dessa maneira, tudo o que precisa ser reiniciado é reiniciado para você quando você fecha o editor.

### Os arquivos principais

| Arquivo | Finalidade |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A configuração principal do Hyprland. Carrega os padrões do Omarchy mais os seus arquivos de substituição abaixo. [Saiba mais sobre as configurações do Hyprland](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Suas próprias teclas de atalho e substituições dos padrões. |
| `~/.config/hypr/monitors.lua` | Configurações de monitor que o painel de monitores não cobre, como rotação, modos extras ou manter um monitor desligado. |
| `~/.config/hypr/input.lua` | Controla o layout do seu teclado e as configurações de mouse e trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla espaçamentos, bordas, animações e o restante da aparência. |
| `~/.config/hypr/autostart.lua` | Controla processos extras iniciados com a sessão. |
| `~/.config/omarchy/shell.json` | Controla o shell do Omarchy: posição da barra, layout e widgets, além dos tempos de protetor de tela, bloqueio e inatividade. |
| `~/.config/foot/foot.ini` | Controla o seu terminal (o foot é o padrão). |
| `~/.XCompose` | Define seus emojis de acesso rápido e o preenchimento automático de nome/e-mail. Não se esqueça de executar `omarchy restart xcompose` depois de fazer alterações. |

Se você acabar fazendo muitas alterações para ajustar sua própria configuração, é uma boa ideia fazer backup de todos esses dotfiles. [O Stow é uma ótima maneira de fazer isso](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Restaurando os padrões

Se você fizer uma bagunça na sua configuração, há três níveis de desfazer, do mais leve ao mais drástico:

| O quê | Como | O que faz |
| --- | --- | --- |
| Uma configuração | _Update > Config_ no menu do Omarchy | Restaura a configuração que você escolher para o padrão do Omarchy |
| Todas as configurações | `omarchy reinstall configs` | Restaura todas as configurações para o padrão |
| Configurações e pacotes | `omarchy reinstall` | Reinstala todos os pacotes padrão do Omarchy, coloca você no canal estável (edge no Apple Silicon), faz downgrade de qualquer pacote que esteja novo demais e restaura todos os arquivos de configuração |

As três opções sobrescrevem suas próprias alterações nas configurações que elas restauram, então copie antes tudo o que você quiser manter.

Se o problema veio de uma atualização, e não das suas próprias edições, [volte para um snapshot](48-system-snapshots.md).

### Alterando uma tecla de atalho

Você pode alterar praticamente todos os padrões a partir de `~/.config`, como as teclas de atalho padrão. Edite `~/.config/hypr/bindings.lua` para, digamos, substituir o [Obsidian](https://obsidian.md/) pelo [Joplin](https://joplinapp.org/) (instale com `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

O `o.rebind` remove o atalho existente antes de adicionar o substituto. Ele recebe os mesmos argumentos que o `o.bind`, incluindo auxiliares de inicialização e opções de atalho. Use o `o.bind` para adicionar um atalho, ou o `hl.unbind` para remover um sem substituí-lo.

### Iniciando seus próprios aplicativos com a sessão

Se você quiser que algo seja executado toda vez que fizer login, como um daemon de sincronização, um aplicativo de bate-papo ou seu próprio script, coloque-o em `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Isso inicia o comando como parte da sessão, então ele é encerrado corretamente quando você faz logout novamente.

### Adicionando seus próprios exports, funções e aliases do shell

O Omarchy vem com um monte de aliases ergonômicos e funções úteis, mas é muito comum querer adicionar os seus próprios. Adicione aliases, funções e exports em `~/.bashrc`. Esse arquivo não será sobrescrito nas atualizações. Se você quiser alterar qualquer um dos padrões do Omarchy, também pode fazer isso aqui com segurança.

### Definindo variáveis de ambiente para a área de trabalho

Variáveis que toda a área de trabalho deve enxergar, incluindo aplicativos gráficos, pertencem a arquivos em `~/.config/uwsm/env.d/`. O auxiliar de sessão do Omarchy lê esses arquivos Bash antes de iniciar o Hyprland. Mantenha um terminal funcionando aberto enquanto os edita. Para desativar uma substituição, mova-a para fora de `env.d`. Consulte a [recuperação de login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se uma alteração impedir o login.

### Adicionando suas próprias entradas ao menu

O menu do Omarchy (`Super + Space`) pode ser estendido com suas próprias linhas editando `~/.config/omarchy/extensions/omarchy-menu.jsonc`. As entradas são identificadas por um id com pontos, e é o id que as posiciona na árvore, então `personal` aparece no menu raiz e `personal.notes` aparece dentro dele:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutilize um id existente e você substituirá aquela linha em vez de adicionar uma nova. O arquivo vem com todos os campos disponíveis documentados como comentários.

### Executando scripts em eventos do sistema

O Omarchy dispara hooks em alguns momentos, e você pode pendurar seus próprios scripts neles. Eles ficam em `~/.config/omarchy/hooks/<event>.d/`, um diretório por evento, e todo arquivo ali que não termina em `.sample` é executado com bash, como seu usuário, quando o evento acontece:

| Evento | Quando é executado |
| ----- | ------------ |
| `post-boot` | Logo depois que a área de trabalho foi iniciada |
| `post-update` | Perto do fim do `omarchy update`, depois dos pacotes, das migrações e das reinicializações de serviços, antes que as ferramentas do mise sejam atualizadas |
| `pre-refresh-pacman` | Depois que o `omarchy refresh pacman` ressincroniza a configuração de pacotes, antes de atualizar os pacotes; uma troca de canal o executa durante essa mesma etapa de atualização |
| `theme-set` | Depois de uma alteração de tema (nome do tema em `$1`) |
| `font-set` | Depois de uma alteração de fonte (nome da fonte em `$1`) |
| `battery-low` | Quando a bateria fica baixa (porcentagem em `$1`) |

Cada um desses diretórios já contém um arquivo `.sample` mostrando o formato de um hook. Retire o `.sample` do nome para colocá-lo para trabalhar. Para instalar um script que você escreveu em outro lugar, use `omarchy hook install post-boot ~/my-hook`, que o copia para lá e o torna executável.

Duas observações sobre os hooks de pacotes:

- `pre-refresh-pacman` é onde pertencem repositórios personalizados ou linhas `IgnorePkg`, já que ele é executado antes da transação de pacotes.
- Um hook que usa `sudo` não pedirá sua senha novamente: o `post-update` é executado enquanto a autorização sudo do `omarchy update` ainda está válida, e o `pre-refresh-pacman` é executado logo depois que o próprio `omarchy refresh pacman` usou sudo.

### Mexendo no próprio Omarchy

Olha, este computador é seu. Você pode fazer o que quiser com ele. Mas, se você insistir em alterar os arquivos internos do Omarchy, não edite `/usr/share/omarchy`. Em vez disso, mude para o canal dev em _Update > Channel > Dev_. Isso vincula o Omarchy a um checkout git do código-fonte em `~/omarchy`, que você pode alterar à vontade. Não tem ninguém aqui pra te dizer o que fazer!
