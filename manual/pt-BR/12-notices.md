# Notificações e Avisos

As notificações de aplicativos e do próprio Omarchy aparecem no canto superior direito da tela em foco, a menos que seu tema as coloque em outro lugar. Avisos são notificações que você solicita com uma tecla de atalho: a data e a hora, o status da bateria e o clima atual.

## Notificações

As notificações do mesmo aplicativo ou site se empilham em um monte, para que um canal barulhento do Slack não empurre sua falha de build para fora da tela. Passe o mouse sobre um monte para abri-lo em leque; nada de novo desliza para debaixo do seu ponteiro enquanto você está lendo. Clique em um cartão para pular até sua origem. Clique com o botão direito, clique com o botão do meio ou aperte o ✕ para dispensá-lo.

Os cartões oferecem o que carregam: _Copiar código_ para códigos de verificação (mantidos fora do [histórico da área de transferência](11-unified-clipboard-history.md) e apagados depois de um minuto), além de quaisquer botões que o aplicativo forneça. Links no texto de uma notificação se abrem quando clicados.

### Teclas de atalho de notificações

| Tecla de atalho | Função |
| --- | --- |
| `Super + ,` | Dispensa a notificação mais recente, ou abre aquilo para onde ela aponta quando ela oferece essa opção |
| `Super + Alt + ,` | Dispensa apenas a última |
| `Super + Shift + ,` | Dispensa todas |
| `Super + Shift + Alt + ,` | Abre o histórico |
| `Super + Ctrl + ,` | Controla as notificações com o teclado |
| `Super + Ctrl + Alt + ,` | Silencia as notificações, ou para de silenciá-las |

`Super + Ctrl + ,` permite que você use as notificações sem o mouse. A notificação mais recente fica selecionada e seus botões, numerados: pressione um número para usar um deles, `Return` para clicar na notificação, `↑` e `↓` para se mover entre as notificações, `Delete` para dispensar uma e `Esc` para devolver o teclado. Ele também se solta sozinho depois de alguns segundos ociosos.

### Silenciando notificações

`Super + Ctrl + Alt + ,` silencia as notificações (não perturbe). Nada aparece enquanto ele está ativo, e o indicador de sino riscado fica na barra superior para lembrá-lo de por que a área de trabalho ficou silenciosa. Ele também está em _Acionador > Alternar_ no menu do Omarchy, com as outras [alternâncias](16-toggles-idle-screensaver.md).

Três tipos de mensagem ainda conseguem passar: as confirmações do próprio Omarchy para algo que você acabou de fazer ("Tema alterado", "Captura de tela salva"), alertas críticos enviados da linha de comando e códigos de verificação. Aplicativos de bate-papo que marcam tudo como crítico para forçar a passagem na sua frente não se qualificam.

As notificações são retidas da mesma forma enquanto uma janela está em tela cheia naquela tela, para que um jogo ou um vídeo não seja interrompido.

Mas nada se perde. Coloque as últimas de volta na tela, retidas ou não, com `Super + Shift + Alt + ,`. O histórico é mantido por um dia.

## Avisos por tecla de atalho

### Data e Hora

`Super + Ctrl + Alt + T`

![Um aviso mostrando o dia, a hora, a data e o número da semana](images/notice-datetime.webp)

### Clima

`Super + Ctrl + Alt + W`

![Um aviso de clima com a temperatura atual, o vento, a umidade e uma previsão de três dias](images/notice-weather.webp)

A localização é detectada a partir do seu endereço IP, o que geralmente é perto o suficiente, mas nem sempre. Você pode fixá-la com `omarchy weather location --set Malibu`, ou ser exato sobre ela adicionando as coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Execute `omarchy weather location` sozinho para ver onde ele acha que você está, e `--clear` para voltar à detecção automática.

As unidades (°C ou °F) seguem o país do local fixado quando há um salvo, e escolher uma sugestão de busca salva o país dela para você. Do terminal, passe um código de país de duas letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantém Melbourne em °C mesmo quando o idioma do seu sistema é inglês dos EUA. Sem um país salvo, as unidades seguem o país informado pelo serviço de clima e, depois, o idioma e os formatos do seu sistema.

### Bateria

`Super + Ctrl + Alt + B`

![Um aviso mostrando a porcentagem da bateria, o tempo até a carga completa e o consumo de energia](images/notice-battery.webp)
