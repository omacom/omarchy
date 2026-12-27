# Notificações e Avisos

As notificações das aplicações e do próprio Omarchy surgem no canto superior direito do ecrã em foco. Os avisos são notificações que pede com uma tecla de atalho: a data e a hora, o estado da bateria e a meteorologia atual.

## Notificações

As notificações da mesma aplicação ou do mesmo site empilham-se num conjunto, para que um canal do Slack muito ativo não empurre a falha da sua compilação para fora do ecrã. Passe o cursor sobre um conjunto para o abrir em leque; nada de novo desliza para debaixo do ponteiro enquanto está a ler. Clique num cartão para saltar para a sua origem. Clique com o botão direito, clique com o botão do meio ou prima o ✕ para o dispensar.

Os cartões oferecem o que trazem: _Copy code_ para códigos de verificação (mantidos fora do [histórico da área de transferência](11-unified-clipboard-history.md) e apagados após um minuto), além de quaisquer botões que a aplicação forneça. As ligações no texto de uma notificação abrem-se ao clicar.

### Teclas de atalho das notificações

| Tecla de atalho | Função |
| --- | --- |
| `Super + ,` | Dispensar a notificação mais recente, ou abrir aquilo para que aponta quando oferece essa opção |
| `Super + Alt + ,` | Dispensar apenas a última |
| `Super + Shift + ,` | Dispensar todas |
| `Super + Shift + Alt + ,` | Abrir o histórico |
| `Super + Ctrl + ,` | Controlar as notificações com o teclado |
| `Super + Ctrl + Alt + ,` | Silenciar as notificações, ou deixar de as silenciar |

`Super + Ctrl + ,` permite-lhe utilizar as notificações sem o rato. A notificação mais recente fica selecionada e os seus botões numerados: prima um número para utilizar um, `Return` para clicar na notificação, `↑` e `↓` para se mover entre notificações, `Delete` para dispensar uma e `Esc` para devolver o teclado. Também se desativa sozinha após alguns segundos sem atividade.

### Silenciar notificações

`Super + Ctrl + Alt + ,` silencia as notificações (não incomodar). Nada surge enquanto estiver ativo, e o indicador do sino riscado fica na barra superior para lhe lembrar por que razão o ambiente de trabalho ficou silencioso. Também está em _Trigger > Toggle_ no menu do Omarchy, com os outros [interruptores](16-toggles-idle-screensaver.md).

Três tipos de mensagem continuam a passar: as confirmações do próprio Omarchy para algo que acabou de fazer ("Theme changed", "Screenshot saved"), os alertas críticos enviados a partir da linha de comandos e os códigos de verificação. As aplicações de conversação que marcam tudo como crítico para se imporem à sua frente não contam.

As notificações são retidas da mesma forma enquanto uma janela estiver em ecrã inteiro nesse ecrã, para que um jogo ou um vídeo não seja interrompido.

No entanto, nada se perde. Volte a colocar as últimas no ecrã, retidas ou não, com `Super + Shift + Alt + ,`. O histórico é mantido durante um dia.

## Avisos por tecla de atalho

### Data e Hora

`Super + Ctrl + Alt + T`

![Um aviso que mostra o dia, a hora, a data e o número da semana](images/notice-datetime.webp)

### Meteorologia

`Super + Ctrl + Alt + W`

![Um aviso meteorológico com a temperatura atual, o vento, a humidade e uma previsão para três dias](images/notice-weather.webp)

A localização é detetada a partir do seu endereço IP, o que normalmente é suficientemente próximo, mas nem sempre. Pode fixá-la com `omarchy weather location --set Malibu`, ou ser exato ao adicionar as coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Execute `omarchy weather location` sozinho para ver onde pensa que está, e `--clear` para voltar à deteção automática.

As unidades (°C ou °F) seguem o país do local fixado quando está guardado um, e escolher uma sugestão de pesquisa guarda o país correspondente para si. A partir do terminal, passe um código de país de duas letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantém Melbourne em °C mesmo quando o idioma do seu sistema é inglês dos EUA. Sem um país guardado, as unidades seguem o país que o serviço meteorológico indica e, depois, o idioma e os formatos do seu sistema.

### Bateria

`Super + Ctrl + Alt + B`

![Um aviso que mostra a percentagem da bateria, o tempo até à carga completa e o consumo de energia](images/notice-battery.webp)
