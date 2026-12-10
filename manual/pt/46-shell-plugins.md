# Plugins da Shell

Quase tudo o que vês no ambiente de trabalho do Omarchy é um plugin: a barra superior e cada widget nela, os painéis que descem a partir dela, as sobreposições em ecrã inteiro como o seletor de emojis e o gestor da área de transferência, o próprio menu do Omarchy, o ecrã de bloqueio e os serviços em segundo plano que vigiam a tua bateria e aquecem o teu ecrã à noite. Todos correm dentro de um único programa de longa duração chamado `omarchy-shell`, construído sobre o Quickshell.

Isto interessa-te porque significa que podes desligar partes do ambiente de trabalho, substituí-las, adicionar outras que outras pessoas fizeram ou escrever as tuas, sem tocar numa linha do código-fonte do Omarchy.

Existem dois tipos:

- **Plugins incorporados** vêm com o Omarchy e vivem em `$OMARCHY_PATH/shell/plugins/`. Os ids de todos eles começam por `omarchy.`, como `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Esse prefixo está reservado, por isso o plugin de mais ninguém o pode reclamar.
- **Plugins de terceiros** são tudo o que adicionas tu próprio, as tuas próprias experiências ou algo que encontraste online. Vivem em `~/.config/omarchy/plugins/` e têm uma vista mais limitada da shell do que os incorporados.

## Ver o que tens

```
omarchy plugin list
```

Isso imprime todos os plugins com o respetivo id, se está ativado, se é incorporado ou de terceiros, os seus tipos e o seu nome de apresentação. Adiciona `--json` se estiveres a alimentar outra coisa com isso.

## Ativar e desativar

Usa _Configuração > Plugins_ no menu do Omarchy (`Super + Space`), que tem Ativar, Desativar, Adicionar, Clonar e Remover, cada um com um seletor que só oferece os plugins que fazem sentido para essa ação. Ou a partir do terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

A própria barra é um plugin sem estado desligado. Há sempre exatamente uma barra, por isso substituí-la é ativar outra. Onde os widgets ficam na barra é explicado em [a barra superior](09-the-top-bar.md).

## Adicionar um plugin que outra pessoa fez

Começa em [plugins.omarchy.org](https://plugins.omarchy.org), o marketplace de plugins da shell do Omarchy. Um plugin de terceiros é apenas um repositório git com um `manifest.json` na raiz, por isso adicionas um através do seu URL, a partir de _Configuração > Plugins > Adicionar Plugin_ ou do terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer seja o que for, mostra-te o URL e pede-te para confirmares. Leva isso a sério: um plugin é código sem sandbox a correr dentro do teu ambiente de trabalho, com tudo o que a tua conta de utilizador consegue alcançar. O Omarchy mantém os seus serviços de autenticação fora do alcance de um plugin de terceiros, mas essa é a única barreira. Só adiciona repositórios que estejas disposto a executar e lê-os antes de os ativares.

Adicionar um plugin só copia ficheiros. Descarrega o repositório, verifica se é um plugin válido, recusa se outro plugin já reclamar o mesmo id e move-o para `~/.config/omarchy/plugins/<id>/`. Nunca executa nada do plugin, nunca executa um hook de instalação e nunca pede sudo. Sem `--enable`, pergunta se o queres ativo agora, e podes dizer que não e ir ler o código primeiro.

Para dizer onde vai um widget da barra, dá-lhe um posicionamento: `--section tray`, `--index 2` ou `--before`/`--after` de outro widget. Isso ativa-o logo ali, sem perguntar.

### Atualizar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem um id, atualiza todos os plugins que adicionaste a partir do git. Mostra-te a diff antes de a aplicar, recusa atualizar se tiveres alterações locais que ele não consegue ultrapassar com um fast-forward e reverte se a nova versão falhar a validação.

### Remover

```
omarchy plugin remove acme.weather
```

A remoção desativa primeiro o plugin e depois apaga-o se veio do git (o repositório continua online) ou elimina a ligação se for um symlink. Uma pasta de plugin feita à mão, sem repositório git, é movida para uma cópia de segurança com data e hora dentro do diretório de plugins, em vez de ser apagada de imediato.

## Clonar um plugin incorporado para o modificar

Esta é a minha parte favorita. Se queres mudar a forma como um widget incorporado se comporta, não edites os ficheiros em `$OMARCHY_PATH`. Esses pertencem ao pacote e a próxima atualização vai substituí-los. Clona-o, em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia o plugin inteiro para `~/.config/omarchy/plugins/dhh.clock` (o teu nome de utilizador, não o meu), muda-lhe o nome para "O Meu Relógio", ativa-o e muda a shell do incorporado para a tua cópia, mantendo a posição e as definições de um widget da barra já existente. Adiciona `--edit` para abrir o novo diretório no teu `$EDITOR` de imediato, que é o que o _Configuração > Plugins > Clonar Plugin_ do menu faz por ti.

O prefixo com o nome de utilizador mantém o id do teu clone como teu, por isso partilhá-lo não colide com o de mais ninguém. Tudo o que se referia a `omarchy.clock` é encaminhado para o teu clone, por isso mais nada precisa de ser atualizado. E se fizeres uma grande confusão, `omarchy plugin remove dhh.clock` repõe o incorporado.

Guardar um ficheiro em qualquer lado dentro de `~/.config/omarchy/plugins/` recarrega o plugin automaticamente, por isso podes deixar o editor aberto e ver as tuas alterações a aparecerem.

## Escrever o teu próprio plugin

Um plugin é um diretório com um `manifest.json` e algum QML, a linguagem em que as interfaces do Quickshell são escritas. O manifesto declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` que aponta para o ficheiro QML de cada tipo:

| Tipo | O que é |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode colocar numa secção |
| `panel` | Uma janela flutuante persistente ou invocada |
| `overlay` | Uma sobreposição em ecrã inteiro |
| `menu` | Uma superfície de menu invocada |
| `service` | Um singleton sem interface, em segundo plano |
| `bar` | Uma barra completa que substitui a incorporada |

Um plugin pode declarar vários tipos ao mesmo tempo: o plugin de multimédia é, ao mesmo tempo, um `service` e um `bar-widget`. Os widgets da barra recebem um bloco `barWidget` extra com um nome de apresentação, uma categoria, um `defaultSection` opcional e `allowMultiple`, que diz se faz sentido ter mais do que um na barra. A maioria dos widgets define-o como `false`; os espaçadores e os indicadores definem-no como `true`.

Antes de publicares seja o que for, verifica-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que a shell faz ao carregar: a versão do esquema, os campos obrigatórios, um id que não esteja reservado, pontos de entrada que sejam caminhos relativos seguros e que existam mesmo, um ponto de entrada para cada tipo que reclamaste e nenhum symlink em lado nenhum dentro da pasta.

Para desenvolvimento de plugins, consulta a [referência da shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins oficiais](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### O que os plugins de terceiros podem e não podem fazer

- Um plugin de terceiros recebe uma interface limitada ao seu próprio serviço e ciclo de vida, sem acesso direto a serviços de autenticação. Os plugins visuais continuam a partilhar a cena QML da shell, e todo o código dos plugins corre com tudo o que a tua conta de utilizador consegue alcançar.
- Um clone de um plugin incorporado mantém apenas as chamadas de configuração e de interface de utilizador de que o original precisava.
- Uma barra de substituição pode mostrar widgets instalados, mas um widget de terceiros que dependa do seu próprio serviço em segundo plano pode ter funcionalidades reduzidas aí, porque a barra não tem permissão para pedir o serviço ativo de outro plugin. Volta para a `omarchy.bar` incorporada se um widget desses precisar do seu serviço associado.

### Como é guardado o estado de ativação

O estado de ativação vive em `~/.config/omarchy/shell.json`. Um plugin de terceiros está ativado exatamente quando o seu id aparece algures nesse ficheiro: como uma entrada do esquema da barra, como uma entrada em `plugins[]` ou como `bar.id`. Com os plugins incorporados que não são widgets da barra acontece o contrário: estão ativados por predefinição e só se desligam ao serem listados em `disabledPlugins[]`.

## Partilhar o teu com o mundo

Quando tiveres feito algo de que gostes, coloca-o num repositório git público. É esse o mecanismo de distribuição completo: qualquer pessoa pode então executar `omarchy plugin add` com o teu URL e tê-lo a correr em segundos.

Para ajudar as pessoas a encontrá-lo de facto, lista-o em [plugins.omarchy.org](https://plugins.omarchy.org). É também o primeiro sítio onde procurar quando estás a perguntar-te se alguém já construiu o widget que estás prestes a escrever. Explora-o antes de começares!
