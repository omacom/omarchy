# Autenticación por hardware

No tienes que escribir tu contraseña cada vez. Omarchy puede autenticarte con el sensor de huella digital de tu laptop o con una llave de seguridad FIDO2. Ambas se configuran desde el menú de Omarchy (`Super + Space`).

| | Huella digital | Llave FIDO2 |
| --- | --- | --- |
| Desbloqueo desde la pantalla de bloqueo | Sí | No |
| `sudo` en la terminal | Sí | Sí |
| Solicitudes de autorización del sistema | Sí | Sí |

### Autenticación con huella digital

Ejecuta _Configuración > Seguridad > Huella digital_ en el menú de Omarchy. Eso abre una huella digital a pantalla completa que se va llenando conforme tocas el sensor. Por detrás, Omarchy instala el paquete de huella digital, registra tu huella y la verifica.

A partir de ahí, puedes usar tu huella digital para desbloquear desde la pantalla de bloqueo (que puedes activar con `Super + Ctrl + L`), entrar al modo sudo y autorizar las solicitudes del sistema.

Algunas cosas que debes saber:

- Una vez que la pantalla de bloqueo apaga la pantalla, el sensor entra en reposo para ahorrar energía, así que despierta la pantalla con cualquier tecla o con el touchpad antes de tocarlo.
- Cuando la tapa de tu laptop está cerrada, la solicitud de huella digital se omite automáticamente, así que vas directo a la solicitud de contraseña en lugar de esperar a un sensor que no puedes alcanzar.
- Si necesitas trabajar con un teclado externo que no tiene sensor, presiona `Ctrl + C` cuando `sudo` te pida tu huella digital.

Elimina la autenticación con huella digital con _Eliminar > Seguridad > Huella digital_.

### Autenticación con FIDO2

Si usas un dispositivo FIDO2, configúralo con _Configuración > Seguridad > Llave de seguridad_. Cubre `sudo` y las solicitudes de autorización del sistema, pero no el desbloqueo de tu computadora.

Elimínala con _Eliminar > Seguridad > Llave de seguridad_.
