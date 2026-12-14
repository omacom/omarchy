# VM do Windows

Quando há um programa do Windows de que precisa mesmo, como o Microsoft Office, pode executar o Windows 11 numa máquina virtual (VM) diretamente no seu ambiente de trabalho Omarchy. Destina-se a aplicações normais: não há GPU passthrough, por isso não é adequada para jogos nem para edição de vídeo. Está disponível em máquinas x86_64 e aarch64 (instalação do Windows 11 on Arm em aarch64, incluindo Macs com Apple Silicon a executar o Omarchy).

## Instalação

Antes de começar, verifique duas coisas:

- **Virtualização.** A sua máquina precisa de KVM, a virtualização integrada no Linux, que a maioria das máquinas suporta. Em x86_64, está por vezes desativada na BIOS; em aarch64, o Linux tem de arrancar com acesso ao modo de hipervisor (EL2). O instalador avisa-o se o KVM não estiver disponível.
- **Espaço em disco.** Precisa do espaço que atribuir ao Windows, mais cerca de 10GB para a própria imagem.

Depois:

1. Escolha _Install > Windows_ no menu do Omarchy (`Super + Space`).
2. Indique quanta RAM, quantos núcleos de CPU e quanto espaço em disco quer atribuir (64GB ou mais é o mínimo sensato).
3. Escolha um nome de utilizador e uma palavra-passe do Windows. Deixe-os em branco e fica com `docker` / `admin`.
4. Aguarde a transferência. 10-15 minutos é o normal, e pode acompanhar o progresso no browser em `http://127.0.0.1:8006`. O browser pede o mesmo nome de utilizador e a mesma palavra-passe antes de abrir a consola.

![Um ambiente de trabalho Windows com o Outlook aberto, a ser executado numa janela no Omarchy](images/windows-vm.webp)

## Utilização

Depois de instalada, inicie _Windows_ a partir do menu do Omarchy (`Super + Space`). Isso inicia a VM, se ainda não estiver a ser executada, e liga-o a ela em ecrã inteiro através de RDP, o protocolo de ambiente de trabalho remoto do próprio Windows. Aguarde 15-30 segundos num arranque a frio.

A sessão inclui som, o seu microfone e uma área de transferência partilhada, por isso copiar texto entre o Linux e o Windows funciona sem mais nem menos. A resolução acompanha a sua janela e o Omarchy transmite a escala do seu ecrã, por isso não fica tudo desfocado num ecrã HiDPI.

Quando fecha a janela, a VM desliga-se automaticamente. Se preferir deixá-la a funcionar, por exemplo se tiver alguma coisa a trabalhar lá dentro, inicie-a antes com `omarchy windows vm launch --keep-alive`.

Os restantes controlos estão no mesmo comando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Partilha de ficheiros

O diretório `~/Windows`, na sua pasta pessoal, é partilhado automaticamente com a VM. Coloque lá os ficheiros se quiser que fiquem acessíveis ao Windows. O disco virtual da própria VM está em `~/.windows`.

O Windows não consegue aceder a mais nada no seu sistema de ficheiros, por isso está protegido contra qualquer coisa desagradável do lado do Windows. Nada na sua rede consegue aceder ao Windows também: as portas dele só respondem em localhost, e a consola web na porta 8006 pede o nome de utilizador e a palavra-passe do Windows, por isso outra conta local não consegue controlar a VM.

Ambas as pastas podem ser symlinks para diretórios que lhe pertencem, o que é útil quando quer o disco virtual numa unidade maior. O instalador mede o espaço livre no sistema de ficheiros que contém efetivamente `~/.windows`. Mantenha as duas como diretórios separados e não coloque uma dentro da outra: a remoção esvazia o diretório do disco e mantém o partilhado, e o Omarchy recusa-se a remover seja o que for se não conseguir distinguir as duas.

## Licenciamento

A versão instalada é o Windows 11 Pro, não ativado. Vai precisar da sua própria chave de licença para utilizar as funcionalidades restringidas.

Se este computador vinha com o Windows, a chave OEM continua no firmware mesmo depois de instalar o Omarchy. Imprima-a com `omarchy windows key`. Essa chave está associada a esta máquina. Ativa o Windows reinstalado neste hardware, mas normalmente não ativa a VM.

## Alterar ou remover

Para alterar a atribuição de recursos mais tarde, execute `omarchy windows vm install` num terminal, o que reescreve a configuração da VM a partir das suas respostas.

O ficheiro Docker Compose da VM está em `/var/lib/omarchy/windows/docker-compose.yml` e pertence ao root, por isso um processo executado como o seu utilizador não o pode reescrever. Se precisar de o editar manualmente (por exemplo, para montar um dispositivo USB), edite-o com `sudo` e veja todas as opções no [projeto Dockur Windows](https://github.com/dockur/windows).

Para se livrar de tudo, utilize _Remove > Windows_ no menu do Omarchy. Isso apaga o disco da VM em `~/.windows` e tudo o que está instalado dentro do Windows, por isso copie primeiro para fora da VM tudo o que precisar. A sua pasta partilhada `~/Windows` fica intacta.
