# Notificações e Avisos

As notificações das aplicações e do próprio Omarchy aparecem no canto superior direito do ecrã em foco, a menos que o seu tema as coloque noutro sítio. Os avisos são notificações que pede com uma tecla de atalho: a data e a hora, o estado da bateria e o tempo atual.

## Notificações

As notificações da mesma aplicação ou do mesmo site empilham-se num baralho, para que um canal de Slack falador não empurre o seu erro de compilação para fora do ecrã. Passe o cursor sobre um baralho para o abrir em leque; não entra nada de novo sob o ponteiro enquanto está a ler. Clique num cartão para saltar para a sua origem. Clique com o botão direito, clique com o botão do meio ou prima o ✕ para o dispensar.

Os cartões oferecem o que trazem: _Copy code_ para códigos de verificação (mantidos fora do [histórico da área de transferência](11-unified-clipboard-history.md) e apagados ao fim de um minuto), além dos botões que a aplicação fornecer. As ligações no texto de uma notificação abrem-se quando clica nelas.

### Teclas de atalho das notificações

| Tecla de atalho | Função |
| --- | --- |
| `Super + ,` | Dispensa a notificação mais recente, ou abre aquilo para que aponta quando oferece essa opção |
| `Super + Alt + ,` | Dispensa apenas a última |
| `Super + Shift + ,` | Dispensa-as todas |
| `Super + Shift + Alt + ,` | Abre o histórico |
| `Super + Ctrl + ,` | Controla as notificações com o teclado |
| `Super + Ctrl + Alt + ,` | Silencia as notificações, ou deixa de as silenciar |

A combinação `Super + Ctrl + ,` permite-lhe usar as notificações sem o rato. A notificação mais recente fica selecionada e os seus botões ficam numerados: prima um número para usar um deles, `Return` para clicar na notificação, `↑` e `↓` para se mover entre notificações, `Delete` para dispensar uma e `Esc` para devolver o teclado. Também se desativa sozinha ao fim de alguns segundos sem atividade.

### Silenciar notificações

A combinação `Super + Ctrl + Alt + ,` silencia as notificações (não incomodar). Não aparece nada enquanto estiver ativo, e o indicador do sino riscado fica na barra superior para lhe lembrar por que razão o ambiente de trabalho ficou silencioso. Também está em _Trigger > Toggle_ no menu do Omarchy, com os outros [interruptores](16-toggles-idle-screensaver.md).

Três tipos de mensagem continuam a passar: as confirmações do próprio Omarchy para algo que acabou de fazer ("Theme changed", "Screenshot saved"), alertas críticos enviados a partir da linha de comandos e códigos de verificação. As aplicações de conversa que marcam tudo como crítico para se imporem à sua frente não contam.

As notificações são retidas da mesma forma enquanto uma janela estiver em ecrã inteiro nesse ecrã, para que um jogo ou um vídeo não seja interrompido.

Mas nada se perde. Volte a pôr as últimas no ecrã, retidas ou não, com `Super + Shift + Alt + ,`. O histórico é guardado durante um dia.

## Avisos por tecla de atalho

### Data e hora

`Super + Ctrl + Alt + T`

![Um aviso que mostra o dia, a hora, a data e o número da semana](images/notice-datetime.webp)

### Meteorologia

`Super + Ctrl + Alt + W`

![Um aviso de meteorologia com a temperatura atual, o vento, a humidade e uma previsão para três dias](images/notice-weather.webp)

A localização é detetada a partir do seu endereço IP, o que normalmente é suficientemente próximo, mas nem sempre. Pode fixá-la com `omarchy weather location --set Malibu`, ou ser exato ao adicionar as coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Execute `omarchy weather location` sozinho para ver onde pensa que está, e `--clear` para voltar à deteção automática.

As unidades (°C ou °F) seguem o país do local fixado quando existe um guardado, e escolher uma sugestão de pesquisa guarda o respetivo país por si. A partir do terminal, passe um código de país de duas letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantém Melbourne em °C mesmo quando o idioma do sistema é inglês dos EUA. Sem um país guardado, as unidades seguem o país indicado pelo serviço de meteorologia e, depois, o idioma e os formatos do seu sistema.

### Bateria

`Super + Ctrl + Alt + B`

![Um aviso que mostra a percentagem da bateria, o tempo até à carga completa e o consumo de energia](images/notice-battery.webp)
