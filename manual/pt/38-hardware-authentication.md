# Autenticação por hardware

Não tem de escrever a sua palavra-passe de cada vez. O Omarchy pode autenticá-lo com o sensor de impressão digital do seu portátil ou com uma chave de segurança FIDO2. Ambos se configuram a partir do menu do Omarchy (`Super + Space`).

| | Impressão digital | Chave FIDO2 |
| --- | --- | --- |
| Desbloquear a partir do ecrã de bloqueio | Sim | Não |
| `sudo` no terminal | Sim | Sim |
| Pedidos de autorização do sistema | Sim | Sim |

### Autenticação por impressão digital

Execute _Setup > Security > Fingerprint_ no menu do Omarchy. Isso abre uma impressão digital em ecrã inteiro que se vai preenchendo à medida que toca no sensor. Nos bastidores, o Omarchy instala o pacote de impressão digital, recolhe a sua impressão e verifica-a.

A partir daí, pode usar a sua impressão digital para desbloquear a partir do ecrã de bloqueio (que pode ativar com `Super + Ctrl + L`), entrar no modo sudo e autorizar pedidos do sistema.

Algumas coisas que deve saber:

- Depois de o ecrã de bloqueio desligar o ecrã, o sensor entra em repouso para poupar energia, por isso ative o ecrã com qualquer tecla ou com o touchpad antes de tocar no sensor.
- Quando a tampa do portátil está fechada, o pedido de impressão digital é ignorado automaticamente, por isso passa diretamente para o pedido de palavra-passe em vez de ficar à espera de um sensor ao qual não consegue chegar.
- Se precisar de trabalhar num teclado externo que não tem sensor, prima `Ctrl + C` quando o `sudo` lhe pedir a impressão digital.

Remova a autenticação por impressão digital com _Remove > Security > Fingerprint_.

### Autenticação FIDO2

Se estiver a utilizar um dispositivo FIDO2, configure-o com _Setup > Security > Security Key_. Abrange o `sudo` e os pedidos de autorização do sistema, mas não o desbloqueio do computador.

Remova-a com _Remove > Security > Security Key_.
