# Rede

Para conectar ao Wi-Fi, clique no ícone de rede na [barra superior](09-the-top-bar.md) ou pressione `Super + Ctrl + N`. Esse painel procura redes Wi-Fi, mostra a intensidade do sinal e conecta. A Ethernet não precisa de nada: é só conectar o cabo que funciona.

Se você preferir ficar no terminal, o `nmtui` oferece os mesmos controles, e também há um grupo de comandos `omarchy network`, descrito [abaixo](#networking-from-the-terminal). Por trás de tudo está o NetworkManager, o serviço de rede padrão do Linux.

## Fazendo login em Wi-Fi de hotel e aeroporto

Hotéis, aeroportos e cafeterias muitas vezes permitem que você entre no Wi-Fi deles, mas bloqueiam a internet até você fazer login ou aceitar os termos deles em uma página web. O Omarchy percebe quando uma rede faz isso.

1. Conecte-se à rede normalmente a partir do painel de rede (`Super + Ctrl + N`).
2. A rede é marcada como _Login necessário_, e o painel mostra um botão _Entrar na rede_. Clique nele.
3. A página de login da rede abre em uma pequena janela flutuante. Faça login ou aceite os termos.
4. A janela se fecha sozinha assim que você estiver online.

Se você usa um exit node do [Tailscale](#tailscale), o Omarchy o pausa enquanto você faz login, já que a página de login não pode ser acessada através do túnel, e reativa o mesmo exit node assim que você estiver online. Uma notificação avisa quando ele faz as duas coisas.

Se o painel disser _Acesso limitado à internet_ em vez disso, a rede não tem uma página de login para oferecer. Ela está conectada, mas a internet por trás dela não está respondendo.

## Compartilhando seu Wi-Fi

Em vez de ler uma senha longa em voz alta, execute _Configuração > Rede > Código QR_ no menu do Omarchy (`Super + Space`) enquanto estiver no Wi-Fi. Isso coloca um código QR na tela que qualquer câmera de celular pode escanear para entrar. É uma daquelas coisas que você vai usar mais do que imagina depois que souber que ela está lá.

Se você realmente precisar da senha em si, `omarchy network password <interface>` a imprime.

## Wi-Fi do trabalho e da universidade

Para eduroam ou Wi-Fi do trabalho, siga as instruções de configuração para Linux da sua instituição. Use o perfil de conexão que ela fornece ou configure no NetworkManager o método de autenticação, o certificado confiável e o nome do servidor que ela especificar.

O painel de rede do Omarchy e seu comando de Wi-Fi podem criar um perfil PEAP/MSCHAPv2 a partir de um nome de usuário e uma senha. Ambos deixam as configurações de certificado do servidor em branco, então seu computador não pode verificar se a rede pertence à sua instituição.

## Redes ocultas

Uma rede que não divulga seu nome não estará na lista, então você entra nela pelo nome a partir do terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se for solicitado, digite a senha do Wi-Fi. O NetworkManager salva a conexão para a próxima vez.

## Um IP estático na Ethernet

A Ethernet obtém seu endereço automaticamente. Se você precisar de um endereço fixo, digamos para um servidor ou uma rede sem DHCP, defina-o a partir do terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restaura o endereçamento automático, e `omarchy network ethernet status` mostra a velocidade do link e o endereço atual. Se você definir o DNS com `--dns`, o perfil com fio mantém essa configuração. Para restaurar o DNS automático em todo o sistema, escolha _Configuração > Rede > DNS > DHCP_.

## Rede a partir do terminal

Tudo o que o painel de rede faz tem um comando, que também é o que o seu agente usa:

| Command | What it does |
| --- | --- |
| `omarchy network wifi status` | Rádio, conexão, sinal, banda e IP |
| `omarchy network wifi list --rescan` | Redes próximas (`--known` para as salvas) |
| `omarchy network wifi connect <ssid>` | Entrar em uma rede |
| `omarchy network wifi disconnect` | Sair da rede atual |
| `omarchy network wifi forget <ssid>` | Excluir uma rede salva |
| `omarchy network wifi on`, `off`, `toggle` | O rádio Wi-Fi |
| `omarchy network ethernet status` | Interfaces com fio, velocidade do link e IP |
| `omarchy network ethernet static`, `dhcp` | Endereço fixo ou automático |

Adicione `--json` à maioria deles para obter uma saída que um script pode ler.

## DNS

O Omarchy usa qualquer DNS que sua rede fornecer via DHCP. Você pode substituir isso para a máquina inteira em _Configuração > Rede > DNS_, onde Cloudflare e Google estão a um clique de distância. Escolha _Personalizado_ para digitar seus próprios servidores.

A partir do terminal, `omarchy dns` imprime o provedor atual e `omarchy dns Cloudflare` define um.

## Fixando a banda do Wi-Fi

Se o seu roteador coloca 2.4GHz, 5GHz e 6GHz no mesmo nome de rede, seu laptop às vezes vai se agarrar à banda lenta. `omarchy network band` mostra em qual banda você está, e `omarchy network band 5` a fixa. Use `auto` para deixar que ele escolha novamente.

Isso fixa a banda em vez de um ponto de acesso específico, então você continua alternando entre APs normalmente.

## Quão rápido é?

_Acionamento > Teste de velocidade > Rede_ mede sua velocidade real de download e upload com um par de mostradores. A partir do terminal, é `omarchy network speedtest down` ou `up`. Ele mede em relação ao próprio serviço do Omarchy e conta apenas suas próprias transferências de teste, então outros downloads em execução ao mesmo tempo podem deixar o resultado mais lento, mas não são somados a ele. (Há um teste de velocidade de disco logo ao lado dele nesse menu, se você estiver avaliando o outro gargalo.)

## Renomeando seu computador

O nome do seu computador é o que outras máquinas veem na rede e no Tailscale. Você o escolheu durante a configuração, e o altera com _Configuração > Rede > Hostname_ no menu do Omarchy, ou com `omarchy setup hostname workshop` em um terminal.

Um nome pode usar letras, números e hífens, com até 63 caracteres, e não pode começar ou terminar com um hífen.

## O firewall

O firewall fica ativado por padrão e bloqueia todo o tráfego de entrada, com uma exceção: a porta 53317, para que o compartilhamento de arquivos do LocalSend (veja [GUIs](20-guis.md)) funcione de imediato.

O SSH, para fazer login nesta máquina remotamente, fica desativado até você ativá-lo com _Configuração > Segurança > SSH > Permitir logins_, o que inicia o serviço, abre a porta 22 com limitação de taxa contra força bruta e autoriza uma chave. O Docker também é restringido, para que os contêineres não possam se expor acidentalmente ao mundo. Veja [segurança](49-security.md#the-firewall) para conhecer a história completa.

## Tailscale

O [Tailscale](https://tailscale.com/) é uma VPN em malha que torna simples e seguro acessar todos os seus computadores e servidores pela internet. Instale-o com _Instalar > Serviço > Tailscale_.

Isso lhe dá um painel do Tailscale na barra superior, que conecta e desconecta sua tailnet (o nome que o Tailscale dá à sua rede privada de máquinas), troca de conta e escolhe um exit node. Suas próprias máquinas e as regiões do Mullvad aparecem nessa lista.

O painel também navega pelas suas máquinas, e é lá que fica o Taildrop, o envio de arquivos do Tailscale:

| Key | On the selected machine |
| --- | --- |
| `s` | Enviar arquivos para ela |
| `c` | Copiar o IP dela |
| `n` | Copiar o nome dela |
| `d` | Copiar o nome DNS completo dela |

O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Os arquivos enviados para você vão parar em `~/Downloads` automaticamente, e a notificação que anuncia uma chegada espera até você clicar nela para abrir ou dispensá-la, então um arquivo que aparece enquanto você está ausente ainda estará lá quando você voltar.

Instalá-lo também adiciona um aplicativo web para o console de administração do Tailscale.

### Acessando outra tailnet

O Tailscale fica em uma tailnet por vez, então acessar máquinas do trabalho a partir da sua tailnet doméstica significa ficar alternando entre uma e outra. Uma ponte evita isso. Escolha a outra conexão no painel do Tailscale e pressione `b` (ou o botão de ponte dela), faça login nela no navegador, e as máquinas dela respondem via ssh em `<machine>.<tailnet>.local` enquanto o Tailscale permanece onde está:

```
ssh server.example.com.local
```

Isso cobre tudo o que passa por ssh, como git, rsync, scp e terminais remotos. Remotos Git como `https://server.example.com/app.git` também funcionam, na porta padrão. Os sites dela abrem no Chromium, Chrome e Brave pelos seus próprios nomes, como `https://server.example.com` ou o nome `ts.net` da máquina, assim que o navegador reiniciar após a criação da ponte, o que o Omarchy se oferece para fazer por você. Enquanto a ponte estiver inativa, esses sites se conectam diretamente, então eles ainda abrem quando o próprio Tailscale está nessa tailnet. A ponte aparece na outra tailnet como uma máquina própria, nomeada a partir desta com `-bridge` no final, e ela inicia novamente a cada login até você pressionar `b` mais uma vez. Isso a desconecta, o que a deixa na lista de máquinas da outra tailnet como offline até alguém removê-la no console de administração. As máquinas dela também aparecem em Máquinas no painel, pelo nome com que o ssh as alcança, e o Taildrop funciona com seus próprios dispositivos lá nos dois sentidos: envie arquivos para eles a partir do painel, e o que eles enviarem para a ponte vai parar em `~/Downloads` como qualquer outro. O equivalente no terminal é `omarchy tailscale bridge add|remove|list`.

## Outras VPNs

Tailscale e NordVPN têm instaladores em _Instalar > Serviço_ (veja [aplicativos e serviços comerciais](22-commercial-apps-services.md)). Para uma VPN que seu empregador ou provedor lhe entrega como um arquivo de configuração, você usa o NetworkManager diretamente a partir do terminal. O painel de rede não lista conexões VPN, então ativá-las e desativá-las também acontece lá.

O **WireGuard** não precisa de nada instalado. Com o arquivo `.conf` que você recebeu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A conexão recebe o nome do arquivo. O NetworkManager ativa a conexão automática para o túnel importado. Para uma conexão que você quer iniciar manualmente, execute `nmcli connection modify work connection.autoconnect no`. Mantenha o arquivo de configuração original privado porque ele contém sua chave privada.

O **OpenVPN** precisa primeiro do plugin do NetworkManager, que não vem pré-instalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` solicita o nome de usuário e a senha se a VPN os exigir. O `nmtui` também pode ativar e desativar qualquer um dos dois tipos, em _Ativar uma conexão_.

## Quando parar de funcionar

Antes de reiniciar, tente reiniciar apenas a parte problemática: _Atualização > Hardware > Wi-Fi_ no menu do Omarchy. Veja [solução de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para verificar se o hardware de Wi-Fi e Bluetooth está funcionando, execute `omarchy rollcall`. Veja [todo o meu hardware está funcionando?](50-troubleshooting.md#is-all-my-hardware-working).
