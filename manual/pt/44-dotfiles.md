# Ficheiros de Configuração (Dotfiles)

Quase tudo no Omarchy está definido em ficheiros de texto simples, e alterar a tua configuração significa editar um deles. No Linux chamam-se dotfiles, porque vivem em pastas ocultas cujos nomes começam com um ponto. Há dois sítios que deves conhecer:

- `~/.config` guarda os teus ficheiros, para as tuas alterações. As atualizações deixam-nos em paz, exceto na rara ocasião em que uma atualização tem de repor uma configuração no seu estado original, e nesse caso a tua versão é mantida ao lado como um ficheiro `.bak.<timestamp>`.
- `/usr/share/omarchy` guarda os valores por omissão do próprio Omarchy. Não edites estes ficheiros: pertencem ao pacote Omarchy, por isso as tuas alterações são simplesmente substituídas na atualização seguinte. Para alterares um valor por omissão, substitui o seu valor em `~/.config`.

A forma mais fácil de entrar é o menu do Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ e _Setup > Config > [file]_ abrem as principais configurações no teu editor (Plain nas instalações novas, Neovim nas máquinas instaladas antes da versão 4.6; altera-o em _Setup > Defaults > Editor_). Quando editas um ficheiro desta forma, tudo o que precisar de ser reiniciado é reiniciado por ti quando fechas o editor.

### Os ficheiros principais

| Ficheiro                  | Finalidade              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A configuração principal do Hyprland. Carrega os valores por omissão do Omarchy mais os teus ficheiros de substituição abaixo. [Saber mais sobre configurações do Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Os teus próprios atalhos de teclado e substituições dos valores por omissão. |
| `~/.config/hypr/monitors.lua` | Definições de monitor que o painel de monitores não cobre, como rotação, modos extra ou manter um monitor desligado. |
| `~/.config/hypr/input.lua` | Controla a disposição do teu teclado, as definições do rato e do trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla espaçamentos, contornos, animações e o resto do aspeto. |
| `~/.config/hypr/autostart.lua` | Controla processos extra iniciados com a sessão. |
| `~/.config/omarchy/shell.json` | Controla a shell do Omarchy: posição da barra, disposição e widgets, mais os tempos do protetor de ecrã, do bloqueio e da inatividade. |
| `~/.config/foot/foot.ini` | Controla o teu terminal (o foot é o predefinido). |
| `~/.XCompose` | Define os teus emojis de acesso rápido e o preenchimento automático de nome/e-mail. Certifica-te de que executas `omarchy restart xcompose` depois de fazeres alterações. |

Se acabares por fazer muitas alterações para ajustares a tua própria configuração, é boa ideia fazeres uma cópia de segurança de todos estes dotfiles. [O Stow é uma ótima forma de o fazer](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Repor os valores por omissão

Se fizeres uma confusão com a tua configuração, há três níveis para desfazer, do mais suave ao mais drástico:

| O quê | Como | O que faz |
| --- | --- | --- |
| Uma configuração | _Update > Config_ no menu do Omarchy | Repõe a configuração que escolheres no valor por omissão do Omarchy |
| Todas as configurações | `omarchy reinstall configs` | Repõe todas as configurações no valor por omissão |
| Configurações e pacotes | `omarchy reinstall` | Reinstala todos os pacotes predefinidos do Omarchy, coloca-te no canal stable (edge no Apple Silicon), rebaixa quaisquer pacotes que sejam demasiado recentes e repõe todos os ficheiros de configuração |

Os três substituem as tuas próprias alterações às configurações que repõem, por isso copia primeiro tudo o que quiseres manter.

Se o problema veio de uma atualização e não das tuas próprias edições, [reverte para um snapshot](48-system-snapshots.md) em vez disso.

### Alterar um atalho de teclado

Podes alterar praticamente todos os valores por omissão a partir de `~/.config`, como os atalhos de teclado predefinidos. Edita `~/.config/hypr/bindings.lua` para, por exemplo, substituíres o [Obsidian](https://obsidian.md/) pelo [Joplin](https://joplinapp.org/) (instala com `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

O `o.rebind` remove o atalho existente antes de adicionar o seu substituto. Aceita os mesmos argumentos que o `o.bind`, incluindo auxiliares de lançamento e opções de atalho. Usa o `o.bind` para acrescentares um atalho, ou o `hl.unbind` para removeres um sem o substituir.

### Arrancar as tuas próprias aplicações com a sessão

Se queres que alguma coisa seja executada sempre que inicias sessão, como um daemon de sincronização, uma aplicação de chat ou o teu próprio script, coloca-a em `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Isso arranca o comando como parte da sessão, por isso é devidamente limpo quando terminas sessão outra vez.

### Acrescentar os teus próprios exports, funções e aliases da shell

O Omarchy vem com uma série de aliases ergonómicos e funções úteis, mas é muito comum quereres acrescentar os teus próprios. Acrescenta aliases, funções e exports em `~/.bashrc`. Este ficheiro não será substituído nas atualizações. Se quiseres alterar algum dos valores por omissão do Omarchy, também o podes fazer aqui em segurança.

### Definir variáveis de ambiente para o ambiente de trabalho

As variáveis que todo o ambiente de trabalho deve ver, e não apenas o teu terminal, pertencem a ficheiros em `~/.config/uwsm/env.d/` (o UWSM é o gestor de sessão que arranca o ambiente de trabalho). Estes ficheiros são executados antes de o teu ambiente de trabalho arrancar, por isso um erro da shell num deles pode mandar-te de volta para o ecrã de início de sessão. Mantém um terminal a funcionar aberto enquanto os editas. Para desativares uma substituição, move-a para fora de `env.d`. Consulta a [recuperação do início de sessão](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se uma alteração impedir o início de sessão.

### Acrescentar as tuas próprias entradas ao menu

O menu do Omarchy (`Super + Space`) pode ser alargado com as tuas próprias linhas ao editares `~/.config/omarchy/extensions/omarchy-menu.jsonc`. As entradas são identificadas por um id com pontos, e é o id que as coloca na árvore, por isso `personal` aparece no menu raiz e `personal.notes` aparece dentro dele:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutiliza um id existente e substituis essa linha em vez de acrescentares uma nova. O ficheiro vem com todos os campos disponíveis documentados como comentários.

### Executar scripts em eventos do sistema

O Omarchy dispara hooks num punhado de momentos, e podes pendurar neles os teus próprios scripts. Eles vivem em `~/.config/omarchy/hooks/<event>.d/`, um diretório por evento, e todos os ficheiros que lá estejam e não terminem em `.sample` são executados com o bash, como o teu utilizador, quando o evento acontece:

| Evento | Quando é executado |
| ----- | ------------ |
| `post-boot` | Logo depois de o ambiente de trabalho ter arrancado |
| `post-update` | Perto do fim do `omarchy update`, depois dos pacotes, das migrações e dos reinícios de serviços, antes de as ferramentas do mise serem atualizadas |
| `pre-refresh-pacman` | Depois de o `omarchy refresh pacman` voltar a sincronizar a configuração de pacotes, antes de atualizar os pacotes; uma mudança de canal executa-o durante esse mesmo passo de atualização |
| `theme-set` | Depois de uma alteração de tema (nome do tema em `$1`) |
| `font-set` | Depois de uma alteração de tipo de letra (nome do tipo de letra em `$1`) |
| `battery-low` | Quando a bateria fica fraca (percentagem em `$1`) |

Cada um desses diretórios já tem um ficheiro `.sample` que mostra o formato de um hook. Retira o `.sample` do nome para o pores a trabalhar. Para instalares um script que escreveste noutro sítio, usa `omarchy hook install post-boot ~/my-hook`, que o copia para lá e o torna executável.

Duas notas para os hooks de pacotes:

- O `pre-refresh-pacman` é onde pertencem os repositórios personalizados ou as linhas `IgnorePkg`, já que é executado antes da transação de pacotes.
- Um hook que use `sudo` não voltará a pedir-te a palavra-passe: o `post-update` é executado enquanto a autorização sudo do `omarchy update` ainda está fresca, e o `pre-refresh-pacman` é executado logo depois de o `omarchy refresh pacman` ter usado o sudo ele próprio.

### Mexer no próprio Omarchy

Ouve, este computador é teu. Podes fazer com ele o que quiseres. Mas se insistires em alterar os ficheiros internos do Omarchy, não edites o `/usr/share/omarchy`. Muda antes para o canal dev através de _Update > Channel > Dev_. Isso liga o Omarchy a um checkout git do código-fonte em `~/omarchy`, que podes alterar à vontade, até te fartares. Não está aqui ninguém para te dizer o que fazer!
