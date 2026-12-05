# Resolução de problemas

### Parti o meu sistema com uma atualização!

Primeiro, tenta [repor o teu sistema](47-system-snapshots.md) na versão anterior à tua atualização recente. Se isso não resultar, usa `omarchy-debug` para partilhares o teu problema no #omarchy-help no Discord. E se tudo isso falhar, podes reinstalar as configurações e os pacotes predefinidos com `omarchy-reinstall`.

### Porque é que algumas aplicações aparecem tão grandes no meu ecrã?

O Omarchy parte do princípio de que tens um ecrã de alta resolução 2x para aplicações GTK e X11, por isso define `GDK_SCALE` como 2 até escolheres uma escala no painel do ecrã (`Super + Ctrl + D`). Se estiveres num ecrã 1x e as aplicações GTK ou X11 aparecerem sobredimensionadas, escolhe 1x para ele no painel do ecrã, ou adiciona `hl.env("GDK_SCALE", "1")` a `~/.config/hypr/monitors.lua` (e depois reinicia qualquer aplicação que esteja sobredimensionada). Consulta [o manual sobre monitores](33-monitors.md).

No Spotify, podes usar `Ctrl + Minus` para reduzir a interface (e `Ctrl + Plus` para a aumentar).

### Porque é que todos os meus atalhos com a tecla Super deixaram de funcionar?

Em alguns portáteis ASUS ROG e TUF, `Fn + Super` é uma combinação fácil de passar despercebida que ativa e desativa um bloqueio da tecla Windows ao nível do firmware (pensado para gaming, para não saíres de um jogo por acidente). Nada no ecrã te diz que isso aconteceu. Enquanto o bloqueio estiver ativo, a tecla Super não emite absolutamente nada — por isso, todos os atalhos do Omarchy que usam Super simplesmente deixam de funcionar, e parece que o Hyprland se partiu.

Prime `Fn + Super` uma vez antes de ires escavar em `~/.config/hypr/` e, se isso não trouxer a tecla Super de volta, prime-a outra vez para não deixares o bloqueio ativo. Isto não é o Fn-lock, que só altera o comportamento da fila de teclas F.

### O meu Wi-Fi, Bluetooth, áudio ou trackpad deixou simplesmente de funcionar

Antes de reiniciares, tenta reiniciar isoladamente o subsistema problemático. O _Update > Hardware_ no menu do Omarchy tem Wi-Fi, Bluetooth, Audio e Trackpad, e recarregar um deles resolve a maioria das situações do tipo «estava a funcionar há cinco minutos» — um headset Bluetooth que não volta a ligar-se, um trackpad que deixou de responder depois de uma suspensão, som que desapareceu quando desligaste um monitor.

### Porque é que as minhas colunas externas não estão a tocar?

Provavelmente porque não estão definidas como saída principal. Clica no ícone da coluna no lado direito da barra e isso abre a janela de volume onde podes escolher o dispositivo de saída (e misturar também os volumes por aplicação).

### As colunas do meu portátil soam estranhas

Em alguns portáteis, o Omarchy aplica automaticamente uma afinação das colunas que corrige a resposta de frequência das colunas integradas. `omarchy audio tuning status` diz-te se alguma está ativa na tua máquina e `omarchy audio tuning off` desliga-a se preferires ouvir as colunas sem qualquer correção.

### Porque é que não consigo iniciar sessão nem usar sudo com a minha palavra-passe?

Provavelmente escreveste-a mal dez vezes e ficaste bloqueado. O bloqueio desaparece sozinho ao fim de dois minutos. Se não puderes esperar e isto estiver a acontecer no ecrã de bloqueio, podes premir `CTRL + ALT + F2` para iniciar um novo TTY onde podes iniciar sessão como root e depois executar `faillock --reset --user [your-username]`. Isso repõe o bloqueio e estás pronto para avançar.

### A minha palavra-passe é aceite, mas volto ao ecrã de início de sessão

Um ficheiro de ambiente de sessão danificado pode impedir o ambiente de trabalho de arrancar, mesmo quando a tua palavra-passe está correta. Vale especialmente a pena verificar isto depois de editar `~/.config/uwsm/env.d/`.

Prime `Ctrl + Alt + F2`, inicia sessão com o teu nome de utilizador e palavra-passe normais e inspeciona o journal de utilizador do arranque atual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Procura um erro que nomeie um dos teus ficheiros de ambiente, como `bad substitution`, imediatamente antes de uma mensagem a dizer que a marca de saída do env não foi encontrada. Move esse ficheiro para fora de `env.d` antes de tentares iniciar sessão outra vez. Por exemplo, se o erro nomear `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

O UWSM ignora um ficheiro com um erro de sintaxe, mas um erro fatal que só aparece enquanto o ficheiro está a executar, como `bad substitution`, pode mesmo assim impedir o ambiente de trabalho de arrancar. Um rollback de um snapshot do sistema não repara estes ficheiros, porque `/home` não é reposta no rollback.

Assim que conseguires iniciar sessão, corrige a cópia guardada antes de a voltares a colocar no sítio. O `sh -n` deteta erros de sintaxe sem executar o ficheiro, mas não consegue detetar todos os erros que ocorrem quando ele é carregado via source. Mantém aberto um terminal a funcionar enquanto testas as alterações.

### Porque é que os pedidos de autorização do 1Password para o 1Password SSH Agent / CLI não estão a aparecer?

Isto pode acontecer por 2 motivos:

Para o pedido de aprovação completo aparecer, Settings > Advanced > Use Hardware Acceleration tem de estar ativado. _Nota: Isto requer um reinício para começar a funcionar._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Ou, se não tiveres lançado o 1Password desde que arrancaste o sistema, o pedido não vai aparecer.
