# Instalações não assistidas

A ISO do Omarchy pode se instalar sozinha, sem ninguém no teclado. Se o instalador encontra um segundo disco rotulado `cidata` contendo seus arquivos de configuração, ele os copia, ignora completamente o assistente de configuração e reinicia sozinho no sistema pronto. Nenhuma compilação especial da ISO, nenhuma entrada extra no menu de inicialização — sem esse disco conectado, nada muda e você tem o assistente normal.

Isso faz do Omarchy uma ótima imagem base para ambientes de desenvolvimento descartáveis: crie uma VM no Proxmox ou com o Packer, inicialize-a, digite a senha do disco quando ela reiniciar, acesse via SSH. `cidata` é o rótulo `NoCloud` do cloud-init, então todas as ferramentas de virtualização comuns já sabem como conectar um disco assim.

## Os arquivos de configuração

Os arquivos são exatamente os que o próprio assistente do instalador grava, então a forma mais fácil de obter um conjunto inicial é executar uma instalação interativa (em uma VM, por exemplo) e copiar o que ele gravou em `/root`:

| Arquivo | Obrigatório | Finalidade |
|------|----------|---------|
| `user_configuration.json` | Sim | Disco, nome do host, fuso horário, teclado |
| `user_credentials.json` | Sim | Nome de usuário e hash da senha, e a frase-senha do LUKS |
| `authorized_keys` | Não | Chaves públicas SSH, uma por linha |
| `tailscale_authkey` | Não | Chave de autenticação do Tailscale para ingressar na sua tailnet na primeira inicialização |

Gere o hash da senha para `user_credentials.json` com `openssl passwd -6 "yourpassword"`.

O nome e o e-mail para commits do git não fazem parte da instalação. Defina-os quando a máquina estiver ativa, via SSH por exemplo, com `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Você também pode colocar um arquivo vazio chamado `defer-provisioning` no lugar de `user_credentials.json`. Isso executa a mesma [instalação preparada para outro dono](02-getting-started.md) que você pode acionar interativamente: a máquina instala sem nenhum dado pessoal, e quem a inicializar primeiro escolhe o próprio teclado e cria o próprio usuário. Esse é o modo para estações de clonagem, em que o disco não deve carregar as credenciais de ninguém.

## Acesso SSH

Quando `authorized_keys` está presente, a instalação configura as chaves como `~/.ssh/authorized_keys` do usuário, ativa o `sshd` e abre o firewall para ele. (Uma instalação padrão do Omarchy vem com o openssh com o serviço desativado e a porta fechada, então uma máquina não assistida ficaria, de outra forma, inacessível.) A instalação só adiciona as suas chaves — ela não afrouxa nenhuma das outras configurações de autenticação do daemon SSH.

Quando `tailscale_authkey` está presente, a máquina ingressa na sua tailnet na primeira inicialização: o Tailscale é instalado a partir dos pacotes incluídos na ISO, o firewall permite a interface da tailnet e um processo em segundo plano executa o ingresso assim que a máquina realmente tiver rede, tentando de novo até conseguir. Use uma chave reutilizável e pré-autorizada para que uma imagem de disco possa servir muitas máquinas.

## Construindo o disco cidata

Qualquer sistema de arquivos com o rótulo certo funciona. Uma ISO minúscula é a forma fácil:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Depois conecte-a à VM junto com a ISO do Omarchy. Aqui está um exemplo completo no Proxmox:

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

A ordem de inicialização lista o disco primeiro de propósito: o disco vazio passa para a ISO na primeira inicialização, e o sistema instalado inicializa a partir do disco para sempre depois disso.

## Duas ressalvas

Toda instalação é criptografada, então instalações não assistidas não são totalmente não assistidas — alguém ainda precisa digitar a frase-senha do LUKS em cada inicialização. Uma máquina que precisa inicializar sem ninguém presente pode ativar o [Login sem senha](48-security.md#passwordless-login) após a primeira inicialização. Com `defer-provisioning`, a primeira inicialização se desbloqueia sozinha para a configuração, e a senha escolhida ali desbloqueia o disco dali em diante.

A frase-senha fica no nível superior de `user_credentials.json` como `encryption_password` — o archinstall a lê ali, e não no bloco `disk_encryption` em `user_configuration.json` — então trate o disco cidata como o segredo que ele é. Sem a frase-senha, a menos que o provisionamento seja adiado, a instalação para antes de tocar em qualquer disco.
