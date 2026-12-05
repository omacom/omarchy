# Rede

Para entrar no Wi-Fi, clique no ícone de rede na [barra superior](09-the-top-bar.md) ou pressione `Super + Ctrl + N`. Esse painel procura redes Wi-Fi, mostra a intensidade do sinal e conecta. Ethernet não precisa de nada: é só plugar e funciona.

Se você prefere ficar no terminal, `nmtui` oferece os mesmos controles, e também existe um grupo de comandos `omarchy network`, coberto [abaixo](#networking-from-the-terminal). Por trás de tudo está o NetworkManager, o serviço de rede padrão do Linux.

## Fazendo login no Wi-Fi de hotéis e aeroportos

Hotéis, aeroportos e cafeterias muitas vezes permitem que você entre no Wi-Fi deles, mas bloqueiam a internet até você fazer login ou aceitar os termos em uma página da web. O Omarchy percebe quando uma rede faz isso.

1. Conecte-se à rede como de costume pelo painel de rede (`Super + Ctrl + N`).
2. A rede é marcada como _É necessário fazer login_, e o painel mostra um botão _Entrar na rede_. Clique nele.
3. A página de login da rede abre em uma pequena janela flutuante. Faça login ou aceite os termos.
4. A janela fecha sozinha assim que você estiver online.

Se você usa um nó de saída do [Tailscale](#tailscale), o Omarchy pausa esse nó enquanto você faz login, já que a página de login não pode ser acessada pelo túnel, e reativa o mesmo nó de saída assim que você estiver online. Uma notificação avisa quando ele faz as duas coisas.

Se, em vez disso, o painel disser _Acesso limitado à internet_, a rede não tem nenhuma página de login para oferecer. Ela está conectada, mas a internet por trás dela não está respondendo.

## Compartilhando seu Wi-Fi

Em vez de ler uma senha longa em voz alta, execute _Configuração > Rede > QR Code_ no menu do Omarchy (`Super + Space`) enquanto estiver no Wi-Fi. Isso coloca um QR code na tela que qualquer câmera de celular pode escanear para entrar. É uma daquelas coisas que você vai usar mais do que imagina depois que descobre que ela existe.

Se você realmente precisa da senha em si, `omarchy network password <interface>` a imprime.

## Wi-Fi do trabalho e da universidade

Para o eduroam ou o Wi-Fi do trabalho, siga as instruções de configuração para Linux da sua instituição. Use o perfil de conexão fornecido por ela ou configure no NetworkManager o método de autenticação, o certificado confiável e o nome do servidor especificados por ela.

O painel de rede do Omarchy e seu comando de Wi-Fi podem criar um perfil PEAP/MSCHAPv2 a partir de um nome de usuário e uma senha. Ambos deixam as configurações de certificado do servidor em branco, então seu computador não consegue verificar se a rede pertence à sua instituição.

## Redes ocultas

Uma rede que não divulga seu nome não aparecerá na lista, então você entra nela pelo nome a partir do terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se for solicitado, digite a senha do Wi-Fi. O NetworkManager salva a conexão para a próxima vez.

## Um IP estático na Ethernet

A Ethernet obtém seu endereço automaticamente. Se você precisa de um endereço fixo, digamos para um servidor ou para uma rede sem DHCP, configure-o a partir do terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restaura o endereçamento automático, e `omarchy network ethernet status` mostra a velocidade do link e o endereço atual. Se você definir o DNS com `--dns`, o perfil com fio manterá essa configuração. Para restaurar o DNS automático em todo o sistema, escolha _Configuração > Rede > DNS > DHCP_.

## Rede a partir do terminal

Tudo o que o painel de rede faz tem um comando, que também é o que seu agent usa:

| Comando | O que faz |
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

O Omarchy usa o DNS que sua rede fornecer via DHCP. Você pode substituir isso para toda a máquina em _Configuração > Rede > DNS_, onde Cloudflare e Google estão a um clique de distância. Escolha _Personalizado_ para digitar seus próprios servidores.

A partir do terminal, `omarchy dns` imprime o provedor atual e `omarchy dns Cloudflare` define um.

## Fixando a banda do Wi-Fi

Se seu roteador coloca 2.4GHz, 5GHz e 6GHz no mesmo nome de rede, seu laptop às vezes vai se agarrar à banda lenta. `omarchy network band` mostra em qual banda você está, e `omarchy network band 5` a fixa. Use `auto` para deixar que ele escolha de novo.

Isso fixa a banda, e não um ponto de acesso específico, então você continua alternando entre APs normalmente.

## Qual é a velocidade?

_Acionar > Teste de velocidade > Teste de velocidade de rede_ mede sua velocidade real de upload e download com um par de mostradores. A partir do terminal, é `omarchy network speedtest down` ou `up`. Ele mede em relação ao próprio serviço do Omarchy e conta apenas suas próprias transferências de teste, então outros downloads em execução ao mesmo tempo podem deixar o resultado mais lento, mas não são somados a ele. (Há um teste de velocidade de disco logo ao lado nesse menu, se você estiver medindo o outro gargalo.)

## Renomeando seu computador

O nome do seu computador é o que outras máquinas veem na rede e no Tailscale. Você o escolheu durante a configuração, e o altera em _Configuração > Rede > Hostname_ no menu do Omarchy, ou com `omarchy setup hostname workshop` em um terminal.

Um nome pode usar letras, números e hífens, com até 63 caracteres, e não pode começar ou terminar com hífen.

## O firewall

O firewall vem ativado por padrão e bloqueia todo o tráfego de entrada, com uma exceção: a porta 53317, para que o compartilhamento de arquivos do LocalSend (veja [GUIs](20-guis.md)) funcione de imediato.

O SSH, para fazer login nesta máquina remotamente, fica desligado até você ativá-lo em _Configuração > Segurança > SSHD_, que inicia o serviço, abre a porta 22 com limitação de taxa contra força bruta e autoriza uma chave. O Docker também é restrito, para que contêineres não possam se expor acidentalmente para o mundo. Veja [segurança](49-security.md#the-firewall) para a história completa.

## Tailscale

[Tailscale](https://tailscale.com/) é uma VPN em malha que torna simples e seguro acessar todos os seus computadores e servidores pela internet. Instale-o em _Instalar > Serviço > Tailscale_.

Isso lhe dá um painel do Tailscale na barra superior, que conecta e desconecta seu tailnet (o nome que o Tailscale dá à sua rede privada de máquinas), alterna contas e escolhe um nó de saída. Suas próprias máquinas e as regiões do Mullvad aparecem nessa lista.

O painel também navega pelas suas máquinas, e é lá que fica o Taildrop, o envio de arquivos do Tailscale:

| Tecla | Na máquina selecionada |
| --- | --- |
| `s` | Enviar arquivos para ela |
| `c` | Copiar o IP dela |
| `n` | Copiar o nome dela |
| `d` | Copiar o nome DNS completo dela |

O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Arquivos enviados para você chegam em `~/Downloads` automaticamente, e a notificação que anuncia uma chegada espera até você clicar nela para abrir ou dispensá-la, então um arquivo que chega enquanto você está ausente ainda estará lá quando você voltar.

Instalá-lo também adiciona um aplicativo web para o console de administração do Tailscale.

## Outras VPNs

Tailscale e NordVPN têm instaladores em _Instalar > Serviço_ (veja [aplicativos e serviços comerciais](22-commercial-apps-services.md)). Para uma VPN que seu empregador ou provedor lhe entrega como um arquivo de configuração, você usa o NetworkManager diretamente a partir do terminal. O painel de rede não lista conexões VPN, então ligá-las e desligá-las também acontece lá.

**WireGuard** não precisa de nada instalado. Com o arquivo `.conf` que você recebeu:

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

`--ask` solicita o nome de usuário e a senha se a VPN os exigir. O `nmtui` também pode ligar e desligar qualquer um dos dois tipos, em _Ativar uma conexão_.

## Quando para de funcionar

Antes de reiniciar, tente reiniciar o componente problemático isoladamente: _Atualizar > Hardware > Wi-Fi_ no menu do Omarchy. Veja [solução de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para verificar se o hardware de Wi-Fi e Bluetooth está funcionando, execute `omarchy rollcall`. Veja [todo o meu hardware está funcionando?](50-troubleshooting.md#is-all-my-hardware-working).
