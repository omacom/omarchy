# Windows VM

Quando há um programa do Windows de que precisa mesmo, como o Microsoft Office, pode executar o Windows 11 numa máquina virtual (VM) diretamente no seu ambiente de trabalho Omarchy. Destina-se a aplicações normais: não há GPU passthrough, por isso não é adequado para jogos ou edição de vídeo. Só está disponível em máquinas x86_64.

## Instalação

Antes de começar, verifique duas coisas:

- **Virtualização.** A sua máquina precisa do KVM, a virtualização integrada no Linux, que a maioria das máquinas suporta. Por vezes está desligada na BIOS, e o instalador avisa-o se for esse o caso.
- **Espaço em disco.** Precisa do espaço que atribuir ao Windows, mais cerca de 10GB para a própria imagem.

Depois:

1. Escolha _Instalar > Windows_ no menu do Omarchy (`Super + Space`).
2. Responda quanta RAM, quantos núcleos de CPU e quanto espaço em disco quer atribuir (64GB ou mais é o mínimo sensato).
3. Escolha um nome de utilizador e uma palavra-passe do Windows. Deixe-os em branco e fica com `docker` / `admin`.
4. Aguarde a transferência. 10-15 minutos é o normal, e pode acompanhar o progresso no navegador em `http://127.0.0.1:8006`. O navegador pede o mesmo nome de utilizador e palavra-passe antes de abrir a consola.

![Um ambiente de trabalho Windows com o Outlook aberto, a correr numa janela no Omarchy](images/windows-vm.webp)

## Utilização

Depois de instalado, inicie o _Windows_ a partir do menu do Omarchy (`Super + Space`). Isso inicia a VM, se ainda não estiver a correr, e liga-o a ela em ecrã inteiro através de RDP, o protocolo de ambiente de trabalho remoto do próprio Windows. Aguarde 15-30 segundos num arranque a frio.

A sessão inclui som, o seu microfone e uma área de transferência partilhada, por isso copiar texto entre o Linux e o Windows funciona sem mais nada. A resolução acompanha a sua janela, e o Omarchy transmite a escala do seu ecrã, por isso não fica uma confusão desfocada num ecrã HiDPI.

Quando fecha a janela, a VM desliga-se automaticamente. Se preferir deixá-la a correr, digamos que tem alguma coisa a trabalhar lá dentro, inicie-a com `omarchy windows vm launch --keep-alive`.

Os restantes controlos estão no mesmo comando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Partilha de ficheiros

O diretório `~/Windows` no seu diretório pessoal é partilhado automaticamente com a VM. Coloque lá ficheiros se quiser que fiquem acessíveis ao Windows. O disco virtual da própria VM vive em `~/.windows`.

O Windows não consegue aceder a mais nada no seu sistema de ficheiros, por isso está a salvo de qualquer coisa desagradável do lado do Windows. Também nada na sua rede consegue aceder ao Windows: as suas portas só respondem em localhost, e a consola web na porta 8006 pede o nome de utilizador e a palavra-passe do Windows, por isso outra conta local não consegue controlar a VM.

Ambas as pastas podem ser symlinks para diretórios seus, o que é útil quando quer o disco virtual numa unidade maior. O instalador mede o espaço livre no sistema de ficheiros que realmente contém `~/.windows`. Mantenha as duas como diretórios separados, e não coloque uma dentro da outra: a remoção esvazia o diretório do disco e mantém o partilhado, e o Omarchy recusa-se a remover seja o que for se não conseguir distinguir as duas.

## Licenciamento

A versão instalada é o Windows 11 Pro, não ativado. Vai precisar da sua própria chave de licença para utilizar as funcionalidades restritas.

Se este computador vinha com Windows, a chave OEM continua no firmware mesmo depois de instalar o Omarchy. Imprima-a com `omarchy windows key`. Essa chave está associada a esta máquina. Ativa o Windows reinstalado neste hardware, mas normalmente não ativa a VM.

## Alterar ou remover

Para alterar a atribuição de recursos mais tarde, execute `omarchy windows vm install` num terminal, o que reescreve a configuração da VM a partir das suas respostas.

O ficheiro Docker Compose da VM vive em `/var/lib/omarchy/windows/docker-compose.yml` e pertence ao root, por isso um processo a correr como o seu utilizador não o consegue reescrever. Se precisar de o editar manualmente (por exemplo, para montar um dispositivo USB), edite-o com `sudo` e veja todas as opções no [projeto Dockur Windows](https://github.com/dockur/windows).

Para se livrar de tudo, utilize _Remover > Windows_ no menu do Omarchy. Isso apaga o disco da VM em `~/.windows` e tudo o que está instalado dentro do Windows, por isso copie primeiro para fora da VM tudo o que precisar. A sua pasta partilhada `~/Windows` fica intacta.
