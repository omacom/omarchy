# Plugins do Shell

Quase tudo o que você vê no desktop do Omarchy é um plugin: a barra superior e cada widget nela, os painéis que descem dela, as sobreposições em tela cheia como o seletor de emoji e o gerenciador de área de transferência, o próprio menu do Omarchy, a tela de bloqueio e os serviços em segundo plano que monitoram sua bateria e esquentam sua tela à noite. Todos eles rodam dentro de um único programa de longa duração chamado `omarchy-shell`, construído sobre o Quickshell.

Isso importa para você porque significa que você pode desligar partes do desktop, trocá-las, adicionar outras que outras pessoas fizeram ou escrever as suas próprias, sem tocar em uma linha do código-fonte do Omarchy.

Existem dois tipos:

- **Plugins integrados** vêm com o Omarchy e ficam em `$OMARCHY_PATH/shell/plugins/`. Os ids deles começam todos com `omarchy.`, como `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Esse prefixo é reservado, então o plugin de mais ninguém pode reivindicá-lo.
- **Plugins de terceiros** são tudo o que você adiciona por conta própria, seus próprios experimentos ou algo que você encontrou online. Eles ficam em `~/.config/omarchy/plugins/` e têm uma visão mais limitada do shell do que os integrados.

## Vendo o que você tem

```
omarchy plugin list
```

Isso imprime cada plugin com seu id, se ele está ativado, se é integrado ou de terceiros, seus kinds e seu nome de exibição. Adicione `--json` se for passar isso para outra coisa.

## Ligando e desligando

Use _Configuração > Plugins_ no menu do Omarchy (`Super + Space`), que tem Ativar, Desativar, Adicionar, Clonar e Remover, cada um com um seletor que só oferece os plugins que fazem sentido para aquela ação. Ou pelo terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

A própria barra é um plugin sem estado desligado. Sempre existe exatamente uma barra, então você a substitui ativando outra. Onde os widgets ficam na barra é coberto em [a barra superior](09-the-top-bar.md).

## Adicionando um plugin feito por outra pessoa

Comece em [plugins.omarchy.org](https://plugins.omarchy.org), o marketplace de plugins do shell do Omarchy. Um plugin de terceiros é só um repositório git com um `manifest.json` na raiz, então você adiciona um pela URL dele, em _Configuração > Plugins > Adicionar_ ou pelo terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer qualquer coisa, ele mostra a URL e pede sua confirmação. Leve isso a sério: um plugin é código sem sandbox rodando dentro do seu desktop, com tudo o que sua conta de usuário consegue alcançar. O Omarchy mantém seus serviços de autenticação fora do alcance de um plugin de terceiros, mas essa é a única barreira. Só adicione repositórios que você esteja disposto a executar, e leia o código deles antes de ativá-los.

Adicionar um plugin só copia arquivos. Ele baixa o repositório, verifica se é um plugin válido, recusa se outro plugin já reivindica o mesmo id e move tudo para `~/.config/omarchy/plugins/<id>/`. Ele nunca executa nada do plugin, nunca executa um hook de instalação e nunca pede sudo. Sem `--enable`, ele pergunta se você quer ativá-lo agora, e você pode dizer não e ir ler o código primeiro.

Para dizer onde um widget da barra vai, dê a ele um posicionamento: `--section tray`, `--index 2`, ou `--before`/`--after` de outro widget. Isso o ativa bem ali, sem perguntar.

### Atualizando

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem id, ele atualiza todos os plugins que você adicionou via git. Ele mostra o diff antes de aplicá-lo, recusa a atualização se você tiver alterações locais pelas quais ele não consegue fazer fast-forward, e reverte se a nova versão falhar na validação.

### Removendo

```
omarchy plugin remove acme.weather
```

A remoção desativa o plugin primeiro, depois o exclui se ele veio do git (o repositório continua online), ou remove o link se for um symlink. Uma pasta de plugin feita à mão, sem repositório git, é movida para um backup com carimbo de data e hora dentro do diretório de plugins, em vez de ser excluída de vez.

## Clonando um integrado para modificá-lo

Essa é a minha parte favorita. Se você quer mudar o comportamento de um widget integrado, não edite os arquivos em `$OMARCHY_PATH`. Eles pertencem ao pacote, e a próxima atualização vai sobrescrevê-los. Clone-o em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia o plugin inteiro para `~/.config/omarchy/plugins/dhh.clock` (seu nome de usuário, não o meu), renomeia-o para "My Clock", ativa-o e troca o shell do integrado para a sua cópia, mantendo a posição e as configurações de um widget da barra já existente. Adicione `--edit` para abrir o novo diretório no seu `$EDITOR` na hora, que é o que o menu _Configuração > Plugins > Clonar_ faz por você.

O prefixo com o nome de usuário mantém o id do seu clone como seu, então compartilhá-lo não colide com o de mais ninguém. Tudo o que se referia a `omarchy.clock` é roteado para o seu clone, então nada mais precisa ser atualizado. E, se você fizer uma bagunça, `omarchy plugin remove dhh.clock` coloca o integrado de volta.

Salvar um arquivo em qualquer lugar dentro de `~/.config/omarchy/plugins/` recarrega o plugin automaticamente, então você pode deixar o editor aberto e ver suas alterações entrarem em vigor.

## Escrevendo o seu próprio

Um plugin é um diretório com um `manifest.json` e algum QML, a linguagem em que as interfaces do Quickshell são escritas. O manifesto declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` apontando para o arquivo QML de cada kind:

| Kind | O que é |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode encaixar em uma seção |
| `panel` | Uma janela flutuante persistente ou invocada |
| `overlay` | Uma sobreposição em tela cheia |
| `menu` | Uma superfície de menu invocada |
| `service` | Um singleton sem interface, sem UI |
| `bar` | Uma barra completa que substitui a integrada |

Um plugin pode declarar vários kinds de uma vez: o plugin de mídia é `service` e `bar-widget` ao mesmo tempo. Widgets da barra recebem um bloco `barWidget` extra com um nome de exibição, uma categoria, um `defaultSection` opcional e `allowMultiple`, que diz se faz sentido ter mais de um na barra. A maioria dos widgets define isso como `false`; espaçadores e indicadores definem como `true`.

Antes de publicar qualquer coisa, verifique-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que o shell faz na hora de carregar: a versão do schema, os campos obrigatórios, um id que não seja reservado, entry points que sejam caminhos relativos seguros e que realmente existam, um entry point para cada kind que você declarou e nenhum symlink em lugar nenhum dentro da pasta.

Para desenvolver plugins, veja a [referência do shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins oficiais](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### O que plugins de terceiros podem e não podem fazer

- Um plugin de terceiros recebe uma interface com escopo limitado ao seu próprio serviço e ciclo de vida, sem acesso direto aos serviços de autenticação. Plugins visuais ainda compartilham a cena QML do shell, e todo o código do plugin roda com tudo o que sua conta de usuário consegue alcançar.
- Um clone de um integrado mantém só as chamadas de configuração e de UI de que o original precisava.
- Uma barra substituta pode mostrar widgets instalados, mas um widget de terceiros que depende do seu próprio serviço em segundo plano pode ter funcionalidade reduzida ali, porque a barra não tem permissão para solicitar o serviço ativo de outro plugin. Volte para o `omarchy.bar` integrado se um widget desses precisar do seu serviço companheiro.

### Como o estado de ativação é armazenado

O estado de ativação fica em `~/.config/omarchy/shell.json`. Um plugin de terceiros está ativado exatamente quando seu id aparece em algum lugar desse arquivo: como uma entrada do layout da barra, como uma entrada em `plugins[]`, ou como `bar.id`. Plugins integrados que não são widgets da barra são o contrário: eles ficam ligados por padrão e só desligam ao serem listados em `disabledPlugins[]`.

## Compartilhando o seu com o mundo

Depois que você fizer algo de que gostou, coloque-o em um repositório git público. Esse é todo o mecanismo de distribuição: qualquer pessoa pode então executar `omarchy plugin add` com a sua URL e tê-lo rodando em segundos.

Para ajudar as pessoas a realmente encontrá-lo, liste-o em [plugins.omarchy.org](https://plugins.omarchy.org). Também é o primeiro lugar para procurar quando você estiver se perguntando se alguém já construiu o widget que você está prestes a escrever. Dê uma olhada nele antes de começar!
