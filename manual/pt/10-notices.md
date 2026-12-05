# Avisos

As notificações surgem no canto superior direito do ecrã focado. Também podes aceder rapidamente à data e hora, ao estado da bateria e ao tempo atual através dos avisos por tecla de atalho.

## Notificações

As notificações da mesma aplicação ou do mesmo site empilham-se num baralho, para que um canal do Slack que não se cala não empurre o erro da tua build para fora do ecrã. Passa o cursor sobre um baralho para o abrires em leque; nada de novo desliza para debaixo do teu ponteiro enquanto estás a ler. Clica num cartão para saltares para a sua origem, clica com o botão direito, clica com o botão do meio ou carrega no ✕ para o descartares.

Os cartões oferecem aquilo que trazem: _Copiar código_ para códigos de verificação (mantidos fora do [histórico da área de transferência](08-unified-clipboard-history.md) e limpos ao fim de um minuto), além de quaisquer botões que a aplicação disponibilize. As ligações no texto de uma notificação abrem-se quando clicadas.

`Super + ,` descarta a notificação mais recente, ou abre aquilo para que aponta quando oferece essa opção, `Super + Alt + ,` descarta apenas a última, `Super + Shift + ,` descarta-as todas e `Super + Shift + Alt + ,` abre o histórico. Para as usares sem o rato, prime `Super + Ctrl + ,`. A notificação mais recente fica selecionada e os seus botões numerados: prime um número para usares um deles, `Enter` para clicares na notificação, `↑` e `↓` para te moveres entre notificações, `Delete` para descartares uma e `Esc` para devolveres o teclado. Também termina sozinha ao fim de alguns segundos sem atividade.

Silenciar as notificações retém-nas, exceto as confirmações do próprio Omarchy, os alertas de emergência e os códigos de verificação, que pediste há instantes. As notificações são retidas da mesma forma enquanto uma janela estiver em ecrã inteiro nesse ecrã, para que um jogo ou um vídeo não seja interrompido. Volta a mostrar as últimas no ecrã, retidas ou não, com `Super + Shift + Alt + ,`. O histórico é mantido durante um dia.

## Avisos por tecla de atalho

### Data e hora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Tempo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

A localização é detetada a partir do teu endereço IP, o que normalmente é suficientemente próximo, mas nem sempre. Podes fixá-la com `omarchy weather location --set Malibu`, ou ser exato ao adicionares coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Executa `omarchy weather location` sozinho para veres onde pensa que estás, e `--clear` para voltares à deteção automática.

As unidades seguem o país do local fixado quando existe um guardado, e escolher uma sugestão de pesquisa guarda o respetivo país por ti. A partir da CLI, passa um código de duas letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantém Melbourne em °C numa sessão `en_US` mesmo quando o wttr.in está indisponível. Sem um país guardado, as unidades seguem o país comunicado pelo wttr.in e, depois, a configuração regional da sessão.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
