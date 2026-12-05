# FAQ

### Como é que alterno entre esquemas de teclado?

Escolhe os esquemas que queres em _Setup > Keyboard > Keyboard Inputs_ no menu do Omarchy e depois prime `Super + I` para ires alternando entre eles, e `Super + Shift + I` para voltares atrás. A barra mostra o teu esquema atual quando tens mais do que um, e também podes clicar nela para alternar. Consulta [Teclado, Rato, Trackpad](34-keyboard-mouse-trackpad.md) para saberes mais.

### Como é que altero o formato do relógio para 12 horas?

Clica com o botão direito no relógio na barra para percorreres os formatos comuns, incluindo os de 12 horas. Também podes definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isto mostra domingo 10:55 AM.

### Como é que altero o meu fuso horário?

Executa _Setup > Region > Timezone_ no menu do Omarchy e escolhe na lista. Se o fuso horário estiver certo mas o próprio relógio estiver desfasado, _Update > Time_ reinicia a sincronização da hora por ti.

### Como é que altero o meu DNS, partilho o meu Wi-Fi ou verifico a velocidade da minha ligação?

Está tudo em [rede](35-networking.md).

### Como é que verifico a velocidade do meu disco?

_Trigger > Speed Test > Disk Speed Test_ mede a velocidade de leitura e escrita em tempo real na tua unidade, ou `omarchy disk speedtest` a partir do terminal.

### Como é que adiciono uma impressora?

A impressão está configurada e a funcionar de imediato, e adicionas cada impressora tu mesmo a partir de _Print Settings_ no lançador de aplicações (`Super + Alt + Space`).

Escolhe _Add_ e dá-lhe um momento para procurar: uma impressora ligada por USB e a maioria das impressoras de rede são encontradas por ti. Se a tua não estiver na lista, escolhe _Network Printer > Internet Printing Protocol (ipp)_ e introduz o endereço dela — o próprio ecrã da impressora ou a respetiva página web dizem-te qual é, normalmente algo como `192.168.1.50` com uma fila de `ipp/print`. Em seguida, _Forward_ oferece um controlador, em que uma impressora moderna funciona melhor com o perfil sem controlador _IPP Everywhere_ e uma mais antiga prefere o controlador próprio do modelo.

Clica com o botão direito numa impressora e escolhe _Set as Default_ para escolheres qual é a primeira que as tuas aplicações utilizam, e _Properties_ para definires o tamanho do papel, o duplex e a qualidade.

A deteção automática, em que as impressoras na rede aparecem sem serem adicionadas, está temporariamente desativada enquanto está a ser reformulada, e é por isso que o primeiro passo acima cabe a ti e não é automático. Imprimir para um ficheiro PDF funciona sem qualquer impressora.

### Como é que altero onde são guardadas as capturas de ecrã ou as gravações de ecrã?

Por predefinição, as capturas de ecrã guardadas vão para `~/Pictures/Screenshots`. Para utilizares outra pasta, adiciona isto a um ficheiro em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Podes fazer o mesmo para as gravações de ecrã com `OMARCHY_SCREENRECORD_DIR`.

O Omasnap cria a pasta das capturas de ecrã automaticamente. Cria tu a pasta das gravações de ecrã e depois reinicia o Omarchy para qualquer uma das alterações ao ambiente entrar em vigor.

### Como é que ponho as colunas + a webcam do meu Apple Studio Display a funcionar?

Seria de esperar que bastasse ligar por USB C para tudo funcionar, mas infelizmente não é esse o caso. A solução que encontrei para pôr tudo a funcionar de forma fiável é utilizar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Depois, as colunas e a webcam funcionam às mil maravilhas.

Não te esqueças de que tens controlo de brilho incorporado no Omarchy para os ecrãs Apple (tanto o Studio como o XDR), com os botões normais de brilho do teclado.

### Como é que me livro de todo o software extra?

Se não queres programas como o Obsidian ou o LibreOffice ou qualquer outro material pré-instalado, podes removê-lo com muita facilidade.

Executa _Remove > Package_ para veres todos os pacotes instalados. Depois, podes selecionar qualquer pacote que queiras remover com tab, e começar a remover tudo o que selecionaste com return.

E podes utilizar _Remove > Web App_ no menu do Omarchy para removeres qualquer uma das aplicações web pré-instaladas que não queres.

Ou executa _Remove > Preinstalls_ para varreres todos os extras pré-instalados — aplicações web, TUIs e aplicações opcionais — de uma só vez. Os atalhos de teclado que as lançavam desaparecem com elas, pelo que ficas com um conjunto limpo de atalhos para preencheres com os teus em `~/.config/hypr/bindings.lua`.

---

Para erros e coisas avariadas, consulta [a secção Resolução de problemas](45-troubleshooting.md).
