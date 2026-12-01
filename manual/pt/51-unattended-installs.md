# Instalações não assistidas

A ISO do Omarchy pode instalar-se sem ninguém ao teclado. Se o instalador encontrar uma segunda unidade com a etiqueta `cidata` que contenha os respetivos ficheiros de configuração, copia-os, salta integralmente o assistente de configuração e reinicia sozinho para o sistema já pronto. Não é necessária nenhuma compilação especial da ISO, nenhum item adicional no menu de arranque — sem essa unidade ligada, nada muda e obtém o assistente normal.

Isto faz do Omarchy uma excelente imagem de base para ambientes de desenvolvimento descartáveis: crie uma VM no Proxmox ou com o Packer, arranque-a, escreva a palavra-passe do disco quando ela reiniciar, aceda por SSH. `cidata` é a etiqueta `NoCloud` do cloud-init, pelo que todas as ferramentas habituais de virtualização já sabem como ligar uma unidade dessas.

## Os ficheiros de configuração

Os ficheiros são exatamente os que o assistente do próprio instalador escreve, por isso a forma mais fácil de obter um conjunto inicial é executar uma instalação interativa (numa VM, por exemplo) e copiar o que ele escreveu para `/root`:

| Ficheiro | Obrigatório | Finalidade |
|------|----------|---------|
| `user_configuration.json` | Sim | Disco, nome de anfitrião, fuso horário, teclado |
| `user_credentials.json` | Sim | Nome de utilizador e hash da palavra-passe, e a frase-passe LUKS |
| `authorized_keys` | Não | Chaves públicas SSH, uma por linha |
| `tailscale_authkey` | Não | Chave de autenticação do Tailscale para aderir à sua tailnet no primeiro arranque |

Gere o hash da palavra-passe para `user_credentials.json` com `openssl passwd -6 "yourpassword"`.

O nome e o e-mail para commits do git não fazem parte da instalação. Defina-os quando a máquina estiver a funcionar, por SSH, por exemplo, com `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Também pode colocar um ficheiro vazio com o nome `defer-provisioning` no lugar de `user_credentials.json`. Isso executa a mesma [instalação preparar-para-outro-proprietário](02-getting-started.md) que pode ativar interativamente: a máquina é instalada sem dados pessoais, e quem a arrancar primeiro escolhe o seu teclado e cria o seu utilizador. É o modo para estações de criação de imagens, nas quais a unidade não deve conter credenciais de ninguém.

## Acesso SSH

Quando `authorized_keys` está presente, a instalação configura as chaves como o `~/.ssh/authorized_keys` do utilizador, ativa o `sshd` e abre a firewall para ele. (Uma instalação Omarchy standard inclui o openssh com o serviço desativado e a porta fechada, pelo que uma máquina sem supervisão ficaria, de outra forma, inacessível.) A instalação só adiciona as suas chaves — não relaxa nenhuma das outras definições de autenticação do daemon SSH.

Quando `tailscale_authkey` está presente, a máquina adere em vez disso à sua tailnet no primeiro arranque: o Tailscale é instalado a partir dos pacotes incluídos na ISO, a firewall permite a interface da tailnet e uma tarefa em segundo plano executa a adesão assim que a máquina tiver efetivamente rede, repetindo as tentativas até ter êxito. Utilize uma chave reutilizável e pré-autorizada para que uma única imagem de unidade possa servir muitas máquinas.

## Criar a unidade cidata

Qualquer sistema de ficheiros com a etiqueta certa funciona. Uma ISO pequena é a forma fácil:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Depois, ligue-a à VM juntamente com a ISO do Omarchy. Eis um exemplo completo para Proxmox:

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

A ordem de arranque coloca o disco em primeiro lugar de propósito: o disco vazio passa para a ISO no primeiro arranque, e o sistema instalado arranca a partir do disco daí em diante.

## Dois avisos

Todas as instalações são cifradas, por isso as instalações não assistidas não são totalmente não assistidas — alguém continua a ter de escrever a frase-passe LUKS em cada arranque. Uma máquina que tenha de arrancar sem ninguém presente pode ativar o [Início de sessão sem palavra-passe](48-security.md#passwordless-login) após o primeiro arranque. Com `defer-provisioning`, o primeiro arranque desbloqueia-se sozinho para a configuração, e a palavra-passe escolhida aí desbloqueia a unidade daí em diante.

A frase-passe fica no nível superior de `user_credentials.json` como `encryption_password` — o archinstall lê-a aí, e não a partir do bloco `disk_encryption` em `user_configuration.json` — por isso trate a unidade cidata como o segredo que ela é. Sem a frase-passe, a menos que o aprovisionamento seja diferido, a instalação para antes de tocar num disco.
