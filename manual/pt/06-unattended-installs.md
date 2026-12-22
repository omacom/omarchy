# Instalações não assistidas

Este capítulo é para quem instala o Omarchy em muitas máquinas ou máquinas virtuais (VMs) e não quer responder às perguntas do instalador de cada vez. Se está a instalar o seu próprio computador, pode saltá-lo.

A ISO do Omarchy pode instalar-se sem ninguém ao teclado. Dá-lhe as respostas sob a forma de alguns ficheiros numa segunda unidade pequena. Se o instalador encontrar uma segunda unidade com a etiqueta `cidata` com esses ficheiros, copia-os, salta por completo o assistente de configuração e reinicia por si só para o sistema já pronto. Não há nenhuma compilação especial da ISO nem nenhuma entrada extra no menu de arranque: sem essa unidade ligada, nada muda e obtém o assistente normal.

Isto torna o Omarchy excelente como imagem base para ambientes de desenvolvimento descartáveis: crie uma VM no Proxmox ou com o Packer, arranque-a, escreva a palavra-passe do disco quando ela reiniciar, entre por SSH. A etiqueta `cidata` não é uma invenção do Omarchy. É a que o cloud-init, a ferramenta padrão para configurar máquinas na nuvem, usa para as suas unidades `NoCloud`, por isso todas as ferramentas de virtualização comuns já sabem como ligar uma unidade dessas.

## Os ficheiros de configuração

Os ficheiros são exatamente o que o próprio assistente do instalador escreve, por isso a forma mais fácil de obter um conjunto inicial é fazer uma instalação interativa (numa VM, por exemplo) e copiar o que ele escreveu para `/root`:

| Ficheiro | Obrigatório | Finalidade |
|------|----------|---------|
| `user_configuration.json` | Sim | Disco, nome do anfitrião, fuso horário, teclado |
| `user_credentials.json` | Sim | Nome de utilizador e hash da palavra-passe, e a palavra-passe de encriptação do disco |
| `authorized_keys` | Não | Chaves públicas SSH, uma por linha |
| `tailscale_authkey` | Não | Chave de autenticação do Tailscale para aderir à sua tailnet (a sua rede privada Tailscale) no primeiro arranque |

Alguns detalhes sobre como preenchê-los:

- Gere o hash da palavra-passe para `user_credentials.json` com `openssl passwd -6 "yourpassword"`.
- A palavra-passe de encriptação do disco vai no nível superior de `user_credentials.json` como `encryption_password`. É aí que o instalador a lê, não no bloco `disk_encryption` em `user_configuration.json`. Sem ela, a menos que o aprovisionamento seja adiado, a instalação para antes de tocar num disco.
- O nome e o e-mail para os commits do git não fazem parte da instalação. Defina-os quando a máquina estiver a funcionar, por SSH, por exemplo, com `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Como contém a palavra-passe do disco, trate a unidade cidata como o segredo que ela é.

### Instalar ainda sem proprietário

Também pode colocar um ficheiro vazio chamado `defer-provisioning` em vez de `user_credentials.json`. Isso executa a mesma [instalação de preparação para outro proprietário](02-getting-started.md) que pode ativar interativamente: a máquina instala-se sem dados pessoais, e quem a arrancar primeiro escolhe o seu teclado e cria o seu utilizador. É o modo para equipamentos de criação de imagens, em que a unidade não deve transportar credenciais de ninguém.

## Acesso SSH

Quando `authorized_keys` está presente, a instalação configura as chaves como `~/.ssh/authorized_keys` do utilizador, ativa o `sshd` (o serviço que aceita inícios de sessão SSH) e abre a firewall para ele. Uma instalação normal do Omarchy vem com esse serviço desativado e a porta fechada, por isso uma máquina não assistida ficaria de outra forma inalcançável. A instalação só adiciona as suas chaves. Não afrouxa nenhuma das outras definições de autenticação do daemon SSH.

Quando `tailscale_authkey` está presente, a máquina adere em vez disso à sua tailnet no primeiro arranque: o Tailscale é instalado a partir dos pacotes incluídos na ISO, a firewall permite a interface da tailnet e uma tarefa em segundo plano executa a adesão assim que a máquina tiver realmente rede, e volta a tentar até conseguir. Use uma chave reutilizável e pré-autorizada para que uma imagem de unidade possa servir muitas máquinas.

## Criar a unidade cidata

Qualquer sistema de ficheiros com a etiqueta certa funciona. Uma ISO minúscula é a forma fácil:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Depois ligue-a à VM juntamente com a ISO do Omarchy. Aqui está um exemplo completo para Proxmox:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

A ordem de arranque lista o disco primeiro de propósito: o disco vazio passa para a ISO no primeiro arranque, e o sistema instalado arranca a partir do disco daí em diante.

## A palavra-passe do disco no arranque

Todas as instalações são encriptadas, por isso as instalações não assistidas não são totalmente não assistidas: alguém continua a ter de escrever a palavra-passe do disco em cada arranque.

- Uma máquina que tem de arrancar sem ninguém presente pode ativar o [início de sessão sem palavra-passe](49-security.md#passwordless-login) depois do primeiro arranque.
- Com `defer-provisioning`, o primeiro arranque desbloqueia-se a si próprio para a configuração, e a palavra-passe escolhida aí desbloqueia a unidade daí em diante.
