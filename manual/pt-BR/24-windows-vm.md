# Windows VM

Quando há um programa do Windows que você absolutamente precisa ter, como o Microsoft Office, você pode executar o Windows 11 em uma máquina virtual (VM) diretamente na sua área de trabalho Omarchy. Ela foi pensada para aplicativos comuns: não há GPU passthrough, então não serve para jogos nem edição de vídeo. Está disponível apenas em máquinas x86_64.

## Instalação

Antes de começar, verifique duas coisas:

- **Virtualização.** Sua máquina precisa do KVM, a virtualização integrada ao Linux, que a maioria das máquinas suporta. Às vezes ela está desligada na BIOS, e o instalador avisará se for esse o caso.
- **Espaço em disco.** Você precisa do tanto que der ao Windows, mais cerca de 10GB para a própria imagem.

Depois:

1. Escolha _Instalar > Windows_ no menu do Omarchy (`Super + Space`).
2. Responda quanta RAM, quantos núcleos de CPU e quanto espaço em disco entregar (64GB ou mais é o mínimo sensato).
3. Escolha um nome de usuário e uma senha do Windows. Deixe-os em branco e você fica com `docker` / `admin`.
4. Aguarde o download. 10-15 minutos é o normal, e você pode acompanhar o progresso no navegador em `http://127.0.0.1:8006`. O navegador pede o mesmo nome de usuário e senha antes de abrir o console.

![Uma área de trabalho do Windows com o Outlook aberto, executando em uma janela no Omarchy](images/windows-vm.webp)

## Como usar

Depois de instalada, inicie _Windows_ pelo menu do Omarchy (`Super + Space`). Isso inicia a VM, se ela ainda não estiver em execução, e conecta você a ela em tela cheia via RDP, o protocolo de área de trabalho remota do próprio Windows. Dê a ela 15-30 segundos em uma inicialização a frio.

A sessão transmite som, seu microfone e uma área de transferência compartilhada, então copiar texto entre Linux e Windows simplesmente funciona. A resolução acompanha sua janela, e o Omarchy repassa a escala da sua tela, então não vira uma bagunça borrada em uma tela HiDPI.

Quando você fecha a janela, a VM desliga automaticamente. Se preferir deixá-la em execução, digamos que você tenha algo trabalhando lá dentro, inicie-a com `omarchy windows vm launch --keep-alive`.

O restante dos controles fica no mesmo comando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Compartilhamento de arquivos

O diretório `~/Windows` na sua pasta pessoal é compartilhado automaticamente com a VM. Coloque arquivos ali se quiser que fiquem acessíveis ao Windows. O disco virtual da própria VM fica em `~/.windows`.

O Windows não consegue acessar mais nada no seu sistema de arquivos, então você está a salvo de qualquer coisa desagradável do lado do Windows. Nada na sua rede consegue acessar o Windows também: as portas dele só respondem em localhost, e o console web na porta 8006 pede o nome de usuário e a senha do Windows, então outra conta local não consegue controlar a VM.

Ambas as pastas podem ser symlinks para diretórios seus, o que é útil quando você quer o disco virtual em um disco maior. O instalador mede o espaço livre no sistema de arquivos que realmente contém `~/.windows`. Mantenha as duas como diretórios separados e não coloque uma dentro da outra: a remoção esvazia o diretório do disco e mantém o compartilhado, e o Omarchy se recusa a remover qualquer coisa se não conseguir distinguir as duas.

## Licenciamento

A versão instalada é o Windows 11 Pro, não ativado. Você precisará da sua própria chave de licença para usar os recursos restritos.

Se este computador veio com Windows, a chave OEM ainda está no firmware mesmo depois de instalar o Omarchy. Exiba-a com `omarchy windows key`. Essa chave está vinculada a esta máquina. Ela ativará o Windows reinstalado neste hardware, mas normalmente não ativará a VM.

## Alterando ou removendo

Para alterar a alocação de recursos depois, execute `omarchy windows vm install` em um terminal, o que reescreve a configuração da VM a partir das suas respostas.

O arquivo Docker Compose da VM fica em `/var/lib/omarchy/windows/docker-compose.yml` e pertence ao root, então um processo executando como você não consegue reescrevê-lo. Se precisar editá-lo manualmente (por exemplo, para montar um dispositivo USB), edite-o com `sudo` e veja todas as opções no [projeto Dockur Windows](https://github.com/dockur/windows).

Para se livrar de tudo, use _Remover > Windows_ no menu do Omarchy. Isso apaga o disco da VM em `~/.windows` e tudo o que foi instalado dentro do Windows, então copie antes para fora da VM qualquer coisa de que você precise. Sua pasta compartilhada `~/Windows` é deixada em paz.
