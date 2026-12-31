# Plugins do Shell

Quase tudo o que você vê na área de trabalho do Omarchy é um plugin: a barra superior e cada widget nela, os painéis que descem a partir dela, as sobreposições em tela cheia como o seletor de emojis e o gerenciador da área de transferência, o próprio menu do Omarchy, a tela de bloqueio e os serviços em segundo plano que monitoram sua bateria e aquecem sua tela à noite. Todos eles rodam dentro de um único programa de longa execução chamado `omarchy-shell`, construído sobre o Quickshell.

Isso importa para você porque significa que você pode desativar partes da área de trabalho, substituí-las, adicionar plugins feitos por outras pessoas ou escrever os seus próprios, sem tocar em uma linha do código-fonte do Omarchy.

Existem dois tipos:

- **Plugins integrados** vêm com o Omarchy e ficam em `$OMARCHY_PATH/shell/plugins/`. Os ids deles todos começam com `omarchy.`, como `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Esse prefixo é reservado, então nenhum plugin de outra pessoa pode reivindicá-lo.
- **Plugins de terceiros** são qualquer coisa que você mesmo adiciona, seus próprios experimentos ou algo que você encontrou online. Eles ficam em `~/.config/omarchy/plugins/` e têm uma visão mais limitada do shell do que os integrados.

## Vendo o que você tem

```
omarchy plugin list
```

Isso imprime todos os plugins com seu id, se está ativado, se é integrado ou de terceiros, seus tipos e seu nome de exibição. Adicione `--json` se você for passar isso para outra coisa.

## Ligando e desligando

Use _Setup > Plugins_ no menu do Omarchy (`Super + Space`), que tem Enable, Disable, Add, Clone e Remove, cada um com um seletor que só oferece os plugins que fazem sentido para aquela ação. Ou pelo terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

A própria barra é um plugin sem estado desligado. Sempre há exatamente uma barra, então você a substitui ativando outra. Onde os widgets ficam na barra é tratado em [a barra superior](09-the-top-bar.md).

Os prompts de autorização da área de trabalho do Omarchy (Polkit) precisam da tela de bloqueio para confirmar que você está desbloqueado. Se você desativar `omarchy.lock` sem uma substituição funcional, a área de trabalho rejeita as solicitações sem mostrar um prompt, mesmo enquanto você está usando a área de trabalho. Execute `omarchy plugin enable omarchy.lock` e tente a ação novamente. Isso não altera como o `sudo` funciona em um terminal.

## Adicionando um plugin que outra pessoa fez

Comece em [plugins.omarchy.org](https://plugins.omarchy.org), o marketplace de plugins do shell do Omarchy. Um plugin de terceiros é apenas um repositório git com um `manifest.json` na raiz, então você adiciona um pela sua URL, em _Setup > Plugins > Add_ ou pelo terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de fazer qualquer coisa, ele mostra a URL para você e pede sua confirmação. Leve isso a sério: um plugin é código sem sandbox rodando dentro da sua área de trabalho, com tudo o que sua conta de usuário pode alcançar. O Omarchy mantém seus serviços de autenticação fora do alcance de um plugin de terceiros, mas essa é a única barreira. Só adicione repositórios que você esteja disposto a executar, e leia-os antes de ativá-los.

Adicionar um plugin apenas copia arquivos. Ele baixa o repositório, verifica se é um plugin válido, recusa se outro plugin já reivindica o mesmo id e o move para `~/.config/omarchy/plugins/<id>/`. Ele nunca executa nada do plugin, nunca executa um hook de instalação e nunca pede sudo. Sem `--enable`, ele pergunta se você quer ativá-lo agora, e você pode dizer não e ir ler o código primeiro.

Para dizer onde um widget da barra vai, dê a ele um posicionamento: `--section tray`, `--index 2`, ou `--before`/`--after` outro widget. Isso o ativa bem ali, sem perguntar.

### Atualizando

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sem id, ele atualiza todos os plugins que você adicionou a partir do git. Ele mostra o diff para você antes de aplicá-lo e recusa atualizações que sobrescreveriam edições locais ou arquivos ignorados. Ele valida a atualização junto com quaisquer edições locais retidas antes de alterar a cópia instalada. Se a validação falhar, a versão instalada e as edições locais permanecem como estavam.

### Removendo

```
omarchy plugin remove acme.weather
```

A remoção desativa o plugin primeiro, depois o exclui se ele veio do git (o repositório ainda está online), ou remove o link se for um symlink. Uma pasta de plugin feita à mão, sem repositório git, é movida para um backup com carimbo de data/hora dentro do diretório de plugins, em vez de ser excluída definitivamente.

## Clonando um plugin integrado para modificá-lo

Esta é minha parte favorita. Se você quiser mudar como um widget integrado se comporta, não edite os arquivos em `$OMARCHY_PATH`. Eles pertencem ao pacote e a próxima atualização vai sobrescrevê-los. Clone-o em vez disso:

```
omarchy plugin clone omarchy.clock
```

Isso copia o plugin inteiro para `~/.config/omarchy/plugins/dhh.clock` (seu nome de usuário, não o meu), renomeia-o para "Meu Relógio", ativa-o e troca o shell do integrado para a sua cópia, mantendo a posição e as configurações de um widget da barra existente. Adicione `--edit` para abrir o novo diretório no seu `$EDITOR` imediatamente, que é o que o _Setup > Plugins > Clone_ do menu faz por você.

O prefixo do nome de usuário mantém o id do seu clone como seu, então compartilhá-lo não colide com o de mais ninguém. Qualquer coisa que se referia a `omarchy.clock` é roteada para o seu clone, então nada mais precisa ser atualizado. E se você fizer uma bagunça, `omarchy plugin remove dhh.clock` coloca o integrado de volta.

Salvar um arquivo em qualquer lugar dentro de `~/.config/omarchy/plugins/` recarrega o plugin automaticamente, então você pode deixar o editor aberto e assistir suas alterações acontecerem.

## Escrevendo o seu próprio

Um plugin é um diretório com um `manifest.json` e algum QML, a linguagem em que as interfaces do Quickshell são escritas. O manifesto declara `schemaVersion: 1`, um `id`, `name`, `version`, um ou mais `kinds` e um objeto `entryPoints` apontando para o arquivo QML de cada tipo:

| Tipo | O que é |
|------|------------|
| `bar-widget` | Um componente que a barra ativa pode colocar em uma seção |
| `panel` | Uma janela flutuante persistente ou invocada |
| `overlay` | Uma sobreposição em tela cheia |
| `menu` | Uma superfície de menu invocada |
| `service` | Um singleton headless sem UI |
| `bar` | Uma barra completa que substitui a integrada |

Um plugin pode declarar vários tipos ao mesmo tempo: o plugin de mídia é tanto um `service` quanto um `bar-widget`. Widgets da barra recebem um bloco extra `barWidget` com um nome de exibição, uma categoria, um `defaultSection` opcional e `allowMultiple`, que diz se faz sentido ter mais de um na barra. A maioria dos widgets define isso como `false`; espaçadores e indicadores definem como `true`.

Antes de publicar qualquer coisa, verifique-o:

```
omarchy plugin validate ./my-plugin
```

Isso executa as mesmas verificações que o shell faz no momento do carregamento: a versão do schema, os campos obrigatórios, um id que não seja reservado, pontos de entrada que sejam caminhos relativos seguros e que realmente existam, um ponto de entrada para cada tipo que você reivindicou e nenhum symlink em nenhum lugar dentro da pasta.

Para desenvolvimento de plugins, veja a [referência do shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e o [catálogo de plugins oficiais](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### O que plugins de terceiros podem e não podem fazer

- Um plugin de terceiros recebe uma interface com escopo limitado ao seu próprio serviço e ciclo de vida, sem acesso direto a serviços de autenticação. Plugins visuais ainda compartilham a cena QML do shell, e todo o código do plugin roda com tudo o que sua conta de usuário pode alcançar.
- Um clone de um integrado mantém apenas as chamadas de configuração e de UI de que o original precisava.
- Uma barra substituta pode mostrar widgets instalados, mas um widget de terceiros que depende do seu próprio serviço em segundo plano pode ter funcionalidade reduzida nela, porque a barra não tem permissão para solicitar o serviço ativo de outro plugin. Volte para a `omarchy.bar` integrada se um widget desse tipo precisar do seu serviço companheiro.

### Como o estado de ativação é armazenado

O estado de ativação fica em `~/.config/omarchy/shell.json`. Um plugin de terceiros está ativado exatamente quando seu id aparece em algum lugar nesse arquivo: como uma entrada do layout da barra, como uma entrada em `plugins[]` ou como `bar.id`. Plugins integrados que não são widgets da barra funcionam ao contrário: eles estão ativados por padrão e só são desativados ao serem listados em `disabledPlugins[]`.

## Compartilhando o seu com o mundo

Depois que você fizer algo de que gostou, coloque-o em um repositório git público. Esse é todo o mecanismo de distribuição: qualquer pessoa pode então executar `omarchy plugin add` com a sua URL e tê-lo rodando em segundos.

Para ajudar as pessoas a realmente encontrá-lo, liste-o em [plugins.omarchy.org](https://plugins.omarchy.org). Também é o primeiro lugar para procurar quando você estiver se perguntando se alguém já construiu o widget que você está prestes a escrever. Navegue por lá antes de começar!
