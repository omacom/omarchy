# Instalações não assistidas

Este capítulo é para quem instala o Omarchy em muitas máquinas ou máquinas virtuais (VMs) e não quer responder às perguntas do instalador toda vez. Se você está instalando no seu próprio computador, pode pular este capítulo.

A ISO do Omarchy consegue se instalar sem ninguém no teclado. Você entrega as respostas a ela como alguns arquivos em uma segunda unidade pequena. Se o instalador encontrar uma segunda unidade com o rótulo `cidata` contendo esses arquivos, ele os copia, pula totalmente o assistente de configuração e reinicia sozinho no sistema pronto. Não existe uma compilação especial da ISO nem uma entrada extra no menu de inicialização: sem essa unidade conectada, nada muda e você recebe o assistente normal.

Isso torna o Omarchy ótimo como imagem base para ambientes de desenvolvimento descartáveis: crie uma VM no Proxmox ou com o Packer, inicialize, digite a senha do disco quando ela reiniciar, acesse via SSH. O rótulo `cidata` não é invenção do Omarchy. É o que o cloud-init, a ferramenta padrão para configurar máquinas na nuvem, usa para suas unidades `NoCloud`, então todas as ferramentas de virtualização comuns já sabem como conectar uma unidade desse tipo.

## Os arquivos de configuração

Os arquivos são exatamente o que o próprio assistente do instalador grava, então a maneira mais fácil de obter um conjunto inicial é executar uma instalação interativa (em uma VM, por exemplo) e copiar o que ele gravou em `/root`:

| Arquivo | Obrigatório | Finalidade |
|------|----------|---------|
| `user_configuration.json` | Sim | Disco, hostname, fuso horário, teclado |
| `user_credentials.json` | Sim | Nome de usuário e hash da senha, e a senha de criptografia do disco |
| `authorized_keys` | Não | Chaves públicas SSH, uma por linha |
| `tailscale_authkey` | Não | Chave de autenticação do Tailscale para entrar no seu tailnet (sua rede privada do Tailscale) na primeira inicialização |

Alguns detalhes sobre como preenchê-los:

- Gere o hash da senha para o `user_credentials.json` com `openssl passwd -6 "yourpassword"`.
- A senha de criptografia do disco vai no nível superior do `user_credentials.json` como `encryption_password`. É de lá que o instalador a lê, não do bloco `disk_encryption` no `user_configuration.json`. Sem ela, a menos que o provisionamento seja adiado, a instalação para antes de tocar em qualquer disco.
- O nome e o e-mail para commits do git não fazem parte da instalação. Defina-os quando a máquina estiver funcionando, via SSH por exemplo, com `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Como ela contém a senha do disco, trate a unidade cidata como o segredo que ela é.

### Instalação ainda sem proprietário

Você também pode colocar um arquivo vazio chamado `defer-provisioning` no lugar do `user_credentials.json`. Isso executa a mesma [instalação de preparação para outro proprietário](02-getting-started.md) que você pode acionar interativamente: a máquina é instalada sem nenhum dado pessoal, e quem inicializar primeiro escolhe o teclado e cria seu usuário. Esse é o modo para equipamentos de criação de imagens, em que a unidade não deve carregar credenciais de ninguém.

## Acesso via SSH

Quando `authorized_keys` está presente, a instalação configura as chaves como o `~/.ssh/authorized_keys` do usuário, habilita o `sshd` (o serviço que aceita logins SSH) e abre o firewall para ele. Uma instalação padrão do Omarchy vem com esse serviço desabilitado e a porta fechada, então uma máquina não assistida ficaria inacessível de outra forma. A instalação só adiciona as suas chaves. Ela não afrouxa nenhuma das outras configurações de autenticação do daemon SSH.

Quando `tailscale_authkey` está presente, a máquina entra no seu tailnet na primeira inicialização: o Tailscale é instalado a partir dos pacotes incluídos na ISO, o firewall permite a interface do tailnet e um trabalho em segundo plano executa a entrada assim que a máquina realmente tiver rede, tentando de novo até conseguir. Use uma chave reutilizável e pré-autorizada para que uma imagem de unidade possa servir para muitas máquinas.

## Criando a unidade cidata

Qualquer sistema de arquivos com o rótulo certo funciona. Uma ISO minúscula é a maneira fácil:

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

A ordem de inicialização coloca o disco primeiro de propósito: o disco vazio passa adiante para a ISO na primeira inicialização, e o sistema instalado inicializa a partir do disco para sempre depois disso.

## A senha do disco na inicialização

Toda instalação é criptografada, então instalações não assistidas não são totalmente não assistidas: alguém ainda precisa digitar a senha do disco em toda inicialização.

- Uma máquina que precisa inicializar sem ninguém presente pode ativar o [Login sem senha](49-security.md#passwordless-login) depois da primeira inicialização.
- Com `defer-provisioning`, a primeira inicialização se desbloqueia sozinha para a configuração, e a senha escolhida ali desbloqueia a unidade dali em diante.
