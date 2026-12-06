# Autenticación por hardware

No tienes que escribir tu contraseña cada vez. Omarchy puede autenticarte con el sensor de huella dactilar de tu laptop o con una clave de seguridad FIDO2. Ambas se configuran desde el menú de Omarchy (`Super + Space`).

| | Huella dactilar | Clave FIDO2 |
| --- | --- | --- |
| Desbloqueo desde la pantalla de bloqueo | Sí | No |
| `sudo` en la terminal | Sí | Sí |
| Avisos de autorización del sistema | Sí | Sí |

### Autenticación con huella dactilar

Ejecuta _Setup > Security > Fingerprint_ en el menú de Omarchy. Eso abre una huella dactilar a pantalla completa que se va llenando a medida que tocas el sensor. En segundo plano, Omarchy instala el paquete de huella dactilar, registra tu huella y la verifica.

A partir de ese momento, puedes usar tu huella dactilar para desbloquear desde la pantalla de bloqueo (que puedes activar con `Super + Ctrl + L`), entrar en modo sudo y autorizar los avisos del sistema.

Algunas cosas que debes saber:

- Una vez que la pantalla de bloqueo ha apagado la pantalla, el sensor entra en reposo para ahorrar energía, así que activa la pantalla con cualquier tecla o con el touchpad antes de tocarlo.
- Cuando la tapa de tu laptop está cerrada, el aviso de huella dactilar se omite automáticamente, así que vas directo al aviso de contraseña en lugar de esperar un sensor que no puedes alcanzar.
- Si necesitas trabajar con un teclado externo que no tiene sensor, presiona `Ctrl + C` cuando `sudo` te pida tu huella dactilar.

Quita la autenticación con huella dactilar con _Remove > Security > Fingerprint_.

### Autenticación FIDO2

Si usas un dispositivo FIDO2, configúralo con _Setup > Security > Fido2_. Cubre `sudo` y los avisos de autorización del sistema, pero no el desbloqueo de tu computadora.

Quítala con _Remove > Security > Fido2_.
