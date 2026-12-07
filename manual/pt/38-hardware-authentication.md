# Autenticação por Hardware

Não tem de escrever a sua palavra-passe de cada vez. O Omarchy pode autenticá-lo com o sensor de impressões digitais do seu portátil ou com uma chave de segurança FIDO2. Ambos são configurados a partir do menu do Omarchy (`Super + Space`).

| | Impressão digital | Chave FIDO2 |
| --- | --- | --- |
| Desbloquear a partir do ecrã de bloqueio | Sim | Não |
| `sudo` no terminal | Sim | Sim |
| Pedidos de autorização do sistema | Sim | Sim |

### Autenticação por impressão digital

Execute _Setup > Security > Fingerprint_ no menu do Omarchy. Isso abre uma impressão digital em ecrã inteiro que se vai preenchendo à medida que toca no sensor. Nos bastidores, o Omarchy instala o pacote de impressões digitais, recolhe a sua impressão e verifica-a.

A partir daí, pode usar a sua impressão digital para desbloquear a partir do ecrã de bloqueio (que pode ativar com `Super + Ctrl + L`), entrar no modo sudo e autorizar pedidos do sistema.

Algumas coisas que deve saber:

- Quando o ecrã de bloqueio já desligou o ecrã, o sensor entra em repouso para poupar energia, por isso ative o ecrã com qualquer tecla ou com o touchpad antes de tocar nele.
- Quando a tampa do portátil está fechada, o pedido de impressão digital é ignorado automaticamente, por isso vai diretamente para o pedido de palavra-passe em vez de ficar à espera de um sensor ao qual não consegue chegar.
- Se precisar de trabalhar com um teclado externo que não tem sensor, prima `Ctrl + C` quando o `sudo` pedir a sua impressão digital.

Remova a autenticação por impressão digital com _Remove > Security > Fingerprint_.

### Autenticação FIDO2

Se estiver a usar um dispositivo FIDO2, configure-o com _Setup > Security > Fido2_. Abrange o `sudo` e os pedidos de autorização do sistema, mas não o desbloqueio do computador.

Remova-o com _Remove > Security > Fido2_.
