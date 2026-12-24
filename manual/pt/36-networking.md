# Redes

Para se ligar ao Wi-Fi, clique no ícone de rede na [barra superior](09-the-top-bar.md) ou prima `Super + Ctrl + N`. Esse painel procura redes Wi-Fi, mostra a intensidade do sinal e faz a ligação. Com Ethernet não precisa de nada: basta ligar o cabo e funciona.

Se preferir ficar no terminal, o `nmtui` dá-lhe os mesmos controlos, e também há um grupo de comandos `omarchy network`, abordado [abaixo](#networking-from-the-terminal). Por trás de tudo está o NetworkManager, o serviço de rede padrão do Linux.

## Iniciar sessão no Wi-Fi de hotéis e aeroportos

Hotéis, aeroportos e cafés permitem muitas vezes que se ligue ao respetivo Wi-Fi, mas bloqueiam a internet até iniciar sessão ou aceitar as condições numa página web. O Omarchy deteta quando uma rede faz isso.

1. Ligue-se à rede como habitualmente a partir do painel de rede (`Super + Ctrl + N`).
2. A rede fica marcada como _Início de sessão necessário_, e o painel mostra um botão _Iniciar sessão na rede_. Clique nele.
3. A página de início de sessão da rede abre-se numa pequena janela flutuante. Inicie sessão ou aceite as condições.
4. A janela fecha-se sozinha quando estiver online.

Se utilizar um nó de saída do [Tailscale](#tailscale), o Omarchy coloca-o em pausa enquanto inicia sessão, porque a página de início de sessão não pode ser alcançada através do túnel, e volta a ativar o mesmo nó de saída quando estiver online. Uma notificação avisa-o quando faz ambas as coisas.

Se, em vez disso, o painel disser _Acesso limitado à internet_, a rede não tem nenhuma página de início de sessão para oferecer. Está ligada, mas a internet por trás dela não está a responder.

## Partilhar o seu Wi-Fi

Em vez de ler uma palavra-passe longa em voz alta, execute _Configuração > Rede > Código QR_ no menu do Omarchy (`Super + Space`) enquanto estiver ligado ao Wi-Fi. Isso coloca no ecrã um código QR que qualquer câmara de telemóvel pode ler para se ligar. É uma daquelas coisas que vai usar mais do que espera, assim que souber que está lá.

Se precisar mesmo da palavra-passe em si, `omarchy network password <interface>` mostra-a.

## Wi-Fi do trabalho e da universidade

Para o eduroam ou o Wi-Fi do trabalho, siga as instruções de configuração para Linux da sua instituição. Utilize o perfil de ligação que ela fornece, ou configure no NetworkManager o método de autenticação, o certificado fidedigno e o nome do servidor que ela especificar.

O painel de rede do Omarchy e o respetivo comando Wi-Fi podem criar um perfil PEAP/MSCHAPv2 a partir de um nome de utilizador e de uma frase-passe. Ambos deixam as definições do certificado do servidor em branco, pelo que o seu computador não consegue verificar se a rede pertence à sua instituição.

## Redes ocultas

Uma rede que não divulga o nome não aparecerá na lista, por isso ligue-se a ela pelo nome a partir do terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se lhe for pedido, introduza a palavra-passe do Wi-Fi. O NetworkManager guarda a ligação para a próxima vez.

## Um IP estático na Ethernet

A Ethernet obtém o endereço automaticamente. Se precisar de um fixo, por exemplo para um servidor ou para uma rede sem DHCP, defina-o a partir do terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restaura o endereçamento automático, e `omarchy network ethernet status` mostra a velocidade da ligação e o endereço atual. Se definir DNS com `--dns`, o perfil com fios mantém essa definição. Para restaurar o DNS automático em todo o sistema, escolha _Configuração > Rede > DNS > DHCP_.

## Rede a partir do terminal

Tudo o que o painel de rede faz tem um comando, que é também o que o seu agente utiliza:

| Comando | O que faz |
| --- | --- |
| `omarchy network wifi status` | Rádio, ligação, sinal, banda e IP |
| `omarchy network wifi list --rescan` | Redes próximas (`--known` para as guardadas) |
| `omarchy network wifi connect <ssid>` | Ligar a uma rede |
| `omarchy network wifi disconnect` | Sair da rede atual |
| `omarchy network wifi forget <ssid>` | Apagar uma rede guardada |
| `omarchy network wifi on`, `off`, `toggle` | O rádio Wi-Fi |
| `omarchy network ethernet status` | Interfaces com fios, velocidade da ligação e IP |
| `omarchy network ethernet static`, `dhcp` | Endereço fixo ou automático |

Adicione `--json` à maioria deles para obter uma saída que um script pode ler.

## DNS

O Omarchy utiliza o DNS que a sua rede fornece por DHCP. Pode substituir isso para toda a máquina em _Configuração > Rede > DNS_, onde Cloudflare e Google estão a um clique de distância. Escolha _Personalizado_ para introduzir os seus próprios servidores.

A partir do terminal, `omarchy dns` mostra o fornecedor atual e `omarchy dns Cloudflare` define um.

## Fixar a banda Wi-Fi

Se o seu router colocar 2.4GHz, 5GHz e 6GHz com o mesmo nome de rede, o seu portátil agarra-se por vezes à mais lenta. `omarchy network band` mostra em que banda está, e `omarchy network band 5` fixa-a. Utilize `auto` para deixar que ele escolha novamente.

Isso fixa a banda e não um ponto de acesso específico, pelo que continua a circular normalmente entre APs.

## Qual é a velocidade?

_Acionador > Teste de Velocidade > Teste de Velocidade de Rede_ mede a sua velocidade real de descarga e carregamento com um par de mostradores. A partir do terminal, é `omarchy network speedtest down` ou `up`. Mede em relação ao próprio serviço do Omarchy e conta apenas as suas próprias transferências de teste, pelo que outros descarregamentos em curso ao mesmo tempo podem tornar o resultado mais lento, mas não são somados a ele. (Há um teste de velocidade do disco mesmo ao lado nesse menu, se estiver a avaliar o outro estrangulamento.)

## Mudar o nome do computador

O nome do seu computador é o que as outras máquinas veem na rede e no Tailscale. Escolheu-o durante a configuração e pode alterá-lo com _Configuração > Rede > Nome de anfitrião_ no menu do Omarchy, ou `omarchy setup hostname workshop` num terminal.

Um nome pode utilizar letras, números e hífenes, até 63 caracteres, e não pode começar nem terminar com um hífen.

## A firewall

A firewall está ativada por predefinição e bloqueia todo o tráfego de entrada, com uma exceção: a porta 53317, para que a partilha de ficheiros do LocalSend (ver [GUIs](20-guis.md)) funcione logo de início.

O SSH, para iniciar sessão remotamente nesta máquina, está desativado até o ativar com _Configuração > Segurança > SSH > Permitir Inícios de Sessão SSH_, o que inicia o serviço, abre a porta 22 com limitação de ritmo contra força bruta e autoriza uma chave. O Docker também está restringido, para que os contentores não se possam expor acidentalmente ao mundo. Consulte [segurança](49-security.md#the-firewall) para conhecer a história completa.

## Tailscale

O [Tailscale](https://tailscale.com/) é uma VPN em malha que torna simples e seguro alcançar todos os seus computadores e servidores através da internet. Instale-o com _Instalar > Serviço > Tailscale_.

Isso dá-lhe um painel Tailscale na barra superior, que liga e desliga a sua tailnet (o nome que o Tailscale dá à sua rede privada de máquinas), muda de conta e escolhe um nó de saída. As suas próprias máquinas e as regiões Mullvad aparecem ambas nessa lista.

O painel também permite navegar pelas suas máquinas, e é aí que vive o Taildrop, o envio de ficheiros do Tailscale:

| Tecla | Na máquina selecionada |
| --- | --- |
| `s` | Enviar-lhe ficheiros |
| `c` | Copiar o seu IP |
| `n` | Copiar o seu nome |
| `d` | Copiar o seu nome DNS completo |

O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Os ficheiros que lhe forem enviados vão automaticamente para `~/Downloads`, e a notificação que anuncia uma chegada espera até clicar nela para a abrir ou a dispensar, pelo que um ficheiro que apareça enquanto está ausente continua lá quando voltar.

A instalação também adiciona uma aplicação web para a consola de administração do Tailscale.

### Alcançar outra tailnet

O Tailscale está numa só tailnet de cada vez, pelo que alcançar máquinas do trabalho a partir da sua tailnet doméstica implica andar a mudar de uma para a outra. Uma ponte poupa-lhe isso. Escolha a outra ligação no painel Tailscale e prima `b` (ou o respetivo botão de ponte), inicie sessão nela no navegador, e as suas máquinas respondem por ssh em `<machine>.<tailnet>.local` enquanto o Tailscale fica onde está:

```
ssh server.example.com.local
```

Isso abrange tudo o que passa por ssh, como git, rsync, scp e terminais remotos. Os remotos Git como `https://server.example.com/app.git` também funcionam, na porta padrão. Os respetivos sites abrem no Chromium, no Chrome e no Brave pelos seus próprios nomes, como `https://server.example.com` ou o nome `ts.net` da máquina, assim que o navegador reiniciar depois da criação da ponte, algo que o Omarchy se oferece para fazer por si. Enquanto a ponte estiver em baixo, esses sites ligam-se diretamente, pelo que continuam a abrir quando o próprio Tailscale está nessa tailnet. A ponte aparece na outra tailnet como uma máquina própria, com o nome desta acrescido de `-bridge` no fim, e volta a arrancar em cada início de sessão até premir `b` mais uma vez. Isso termina a sessão dela, o que a deixa na lista de máquinas da outra tailnet como offline até alguém a remover na consola de administração. As suas máquinas também aparecem em Máquinas no painel, pelo nome pelo qual o ssh as alcança, e o Taildrop funciona com os seus próprios dispositivos lá nos dois sentidos: envie-lhes ficheiros a partir do painel, e o que eles enviarem para a ponte vai para `~/Downloads` como qualquer outro. O equivalente no terminal é `omarchy tailscale bridge add|remove|list`.

## Outras VPNs

O Tailscale e a NordVPN têm instaladores em _Instalar > Serviço_ (ver [aplicações e serviços comerciais](22-commercial-apps-services.md)). Para uma VPN que o seu empregador ou fornecedor lhe entregue como ficheiro de configuração, utiliza o NetworkManager diretamente a partir do terminal. O painel de rede não lista ligações VPN, pelo que ativá-las e desativá-las também acontece lá.

**WireGuard** não precisa de nada instalado. Com o ficheiro `.conf` que lhe foi dado:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A ligação recebe o nome do ficheiro. O NetworkManager ativa a ligação automática para o túnel importado. Para uma ligação que queira iniciar manualmente, execute `nmcli connection modify work connection.autoconnect no`. Mantenha privado o ficheiro de configuração original porque contém a sua chave privada.

**OpenVPN** precisa primeiro do plugin do NetworkManager, que não está pré-instalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pede o nome de utilizador e a palavra-passe se a VPN os quiser. O `nmtui` também pode ativar ou desativar qualquer um dos dois tipos, em _Ativar uma ligação_.

## Quando deixa de funcionar

Antes de reiniciar, tente reiniciar a peça problemática sozinha: _Atualizar > Hardware > Wi-Fi_ no menu do Omarchy. Consulte [resolução de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para verificar se o hardware Wi-Fi e Bluetooth está a funcionar, execute `omarchy rollcall`. Consulte [está todo o meu hardware a funcionar?](50-troubleshooting.md#is-all-my-hardware-working).
