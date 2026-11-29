# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, literalmente não consegue fazer nada só com o rato. Mas pode premir `Super + Space` para revelar o Menu Omarchy e, a partir daí, pode fazer praticamente tudo.

Mas nem sequer se pretende que o menu Omarchy seja a principal forma de operar o sistema na maior parte do tempo. Conseguimos ser mais rápidos do que isso! Todas as aplicações mais importantes estão ligadas diretamente a teclas de atalho individuais. Inicie o terminal com `Super + Return` e um browser com `Super + Shift + Return`. Experimente fazer uma coisa a seguir à outra e verá a magia do mosaico do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pode depois premir `Super + J` para as empilhar uma por cima da outra em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Prima `Super + J` outra vez para as devolver às posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto está no browser para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o monitor de atividade. Esse aparecerá como uma janela flutuante, com uma barra de título por onde a arrastar e botões para minimizar, maximizar e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Pode colocá-la em mosaico com `Super + T` (e premir outra vez para voltar a torná-la flutuante). Agora prima `Super + Shift + F` para abrir o gestor de ficheiros. Ficará com uma configuração cuidada de quatro vias:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navega entre a janela que quer tornar ativa com `Super + Arrow`. Isto muda o foco e move o cursor para o centro da nova aplicação. Na margem de um ecrã, continua para o monitor desse lado.

Se premir `Super + Shift + 2`, moverá a aplicação atualmente em foco para o segundo espaço de trabalho. `Super + Shift + 1` volta a movê-la para trás. (E `Super + Shift + Alt + 2` moverá a aplicação atualmente em foco para o segundo espaço de trabalho sem mudar para ele).

Com mais do que um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor onde está, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a apresentar. `Super + Tab` percorre os espaços de trabalho do monitor onde está. `Super + Shift + Ctrl + Arrows` move a janela onde está para o monitor nessa direção, para o espaço de trabalho que esse está a apresentar, e `Super + Shift + Alt + Arrows` move o espaço de trabalho onde está para o monitor nessa direção, onde assume o mesmo número se estiver livre. Um monitor mantém os seus espaços de trabalho quando o desliga: juntam-se aos de outro ecrã, numerados a seguir aos que esse já tem, e voltam aos números antigos quando o monitor regressa.

Se mantiver premida `Super` e usar o rato para clicar numa janela, poderá reorganizar onde esta fica. Se mantiver premida `Super` e usar o botão direito do rato, pode redimensionar livremente a janela.

Fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Também pode passar para ecrã inteiro com `Super + F` ou mesmo apenas para a largura total (mantendo a barra superior) com `Super + Alt + F` ou para ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (bom para o YouTube!).

### Dwindle vs. esquema scrolling

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abre num único espaço de trabalho visíveis em permanência, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também pode optar por transformar um espaço de trabalho no esquema scrolling, onde as janelas ficam alinhadas lado a lado, para lá da margem visível do ecrã. Ou pode torná-lo flutuante, onde as janelas se sobrepõem livremente e é o utilizador que as coloca.

Premir `Super + L` torna um único espaço de trabalho flutuante, premir outra vez torna-o scrolling e uma terceira vez devolve-o a dwindle. `Super + Alt + L` percorre-os no sentido inverso. Uma janela que já é flutuante de qualquer forma — uma que destacou com `Super + T`, ou uma aplicação que se abre sempre flutuante — continua flutuante quando o espaço de trabalho volta ao mosaico. A barra superior assinala o espaço de trabalho onde está com o seu esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre o esquema, assim como a tecla de ecrã nos portáteis que têm uma.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho e mantém-se. Por isso, pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em scrolling para código, e eles voltarão assim depois de um reinício.

Se quiser usar o esquema scrolling como predefinição, pode defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e é o utilizador que as move e dimensiona. Cada janela recebe uma barra de título com as cores do seu tema, com botões para minimizar, maximizar e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada aguarda no dock; clique na sua aplicação para a trazer de volta. Clique numa janela para a trazer para a frente. Redimensione-a a partir de qualquer margem ou canto. Clique duas vezes numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperar o tamanho antigo. O Chrome e outros browsers baseados em Chromium, o Disks e o Document Viewer ignoram a barra de título e usam antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-os e `Super + M` minimiza-os.

Cada espaço de trabalho tem um dock, com as suas aplicações fixadas, tudo o que está em execução e uma grelha de todas as aplicações atrás do botão de aplicações, que `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem. Clique com o botão direito numa aplicação na grelha, ou prima `Delete`, para a desinstalar. Clique numa aplicação para a abrir, ou para trazer a sua janela para a frente; clique outra vez para percorrer as suas janelas. O Files só traz de volta uma janela do espaço de trabalho onde está e, caso contrário, abre uma nova, e o Terminal e o Agent iniciam sempre outra, embora uma janela minimizada volte primeiro. Clique com o botão do meio para abrir uma nova janela. Arraste um ícone ao longo do dock para o mover; arrastar uma aplicação em execução para junto das outras mantém-na lá. Clique com o botão direito para manter uma aplicação no dock, retirá-la ou sair dela. O dock mantém-se visível enquanto um espaço de trabalho está vazio e, quando o espaço de trabalho tem uma janela, oculta-se até o ponteiro atingir a sua margem. Uma janela em ecrã inteiro oculta-o por completo. Arraste o botão de aplicações para outra margem do ecrã para mover o dock para lá. Clique com o botão direito no mesmo para _Posição_, para escolher uma margem, _Esquema_, para definir o esquema predefinido tal como _Aparência > Esquema do Espaço de Trabalho_ faz, e _Visibilidade_, para manter o dock sempre ativo, fazer com que a primeira aplicação o oculte, ou mantê-lo sempre oculto. `omarchy dock visibility always` define isso a partir de um terminal. A posição também está em _Aparência > Dock > Posição do Dock_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações que mantém no dock ficam esbatidas enquanto não estão em execução. Para limitar o dock aos espaços de trabalho flutuantes, use _Aparência > Dock > Dock Apenas em Flutuantes_ ou `omarchy dock tiling off`.

Os espaços de trabalho novos, e qualquer um a que não tenha dado um esquema próprio com `Super + L`, usam o esquema predefinido. Alterar a predefinição repõe nela todos os espaços de trabalho sem janelas, enquanto um com janelas mantém o esquema que tem. Uma janela minimizada para o dock continua a contar como uma janela no espaço de trabalho que deixou. Escolha-o em _Aparência > Esquema do Espaço de Trabalho_: Em Mosaico, Flutuante ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas com `Super + G`. Quando estiver num grupo, todas as janelas que iniciar enquanto este estiver ativo pertencerão ao grupo. Pode mover-se entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente para as janelas agrupadas por ordem.

Pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar todo o grupo premindo `Super + G` outra vez. Por fim, pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Pode destacar uma janela da sua atribuição ao espaço de trabalho com `Super + O`. Isso fixa-a como uma janela flutuante que o acompanha para qualquer espaço de trabalho para onde vá. Ótimo para leitores de vídeo e afins.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial, de tamanho completo, que se sobrepõe ao espaço de trabalho onde está atualmente. Acede ao que está nele com `Super + S` e coloca lá janelas com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com que quer interagir rapidamente sem sair do espaço de trabalho atual.

### Consola Quake

Por fim, há uma consola Quake de meia altura que desce sobre o espaço de trabalho onde está atualmente. Ative-a e desative-a com `Super + the key above Tab` (acento grave nos esquemas US) e coloque lá uma janela com `Super + Shift + the key above Tab`.

Na primeira vez que se abre, inicia o seu agente predefinido, ou pede-lhe que escolha um se ainda não tiver escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de abranger o ecrã. Coloque lá uma segunda aplicação e ela volta à largura total, para que as duas tenham espaço para ficar lado a lado.

Para mover uma janela para fora quer do scratchpad quer da consola, envie-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso algum tempo para se habituar!

Demora algum tempo a habituar-se a navegar no seu ambiente de trabalho desta forma, mas, quando conseguir, será difícil voltar a uma experiência tradicional de ambiente de trabalho orientada pelo rato!
