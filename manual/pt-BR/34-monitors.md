# Monitores

Quase tudo sobre suas telas é configurado em um só lugar: o painel de exibição na barra superior, que você abre clicando no ícone de exibição ou pressionando `Super + Ctrl + D`. Ele define a escala, o brilho, a resolução, a taxa de atualização, a rotação e a posição de cada monitor, além do tamanho do texto de todo o desktop. Este capítulo aborda o painel, as teclas de atalho que o acompanham e o arquivo de configuração para as poucas coisas que o painel não alcança.

![O painel de exibição com um controle deslizante de tamanho do texto, botões de escala de 1x a 4x e um layout de dois monitores](images/monitors-display-panel.webp)

### Escala

A escala é o tamanho com que tudo é desenhado. O Omarchy deixa o Hyprland escolher uma escala para cada monitor, então uma tela de menor densidade não é forçada a 2x. Se a escolha não for do seu gosto, digamos em um 4K de 27" ou 32", altere-a:

- Escolha uma escala no painel de exibição (`Super + Ctrl + D`), ou
- Percorra as principais (1x, 1.25x, 1.5x, 2x, 3x, 4x) com `Super + /` para aumentar e `Super + Alt + /` para diminuir.

De qualquer forma, a alteração se aplica apenas ao monitor em que você está focado, então a tela do laptop e uma tela externa podem ter cada uma a sua própria escala.

Suas escolhas no painel são salvas por monitor físico em `~/.local/state/omarchy/monitors/settings`, então elas persistem após uma reinicialização e acompanham o monitor para qualquer porta ou dock em que ele for conectado depois.

#### Quando alguns aplicativos saem grandes demais

Aplicativos GTK e X11 compartilham uma única escala para todas as telas. O Omarchy define `GDK_SCALE` a partir da menor escala entre os monitores conectados, arredondada para um número inteiro, mesmo antes de você abrir o painel de exibição. Em duas telas diferentes, esses aplicativos podem parecer um pouco pequenos na mais densa.

Se a escala automática estiver errada para a sua tela, escolha uma escala no painel e reinicie os aplicativos que parecerem errados. Se os aplicativos abertos pelo launcher ainda usarem a escala anterior, saia e entre novamente. Você também pode definir `GDK_SCALE` com uma linha como `hl.env("GDK_SCALE", "1")` em `~/.config/hypr/monitors.lua`. Uma escala salva no painel para um monitor conectado tem precedência.

### Deixando o texto maior ou menor

A escala do monitor altera o tamanho de tudo. Se tudo o que você quer é um _texto_ maior ou menor, use o controle deslizante de tamanho do texto no painel de exibição, ou o comando por trás dele:

```
omarchy display text size 14
```

Ele recebe um tamanho em pixels entre 9 e 20, e move a shell do Omarchy, os aplicativos GTK e o seu terminal juntos, então todo o desktop permanece em proporção. Execute-o sem argumento para ver onde você está, e `omarchy display text size reset` para voltar ao padrão. O Foot é o único atrasado: ele não tem como recarregar sua configuração, então os terminais em execução mantêm o tamanho antigo até você abrir um novo.

### Controlando o brilho

O brilho do monitor é controlado pelas teclas de função dedicadas para aumentar e diminuir o brilho. Mantenha `Shift` pressionado ao pressioná-las para ir ao brilho máximo ou mínimo. As teclas controlam a tela em que você está focado, então monitores externos são ajustados da mesma forma que a tela do laptop, seja por uma luz de fundo do kernel que o monitor expõe ou via DDC/CI (o padrão para controlar um monitor pelo seu cabo).

### Estendendo e espelhando telas de laptop

Quando você conecta uma tela externa ao seu laptop, a exibição é estendida automaticamente. Você pode mudar isso para espelhamento com _Estender_ | _Espelhar_ no painel de exibição, _Trigger > Hardware_ no menu do Omarchy, ou `Super + Ctrl + Alt + Delete`. Isso é especialmente útil se essa tela externa for um projetor, e você quiser mostrar algo enquanto trabalha.

Quando você está estendendo, fechar a tampa do laptop desliga automaticamente a tela interna, e abrir a tampa a liga novamente. Você também pode controlar isso manualmente usando _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Delete`.

O que fechar a tampa faz depende da energia e das telas:

| Situação | Ao fechar a tampa |
| --- | --- |
| Conectado à tomada, tela externa conectada | O laptop permanece acordado, mesmo se a tela externa se desconectar brevemente |
| Conectado à tomada, sem tela externa | O laptop bloqueia, mas não entra em suspensão |
| Na bateria | O laptop suspende como de costume |

### Organizando várias telas

O painel de exibição desenha suas telas onde elas ficam: arraste uma contra a lateral de outra para movê-la para lá, e o arranjo é salvo junto com as demais configurações de cada monitor.

Para qualquer coisa que o painel não cubra, adicione entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. O arquivo vem com exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável, e [a documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tem o resto. Você também pode dar uma olhada no [Hyprmon](https://github.com/erans/hyprmon/), se quiser uma TUI para ajudar você com o posicionamento de várias telas.

O Omarchy nunca edita `monitors.lua`, e as escolhas feitas no painel têm precedência sobre qualquer regra para o mesmo monitor nele. Se você preferir definir seus monitores inteiramente nesse arquivo, adicione `omarchy_monitor_panel_settings = false` a ele, e as alterações do painel durarão apenas até o Hyprland recarregar.

### Movendo-se entre telas

As teclas de seta funcionam entre monitores que compartilham uma borda no seu layout. Telas que só se tocam em um canto, ou que têm um espaço entre elas, não são vizinhas, então use `Ctrl + Alt + Tab` para ir entre elas.

| Tecla de atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Move o foco para o monitor daquele lado quando não há mais nenhuma janela naquela direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor daquele lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor daquele lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor daquele lado, para a área de trabalho que ele está exibindo |
| `Super + Shift + Alt + Arrow` | Move a área de trabalho para o monitor daquele lado, mantendo seu número se ele estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Move o foco para o próximo monitor ou o anterior, qualquer que seja o layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Permanecem no monitor em que você está |

### Áreas de trabalho em cada monitor

Cada monitor tem suas próprias áreas de trabalho de 1 a 10, então `Super + 1` sempre significa a primeira área de trabalho do monitor em que você está.

Você só precisa do restante disso se escrever [regras de áreas de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) do Hyprland ou regras de janela para um monitor específico. Nos bastidores, o Hyprland ainda numera as áreas de trabalho entre todos os monitores: sua tela do laptop (ou primeiro monitor) fica com 1–10, o próximo monitor com 11–20, e assim por diante, e cada monitor mantém seu bloco toda vez que você o conecta. Use esses números nas suas regras, então a área de trabalho 12 é a segunda área de trabalho do seu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` lista qual bloco cada monitor tem.

### Telas da Apple

Se você estiver usando uma tela da Apple, as teclas normais de brilho do teclado também funcionam automaticamente quando você está focado nela. Isso é feito pela luz de fundo do kernel quando a tela expõe uma, e pelo comando `asdcontrol` caso contrário.

Em máquinas Intel, conecte-se a telas da Apple usando um cabo Thunderbolt comum. Em outras máquinas sem Thunderbolt, você normalmente terá que usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para fazer funcionar. Esse cabo também é o que faz os alto-falantes e a webcam de um Studio Display funcionarem de forma confiável.

Se você estiver usando uma tela Apple 6K XDR, poderá ver uma tela fantasma na sua listagem de `hyprctl monitors`. Você pode desligar isso com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

### Qual monitor comprar

O Omarchy fica no seu melhor em uma tela classe retina com capacidade para 2x. É disso que você precisa para obter aquelas fontes de programador bonitas e nítidas, e é para isso que quase todos os novos laptops premium com telas de alta resolução são otimizados. No desktop, isso significa um [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K ou um [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
