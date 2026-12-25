# Autenticação por hardware

Você não precisa digitar sua senha toda vez. O Omarchy pode autenticar você com o sensor de impressão digital do seu laptop ou com uma chave de segurança FIDO2. Ambos são configurados a partir do menu do Omarchy (`Super + Space`).

| | Impressão digital | Chave FIDO2 |
| --- | --- | --- |
| Desbloquear a partir da tela de bloqueio | Sim | Não |
| `sudo` no terminal | Sim | Sim |
| Prompts de autorização do sistema | Sim | Sim |

### Autenticação por impressão digital

Execute _Setup > Security > Fingerprint_ no menu do Omarchy. Isso abre uma impressão digital em tela cheia que vai se preenchendo conforme você toca no sensor. Por trás disso, o Omarchy instala o pacote de impressão digital, coleta a sua impressão e a verifica.

A partir daí, você pode usar sua impressão digital para desbloquear a partir da tela de bloqueio (que você pode acionar com `Super + Ctrl + L`), entrar no modo sudo e autorizar prompts do sistema.

Algumas coisas que você precisa saber:

- Depois que a tela de bloqueio desliga o monitor, o sensor entra em repouso para economizar energia, então acorde a tela com qualquer tecla ou com o touchpad antes de tocá-lo.
- Quando a tampa do seu laptop está fechada, o prompt de impressão digital é ignorado automaticamente, então você vai direto para o prompt de senha em vez de ficar esperando por um sensor que você não consegue alcançar.
- Se você precisar trabalhar em um teclado externo que não tem um sensor, aperte `Ctrl + C` quando o `sudo` solicitar sua impressão digital.

Remova a autenticação por impressão digital com _Remove > Security > Fingerprint_.

### Autenticação FIDO2

Se você está usando um dispositivo FIDO2, configure-o com _Setup > Security > Security Key_. Ele cobre o `sudo` e os prompts de autorização do sistema, mas não o desbloqueio do seu computador.

Remova-o com _Remove > Security > Security Key_.
