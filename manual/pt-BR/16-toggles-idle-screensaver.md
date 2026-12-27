# Alternâncias, Inatividade e o Protetor de Tela

Muito do que você muda no dia a dia não é bem uma configuração. É um modo que você liga por uma hora e desliga de novo: luz noturna enquanto trabalha até tarde, não perturbe enquanto apresenta, manter acordado enquanto assiste a algo. O Omarchy chama isso de alternâncias, e todas funcionam do mesmo jeito: um atalho de teclado, um item de menu e um comando, todos acionando o mesmo interruptor.

Este capítulo também cobre o que acontece quando você se afasta: o protetor de tela, o bloqueio por inatividade e a tela de bloqueio.

### O menu de alternâncias

`Super + Ctrl + O` abre _Disparar > Alternar_ diretamente, ou você pode chegar lá pelo menu do Omarchy (`Super + Space`). Os interruptores de como a área de trabalho se parece ficam logo ao lado, em _Aparência_.

No terminal, os mesmos interruptores são `omarchy toggle <thing>`. Execute `omarchy toggle` sozinho para ver o grupo inteiro.

| Alternância | Atalho | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de falhas | — | `omarchy toggle crash-capture` |
| Protetor de tela | — | `omarchy toggle screensaver` |
| Sincronização de tema do [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Área de trabalho em tela cheia (sem barra, sem espaços) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfoque e sombras | — | `omarchy toggle animations` |
| Touchpad | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Tela sensível ao toque | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores de touchpad, tela sensível ao toque e GPU híbrida ficam em _Disparar > Hardware_ (`Super + Ctrl + H`) em vez de em Alternar, já que só aparecem quando você de fato tem esse hardware. Um touchpad ou uma tela sensível ao toque que você desliga continua desligado depois de uma reinicialização.

_Aparência_ reúne a barra superior (em _Barra de Menu_) e as animações, além de algumas coisas que não são comandos `omarchy toggle`, mas se comportam do mesmo jeito: a porcentagem da bateria na barra superior, o layout padrão do espaço de trabalho e, em _Janelas_, os espaços entre janelas (`Super + Shift + Backspace`) e a proporção quadrada de 1 janela (`Super + Ctrl + Backspace`).

Quando a área de trabalho não tem GPU para desenhar e precisa desenhar na CPU, como em Macs cuja GPU ainda não tem suporte, na maioria das máquinas virtuais ou quando um driver gráfico falha ao carregar, o Omarchy desliga animações, desfoque e sombras naquela sessão e avisa você uma vez com uma notificação. _Aparência > Ativar Animações_ traz tudo de volta, e o Omarchy lembra disso também para sessões posteriores.

Para verificar uma alternância a partir de um script, use `omarchy toggle enabled`, que responde com seu código de saída:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A maioria das alternâncias é um arquivo de sinalização em `~/.local/state/omarchy/toggles/`. As sinalizações têm nome do estado desligado (`screensaver-off`, `suspend-off`, `bar-off`), então a presença delas significa que o recurso está desativado.

### Indicadores na barra superior

Quando um modo está ligado, você ganha um pequeno glifo no meio da barra superior, ao lado do relógio. Clique nele para desligar o modo de novo. Veja [indicadores](09-the-top-bar.md#indicators) para saber o que cada um significa e como mantê-los sempre visíveis.

### Luz noturna

A luz noturna aquece a tela para 4000K, e alterná-la de novo a coloca de volta em 6500K. Ative-a no menu de alternâncias (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. Ela é controlada por um programa chamado hyprsunset, que a alternância inicia para você se ele ainda não estiver em execução.

Por padrão, a tela fica intocada até você pedir calor. Se preferir que ela mude pelo relógio, abra _Configuração > Config > Hyprsunset_ e substitua o perfil por um perfil de horário:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Depois inicie o hyprsunset no login adicionando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K usado pela alternância é fixo, então _Configuração > Config > Hyprsunset_ também é onde você vai se quiser uma temperatura diferente.

### Não perturbe

`Super + Ctrl + Alt + ,` silencia notificações, e o indicador de sino riscado fica na barra superior enquanto está ligado. Nada se perde: as notificações silenciadas ficam retidas, e `Super + Shift + Alt + ,` coloca as últimas de volta na tela. Veja [silenciar notificações](12-notices.md#silencing-notifications) para saber o que ainda passa.

### Inatividade

Quando você para de usar a máquina, o protetor de tela começa depois de dois minutos e meio e a tela bloqueia depois de cinco. Os tempos são um bloco `idle` de nível superior em `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Os dois números são segundos contados a partir do momento em que você ficou inativo, não um a partir do outro. Então, com os padrões, a tela de bloqueio assume aos cinco minutos, tenha o protetor de tela sido executado ou não. Salve o arquivo e o shell adota os novos tempos na hora.

Se você dispensar o protetor de tela antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Você não fica bloqueado só por dar uma olhada na máquina.

Para parar de bloquear na inatividade por completo, `Super + Ctrl + I` (ou `omarchy toggle idle`) liga o manter acordado, e o indicador de xícara de café aparece na barra superior. É esse que você aciona antes de uma apresentação longa ou de uma compilação que quer acompanhar. Acione de novo para voltar ao normal. `omarchy toggle idle status` imprime o estado atual como JSON se você precisar dele em um script.

Isso é sobre bloqueio e protetor de tela, não sobre energia. Suspensão e hibernação têm sua própria configuração em [suspensão do sistema](37-system-sleep.md).

### O protetor de tela

O protetor de tela do Omarchy é arte ASCII passando por efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla, clique, rolagem ou movimento do mouse o fecha.

Você pode iniciá-lo sob demanda em _Sistema > Protetor de Tela_ (`Super + Esc` abre o menu Sistema), o que o força a aparecer mesmo se você tiver desligado o protetor de tela por inatividade. Ele não tem atalho próprio por padrão.

`omarchy toggle screensaver` é o que desliga o de inatividade, se você preferir ir direto do trabalho para o bloqueio.

O logotipo que ele desenha é seu para mudar, em _Aparência > Identidade Visual > Protetor de Tela_. Envie um png ou svg e o Omarchy o converte para ASCII. Veja [identidade visual](42-branding.md).

Esse se chama Terminal Effects, e é o padrão, mas não é o único. Escolha _Medusa_ em _Aparência > Protetor de Tela_ para águas-vivas translúcidas nadando em direção à luz, nas cores do seu tema. Escolher um o mostra na hora.

_Instalar_ abaixo da lista adiciona um a partir de um repositório git (`omarchy screensaver install <url>`), e _Atualizar_ e _Remover_ aparecem quando você já tem alguns seus. Ou peça ao seu agent para fazer um do zero: peça torradeiras voadoras, um campo de estrelas ou o que você lembrar com carinho, e a skill omarchy-make-screensaver cuida disso a partir daí. Um protetor de tela feito por outra pessoa é código rodando na sua máquina, como um [plugin](46-shell-plugins.md), então instale só de pessoas em quem você confia. Em uma máquina sem GPU para desenhar, como a maioria das máquinas virtuais, o Omarchy mostra o Terminal Effects, seja o que você tiver escolhido.

### A tela de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso executa a tela de bloqueio do shell do Omarchy, apaga a tela, redefine seu layout de teclado para o primeiro para você não digitar sua senha no alfabeto errado e, se estiver em execução, bloqueia o 1Password ao sair.

A tela de bloqueio aceita uma senha, e também aceita uma impressão digital depois que você configurar uma. Isso, e as outras formas de autenticação, estão cobertos em [autenticação de hardware](38-hardware-authentication.md).
