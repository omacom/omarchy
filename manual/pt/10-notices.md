# Avisos

As notificações surgem no canto superior direito do ecrã em foco. Também pode aceder rapidamente à data e à hora, ao estado da bateria e ao estado do tempo atual através dos avisos por tecla de atalho.

## Notificações

As notificações da mesma aplicação ou do mesmo site empilham-se num baralho, para que um canal ruidoso do Slack não empurre o erro da sua compilação para fora do ecrã. Passe o rato sobre um baralho para o abrir em leque; nada de novo desliza para debaixo do ponteiro enquanto está a ler. Clique num cartão para saltar para a sua origem, clique com o botão direito, clique com o botão do meio ou toque no ✕ para o dispensar.

Os cartões oferecem o que trazem: _Copiar código_ para códigos de verificação (mantidos fora do [histórico da área de transferência](08-unified-clipboard-history.md) e apagados ao fim de um minuto), além de quaisquer botões que a aplicação disponibilize. As ligações no texto de uma notificação abrem-se ao clicar.

`Super + ,` dispensa a notificação mais recente, ou abre aquilo para que aponta quando oferece essa opção, `Super + Alt + ,` dispensa apenas a última, `Super + Shift + ,` dispensa-as todas e `Super + Shift + Alt + ,` abre o histórico. Para as usar sem o rato, prima `Super + Ctrl + ,`. A notificação mais recente fica selecionada e os seus botões numerados: prima um número para usar um deles, `Enter` para clicar na notificação, `↑` e `↓` para se mover entre notificações, `Delete` para dispensar uma e `Esc` para devolver o teclado. Também se liberta sozinho ao fim de alguns segundos sem atividade.

Silenciar as notificações retém-nas, exceto as confirmações do próprio Omarchy, os alertas de emergência e os códigos de verificação, que pediu há instantes. Volte a pôr as últimas no ecrã, retidas ou não, com `Super + Shift + Alt + ,`. O histórico é guardado durante um dia.

## Avisos por tecla de atalho

### Data e hora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Tempo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

A localização é detetada a partir do seu endereço IP, o que normalmente é suficientemente próximo, mas nem sempre. Pode fixá-la com `omarchy weather location --set Malibu`, ou ser exato ao adicionar as coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Execute `omarchy weather location` isoladamente para ver onde pensa que está, e `--clear` para voltar à deteção automática.

As unidades seguem o país do local fixado quando está guardado um, e escolher uma sugestão de pesquisa guarda o respetivo país por si. A partir da CLI, passe um código de duas letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantém Melbourne em °C numa sessão `en_US` mesmo quando o wttr.in está indisponível. Sem um país guardado, as unidades seguem o país indicado pelo wttr.in e, depois, a configuração regional da sessão.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
