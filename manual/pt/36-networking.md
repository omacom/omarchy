# Rede

Para te ligares ao Wi-Fi, clica no ícone de rede na [barra superior](09-the-top-bar.md) ou prime `Super + Ctrl + N`. Esse painel procura redes Wi-Fi, mostra a intensidade do sinal e faz a ligação. A Ethernet não precisa de nada: é só ligar o cabo e funciona.

Se preferires ficar no terminal, o `nmtui` dá-te os mesmos controlos, e também há um grupo de comandos `omarchy network`, descrito [abaixo](#networking-from-the-terminal). Por trás de tudo isto está o NetworkManager, o serviço de rede padrão do Linux.

## Iniciar sessão no Wi-Fi de hotéis e aeroportos

Hotéis, aeroportos e cafés permitem muitas vezes que te ligues ao Wi-Fi deles, mas bloqueiam a internet até iniciares sessão ou aceitares as condições numa página web. O Omarchy deteta quando uma rede faz isto.

1. Liga-te à rede como habitualmente a partir do painel de rede (`Super + Ctrl + N`).
2. A rede fica assinalada como _Sign-in required_, e o painel mostra um botão _Sign into network_. Clica nele.
3. A página de início de sessão da rede abre-se numa pequena janela flutuante. Inicia sessão ou aceita as condições.
4. A janela fecha-se sozinha assim que estiveres online.

Se usares um nó de saída do [Tailscale](#tailscale), o Omarchy coloca-o em pausa enquanto inicias sessão, uma vez que não é possível aceder à página de início de sessão através do túnel, e volta a ligar o mesmo nó de saída assim que estiveres online. Uma notificação avisa-te quando faz as duas coisas.

Se, em vez disso, o painel disser _Limited internet access_, a rede não tem nenhuma página de início de sessão para oferecer. Está ligada, mas a internet por trás dela não está a responder.

## Partilhar o teu Wi-Fi

Em vez de leres uma palavra-passe longa em voz alta, executa _Setup > Network > QR Code_ no menu do Omarchy (`Super + Space`) enquanto estiveres ligado ao Wi-Fi. Isso coloca um código QR no ecrã que qualquer câmara de telemóvel pode ler para entrar na rede. É uma daquelas coisas que vais usar mais do que esperarias depois de saberes que está lá.

Se precisares mesmo da palavra-passe em si, `omarchy network password <interface>` mostra-a.

## Wi-Fi do trabalho e da universidade

Para o eduroam ou para o Wi-Fi do trabalho, segue as instruções de configuração para Linux da tua instituição. Usa o perfil de ligação que ela fornece, ou configura no NetworkManager o método de autenticação, o certificado fidedigno e o nome do servidor que ela indicar.

O painel de rede do Omarchy e o respetivo comando de Wi-Fi conseguem criar um perfil PEAP/MSCHAPv2 a partir de um nome de utilizador e de uma frase-passe. Ambos deixam as definições do certificado do servidor em branco, pelo que o teu computador não consegue verificar se a rede pertence à tua instituição.

## Redes ocultas

Uma rede que não divulga o nome não aparece na lista, por isso entras nela pelo nome a partir do terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se te for pedido, introduz a palavra-passe do Wi-Fi. O NetworkManager guarda a ligação para a próxima vez.

## Um IP estático na Ethernet

A Ethernet obtém o endereço automaticamente. Se precisares de um endereço fixo, por exemplo para um servidor ou para uma rede sem DHCP, configura-o a partir do terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` repõe o endereçamento automático, e `omarchy network ethernet status` mostra a velocidade da ligação e o endereço atual. Se definires o DNS com `--dns`, o perfil com fios mantém essa definição. Para repor o DNS automático em todo o sistema, escolhe _Setup > Network > DNS > DHCP_.

## A rede a partir do terminal

Tudo o que o painel de rede faz tem um comando, que é também o que o teu agente utiliza:

| Comando | O que faz |
| --- | --- |
| `omarchy network wifi status` | Rádio, ligação, sinal, banda e IP |
| `omarchy network wifi list --rescan` | Redes próximas (`--known` para as guardadas) |
| `omarchy network wifi connect <ssid>` | Entrar numa rede |
| `omarchy network wifi disconnect` | Sair da rede atual |
| `omarchy network wifi forget <ssid>` | Apagar uma rede guardada |
| `omarchy network wifi on`, `off`, `toggle` | O rádio Wi-Fi |
| `omarchy network ethernet status` | Interfaces com fios, velocidade da ligação e IP |
| `omarchy network ethernet static`, `dhcp` | Endereço fixo ou automático |

Adiciona `--json` à maioria deles para obteres uma saída que um script consegue ler.

## DNS

O Omarchy usa o DNS que a tua rede fornecer por DHCP. Podes substituí-lo para toda a máquina em _Setup > Network > DNS_, onde a Cloudflare e a Google estão a um clique de distância. Escolhe _Custom_ para introduzires os teus próprios servidores.

A partir do terminal, `omarchy dns` mostra o fornecedor atual e `omarchy dns Cloudflare` define um.

## Fixar a banda Wi-Fi

Se o teu router colocar 2.4GHz, 5GHz e 6GHz com o mesmo nome de rede, o teu portátil vai agarrar-se por vezes à banda lenta. `omarchy network band` mostra em que banda estás, e `omarchy network band 5` fixa-a. Usa `auto` para deixares que ele volte a escolher.

Isto fixa a banda e não um ponto de acesso específico, por isso continuas a circular entre APs normalmente.

## Quão rápida é?

_Trigger > Speed Test > Network Speed Test_ mede a tua velocidade real de envio e de receção com um par de mostradores. A partir do terminal, é `omarchy network speedtest down` ou `up`. A medição é feita em relação ao próprio serviço do Omarchy e conta apenas as suas próprias transferências de teste, pelo que outros descarregamentos que estejam a decorrer ao mesmo tempo podem tornar o resultado mais lento, mas não são somados a esse resultado. (Há um teste de velocidade do disco mesmo ao lado nesse menu, caso estejas a medir o outro estrangulamento.)

## Mudar o nome do teu computador

O nome do teu computador é o que as outras máquinas veem na rede e no Tailscale. Escolheste-o durante a configuração, e mudas-o com _Setup > Network > Hostname_ no menu do Omarchy, ou com `omarchy setup hostname workshop` num terminal.

Um nome pode usar letras, números e hífenes, até 63 caracteres, e não pode começar nem terminar com um hífen.

## A firewall

A firewall está ligada por predefinição e bloqueia todo o tráfego de entrada, com uma exceção: a porta 53317, para que a partilha de ficheiros com o LocalSend (ver [GUIs](20-guis.md)) funcione logo de início.

O SSH, para iniciares sessão nesta máquina remotamente, está desligado até o ligares com _Setup > Security > SSH > Allow SSH Logins_, o que inicia o serviço, abre a porta 22 com limitação de taxa contra força bruta e autoriza uma chave. O Docker também está bloqueado, para que os contentores não se exponham acidentalmente ao mundo. Consulta [segurança](49-security.md#the-firewall) para saberes a história completa.

## Tailscale

O [Tailscale](https://tailscale.com/) é uma VPN em malha que torna simples e seguro aceder a todos os teus computadores e servidores através da internet. Instala-o com _Install > Service > Tailscale_.

Isso dá-te um painel do Tailscale na barra superior, que liga e desliga a tua tailnet (o nome que o Tailscale dá à tua rede privada de máquinas), muda de conta e escolhe um nó de saída. Tanto as tuas próprias máquinas como as regiões Mullvad aparecem nessa lista.

O painel também permite explorar as tuas máquinas, e é aí que vive o Taildrop, o envio de ficheiros do Tailscale:

| Tecla | Na máquina selecionada |
| --- | --- |
| `s` | Enviar-lhe ficheiros |
| `c` | Copiar o IP dela |
| `n` | Copiar o nome dela |
| `d` | Copiar o nome DNS completo dela |

O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Os ficheiros que te são enviados vão parar automaticamente a `~/Downloads`, e a notificação que anuncia uma chegada fica à espera até clicares nela para a abrires ou a dispensares, por isso um ficheiro que apareça enquanto estás ausente continua lá quando voltares.

A instalação também adiciona uma aplicação web para a consola de administração do Tailscale.

## Outras VPNs

O Tailscale e a NordVPN têm instaladores em _Install > Service_ (ver [aplicações e serviços comerciais](22-commercial-apps-services.md)). Para uma VPN que a tua entidade empregadora ou o teu fornecedor te entregue como um ficheiro de configuração, usas o NetworkManager diretamente a partir do terminal. O painel de rede não lista as ligações VPN, por isso ligá-las e desligá-las também acontece lá.

**WireGuard** não precisa de nada instalado. Com o ficheiro `.conf` que te foi dado:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A ligação recebe o nome do ficheiro. O NetworkManager ativa a ligação automática para o túnel importado. Para uma ligação que queiras iniciar manualmente, executa `nmcli connection modify work connection.autoconnect no`. Mantém privado o ficheiro de configuração original, porque contém a tua chave privada.

O **OpenVPN** precisa primeiro do plugin do NetworkManager, que não vem pré-instalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

O `--ask` pede o nome de utilizador e a palavra-passe, se a VPN os exigir. O `nmtui` também consegue ligar e desligar qualquer um dos tipos, em _Activate a connection_.

## Quando deixar de funcionar

Antes de reiniciares, tenta reiniciar sozinho o componente problemático: _Update > Hardware > Wi-Fi_ no menu do Omarchy. Consulta [resolução de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para verificares se o hardware de Wi-Fi e Bluetooth está sequer a funcionar, executa `omarchy rollcall`. Consulta [todo o meu hardware está a funcionar?](50-troubleshooting.md#is-all-my-hardware-working).
