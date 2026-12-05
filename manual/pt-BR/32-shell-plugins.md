# Plugins do Shell

A área de trabalho do Omarchy roda como um único processo Quickshell de longa duração chamado `omarchy-shell`, e quase tudo o que você vê na tela é um plugin dentro dele. A barra é um plugin. Também são os painéis que descem dela, as sobreposições em tela cheia como o seletor de emojis e o gerenciador da área de transferência, o próprio menu do Omarchy, a tela de bloqueio, a caixa de diálogo do polkit e os serviços headless que monitoram sua bateria e aquecem sua tela à noite.

Isso não é apenas um detalhe de implementação. Significa que você pode desativar partes da área de trabalho, trocá-las ou escrever as suas próprias sem tocar em uma linha do código-fonte do Omarchy.

Os plugins oficiais vêm com o Omarchy e ficam em `$OMARCHY_PATH/shell/plugins/`. Qualquer coisa que você mesmo adicione — seus próprios experimentos, ou algo que encontrou no GitHub — fica em `~/.config/omarchy/plugins/`. Ambos são descobertos da mesma forma na inicialização, mas os integrados recebem interfaces confiáveis do shell, enquanto plugins de terceiros recebem uma interface limitada, restrita ao seu próprio serviço e ciclo de vida. Clones de plugins integrados mantêm apenas a configuração específica da origem e as chamadas de UI necessárias para o comportamento original.

## Vendo o que você tem

```
omarchy plugin list
```

Isso imprime cada plugin descoberto com seu id, se está ativado, se é oficial ou de terceiros, seus tipos e seu nome de exibição. Adicione `--json` se for passar isso para outra coisa.

Os ids dos plugins têm namespace. Todos os integrados começam com `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — e esse namespace é reservado, então um plugin de terceiros nunca pode reivindicá-lo.

## Ativando e desativando

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ou use o menu: _Setup > Plugins_ oferece Ativar, Desativar, Adicionar, Clonar e Remover, cada um com um seletor que só oferece os plugins que fazem sentido para aquela ação.

O estado de ativação é armazenado em `~/.config/omarchy/shell.json`, e a regra difere um pouco para os dois tipos de plugin. Um plugin de terceiros está ativado exatamente quando seu id aparece em algum lugar desse arquivo — como uma entrada do layout da barra, como uma entrada em `plugins[]`, ou como `bar.id`. Plugins oficiais que não são widgets da barra funcionam ao contrário: estão ativados por padrão e só são desativados ao serem listados em `disabledPlugins[]`.

Um plugin de barra completa não tem estado desativado. Sempre há exatamente uma barra, então você a substitui ativando outra. O posicionamento dos widgets da barra é abordado em [a barra superior](05-the-top-bar.md).

## Adicionando um plugin a partir do git

Um plugin de terceiros é apenas um repositório git com um `manifest.json` na raiz.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer qualquer coisa, ele avisa claramente que plugins rodam como código arbitrário, sem sandbox, dentro do seu processo de shell de longa duração, mostra a URL e pede sua confirmação. Leve isso a sério. A interface de plugins de terceiros não expõe diretamente serviços de autenticação, e uma barra substituta recebe apenas recursos limitados para a UI configurada que não envolve autenticação. Plugins visuais ainda compartilham a cena QML do shell e podem percorrer objetos pai comuns, enquanto todo o código do plugin roda com acesso a tudo o que sua conta de usuário pode alcançar. O estado de autenticação é protegido separadamente, mantendo esses serviços fora do grafo de objetos do host alcançável. Só adicione repositórios que você esteja disposto a executar, e leia-os antes de ativá-los.

Uma barra substituta pode renderizar widgets instalados, mas widgets de terceiros baseados em serviços podem ter funcionalidade reduzida nela, porque a barra não tem permissão para solicitar o objeto de serviço ativo de outro plugin. Volte para o `omarchy.bar` integrado se um widget desse tipo precisar do seu serviço complementar.

Em seguida, ele clona o repositório em um diretório de staging, valida o manifest, recusa a instalação se outro plugin já reivindicar aquele id e o move para `~/.config/omarchy/plugins/<id>/`. Sem `--enable`, ele pergunta se você quer ativá-lo agora, e você pode dizer não e ir ler o código primeiro. Para dizer onde um widget da barra vai, informe um posicionamento — `--section tray`, `--index 2`, ou `--before`/`--after` de outro widget — o que o ativa bem ali, sem perguntas. Ele nunca executa nada do plugin, nunca executa um hook de instalação e nunca pede sudo — ele clona arquivos, verifica o manifest e alterna um bit via IPC.

A atualização é um pull fast-forward desse mesmo checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem id, ele atualiza todos os plugins gerenciados via git que você tem. Ele mostra o diff antes de aplicá-lo, recusa a atualização se você tiver alterações locais que ele não consegue ultrapassar com fast-forward e reverte se a nova revisão falhar na validação.

```
omarchy plugin remove acme.weather
```

A remoção desativa o plugin primeiro, depois o exclui se for um checkout git (o repositório ainda existe no upstream) ou remove o link se for um symlink. Uma pasta de plugin feita à mão, sem repositório git, é movida para um backup com carimbo de data/hora dentro do diretório de plugins, em vez de ser excluída de vez.

## Clonando um plugin integrado para modificá-lo

Esta é a minha parte favorita. Se você quiser mudar como um widget integrado se comporta, não edite os arquivos em `$OMARCHY_PATH` — eles pertencem ao pacote e a próxima atualização vai sobrescrevê-los. Clone-o em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia o plugin inteiro para `~/.config/omarchy/plugins/dhh.clock` (seu nome de usuário, não o meu), renomeia-o para "My Clock", ativa-o e troca o shell do integrado para a sua cópia — mantendo a posição e as configurações de um widget da barra existente. Adicione `--edit` para abrir o novo diretório no seu `$EDITOR` imediatamente, que é o que o _Setup > Plugins > Clone Plugin_ do menu faz por você.

O prefixo com o nome de usuário mantém o id do seu clone como seu, então compartilhá-lo não colide com o de mais ninguém. Chamadas feitas ao id original do integrado são roteadas para o seu clone, então nada que fazia referência a `omarchy.clock` precisa ser atualizado. E se você fizer uma bagunça, `omarchy plugin remove dhh.clock` coloca o integrado de volta.

Salvar um arquivo em qualquer lugar dentro de `~/.config/omarchy/plugins/` recarrega o código do plugin automaticamente, então você pode deixar o editor aberto e ver suas alterações entrarem em ação.

## Escrevendo o seu próprio

Um plugin é um diretório com um `manifest.json` e um pouco de QML. O manifest declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` apontando para o arquivo QML de cada tipo:

| Tipo | O que é |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode inserir em uma seção |
| `panel` | Uma janela flutuante persistente ou convocada |
| `overlay` | Uma sobreposição em tela cheia |
| `menu` | Uma superfície de menu convocada |
| `service` | Um singleton headless sem UI |
| `bar` | Uma barra completa que substitui a integrada |

Um plugin pode declarar vários tipos ao mesmo tempo — o plugin de mídia é tanto um `service` quanto um `bar-widget`. Widgets da barra ganham um bloco extra `barWidget` com um nome de exibição, uma categoria, um `defaultSection` opcional e `allowMultiple`, que diz se faz sentido ter mais de um na barra. A maioria dos widgets define isso como `false`; espaçadores e indicadores definem como `true`.

Antes de publicar qualquer coisa, verifique-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que o shell faz no carregamento: a versão do schema, os campos obrigatórios, um id que não seja reservado, pontos de entrada que sejam caminhos relativos seguros e que realmente existam, um ponto de entrada para cada tipo que você declarou e nenhum symlink em lugar nenhum dentro da pasta.

Para desenvolver plugins, veja a [referência do shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins oficiais](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Compartilhando o seu com o mundo

Depois de fazer algo de que você goste, coloque-o em um repositório git público. Esse é todo o mecanismo de distribuição — qualquer pessoa pode então executar `omarchy plugin add` com a sua URL e tê-lo rodando em segundos.

Para ajudar as pessoas a realmente encontrá-lo, liste-o em [plugins.omarchy.org](https://plugins.omarchy.org). Esse é o marketplace de plugins do shell do Omarchy, e é o primeiro lugar para procurar quando você estiver se perguntando se alguém já construiu o widget que você está prestes a escrever. Navegue por ele antes de começar!
