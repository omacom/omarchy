# Dotfiles

O Omarchy é configurado sobretudo através dos chamados dotfiles, que estão em `~/.config`. São considerados os teus ficheiros, para as tuas alterações. Os ficheiros que estão em `/usr/share/omarchy` pertencem ao próprio Omarchy, e não devias estar a mexer neles. Se precisares de alterar alguma coisa em `/usr/share/omarchy`, deves substituir antes o valor em `~/.config`.

As configurações principais podem ser editadas diretamente a partir do menu do Omarchy (`Super + Space`), como _Setup > Keyboard > Keybindings_, _Setup > Input_ e _Setup > Config > [file]_. Quando o fazes desta forma, qualquer processo que precise de ser reiniciado após edições à configuração será reiniciado automaticamente depois de fechares o editor (Plain em instalações novas, Neovim em máquinas instaladas antes da versão 4.6; altera-o através de _Setup > Defaults > Editor_).

Aqui está uma lista dos ficheiros principais em `~/.config` e daquilo que controlam:

| Ficheiro                  | Finalidade              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A configuração principal do Hyprland. Carrega as predefinições do Omarchy mais os teus ficheiros de substituição abaixo. [Saber mais sobre as configurações do Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Os teus próprios atalhos de teclado e substituições das predefinições. |
| `~/.config/hypr/monitors.lua` | Definições do monitor que o painel de monitores não abrange, como a rotação, modos extra ou manter um monitor desligado. |
| `~/.config/hypr/input.lua` | Controla a disposição do teu teclado, o rato e as definições do trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla os espaçamentos, os contornos, as animações e o resto do aspeto visual. |
| `~/.config/hypr/autostart.lua` | Controla os processos extra iniciados com a sessão. |
| `~/.config/omarchy/shell.json` | Controla a shell do Omarchy: a posição da barra, a disposição e os widgets, além da proteção de ecrã, do bloqueio e dos tempos de inatividade. |
| `~/.config/foot/foot.ini` | Controla o teu terminal (o foot é a predefinição). |
| `~/.XCompose` | Define os teus emoji de acesso rápido e o preenchimento automático de nome/email. Não te esqueças de executar `omarchy-restart-xcompose` depois de fazeres alterações. |

Se acabares por fazer muitas alterações para ajustares a tua própria configuração, é boa ideia fazeres uma cópia de segurança de todos estes dotfiles. [O Stow é uma excelente forma de o fazer](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Iniciar as tuas próprias aplicações com a sessão

Se queres que alguma coisa seja executada sempre que inicias sessão — um daemon de sincronização, uma aplicação de conversação, um script teu — coloca-a em `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Isso inicia o comando como parte da sessão, pelo que é devidamente limpo quando terminas sessão outra vez.

### Executar scripts em eventos do sistema

O Omarchy dispara hooks num punhado de momentos, e podes pendurar neles os teus próprios scripts. Eles estão em `~/.config/omarchy/hooks/<event>.d/`, um diretório por evento, e todos os ficheiros lá dentro que não terminem em `.sample` são executados com o bash quando o evento acontece:

| Evento | Quando é executado |
| ----- | ------------ |
| `post-boot` | Logo depois de o ambiente de trabalho ter arrancado |
| `post-update` | Perto do fim do `omarchy update`, depois dos pacotes, das migrações e dos reinícios de serviços, antes de as ferramentas do mise serem atualizadas |
| `pre-refresh-pacman` | Depois de o `omarchy refresh pacman` voltar a sincronizar a configuração de pacotes, antes de atualizar os pacotes; uma mudança de canal executa-o durante esse mesmo passo de atualização |
| `theme-set` | Depois de uma alteração de tema (nome do tema em `$1`) |
| `font-set` | Depois de uma alteração de fonte (nome da fonte em `$1`) |
| `battery-low` | Quando a bateria fica fraca (percentagem em `$1`) |

O hook `pre-refresh-pacman` é onde pertencem os repositórios personalizados ou as linhas `IgnorePkg`, já que é executado antes da transação de pacotes. Ambos são executados como o teu utilizador. O `post-update` é executado enquanto a autorização sudo do `omarchy update` ainda está fresca, pelo que um hook que utilize `sudo` não voltará a pedir-te a palavra-passe; o `pre-refresh-pacman` é executado logo depois de o próprio `omarchy refresh pacman` ter utilizado o sudo.

Cada um desses diretórios já contém um ficheiro `.sample` que mostra a forma de um hook — retira o `.sample` do nome para o pôr a trabalhar. Para instalares um script que escreveste noutro local, utiliza `omarchy hook install post-boot ~/my-hook`, que o copia para lá e o torna executável.

### Adicionar as tuas próprias entradas ao menu

O menu do Omarchy (`Super + Space`) pode ser alargado com as tuas próprias linhas através da edição de `~/.config/omarchy/extensions/omarchy-menu.jsonc`. As entradas são identificadas por um id com pontos, e é o id que as coloca na árvore, pelo que `personal` aparece no menu raiz e `personal.notes` aparece dentro dele:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutiliza um id existente e substituis essa linha em vez de adicionares uma nova. O ficheiro vem com todos os campos disponíveis documentados como comentários.

### Adicionar os teus próprios exports, funções e aliases da shell

O Omarchy vem com uma série de aliases ergonómicos e funções úteis, mas é muito comum quereres adicionar os teus. Deves adicionar aliases, funções e exports em `~/.bashrc`. Este ficheiro não será substituído nas atualizações. Se quiseres alterar alguma das predefinições do Omarchy, também as podes adicionar aqui em segurança.

### Definir variáveis de ambiente para o ambiente de trabalho

Os exports da sessão do ambiente de trabalho pertencem a `~/.config/uwsm/env.d/`. Estes ficheiros são executados antes de o teu ambiente de trabalho arrancar, pelo que um erro da shell pode enviar-te de volta para o ecrã de início de sessão. Mantém um terminal funcional aberto enquanto os editas. Para desativares uma substituição, move-a para fora de `env.d`. Consulta [recuperação do início de sessão](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se uma alteração impedir o início de sessão.

### Alterar ficheiros internos do Omarchy

Olha, este é o teu computador. Podes fazer com ele o que quiseres, mas eu desaconselho-te a alterares diretamente os ficheiros em `/usr/share/omarchy`. Eles pertencem ao pacote pacman do Omarchy, pelo que as tuas alterações serão simplesmente substituídas na próxima atualização. Ficas melhor servido se substituíres apenas, em vez disso, quaisquer valores predefinidos de que não gostes na pasta `~/.config/*`.

Dessa forma, podes alterar praticamente tudo, como os atalhos de teclado predefinidos. Basta editares `~/.config/hypr/bindings.lua` para, por exemplo, substituíres o [Obsidian](https://obsidian.md/) pelo [Joplin](https://joplinapp.org/) (instala com `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

O `o.rebind` remove o atalho existente antes de adicionar a sua substituição. Aceita os mesmos argumentos que o `o.bind`, incluindo auxiliares de lançamento e opções de atalho. Utiliza o `o.bind` para adicionares um atalho, ou o `hl.unbind` para removeres um sem o substituíres.

Se insistires em mexer nos ficheiros internos do Omarchy, muda para o canal dev através de _Update > Channel > Dev_. Isso liga o Omarchy a um checkout git do código-fonte em `~/omarchy`, que podes alterar à vontade, até te fartares. Não há aqui ninguém para te dizer o que fazer!

### Repor quaisquer alterações

Se acabares por fazer uma confusão nas configurações, podes sempre repô-las para as predefinições através de _Update > Config_ no menu do Omarchy. Ou executando `omarchy reinstall configs` para repores tudo.
