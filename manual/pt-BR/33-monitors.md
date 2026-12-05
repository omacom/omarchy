# Monitores

O Omarchy fica no seu melhor em uma tela de classe retina capaz de 2x. É disso que você precisa para ter aquelas fontes de programador bonitas e nítidas. É para isso que quase todos os novos laptops premium com telas de alta resolução são otimizados. É o que você vai querer usar em um monitor de 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ou de 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

O Omarchy deixa o Hyprland escolher uma escala para cada monitor, então uma tela de menor densidade não é forçada a 2x. Se a escolha não for do seu gosto, digamos em um 4K de 27" ou 32", escolha uma escala fracionária no painel de exibição na barra superior (`Super + Ctrl + D`), ou defina o padrão para todos os monitores abrindo `~/.config/hypr/monitors.lua` e mudando para a recomendação para essa combinação:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Os aplicativos GTK e X11 são a exceção: eles começam desenhados para uma tela 2x até você escolher uma escala no painel de exibição. Se você estiver usando uma tela de 1080p ou 1440p e eles saírem grandes demais, escolha 1x no painel, ou defina você mesmo:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Mudanças em `GDK_SCALE` se aplicam aos aplicativos iniciados depois da mudança (e o GTK só aceita números inteiros, então mantenha-o no inteiro mais próximo da escala do seu monitor). Então não se esqueça de fechar as janelas que você tem que ficaram grandes demais depois da mudança (ou feche todas as janelas com `Ctrl + Alt + Del`!).

Você também pode passar rapidamente pelas principais proporções de escala do monitor (1x, 1.25x, 1.6x, 2x, 3x, 4x) usando `Super + /` para aumentar e `Super + Alt + /` para diminuir, ou escolher uma no painel de exibição na barra superior. Elas mudam apenas o monitor em que você está focado, então a tela do laptop e uma tela externa podem ter cada uma a sua própria escala. O painel também define o brilho, a resolução, a taxa de atualização e a rotação de cada monitor, e tem o controle deslizante de tamanho do texto descrito abaixo. Suas escolhas são salvas para aquele monitor físico em `~/.local/state/omarchy/monitors/settings`, então elas persistem após reiniciar e acompanham o monitor para qualquer porta ou dock em que ele for conectado depois. Elas têm precedência sobre qualquer regra para o mesmo monitor em `~/.config/hypr/monitors.lua`, que o Omarchy nunca edita. Se você preferir definir seus monitores inteiramente nesse arquivo, adicione `omarchy_monitor_panel_settings = false` a ele, e as mudanças do painel durarão apenas até o Hyprland recarregar. Como `GDK_SCALE` é um único valor para todas as telas, uma escala escolhida o define a partir do monitor com a menor escala, então os aplicativos X11 saem um pouco pequenos na tela mais densa em vez de grandes demais na outra.

### Deixando o texto maior ou menor

A escala do monitor muda o tamanho de tudo. Se tudo o que você quer é um _texto_ maior ou menor, há um único controle para isso:

```
omarchy display text size 14
```

Isso aceita um tamanho em pixels entre 9 e 20, e move a shell do Omarchy, os aplicativos GTK e o seu terminal juntos, então toda a área de trabalho permanece em proporção. Execute-o sem argumento para ver onde você está, e `omarchy display text size reset` para voltar ao padrão. O Foot é o único retardatário: ele não tem como recarregar sua configuração, então os terminais em execução mantêm o tamanho antigo até você abrir um novo.

### Estendendo e espelhando telas do laptop

Quando você conecta uma tela externa ao seu laptop, a exibição é automaticamente estendida. Mas você pode mudar isso para espelhamento em vez disso com _Estender_ | _Espelhar_ no painel de exibição na barra superior, _Trigger > Hardware_ no menu do Omarchy, ou `Super + Ctrl + Alt + Delete`. Isso é especialmente útil se essa tela externa for um projetor, e você quiser mostrar algo enquanto trabalha.

Quando você está estendendo, fechar a tampa do laptop desligará automaticamente a tela interna. Abrir a tampa a ligará de volta. Você também pode controlar isso manualmente usando _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Delete`.

Enquanto o laptop estiver conectado à energia, fechar a tampa nunca o coloca para dormir, então um laptop no dock permanece acordado mesmo se a tela externa desconectar brevemente. Sem nenhuma tela externa conectada, fechar a tampa na energia apenas o bloqueia. Na bateria, fechar a tampa suspende como de costume.

### Organizando várias telas

O Hyprland funciona muito bem com várias telas. O painel de exibição na barra superior as desenha onde elas estão: arraste uma contra a lateral de outra para movê-la para lá, e a disposição é salva com as outras configurações de cada monitor. Para qualquer coisa que o painel não cobre, leia mais sobre como dispô-las na [documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). No Omarchy, elas vão em `~/.config/hypr/monitors.lua` como entradas `hl.monitor` — o arquivo vem com exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável.

Cada monitor tem suas próprias áreas de trabalho de 1 a 10, então `Super + 1` sempre significa a primeira área de trabalho do monitor em que você está. Nos bastidores, o Hyprland ainda numera as áreas de trabalho em todos os monitores: a tela do seu laptop (ou o primeiro monitor) fica com 1–10, o próximo monitor com 11–20, e assim por diante, e cada monitor mantém seu bloco toda vez que você o conecta. Use esses números se você escrever [regras de área de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ou regras de janela para um monitor específico, então a área de trabalho 12 é a segunda área de trabalho do seu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` lista qual bloco cada monitor tem.

As teclas de seta funcionam entre monitores que compartilham uma borda na sua disposição. Telas que só se tocam em um canto, ou que têm um espaço entre elas, não são vizinhas, então use `Ctrl + Alt + Tab` para ir de uma a outra.

| Atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Move o foco para o monitor daquele lado quando não há mais nenhuma janela naquela direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor daquele lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor daquele lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor daquele lado, para a área de trabalho que ele está exibindo |
| `Super + Shift + Alt + Arrow` | Move a área de trabalho para o monitor daquele lado, mantendo seu número se ele estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Move o foco para o próximo monitor ou o anterior, qualquer que seja a disposição |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Permanecem no monitor em que você está |

Você também pode conferir o [Hyprmon](https://github.com/erans/hyprmon/), se quiser um TUI para ajudá-lo com o posicionamento de várias telas.

### Controlando o brilho

O brilho do monitor é controlado pelas teclas de função dedicadas para aumentar/diminuir o brilho. Se você mantiver pressionado o shift enquanto pressiona essas teclas, você irá para o brilho máximo ou mínimo. As teclas controlam a tela em que você está focado, então monitores externos que falam DDC/CI são ajustados da mesma forma que a tela do laptop.

### Telas da Apple

Se você estiver usando uma tela da Apple, as teclas regulares de brilho do teclado também funcionarão automaticamente, se você estiver focado na tela da Apple. Isso é feito por meio do comando `asdcontrol`.

Observe que, se você estiver usando uma tela Apple 6K XDR, você pode ver uma tela fantasma na sua listagem de `hyprctl monitors`. Você pode desligar isso com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

Em máquinas Intel, você deve conectar telas da Apple usando um cabo Thunderbolt comum. Em outras máquinas sem Thunderbolt, você normalmente terá que usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para fazer funcionar.
