# Windows VM

Quando há um programa do Windows que você absolutamente precisa ter, como o Microsoft Office, você pode rodar o Windows 11 em uma máquina virtual (VM) direto na sua área de trabalho do Omarchy. Ela foi pensada para aplicativos comuns: não há GPU passthrough, então ela não é adequada para jogos nem para edição de vídeo. Ela está disponível em máquinas x86_64 e aarch64 (instalando o Windows 11 on Arm no aarch64, incluindo Macs com Apple Silicon rodando Omarchy).

## Instalação

Antes de começar, verifique duas coisas:

- **Virtualização.** Sua máquina precisa do KVM, a virtualização integrada ao Linux, que a maioria das máquinas suporta. No x86_64, ela às vezes vem desligada na BIOS; no aarch64, o Linux precisa inicializar com acesso ao modo hypervisor (EL2). O instalador vai avisar se o KVM não estiver disponível.
- **Espaço em disco.** Você precisa de quanto entregar ao Windows, mais cerca de 10GB para a própria imagem.

Depois:

1. Escolha _Install > Windows_ no menu do Omarchy (`Super + Space`).
2. Responda quanta RAM, quantos núcleos de CPU e quanto espaço em disco entregar (64GB ou mais é o mínimo sensato).
3. Escolha um nome de usuário e uma senha do Windows. Deixe esses campos em branco e você fica com `docker` / `admin`.
4. Aguarde o download. De 10 a 15 minutos é normal, e você pode acompanhar o progresso no navegador em `http://127.0.0.1:8006`. O navegador pede o mesmo nome de usuário e senha antes de abrir o console.

![Uma área de trabalho do Windows com o Outlook aberto, rodando em uma janela no Omarchy](images/windows-vm.webp)

## Como usar

Depois que estiver instalada, inicie _Windows_ no menu do Omarchy (`Super + Space`). Isso inicia a VM, se ela ainda não estiver rodando, e conecta você a ela em tela cheia via RDP, o protocolo de área de trabalho remota do próprio Windows. Dê de 15 a 30 segundos a ela em uma inicialização fria.

A sessão carrega o som, seu microfone e uma área de transferência compartilhada, então copiar texto entre o Linux e o Windows simplesmente funciona. A resolução acompanha sua janela, e o Omarchy repassa o dimensionamento da sua tela, então não fica uma bagunça borrada em uma tela HiDPI.

Quando você fecha a janela, a VM é desligada automaticamente. Se você preferir deixá-la rodando, digamos que tenha algo trabalhando lá dentro, inicie-a com `omarchy windows vm launch --keep-alive`.

O restante dos controles fica no mesmo comando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Compartilhamento de arquivos

O diretório `~/Windows` no seu diretório pessoal é compartilhado automaticamente com a VM. Coloque arquivos lá se quiser que eles fiquem acessíveis ao Windows. O disco virtual da própria VM fica em `~/.windows`.

O Windows não consegue acessar mais nada no seu sistema de arquivos, então você está a salvo de qualquer coisa desagradável do lado do Windows. Nada na sua rede consegue acessar o Windows também: as portas dele só respondem em localhost, e o console web na porta 8006 pede o nome de usuário e a senha do Windows, então outra conta local não pode controlar a VM.

Ambas as pastas podem ser symlinks para diretórios seus, o que é útil quando você quer o disco virtual em um disco maior. O instalador mede o espaço livre no sistema de arquivos que realmente guarda `~/.windows`. Mantenha as duas como diretórios separados, e não coloque uma dentro da outra: a remoção esvazia o diretório do disco e mantém o compartilhado, e o Omarchy se recusa a remover qualquer coisa se não conseguir distinguir as duas.

## Licenciamento

A versão instalada é o Windows 11 Pro, não ativado. Você vai precisar da sua própria chave de licença para usar os recursos bloqueados.

Se este computador veio com Windows, a chave OEM ainda está no firmware, mesmo depois de instalar o Omarchy. Mostre-a com `omarchy windows key`. Essa chave está vinculada a esta máquina. Ela vai ativar o Windows reinstalado neste hardware, mas normalmente não vai ativar a VM.

## Alteração ou remoção

Para alterar a alocação de recursos depois, rode `omarchy windows vm install` em um terminal, o que reescreve a configuração da VM a partir das suas respostas.

O arquivo do Docker Compose da VM fica em `/var/lib/omarchy/windows/docker-compose.yml` e pertence ao root, então um processo rodando como você não pode reescrevê-lo. Se precisar editá-lo manualmente (por exemplo, para montar um dispositivo USB), edite-o com `sudo` e veja todas as opções no [projeto Dockur Windows](https://github.com/dockur/windows).

Para se livrar de tudo isso, use _Remove > Windows_ no menu do Omarchy. Isso apaga o disco da VM em `~/.windows` e tudo o que estiver instalado dentro do Windows, então copie tudo o que você precisa para fora da VM antes. Sua pasta compartilhada `~/Windows` é deixada em paz.
