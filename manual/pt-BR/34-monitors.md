# Monitores

Quase tudo sobre as suas telas é configurado em um só lugar: o painel de exibição na barra superior, que você abre clicando no ícone de exibição ou pressionando `Super + Ctrl + D`. Ele define a escala, o brilho, a resolução, a taxa de atualização, a rotação e a posição de cada monitor, além do tamanho do texto de todo o desktop. Este capítulo aborda o painel, as teclas de atalho que o acompanham e o arquivo de configuração para as poucas coisas que o painel não alcança.

![O painel de exibição com um controle deslizante de tamanho do texto, botões de escala de 1x a 4x e um layout de dois monitores](images/monitors-display-panel.webp)

### Escala

A escala é o tamanho com que tudo é desenhado. O Omarchy deixa o Hyprland escolher uma escala para cada monitor, para que uma tela de menor densidade não seja forçada a 2x. Se a escolha não for do seu gosto, digamos em um monitor 4K de 27" ou 32", mude você mesmo:

- Escolha uma escala no painel de exibição (`Super + Ctrl + D`), ou
- Percorra as principais (1x, 1.25x, 1.5x, 2x, 3x, 4x) com `Super + /` para aumentar e `Super + Alt + /` para diminuir.

De qualquer forma, a alteração se aplica apenas ao monitor em que você está focado, então a tela do laptop e um monitor externo podem ter cada um a sua própria escala.

Suas escolhas no painel são salvas por monitor físico em `~/.local/state/omarchy/monitors/settings`, então elas persistem após uma reinicialização e acompanham o monitor para qualquer porta ou dock em que ele for conectado depois.

#### Quando alguns aplicativos saem grandes demais

Os aplicativos GTK e X11 são a exceção à escala por monitor. Eles compartilham uma única escala para todas as telas, definida por uma variável de ambiente chamada `GDK_SCALE`, e começam desenhados para uma tela 2x até você escolher uma escala no painel de exibição. Então, em uma tela de 1080p ou 1440p, eles podem sair grandes demais.

A correção é escolher 1x para esse monitor no painel e depois fechar e reabrir os aplicativos grandes demais, já que a alteração só alcança os aplicativos iniciados depois dela. (Você pode fechar todas as janelas de uma vez com `Ctrl + Alt + Del`!)

Depois que você escolhe uma escala, `GDK_SCALE` acompanha o monitor com a menor escala, então, com duas telas diferentes, esses aplicativos saem um pouco pequenos na tela mais densa em vez de grandes demais na outra.

### Deixando o texto maior ou menor

A escala do monitor muda o tamanho de tudo. Se tudo o que você quer é um texto maior ou menor, use o controle deslizante de tamanho do texto no painel de exibição, ou o comando por trás dele:

```
omarchy display text size 14
```

Ele recebe um tamanho em pixels entre 9 e 20 e move a shell do Omarchy, os aplicativos GTK e o seu terminal juntos, para que todo o desktop permaneça proporcional. Execute-o sem argumento para ver onde você está e `omarchy display text size reset` para voltar ao padrão. O Foot é o único que fica para trás: ele não tem como recarregar a sua configuração, então os terminais em execução mantêm o tamanho antigo até você abrir um novo.

### Controlando o brilho

O brilho do monitor é controlado pelas teclas de função dedicadas para aumentar/diminuir o brilho. Mantenha `Shift` pressionado ao pressioná-las para ir ao brilho máximo ou mínimo. As teclas controlam a tela em que você está focado, então os monitores externos são ajustados da mesma forma que a tela do laptop, seja por meio de uma luz de fundo do kernel que o monitor expõe, seja via DDC/CI (o padrão para controlar um monitor pelo seu cabo).

### Estendendo e espelhando telas do laptop

Quando você conecta uma tela externa ao seu laptop, a exibição é estendida automaticamente. Você pode mudar isso para espelhamento com _Extend_ | _Mirror_ no painel de exibição, _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Alt + Delete`. Isso é especialmente útil se essa tela externa for um projetor e você quiser mostrar algo enquanto trabalha.

Quando você está estendendo, fechar a tampa do laptop desliga automaticamente a tela interna, e abrir a tampa a liga novamente. Você também pode controlar isso manualmente usando _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Delete`.

O que fechar a tampa faz depende da energia e das telas:

| Situação | Ao fechar a tampa |
| --- | --- |
| Conectado à tomada, tela externa conectada | O laptop permanece acordado, mesmo que a tela externa desconecte brevemente |
| Conectado à tomada, sem tela externa | O laptop bloqueia, mas não entra em suspensão |
| Na bateria | O laptop suspende como de costume |

### Organizando várias telas

O painel de exibição desenha as suas telas onde elas estão: arraste uma contra a lateral de outra para movê-la para lá, e a disposição é salva junto com as demais configurações de cada monitor.

Para qualquer coisa que o painel não cubra, adicione entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. O arquivo vem com exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável, e [a documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tem o restante. Você também pode dar uma olhada no [Hyprmon](https://github.com/erans/hyprmon/), se quiser uma TUI para ajudá-lo no posicionamento de várias telas.

O Omarchy nunca edita `monitors.lua`, e as escolhas feitas no painel têm precedência sobre qualquer regra para o mesmo monitor nele. Se você preferir definir os seus monitores inteiramente nesse arquivo, adicione `omarchy_monitor_panel_settings = false` a ele, e as alterações do painel durarão apenas até o Hyprland recarregar.

### Movendo-se entre telas

As teclas de seta funcionam entre monitores que compartilham uma borda no seu layout. Telas que só se tocam em um canto, ou que têm um espaço entre elas, não são vizinhas, então use `Ctrl + Alt + Tab` para ir de uma para a outra.

| Tecla de atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Move o foco para o monitor daquele lado quando não há mais nenhuma janela naquela direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor daquele lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor daquele lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor daquele lado, para o workspace que ele está exibindo |
| `Super + Shift + Alt + Arrow` | Move o workspace para o monitor daquele lado, mantendo o seu número se ele estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Move o foco para o monitor seguinte ou anterior, seja qual for o layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Permanecem no monitor em que você está |

### Workspaces em cada monitor

Cada monitor tem os seus próprios workspaces de 1 a 10, então `Super + 1` sempre significa o primeiro workspace do monitor em que você está.

Você só precisa do restante disto se escrever [regras de workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) do Hyprland ou regras de janela para um monitor específico. Nos bastidores, o Hyprland ainda numera os workspaces em todos os monitores: a tela do seu laptop (ou o primeiro monitor) recebe 1–10, o monitor seguinte 11–20 e assim por diante, e cada monitor mantém o seu bloco toda vez que você o conecta. Use esses números nas suas regras, então o workspace 12 é o segundo workspace do seu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` lista qual bloco cada monitor tem.

### Telas da Apple

Se você está usando uma tela da Apple, as teclas normais de brilho do teclado também funcionam automaticamente quando você está focado nela. Isso é feito por meio da luz de fundo do kernel quando a tela expõe uma, e por meio do comando `asdcontrol` caso contrário.

Em máquinas Intel, conecte-se às telas da Apple usando um cabo Thunderbolt comum. Em outras máquinas sem Thunderbolt, você normalmente terá que usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para fazer funcionar. Esse cabo também é o que faz os alto-falantes e a webcam de um Studio Display funcionarem de forma confiável.

Se você está usando uma tela Apple 6K XDR, pode ver uma tela fantasma na sua listagem de `hyprctl monitors`. Você pode desligar isso com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

### Qual monitor comprar

O Omarchy está no seu melhor em uma tela da classe retina com capacidade para 2x. É disso que você precisa para ter aquelas fontes de programador bonitas e nítidas, e é para isso que quase todos os novos laptops premium com telas de alta resolução são otimizados. Na mesa, isso significa um [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K ou um [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
