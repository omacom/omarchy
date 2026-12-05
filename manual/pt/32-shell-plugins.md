# Plugins da Shell

O ambiente de trabalho do Omarchy corre como um único processo Quickshell de longa duração chamado `omarchy-shell`, e quase tudo o que vê no ecrã é um plugin dentro dele. A barra é um plugin. Também o são os painéis que descem a partir dela, as sobreposições em ecrã inteiro como o seletor de emojis e o gestor da área de transferência, o próprio menu do Omarchy, o ecrã de bloqueio, a caixa de diálogo do polkit e os serviços sem interface que vigiam a sua bateria e aquecem o seu ecrã à noite.

Isso não é apenas um pormenor de implementação. Significa que pode desligar partes do ambiente de trabalho, substituí-las ou escrever as suas próprias sem tocar numa linha do código-fonte do Omarchy.

Os plugins próprios vêm com o Omarchy e vivem em `$OMARCHY_PATH/shell/plugins/`. Tudo o que adicionar por si — as suas próprias experiências, ou algo que encontrou no GitHub — vive em `~/.config/omarchy/plugins/`. Ambos são descobertos da mesma forma no arranque, mas os integrados recebem interfaces de shell fidedignas, enquanto os plugins de terceiros recebem uma interface limitada, circunscrita ao seu próprio serviço e ciclo de vida. Os clones de plugins integrados mantêm apenas a configuração específica da origem e as chamadas à interface de utilizador necessárias ao comportamento original.

## Ver o que tem

```
omarchy plugin list
```

Isso imprime todos os plugins descobertos com o seu id, se está ativado, se é próprio ou de terceiros, os seus tipos e o seu nome de apresentação. Adicione `--json` se for para o passar a outro programa.

Os ids dos plugins têm um espaço de nomes. Os integrados começam todos por `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — e esse espaço de nomes está reservado, por isso um plugin de terceiros nunca o pode reivindicar.

## Ativá-los e desativá-los

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ou use o menu: _Setup > Plugins_ tem Enable, Disable, Add, Clone e Remove, cada um com um seletor que só oferece os plugins que fazem sentido para essa ação.

O estado de ativação é guardado em `~/.config/omarchy/shell.json`, e a regra difere ligeiramente para os dois tipos de plugin. Um plugin de terceiros está ativado exatamente quando o seu id aparece algures nesse ficheiro — como uma entrada do esquema da barra, como uma entrada em `plugins[]`, ou como `bar.id`. Os plugins próprios que não são widgets da barra funcionam ao contrário: estão ativados por predefinição e só se desligam ao serem listados em `disabledPlugins[]`.

Um plugin de barra completa não tem qualquer estado desligado. Há sempre exatamente uma barra, por isso substitui-a ao ativar outra. A colocação dos widgets da barra é abordada em [a barra superior](05-the-top-bar.md).

## Adicionar um plugin a partir do git

Um plugin de terceiros é apenas um repositório git com um `manifest.json` na raiz.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer seja o que for, diz-lhe sem rodeios que os plugins correm como código arbitrário, sem sandbox, dentro do seu processo de shell de longa duração, mostra-lhe o URL e pede-lhe para confirmar. Leve isso a sério. A interface de plugins de terceiros não expõe diretamente serviços de autenticação, e uma barra de substituição recebe apenas capacidades limitadas para a interface de utilizador configurada que não seja de autenticação. Os plugins visuais continuam a partilhar a cena QML da shell e conseguem percorrer objetos pai comuns, ao passo que todo o código dos plugins corre com tudo aquilo a que a sua conta de utilizador consegue aceder. O estado de autenticação está protegido separadamente, ao manter esses serviços fora do grafo de objetos do anfitrião acessível. Só adicione repositórios que esteja disposto a executar, e leia-os antes de os ativar.

Uma barra de substituição consegue apresentar widgets instalados, mas os widgets de terceiros dependentes de serviços podem ter funcionalidade reduzida aí, porque a barra não está autorizada a pedir o objeto de serviço ativo de outro plugin. Volte à `omarchy.bar` integrada se um widget desses precisar do seu serviço companheiro.

Depois, clona o repositório para um diretório de preparação, valida o manifesto, recusa a instalação se outro plugin já reivindicar esse id e move-o para `~/.config/omarchy/plugins/<id>/`. Sem `--enable`, pergunta se o quer ativar já, e pode dizer que não e ir ler o código primeiro. Para dizer onde vai um widget da barra, dê-lhe uma colocação — `--section tray`, `--index 2`, ou `--before`/`--after` de outro widget — o que o ativa logo ali, sem perguntas. Nunca executa nada do plugin, nunca executa um gancho de instalação e nunca pede sudo — clona ficheiros, verifica o manifesto e muda um bit por IPC.

A atualização é um pull com fast-forward desse mesmo checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem id, atualiza todos os plugins geridos por git que tiver. Mostra-lhe a diff antes de a aplicar, recusa a atualização se tiver alterações locais que não consiga ultrapassar com fast-forward e reverte se a nova revisão falhar a validação.

```
omarchy plugin remove acme.weather
```

A remoção desativa primeiro o plugin e depois apaga-o se for um checkout do git (o repositório continua a montante) ou remove a ligação se for um symlink. Uma pasta de plugin feita à mão, sem repositório git, é movida para uma cópia de segurança com carimbo temporal dentro do diretório de plugins, em vez de ser apagada de vez.

## Clonar um plugin integrado para o modificar

Esta é a minha parte favorita. Se quiser alterar o comportamento de um widget integrado, não edite os ficheiros em `$OMARCHY_PATH` — esses pertencem ao pacote e a próxima atualização vai substituí-los. Clone-o, em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia o plugin inteiro para `~/.config/omarchy/plugins/dhh.clock` (o seu nome de utilizador, não o meu), muda-lhe o nome para "My Clock", ativa-o e muda a shell do plugin integrado para a sua cópia — mantendo a posição e as definições de um widget da barra já existente. Adicione `--edit` para abrir o novo diretório no seu `$EDITOR` de imediato, que é o que o _Setup > Plugins > Clone Plugin_ do menu faz por si.

O prefixo com o nome de utilizador faz com que o id do seu clone continue a ser seu, por isso partilhá-lo não entra em conflito com o de mais ninguém. As chamadas feitas ao id original do plugin integrado são encaminhadas para o seu clone, por isso nada do que se referia a `omarchy.clock` precisa de ser atualizado. E se fizer asneira, `omarchy plugin remove dhh.clock` repõe o plugin integrado.

Guardar um ficheiro em qualquer ponto de `~/.config/omarchy/plugins/` recarrega automaticamente o código do plugin, por isso pode deixar o editor aberto e ver as suas alterações a aparecerem.

## Escrever o seu próprio plugin

Um plugin é um diretório com um `manifest.json` e algum QML. O manifesto declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` que aponta para o ficheiro QML de cada tipo:

| Tipo | O que é |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode colocar numa secção |
| `panel` | Uma janela flutuante persistente ou invocada |
| `overlay` | Uma sobreposição em ecrã inteiro |
| `menu` | Uma superfície de menu invocada |
| `service` | Um singleton sem interface gráfica |
| `bar` | Uma barra completa que substitui a integrada |

Um plugin pode declarar vários tipos ao mesmo tempo — o plugin de multimédia é, ao mesmo tempo, um `service` e um `bar-widget`. Os widgets da barra recebem um bloco `barWidget` extra com um nome de apresentação, uma categoria, um `defaultSection` opcional e `allowMultiple`, que diz se faz sentido ter mais do que um na barra. A maioria dos widgets define-o como `false`; os espaçadores e os indicadores definem-no como `true`.

Antes de publicar seja o que for, verifique-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que a shell faz ao carregar: a versão do esquema, os campos obrigatórios, um id que não seja reservado, pontos de entrada que sejam caminhos relativos seguros e que existam mesmo, um ponto de entrada para cada tipo que declarou e nenhum symlink em lado nenhum dentro da pasta.

Para desenvolver plugins, consulte a [referência da shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins próprios](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Partilhar o seu com o mundo

Assim que tiver feito algo de que goste, ponha-o num repositório git público. É esse o mecanismo de distribuição inteiro — qualquer pessoa pode então executar `omarchy plugin add` com o seu URL e tê-lo a correr em segundos.

Para ajudar as pessoas a encontrá-lo mesmo, liste-o em [plugins.omarchy.org](https://plugins.omarchy.org). É o marketplace de plugins da shell do Omarchy e é o primeiro sítio a consultar quando estiver a perguntar-se se alguém já fez o widget que está prestes a escrever. Dê uma vista de olhos antes de começar!
