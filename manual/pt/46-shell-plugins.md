# Plugins da Shell

Quase tudo o que vê no ambiente de trabalho do Omarchy é um plugin: a barra superior e cada widget nela, os painéis que descem a partir dela, as sobreposições em ecrã inteiro como o seletor de emojis e o gestor da área de transferência, o próprio menu do Omarchy, o ecrã de bloqueio e os serviços em segundo plano que vigiam a sua bateria e aquecem o seu ecrã durante a noite. Todos correm dentro de um único programa de longa duração chamado `omarchy-shell`, construído sobre o Quickshell.

Isso é importante para si porque significa que pode desativar partes do ambiente de trabalho, substituí-las, adicionar outras feitas por outras pessoas ou escrever as suas próprias, sem tocar numa linha do código-fonte do Omarchy.

Há dois tipos:

- **Plugins integrados** vêm com o Omarchy e vivem em `$OMARCHY_PATH/shell/plugins/`. Os respetivos ids começam todos por `omarchy.`, como `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Esse prefixo está reservado, por isso o plugin de mais ninguém pode reclamá-lo.
- **Plugins de terceiros** são tudo o que adiciona por si, as suas próprias experiências ou algo que encontrou online. Vivem em `~/.config/omarchy/plugins/` e têm uma vista mais limitada da shell do que os integrados.

## Ver o que tem

```
omarchy plugin list
```

Isso imprime todos os plugins com o respetivo id, se está ativado, se é integrado ou de terceiros, os respetivos tipos e o nome de apresentação. Adicione `--json` se for alimentar outra coisa com isso.

## Ativá-los e desativá-los

Utilize _Setup > Plugins_ no menu do Omarchy (`Super + Space`), que tem Enable, Disable, Add, Clone e Remove, cada um com um seletor que só oferece os plugins que fazem sentido para essa ação. Ou a partir do terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

A própria barra é um plugin sem estado desligado. Há sempre exatamente uma barra, por isso substitui-a ao ativar outra. Onde os widgets ficam na barra está coberto em [a barra superior](09-the-top-bar.md).

Os pedidos de autorização do ambiente de trabalho do Omarchy (Polkit) precisam do ecrã de bloqueio para confirmar que está desbloqueado. Se desativar `omarchy.lock` sem uma substituição que funcione, o ambiente de trabalho rejeita os pedidos sem mostrar nenhum pedido, mesmo enquanto está a usar o ambiente de trabalho. Execute `omarchy plugin enable omarchy.lock` e tente a ação outra vez. Isto não altera a forma como o `sudo` funciona num terminal.

## Adicionar um plugin feito por outra pessoa

Comece por [plugins.omarchy.org](https://plugins.omarchy.org), o mercado de plugins da shell do Omarchy. Um plugin de terceiros é apenas um repositório git com um `manifest.json` na raiz, por isso adiciona um com o respetivo URL, a partir de _Setup > Plugins > Add_ ou do terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer seja o que for, mostra-lhe o URL e pede-lhe que confirme. Leve isso a sério: um plugin é código sem sandbox a correr dentro do seu ambiente de trabalho, com acesso a tudo aquilo a que a sua conta de utilizador consegue chegar. O Omarchy mantém os seus serviços de autenticação fora do alcance de um plugin de terceiros, mas essa é a única parede. Adicione apenas repositórios que está disposto a executar e leia-os antes de os ativar.

Adicionar um plugin limita-se a copiar ficheiros. Descarrega o repositório, verifica se é um plugin válido, recusa-se se outro plugin já reclamar o mesmo id e move-o para `~/.config/omarchy/plugins/<id>/`. Nunca executa nada a partir do plugin, nunca executa um hook de instalação e nunca pede sudo. Sem `--enable`, pergunta se o quer ativar agora, e pode dizer que não e ir ler o código primeiro.

Para indicar onde vai um widget da barra, dê-lhe uma colocação: `--section tray`, `--index 2`, ou `--before`/`--after` outro widget. Isso ativa-o logo ali, sem perguntar.

### Atualizar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem id, atualiza todos os plugins que adicionou a partir do git. Mostra-lhe o diff antes de o aplicar e recusa atualizações que sobrescrevessem edições locais ou ficheiros ignorados. Valida a atualização em conjunto com quaisquer edições locais mantidas antes de alterar a cópia instalada. Se a validação falhar, a versão instalada e as edições locais ficam como estavam.

### Remover

```
omarchy plugin remove acme.weather
```

A remoção desativa primeiro o plugin e depois apaga-o se tiver vindo do git (o repositório continua online) ou remove a ligação se for um symlink. Uma pasta de plugin feito à mão, sem repositório git, é movida para uma cópia de segurança com marca temporal dentro do diretório de plugins, em vez de ser apagada de vez.

## Clonar um plugin integrado para o modificar

Esta é a minha parte favorita. Se quiser alterar a forma como um widget integrado se comporta, não edite os ficheiros em `$OMARCHY_PATH`. Esses ficheiros pertencem ao pacote e a próxima atualização vai sobrescrevê-los. Clone-o, em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia todo o plugin para `~/.config/omarchy/plugins/dhh.clock` (o seu nome de utilizador, não o meu), muda-lhe o nome para "My Clock", ativa-o e muda a shell do plugin integrado para a sua cópia, mantendo a posição e as definições de um widget da barra já existente. Adicione `--edit` para abrir o novo diretório no seu `$EDITOR` de imediato, que é o que o _Setup > Plugins > Clone_ do menu faz por si.

O prefixo com o nome de utilizador mantém o id do seu clone como seu, por isso partilhá-lo não entra em conflito com o de mais ninguém. Tudo o que se referia a `omarchy.clock` é encaminhado para o seu clone, por isso mais nada precisa de ser atualizado. E se fizer asneira, `omarchy plugin remove dhh.clock` repõe o plugin integrado.

Guardar um ficheiro em qualquer ponto de `~/.config/omarchy/plugins/` recarrega o plugin automaticamente, por isso pode deixar o editor aberto e ver as suas alterações a surgirem.

## Escrever o seu próprio plugin

Um plugin é um diretório com um `manifest.json` e algum QML, a linguagem em que as interfaces do Quickshell são escritas. O manifesto declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` que aponta para o ficheiro QML de cada tipo:

| Tipo | O que é |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode colocar numa secção |
| `panel` | Uma janela flutuante persistente ou invocada |
| `overlay` | Uma sobreposição em ecrã inteiro |
| `menu` | Uma superfície de menu invocada |
| `service` | Um singleton headless sem interface de utilizador |
| `bar` | Uma barra completa que substitui a integrada |

Um plugin pode declarar vários tipos ao mesmo tempo: o plugin de multimédia é ao mesmo tempo um `service` e um `bar-widget`. Os widgets da barra recebem um bloco `barWidget` extra com um nome de apresentação, uma categoria, um `defaultSection` opcional e `allowMultiple`, que indica se faz sentido ter mais do que um na barra. A maioria dos widgets define-o como `false`; os espaçadores e os indicadores definem-no como `true`.

Antes de publicar seja o que for, verifique-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que a shell faz ao carregar: a versão do esquema, os campos obrigatórios, um id que não esteja reservado, pontos de entrada que sejam caminhos relativos seguros e que existam mesmo, um ponto de entrada para cada tipo que declarou e nenhum symlink em lado nenhum dentro da pasta.

Para desenvolvimento de plugins, consulte a [referência da shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins oficiais](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### O que os plugins de terceiros podem e não podem fazer

- Um plugin de terceiros recebe uma interface limitada ao seu próprio serviço e ciclo de vida, sem acesso direto aos serviços de autenticação. Os plugins visuais continuam a partilhar a cena QML da shell, e todo o código dos plugins corre com acesso a tudo aquilo a que a sua conta de utilizador consegue chegar.
- Um clone de um plugin integrado mantém apenas as chamadas de configuração e de interface de utilizador de que o original precisava.
- Uma barra de substituição pode mostrar os widgets instalados, mas um widget de terceiros que dependa do seu próprio serviço em segundo plano pode ter funcionalidades reduzidas aí, porque a barra não está autorizada a pedir o serviço ativo de outro plugin. Volte para a barra integrada `omarchy.bar` se um widget desses precisar do seu serviço associado.

### Como o estado de ativação é guardado

O estado de ativação vive em `~/.config/omarchy/shell.json`. Um plugin de terceiros está ativado exatamente quando o seu id aparece algures nesse ficheiro: como uma entrada do esquema da barra, como uma entrada em `plugins[]` ou como `bar.id`. Com os plugins integrados que não são widgets da barra, é ao contrário: estão ligados por predefinição e só se desligam ao serem incluídos em `disabledPlugins[]`.

## Partilhar o seu com o mundo

Depois de fazer algo de que goste, coloque-o num repositório git público. É esse o mecanismo de distribuição completo: qualquer pessoa pode então executar `omarchy plugin add` com o seu URL e tê-lo a funcionar em segundos.

Para ajudar as pessoas a encontrá-lo mesmo, inclua-o em [plugins.omarchy.org](https://plugins.omarchy.org). É também o primeiro sítio onde procurar quando estiver a perguntar-se se alguém já construiu o widget que está prestes a escrever. Explore-o antes de começar!
