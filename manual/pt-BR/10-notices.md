# Avisos

As notificações aparecem no canto superior direito da tela em foco. Você também pode acessar rapidamente a data e a hora, o status da bateria e o clima atual usando os avisos por tecla de atalho.

## Notificações

As notificações do mesmo app ou site se empilham em um baralho, para que um canal barulhento do Slack não empurre a falha da sua build para fora da tela. Passe o mouse sobre um baralho para abri-lo em leque; nada de novo desliza para debaixo do seu ponteiro enquanto você está lendo. Clique em um cartão para ir até de onde ele veio, clique com o botão direito, clique com o botão do meio ou toque no ✕ para descartá-lo.

Os cartões oferecem o que carregam: _Copiar código_ para códigos de verificação (mantidos fora do [histórico da área de transferência](08-unified-clipboard-history.md) e apagados depois de um minuto), além de quaisquer botões que o app fornecer. Links no texto de uma notificação abrem quando clicados.

`Super + ,` descarta a notificação mais recente, ou abre para onde ela aponta quando ela oferece isso, `Super + Alt + ,` descarta apenas a última, `Super + Shift + ,` descarta todas, e `Super + Shift + Alt + ,` abre o histórico. Para usá-las sem o mouse, pressione `Super + Ctrl + ,`. A notificação mais recente é selecionada e seus botões são numerados: pressione um número para usar um deles, `Enter` para clicar na notificação, `↑` e `↓` para se mover entre as notificações, `Delete` para descartar uma, e `Esc` para devolver o teclado. Ele também se solta sozinho depois de alguns segundos de inatividade.

Silenciar as notificações as segura, exceto as confirmações do próprio Omarchy, os alertas de emergência e os códigos de verificação, que você pediu há um instante. Coloque as últimas de volta na tela, seguradas ou não, com `Super + Shift + Alt + ,`. O histórico é mantido por um dia.

## Avisos por tecla de atalho

### Data e hora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Clima

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

A localização é detectada a partir do seu endereço IP, o que geralmente é perto o suficiente, mas nem sempre. Você pode fixá-la com `omarchy weather location --set Malibu`, ou ser exato sobre ela adicionando as coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Execute `omarchy weather location` sozinho para ver onde ele acha que você está, e `--clear` para voltar à detecção automática.

As unidades seguem o país do local fixado quando um está salvo, e escolher uma sugestão de busca salva o país dela para você. A partir da CLI, passe um código de duas letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantém Melbourne em °C em uma sessão `en_US` mesmo quando o wttr.in está indisponível. Sem um país salvo, as unidades seguem o país relatado pelo wttr.in, depois o locale da sessão.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
