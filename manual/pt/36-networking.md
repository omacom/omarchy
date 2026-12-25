# Rede

Para se ligar ao Wi-Fi, clique no ícone de rede na [barra superior](09-the-top-bar.md) ou prima `Super + Ctrl + N`. Esse painel procura redes Wi-Fi, mostra a intensidade do sinal e estabelece a ligação. A Ethernet não precisa de nada: ligue o cabo e funciona.

Se preferir ficar no terminal, o `nmtui` dá-lhe os mesmos controlos, e também existe um grupo de comandos `omarchy network`, abordado [abaixo](#networking-from-the-terminal). Por trás de tudo está o NetworkManager, o serviço de rede padrão do Linux.

## Iniciar sessão no Wi-Fi de hotéis e aeroportos

Os hotéis, os aeroportos e as cafetarias deixam-no muitas vezes ligar-se ao Wi-Fi deles, mas bloqueiam a internet até iniciar sessão ou aceitar as condições numa página web. O Omarchy apercebe-se quando uma rede faz isso.

1. Ligue-se à rede como habitualmente a partir do painel de rede (`Super + Ctrl + N`).
2. A rede fica marcada como _Sign-in required_, e o painel mostra um botão _Sign into network_. Clique nele.
3. A página de início de sessão da rede abre-se numa pequena janela flutuante. Inicie sessão ou aceite as condições.
4. A janela fecha-se sozinha assim que estiver online.

Se utilizar um nó de saída do [Tailscale](#tailscale), o Omarchy coloca-o em pausa enquanto inicia sessão, porque a página de início de sessão não pode ser acedida através do túnel, e volta a ligar o mesmo nó de saída assim que estiver online. Uma notificação avisa-o quando faz as duas coisas.

Se, em vez disso, o painel disser _Limited internet access_, a rede não tem nenhuma página de início de sessão para oferecer. Está ligada, mas a internet por trás dela não está a responder.

## Partilhar o seu Wi-Fi

Em vez de ler uma palavra-passe longa em voz alta, execute _Setup > Network > QR Code_ no menu do Omarchy (`Super + Space`) enquanto estiver ligado ao Wi-Fi. Isso coloca um código QR no ecrã que qualquer câmara de telemóvel pode ler para se ligar. É uma daquelas coisas que vai usar mais do que esperaria, assim que souber que está lá.

Se precisar mesmo da palavra-passe, `omarchy network password <interface>` mostra-a.

## Wi-Fi do trabalho e da universidade

Para o eduroam ou o Wi-Fi do trabalho, siga as instruções de configuração para Linux da sua instituição. Utilize o perfil de ligação que ela fornece, ou configure no NetworkManager o método de autenticação, o certificado de confiança e o nome do servidor que ela indicar.

O painel de rede do Omarchy e o respetivo comando Wi-Fi podem criar um perfil PEAP/MSCHAPv2 a partir de um nome de utilizador e de uma frase-passe. Ambos deixam as definições do certificado do servidor em branco, por isso o computador não consegue verificar se a rede pertence à sua instituição.

## Redes ocultas

Uma rede que não divulga o nome não aparece na lista, por isso liga-se a ela pelo nome a partir do terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se lhe for pedido, introduza a palavra-passe do Wi-Fi. O NetworkManager guarda a ligação para a próxima vez.

## Um IP estático na Ethernet

A Ethernet obtém o endereço automaticamente. Se precisar de um endereço fixo, por exemplo para um servidor ou para uma rede sem DHCP, defina-o a partir do terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` repõe o endereçamento automático, e `omarchy network ethernet status` mostra a velocidade da ligação e o endereço atual. Se definir o DNS com `--dns`, o perfil com fios mantém essa definição. Para repor o DNS automático em todo o sistema, escolha _Setup > Network > DNS > DHCP_.

## Rede a partir do terminal

Tudo o que o painel de rede faz tem um comando, que é também aquilo que o seu agente utiliza:

| Comando | O que faz |
| --- | --- |
| `omarchy network wifi status` | Rádio, ligação, sinal, banda e IP |
| `omarchy network wifi list --rescan` | Redes próximas (`--known` para as guardadas) |
| `omarchy network wifi connect <ssid>` | Ligar-se a uma rede |
| `omarchy network wifi disconnect` | Sair da rede atual |
| `omarchy network wifi forget <ssid>` | Eliminar uma rede guardada |
| `omarchy network wifi on`, `off`, `toggle` | O rádio Wi-Fi |
| `omarchy network ethernet status` | Interfaces com fios, velocidade da ligação e IP |
| `omarchy network ethernet static`, `dhcp` | Endereço fixo ou automático |

Adicione `--json` à maioria deles para obter uma saída que um script consiga ler.

## DNS

O Omarchy utiliza o DNS que a sua rede fornecer por DHCP. Pode substituir isso para toda a máquina em _Setup > Network > DNS_, onde a Cloudflare e a Google estão a um clique de distância. Escolha _Custom_ para introduzir os seus próprios servidores.

A partir do terminal, `omarchy dns` mostra o fornecedor atual e `omarchy dns Cloudflare` define um.

## Fixar a banda do Wi-Fi

Se o router colocar 2.4GHz, 5GHz e 6GHz no mesmo nome de rede, o portátil às vezes agarra-se à mais lenta. `omarchy network band` mostra em que banda está, e `omarchy network band 5` fixa-a. Utilize `auto` para deixar que escolha outra vez.

Isso fixa a banda e não um ponto de acesso específico, por isso continua a circular normalmente entre APs.

## Qual é a velocidade?

_Trigger > Speed Test > Network_ mede a sua velocidade real de envio e receção com um par de mostradores. A partir do terminal, é `omarchy network speedtest down` ou `up`. Mede em relação ao próprio serviço do Omarchy e conta apenas as suas próprias transferências de teste, por isso outros downloads a decorrer ao mesmo tempo podem tornar o resultado mais lento, mas não são somados a esse resultado. (Nesse menu, mesmo ao lado, há um teste de velocidade do disco, se estiver a medir o desempenho do outro gargalo.)

## Mudar o nome do computador

O nome do computador é aquilo que as outras máquinas veem na rede e no Tailscale. Escolheu-o durante a configuração, e muda-o com _Setup > Network > Hostname_ no menu do Omarchy, ou com `omarchy setup hostname workshop` num terminal.

Um nome pode usar letras, números e hífenes, até 63 caracteres, e não pode começar nem terminar com um hífen.

## A firewall

A firewall está ativada por omissão e bloqueia todo o tráfego de entrada, com uma exceção: a porta 53317, para que a partilha de ficheiros do LocalSend (consulte [GUIs](20-guis.md)) funcione logo de início.

O SSH, para iniciar sessão nesta máquina remotamente, está desativado até o ativar com _Setup > Security > SSH > Allow Logins_, o que inicia o serviço, abre a porta 22 com limite de ritmo contra força bruta e autoriza uma chave. O Docker também está restringido, para que os contentores não se possam expor acidentalmente ao mundo. Consulte [segurança](49-security.md#the-firewall) para ficar a saber tudo.

## Tailscale

O [Tailscale](https://tailscale.com/) é uma VPN em malha que torna simples e seguro aceder a todos os seus computadores e servidores através da internet. Instale-o com _Install > Service > Tailscale_.

Isso dá-lhe um painel do Tailscale na barra superior, que liga e desliga a sua tailnet (o nome que o Tailscale dá à sua rede privada de máquinas), muda de conta e escolhe um nó de saída. As suas próprias máquinas e as regiões Mullvad aparecem nessa lista.

O painel também permite percorrer as suas máquinas, e é aí que está o Taildrop, o envio de ficheiros do Tailscale:

| Tecla | Na máquina selecionada |
| --- | --- |
| `s` | Enviar-lhe ficheiros |
| `c` | Copiar o seu IP |
| `n` | Copiar o seu nome |
| `d` | Copiar o seu nome DNS completo |

O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Os ficheiros que lhe forem enviados vão parar automaticamente a `~/Downloads`, e a notificação que anuncia uma chegada fica à espera até clicar nela para a abrir ou a descartar, por isso um ficheiro que apareça enquanto está ausente continua lá quando regressar.

A instalação também adiciona uma aplicação web para a consola de administração do Tailscale.

### Aceder a outra tailnet

O Tailscale está numa tailnet de cada vez, por isso aceder a máquinas do trabalho a partir da tailnet de casa implica andar a mudar de uma para outra. Uma ponte evita-lhe isso. Escolha a outra ligação no painel do Tailscale e prima `b` (ou o respetivo botão de ponte), inicie sessão nela no browser, e as máquinas dessa ligação respondem por ssh em `<machine>.<tailnet>.local` enquanto o Tailscale fica onde está:

```
ssh server.example.com.local
```

Isso abrange tudo o que passa por ssh, como git, rsync, scp e terminais remotos. Os remotes do Git, como `https://server.example.com/app.git`, também funcionam, na porta padrão. Os respetivos sites abrem no Chromium, no Chrome e no Brave pelos seus próprios nomes, como `https://server.example.com` ou o nome `ts.net` da máquina, assim que o browser reiniciar depois de estabelecida a ponte, coisa que o Omarchy se oferece para fazer por si. Enquanto a ponte estiver desligada, esses sites ligam-se diretamente, por isso continuam a abrir quando o próprio Tailscale está nessa tailnet. A ponte aparece na outra tailnet como uma máquina própria, com o nome desta acrescido de `-bridge` no fim, e volta a arrancar a cada início de sessão até premir `b` outra vez. Isso termina a sessão dela, o que a deixa na lista de máquinas da outra tailnet como offline até alguém a remover na consola de administração. As máquinas dessa ligação também aparecem em Machines no painel, pelo nome através do qual o ssh lhes acede, e o Taildrop funciona com os seus próprios dispositivos lá nos dois sentidos: envie-lhes ficheiros a partir do painel, e aquilo que eles enviarem à ponte vai parar a `~/Downloads` como qualquer outro. O equivalente no terminal é `omarchy tailscale bridge add|remove|list`.

## Outras VPNs

O Tailscale e a NordVPN têm instaladores em _Install > Service_ (consulte [aplicações e serviços comerciais](22-commercial-apps-services.md)). Para uma VPN que o empregador ou o fornecedor lhe entregue como um ficheiro de configuração, utiliza o NetworkManager diretamente a partir do terminal. O painel de rede não lista ligações VPN, por isso ligá-las e desligá-las também acontece lá.

**WireGuard** não precisa de nada instalado. Com o ficheiro `.conf` que lhe foi dado:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A ligação recebe o nome do ficheiro. O NetworkManager ativa a ligação automática para o túnel importado. Para uma ligação que queira iniciar manualmente, execute `nmcli connection modify work connection.autoconnect no`. Mantenha o ficheiro de configuração original privado, porque contém a sua chave privada.

**OpenVPN** precisa primeiro do plugin do NetworkManager, que não está pré-instalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

O `--ask` pede o nome de utilizador e a palavra-passe, se a VPN os quiser. O `nmtui` também pode ligar e desligar qualquer um dos dois tipos, em _Activate a connection_.

## Quando deixar de funcionar

Antes de reiniciar, tente reiniciar apenas a parte problemática: _Update > Hardware > Wi-Fi_ no menu do Omarchy. Consulte [resolução de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para verificar se o hardware de Wi-Fi e Bluetooth está sequer a funcionar, execute `omarchy rollcall`. Consulte [todo o meu hardware está a funcionar?](50-troubleshooting.md#is-all-my-hardware-working).
