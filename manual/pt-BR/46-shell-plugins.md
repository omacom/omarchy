# Plugins do shell

Quase tudo o que você vê na área de trabalho do Omarchy é um plugin: a barra superior e cada widget nela, os painéis que descem a partir dela, as sobreposições em tela cheia como o seletor de emoji e o gerenciador da área de transferência, o próprio menu do Omarchy, a tela de bloqueio e os serviços em segundo plano que monitoram a sua bateria e aquecem a sua tela à noite. Todos eles rodam dentro de um único programa de longa duração chamado `omarchy-shell`, construído sobre o Quickshell.

Isso importa para você porque significa que você pode desativar partes da área de trabalho, trocá-las, adicionar outras que outras pessoas fizeram ou escrever as suas próprias, sem tocar em uma única linha do código-fonte do Omarchy.

Existem dois tipos:

- **Plugins integrados** vêm com o Omarchy e ficam em `$OMARCHY_PATH/shell/plugins/`. Os ids deles começam todos com `omarchy.`, como `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Esse prefixo é reservado, então o plugin de mais ninguém pode reivindicá-lo.
- **Plugins de terceiros** são qualquer coisa que você adiciona por conta própria, seus próprios experimentos ou algo que você encontrou online. Eles ficam em `~/.config/omarchy/plugins/` e recebem uma visão mais limitada do shell do que os integrados.

## Vendo o que você tem

```
omarchy plugin list
```

Isso imprime todos os plugins com seu id, se ele está ativado, se é integrado ou de terceiros, seus tipos e seu nome de exibição. Adicione `--json` se você for passar isso para outra coisa.

## Ativando e desativando

Use _Setup > Plugins_ no menu do Omarchy (`Super + Space`), que tem Enable, Disable, Add, Clone e Remove, cada um com um seletor que só oferece os plugins que fazem sentido para aquela ação. Ou pelo terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

A própria barra é um plugin sem estado desligado. Sempre existe exatamente uma barra, então você a substitui ativando outra. Onde os widgets ficam na barra é abordado em [a barra superior](09-the-top-bar.md).

## Adicionando um plugin que outra pessoa fez

Comece por [plugins.omarchy.org](https://plugins.omarchy.org), o marketplace de plugins do shell do Omarchy. Um plugin de terceiros é apenas um repositório git com um `manifest.json` na sua raiz, então você adiciona um pela sua URL, a partir de _Setup > Plugins > Add Plugin_ ou pelo terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer qualquer coisa, ele mostra a URL para você e pede a sua confirmação. Leve isso a sério: um plugin é código sem sandbox rodando dentro da sua área de trabalho, com tudo o que a sua conta de usuário consegue alcançar. O Omarchy mantém os seus serviços de autenticação fora do alcance de um plugin de terceiros, mas essa é a única barreira. Só adicione repositórios que você esteja disposto a executar, e leia-os antes de ativá-los.

Adicionar um plugin só copia arquivos. Ele baixa o repositório, verifica se é um plugin válido, recusa se outro plugin já reivindica o mesmo id e o move para `~/.config/omarchy/plugins/<id>/`. Ele nunca executa nada do plugin, nunca executa um hook de instalação e nunca pede sudo. Sem `--enable`, ele pergunta se você quer ativá-lo agora, e você pode dizer não e ir ler o código primeiro.

Para dizer onde um widget da barra vai, dê a ele um posicionamento: `--section tray`, `--index 2` ou `--before`/`--after` outro widget. Isso o ativa bem ali, sem perguntar.

### Atualizando

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem id, ele atualiza todos os plugins que você adicionou a partir do git. Ele mostra o diff para você antes de aplicá-lo, recusa atualizar se você tiver alterações locais pelas quais ele não consegue fazer fast-forward e reverte se a nova versão falhar na validação.

### Removendo

```
omarchy plugin remove acme.weather
```

A remoção desativa o plugin primeiro e depois o exclui se ele veio do git (o repositório ainda está online) ou o desvincula se for um symlink. Uma pasta de plugin feita à mão, sem repositório git, é movida para um backup com timestamp dentro do diretório de plugins, em vez de ser excluída de vez.

## Clonando um integrado para modificá-lo

Essa é a minha parte favorita. Se você quiser mudar como um widget integrado se comporta, não edite os arquivos em `$OMARCHY_PATH`. Eles pertencem ao pacote e a próxima atualização vai sobrescrevê-los. Clone-o em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia o plugin inteiro para `~/.config/omarchy/plugins/dhh.clock` (seu nome de usuário, não o meu), renomeia-o para "My Clock", ativa-o e troca o shell do integrado para a sua cópia, mantendo a posição e as configurações de um widget da barra já existente. Adicione `--edit` para abrir o novo diretório no seu `$EDITOR` na hora, que é o que o _Setup > Plugins > Clone Plugin_ do menu faz por você.

O prefixo com o nome de usuário mantém o id do seu clone como seu, então compartilhá-lo não colide com o de mais ninguém. Qualquer coisa que se referia a `omarchy.clock` é roteada para o seu clone, então nada mais precisa ser atualizado. E se você fizer uma bagunça nele, `omarchy plugin remove dhh.clock` coloca o integrado de volta.

Salvar um arquivo em qualquer lugar dentro de `~/.config/omarchy/plugins/` recarrega o plugin automaticamente, então você pode deixar o editor aberto e assistir às suas alterações entrarem em vigor.

## Escrevendo o seu próprio

Um plugin é um diretório com um `manifest.json` e um pouco de QML, a linguagem em que as interfaces do Quickshell são escritas. O manifesto declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` apontando para o arquivo QML de cada tipo:

| Kind | What it is |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode encaixar em uma seção |
| `panel` | Uma janela flutuante persistente ou invocada |
| `overlay` | Uma sobreposição em tela cheia |
| `menu` | Uma superfície de menu invocada |
| `service` | Um singleton headless sem UI |
| `bar` | Uma barra completa que substitui a integrada |

Um plugin pode declarar vários tipos ao mesmo tempo: o plugin de mídia é ao mesmo tempo um `service` e um `bar-widget`. Widgets da barra recebem um bloco `barWidget` extra com um nome de exibição, uma categoria, um `defaultSection` opcional e `allowMultiple`, que diz se faz sentido ter mais de um dele na barra. A maioria dos widgets define isso como `false`; espaçadores e indicadores definem como `true`.

Antes de publicar qualquer coisa, verifique-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que o shell faz no momento do carregamento: a versão do schema, os campos obrigatórios, um id que não seja reservado, pontos de entrada que sejam caminhos relativos seguros e que realmente existam, um ponto de entrada para cada tipo que você declarou e nenhum symlink em lugar nenhum dentro da pasta.

Para desenvolvimento de plugins, veja a [referência do shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins oficiais](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### O que plugins de terceiros podem e não podem fazer

- Um plugin de terceiros recebe uma interface com escopo limitado ao seu próprio serviço e ciclo de vida, sem acesso direto aos serviços de autenticação. Plugins visuais ainda compartilham a cena QML do shell, e todo o código de plugin roda com tudo o que a sua conta de usuário consegue alcançar.
- Um clone de um integrado mantém apenas as chamadas de configuração e de UI de que o seu original precisava.
- Uma barra substituta pode mostrar widgets instalados, mas um widget de terceiros que depende do seu próprio serviço em segundo plano pode ter funcionalidade reduzida nela, porque a barra não tem permissão para solicitar o serviço ativo de outro plugin. Volte para o `omarchy.bar` integrado se um widget desse tipo precisar do seu serviço companheiro.

### Como o estado de ativação é armazenado

O estado de ativação fica em `~/.config/omarchy/shell.json`. Um plugin de terceiros está ativado exatamente quando o seu id aparece em algum lugar nesse arquivo: como uma entrada do layout da barra, como uma entrada em `plugins[]` ou como `bar.id`. Plugins integrados que não são widgets da barra são o contrário: eles vêm ativados por padrão e só são desativados ao serem listados em `disabledPlugins[]`.

## Compartilhando o seu com o mundo

Depois que você fizer algo de que goste, coloque-o em um repositório git público. Esse é todo o mecanismo de distribuição: qualquer pessoa pode então executar `omarchy plugin add` com a sua URL e tê-lo rodando em segundos.

Para ajudar as pessoas a realmente encontrá-lo, liste-o em [plugins.omarchy.org](https://plugins.omarchy.org). É também o primeiro lugar para procurar quando você estiver se perguntando se alguém já construiu o widget que você está prestes a escrever. Navegue por ele antes de começar!
