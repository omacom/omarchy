# Instalando e Removendo Software

O Omarchy é construído sobre o Arch, que tem uma riqueza incrível de software empacotado e pronto para instalar. Há duas fontes: os repositórios oficiais do Arch e o Arch User Repository (AUR), onde a comunidade empacota quase todo o resto.

Tudo passa pelo menu do Omarchy (`Super + Space`):

| Você quer | Menu | Terminal |
| --- | --- | --- |
| Instalar um pacote oficial | _Install > Package_ | `omarchy pkg add [package]` |
| Instalar a partir do AUR | _Install > AUR_ | |
| Remover um pacote | _Remove > Package_ | `omarchy pkg drop [package]` |

Cada entrada do menu abre uma lista de pacotes e a filtra de forma aproximada conforme você digita. Para remover um app que você pode ver na grade de apps, há uma maneira mais rápida: veja [desinstalar um app](#uninstalling-an-app). Remover um pacote também remove os arquivos de configuração de todo o sistema que ele instalou e quaisquer dependências instaladas automaticamente que nenhum outro pacote precise. Suas próprias configurações para ele, no seu diretório home, permanecem.

Só lembre que o AUR não é avaliado pela equipe do Arch. É como o RubyGems ou o npm. Qualquer um pode enviar.

O menu _Install_ também tem instaladores de um clique para as escolhas comuns, configurados para se encaixar no Omarchy: veja [navegadores](18-browsers.md), [ferramentas de desenvolvimento](31-development-tools.md), [IA](32-ai.md), [apps e serviços comerciais](22-commercial-apps-services.md), [web apps](19-web-apps.md) e [jogos](23-gaming.md). Para limpar o software que veio com o Omarchy, veja [o FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

O Omarchy não configura o Flatpak de fábrica, porque quase tudo já é um pacote Arch ou AUR, e esses são mantidos atualizados pela mesma atualização que o resto do sistema. Mas alguns apps só vêm como Flatpak, e adicioná-lo leva um comando:

```
omarchy install flatpak
```

Depois disso, `flatpak install` funciona como em qualquer outro lugar, e os apps aparecem no menu do Omarchy e na grade de apps ao lado de todo o resto. Eles não são tocados pelas próprias atualizações do Omarchy, então execute `flatpak update` você mesmo de vez em quando. O NVIDIA GeForce NOW, em _Install > Gaming_, vem como Flatpak e configura isso para você.

## AppImages

Um AppImage é um único arquivo que é o app inteiro. Não há nada para instalar: torne-o executável e execute-o.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Se ele reclamar do FUSE, execute-o com `--appimage-extract-and-run` adicionado, ou instale a peça que está faltando com `omarchy pkg add fuse2`.

Ele não estará no menu do Omarchy nem na grade de apps, e ele se atualiza sozinho ou não se atualiza de jeito nenhum. Se o mesmo app estiver no AUR, esse costuma ser o melhor caminho.

## Desinstalando um app

A maneira mais rápida de remover um app é pela grade de apps (`Super + Alt + Space`): clique com o botão direito no app, ou selecione-o e pressione `Delete`. Isso funciona quer ele tenha vindo de um pacote, de um Flatpak, ou seja um dos seus [web apps](19-web-apps.md).

A maior parte do que você instala pelo menu _Install_ tem uma entrada correspondente em _Remove_, e _Remove > Package_ cuida de qualquer outra coisa. Desinstalar um app pede sua senha e avisa quando ele sumiu.
