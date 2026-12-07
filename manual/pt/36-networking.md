# Rede

Para estabelecer ligação Wi-Fi, clique no ícone de rede na [barra superior](09-the-top-bar.md) ou prima `Super + Ctrl + N`. Esse painel procura redes Wi-Fi, mostra a intensidade do sinal e estabelece a ligação. A Ethernet não precisa de absolutamente nada: ligue o cabo e funciona.

Se preferir ficar no terminal, o `nmtui` oferece-lhe os mesmos controlos, e também existe um grupo de comandos `omarchy network`, descrito [abaixo](#networking-from-the-terminal). Por trás de tudo isto está o NetworkManager, o serviço de rede padrão do Linux.

## Iniciar sessão em redes Wi-Fi de hotéis e aeroportos

Os hotéis, os aeroportos e os cafés permitem-lhe muitas vezes aderir ao respetivo Wi-Fi, mas bloqueiam a internet até ter iniciado sessão ou aceite as condições numa página web. O Omarchy deteta quando uma rede faz isto.

1. Estabeleça ligação à rede como habitualmente a partir do painel de rede (`Super + Ctrl + N`).
2. A rede aparece marcada como _Início de sessão necessário_, e o painel mostra um botão _Iniciar sessão na rede_. Clique nele.
3. A página de início de sessão da rede abre-se numa pequena janela flutuante. Inicie sessão ou aceite as condições.
4. A janela fecha-se sozinha assim que estiver online.

Se utilizar um nó de saída do [Tailscale](#tailscale), o Omarchy coloca-o em pausa enquanto inicia sessão, uma vez que não é possível aceder à página de início de sessão através do túnel, e volta a ativar o mesmo nó de saída assim que estiver online. Uma notificação avisa-o quando faz ambas as coisas.

Se, em vez disso, o painel indicar _Acesso limitado à internet_, a rede não tem nenhuma página de início de sessão para apresentar. Está ligada, mas a internet por trás dela não está a responder.

## Partilhar o seu Wi-Fi

Em vez de ler uma palavra-passe longa em voz alta, execute _Configuração > Rede > Código QR_ no menu do Omarchy (`Super + Space`) enquanto estiver numa rede Wi-Fi. Isso coloca um código QR no ecrã que qualquer câmara de telemóvel pode ler para aderir à rede. É uma daquelas coisas que vai utilizar mais do que espera depois de descobrir que está lá.

Se precisar mesmo da palavra-passe propriamente dita, `omarchy network password <interface>` apresenta-a.

## Wi-Fi do trabalho e da universidade

Para a eduroam ou para o Wi-Fi do trabalho, siga as instruções de configuração da sua instituição para Linux. Utilize o perfil de ligação que a instituição fornece, ou configure no NetworkManager o método de autenticação, o certificado de confiança e o nome do servidor que a instituição indicar.

O painel de rede do Omarchy e o respetivo comando Wi-Fi podem criar um perfil PEAP/MSCHAPv2 a partir de um nome de utilizador e de uma frase-passe. Ambos deixam as definições do certificado do servidor em branco, pelo que o seu computador não consegue verificar se a rede pertence à sua instituição.

## Redes ocultas

Uma rede que não difunde o seu nome não aparecerá na lista, pelo que deve aderir à mesma pelo nome a partir do terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se lhe for pedido, introduza a palavra-passe do Wi-Fi. O NetworkManager guarda a ligação para a próxima vez.

## Um IP estático em Ethernet

A Ethernet obtém o seu endereço automaticamente. Se precisar de um endereço fixo, por exemplo para um servidor ou para uma rede sem DHCP, configure-o a partir do terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` repõe o endereçamento automático, e `omarchy network ethernet status` mostra a velocidade de ligação e o endereço atual. Se definir o DNS com `--dns`, o perfil com fios mantém essa definição. Para repor o DNS automático em todo o sistema, escolha _Configuração > Rede > DNS > DHCP_.

## Rede a partir do terminal

Tudo o que o painel de rede faz tem um comando, que é também o que o seu agente utiliza:

| Comando | O que faz |
| --- | --- |
| `omarchy network wifi status` | Rádio, ligação, sinal, banda e IP |
| `omarchy network wifi list --rescan` | Redes próximas (`--known` para as guardadas) |
| `omarchy network wifi connect <ssid>` | Aderir a uma rede |
| `omarchy network wifi disconnect` | Sair da rede atual |
| `omarchy network wifi forget <ssid>` | Eliminar uma rede guardada |
| `omarchy network wifi on`, `off`, `toggle` | O rádio Wi-Fi |
| `omarchy network ethernet status` | Interfaces com fios, velocidade de ligação e IP |
| `omarchy network ethernet static`, `dhcp` | Endereço fixo ou automático |

Adicione `--json` à maioria deles para obter uma saída que um script consiga ler.

## DNS

O Omarchy utiliza o DNS que a sua rede disponibilizar através de DHCP. Pode substituí-lo em toda a máquina em _Configuração > Rede > DNS_, onde a Cloudflare e a Google estão a um clique de distância. Escolha _Personalizado_ para introduzir os seus próprios servidores.

A partir do terminal, `omarchy dns` mostra o fornecedor atual e `omarchy dns Cloudflare` define um.

## Fixar a banda Wi-Fi

Se o seu router colocar 2.4GHz, 5GHz e 6GHz com o mesmo nome de rede, o seu portátil irá por vezes agarrar-se à banda lenta. `omarchy network band` mostra em que banda está, e `omarchy network band 5` fixa-a. Utilize `auto` para permitir que volte a escolher.

Isto fixa a banda e não um ponto de acesso específico, pelo que mantém o roaming normal entre APs.

## Qual é a velocidade?

_Acionador > Teste de velocidade > Teste de velocidade da rede_ mede a sua velocidade real de download e upload com um par de mostradores. A partir do terminal, é `omarchy network speedtest down` ou `up`. A medição é feita em relação ao serviço do próprio Omarchy e conta apenas as suas próprias transferências de teste, pelo que outros downloads em execução ao mesmo tempo podem tornar o resultado mais lento, mas não são somados ao mesmo. (Existe um teste de velocidade do disco mesmo ao lado nesse menu, caso esteja a avaliar o outro estrangulamento.)

## Mudar o nome do seu computador

O nome do seu computador é o que as outras máquinas veem na rede e no Tailscale. Escolheu-o durante a configuração, e pode alterá-lo em _Configuração > Rede > Nome do anfitrião_ no menu do Omarchy, ou com `omarchy setup hostname workshop` num terminal.

Um nome pode utilizar letras, números e hífenes, até 63 caracteres, e não pode começar nem terminar com um hífen.

## A firewall

A firewall está ativada por predefinição e bloqueia todo o tráfego de entrada, com uma exceção: a porta 53317, para que a partilha de ficheiros com o LocalSend (consulte [Interfaces gráficas](20-guis.md)) funcione imediatamente.

O SSH, para iniciar sessão remotamente nesta máquina, está desativado até o ativar em _Configuração > Segurança > SSHD_, o que inicia o serviço, abre a porta 22 com limitação de ritmo contra ataques de força bruta e autoriza uma chave. O Docker também está bloqueado, para que os contentores não se possam expor acidentalmente ao mundo. Consulte [segurança](49-security.md#the-firewall) para conhecer a história completa.

## Tailscale

[Tailscale](https://tailscale.com/) é uma VPN em malha que torna simples e seguro aceder a todos os seus computadores e servidores através da internet. Instale-o através de _Instalar > Serviço > Tailscale_.

Isso disponibiliza-lhe um painel do Tailscale na barra superior, que liga e desliga a sua tailnet (o nome que o Tailscale dá à sua rede privada de máquinas), muda de conta e escolhe um nó de saída. Tanto as suas próprias máquinas como as regiões Mullvad aparecem nessa lista.

O painel também permite explorar as suas máquinas, e é aí que vive o Taildrop, o envio de ficheiros do Tailscale:

| Tecla | Na máquina selecionada |
| --- | --- |
| `s` | Enviar-lhe ficheiros |
| `c` | Copiar o respetivo IP |
| `n` | Copiar o respetivo nome |
| `d` | Copiar o respetivo nome DNS completo |

O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Os ficheiros que lhe forem enviados vão parar automaticamente a `~/Downloads`, e a notificação que anuncia uma chegada aguarda até que clique na mesma para a abrir ou a dispense, pelo que um ficheiro que apareça enquanto estiver ausente continua lá quando regressar.

A instalação também adiciona uma aplicação web para a consola de administração do Tailscale.

## Outras VPNs

O Tailscale e a NordVPN têm instaladores em _Instalar > Serviço_ (consulte [aplicações e serviços comerciais](22-commercial-apps-services.md)). Para uma VPN que a sua entidade empregadora ou o seu fornecedor lhe entregue como um ficheiro de configuração, deve utilizar o NetworkManager diretamente a partir do terminal. O painel de rede não apresenta as ligações VPN, pelo que ativá-las e desativá-las também acontece aí.

**WireGuard** não precisa de nada instalado. Com o ficheiro `.conf` que lhe foi fornecido:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A ligação recebe o nome do ficheiro. O NetworkManager ativa a ligação automática para o túnel importado. Para uma ligação que pretenda iniciar manualmente, execute `nmcli connection modify work connection.autoconnect no`. Mantenha o ficheiro de configuração original privado, uma vez que contém a sua chave privada.

**OpenVPN** precisa primeiro do plugin do NetworkManager, que não está pré-instalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pede o nome de utilizador e a palavra-passe, caso a VPN os exija. O `nmtui` também pode ativar e desativar qualquer um dos dois tipos, em _Ativar uma ligação_.

## Quando deixar de funcionar

Antes de reiniciar, experimente reiniciar isoladamente o componente problemático: _Atualizar > Hardware > Wi-Fi_ no menu do Omarchy. Consulte [resolução de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para verificar se o hardware Wi-Fi e Bluetooth está sequer a funcionar, execute `omarchy rollcall`. Consulte [todo o meu hardware está a funcionar?](50-troubleshooting.md#is-all-my-hardware-working).
