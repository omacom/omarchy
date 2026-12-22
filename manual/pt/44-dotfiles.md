# Ficheiros de Configuração (Dotfiles)

Quase tudo no Omarchy está definido em ficheiros de texto simples, e alterar a sua configuração significa editar um deles. No Linux chamam-se dotfiles, porque vivem em pastas ocultas cujos nomes começam com um ponto. Há dois locais a conhecer:

- `~/.config` guarda os seus ficheiros, para as suas alterações. As atualizações não lhes mexem, exceto na rara ocasião em que uma atualização tem de repor uma configuração no seu estado original, e nesse caso a sua versão é mantida ao lado como um ficheiro `.bak.<timestamp>`.
- `/usr/share/omarchy` guarda os valores predefinidos do Omarchy. Não edite estes ficheiros: pertencem ao pacote Omarchy, por isso as suas alterações são simplesmente substituídas na próxima atualização. Para alterar um valor predefinido, substitua o seu valor em `~/.config`.

A forma mais fácil de entrar é o menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ e _Setup > Config > [file]_ abrem as configurações principais no seu editor (Plain em instalações novas, Neovim em máquinas instaladas antes da versão 4.6; altere-o em _Setup > Defaults > Editor_). Quando edita um ficheiro desta forma, tudo o que precisa de ser reiniciado é reiniciado por si quando fecha o editor.

### Os ficheiros principais

| Ficheiro                  | Finalidade              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A configuração principal do Hyprland. Carrega os valores predefinidos do Omarchy mais os seus ficheiros de substituição abaixo. [Saiba mais sobre as configurações do Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | As suas próprias teclas de atalho e substituições dos valores predefinidos. |
| `~/.config/hypr/monitors.lua` | Definições de monitor que o painel de monitores não cobre, como rotação, modos extra ou manter um monitor desligado. |
| `~/.config/hypr/input.lua` | Controla o esquema do seu teclado, o rato e as definições do trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla os espaços, os contornos, as animações e o resto do aspeto. |
| `~/.config/hypr/autostart.lua` | Controla processos extra iniciados com a sessão. |
| `~/.config/omarchy/shell.json` | Controla a shell do Omarchy: posição da barra, esquema e widgets, mais os tempos da proteção de ecrã, do bloqueio e da inatividade. |
| `~/.config/foot/foot.ini` | Controla o seu terminal (foot é o predefinido). |
| `~/.XCompose` | Define os seus emoji de acesso rápido e o preenchimento automático de nome e email. Certifique-se de que executa `omarchy restart xcompose` depois de fazer alterações. |

Se acabar por fazer muitas alterações para ajustar a sua própria configuração, é boa ideia fazer uma cópia de segurança de todos estes dotfiles. [O Stow é uma excelente forma de o fazer](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Repor os valores predefinidos

Se fizer uma confusão na sua configuração, há três níveis para anular, do mais suave ao mais drástico:

| O quê | Como | O que faz |
| --- | --- | --- |
| Uma configuração | _Update > Config_ no menu Omarchy | Repõe a configuração que escolher no valor predefinido do Omarchy |
| Todas as configurações | `omarchy reinstall configs` | Repõe todas as configurações no valor predefinido |
| Configurações e pacotes | `omarchy reinstall` | Reinstala todos os pacotes predefinidos do Omarchy, coloca-o no canal stable (edge no Apple Silicon), reverte para versões anteriores quaisquer pacotes que sejam demasiado recentes e repõe todos os ficheiros de configuração |

Os três substituem as suas próprias alterações nas configurações que repõem, por isso copie primeiro tudo o que quiser manter.

Se o problema veio de uma atualização e não das suas próprias edições, [volte a um snapshot](48-system-snapshots.md) em vez disso.

### Alterar uma tecla de atalho

Pode alterar quase todos os valores predefinidos a partir de `~/.config`, como as teclas de atalho predefinidas. Edite `~/.config/hypr/bindings.lua` para, por exemplo, substituir o [Obsidian](https://obsidian.md/) pelo [Joplin](https://joplinapp.org/) (instale com `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

O `o.rebind` remove a associação existente antes de adicionar a sua substituição. Recebe os mesmos argumentos que `o.bind`, incluindo auxiliares de arranque e opções de associação. Use `o.bind` para adicionar uma associação, ou `hl.unbind` para remover uma sem a substituir.

### Iniciar as suas próprias aplicações com a sessão

Se quiser que algo seja executado sempre que iniciar sessão, como um daemon de sincronização, uma aplicação de chat ou o seu próprio script, coloque-o em `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Isso inicia o comando como parte da sessão, por isso é devidamente limpo quando terminar sessão novamente.

### Adicionar as suas próprias exportações, funções e aliases da shell

O Omarchy traz uma série de aliases ergonómicos e funções úteis, mas é muito comum querer adicionar os seus próprios. Adicione aliases, funções e exportações em `~/.bashrc`. Este ficheiro não será substituído nas atualizações. Se quiser alterar qualquer um dos valores predefinidos do Omarchy, também pode fazê-lo aqui em segurança.

### Definir variáveis de ambiente para o ambiente de trabalho

As variáveis que todo o ambiente de trabalho deve ver, incluindo as aplicações gráficas, pertencem a ficheiros em `~/.config/uwsm/env.d/`. O auxiliar de sessão do Omarchy lê estes ficheiros Bash antes de iniciar o Hyprland. Mantenha um terminal a funcionar aberto enquanto os edita. Para desativar uma substituição, mova-o para fora de `env.d`. Consulte [recuperação do início de sessão](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se uma alteração impedir o início de sessão.

### Adicionar as suas próprias entradas de menu

O menu Omarchy (`Super + Space`) pode ser alargado com as suas próprias linhas ao editar `~/.config/omarchy/extensions/omarchy-menu.jsonc`. As entradas são identificadas por um id com pontos, e é o id que as coloca na árvore, por isso `personal` aparece no menu raiz e `personal.notes` aparece dentro dele:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutilize um id existente e substitui essa linha em vez de adicionar uma nova. O ficheiro traz todos os campos disponíveis documentados como comentários.

### Executar scripts em eventos do sistema

O Omarchy dispara hooks num punhado de momentos, e pode pendurar os seus próprios scripts neles. Vivem em `~/.config/omarchy/hooks/<event>.d/`, um diretório por evento, e todos os ficheiros lá dentro que não terminem em `.sample` são executados com bash, como o seu utilizador, quando o evento acontece:

| Evento | Quando é executado |
| ----- | ------------ |
| `post-boot` | Logo depois de o ambiente de trabalho ter iniciado |
| `post-update` | Perto do fim de `omarchy update`, depois dos pacotes, das migrações e dos reinícios de serviços, antes de as ferramentas mise serem atualizadas |
| `pre-refresh-pacman` | Depois de `omarchy refresh pacman` voltar a sincronizar a configuração de pacotes, antes de atualizar os pacotes; uma mudança de canal executa-o durante esse mesmo passo de atualização |
| `theme-set` | Depois de uma alteração de tema (nome do tema em `$1`) |
| `font-set` | Depois de uma alteração de tipo de letra (nome do tipo de letra em `$1`) |
| `battery-low` | Quando a bateria fica fraca (percentagem em `$1`) |

Cada um desses diretórios já contém um ficheiro `.sample` que mostra a forma de um hook. Retire o `.sample` do nome para o pôr a trabalhar. Para instalar um script que escreveu noutro local, use `omarchy hook install post-boot ~/my-hook`, que o copia para lá e o torna executável.

Duas notas para os hooks de pacotes:

- O `pre-refresh-pacman` é onde pertencem os repositórios personalizados ou as linhas `IgnorePkg`, visto que é executado antes da transação de pacotes.
- Um hook que use `sudo` não lhe volta a pedir a palavra-passe: o `post-update` é executado enquanto a autorização sudo do `omarchy update` ainda está fresca, e o `pre-refresh-pacman` é executado logo depois de o `omarchy refresh pacman` ter usado o sudo ele próprio.

### Mexer no próprio Omarchy

Olhe, este computador é seu. Pode fazer com ele o que quiser. Mas se insistir em alterar os ficheiros internos do Omarchy, não edite `/usr/share/omarchy`. Mude antes para o canal dev através de _Update > Channel > Dev_. Isso liga o Omarchy a um checkout git do código-fonte em `~/omarchy`, que pode alterar à vontade. Não está aqui ninguém para lhe dizer o que fazer!
