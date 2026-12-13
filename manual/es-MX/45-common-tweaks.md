# Ajustes comunes

Estos son los pequeños cambios que la gente hace más seguido al aspecto de Omarchy. Para saber dónde están los archivos de configuración y cómo funcionan, consulta [archivos de configuración](44-dotfiles.md).

De vez en cuando, una actualización del sistema tiene que restaurar una configuración a su estado original. Si esto pasa, tus cambios no se pierden, sino que se guardan en un archivo `.bak.<timestamp>` junto al original.

Si la riegas en algo, puedes restaurar una configuración individual desde _Actualizar > Configuración_ en el menú de Omarchy (`Super + Space`). Si _de plano_ la riegas en todo, consulta [restablecer los valores predeterminados](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar todos los iconos de la bandeja todo el tiempo

Por defecto, los iconos de la bandeja, como Dropbox, 1Password o Steam, están ocultos detrás de la flecha expansora de la bandeja en la barra superior, que los muestra cuando pasas el cursor sobre ella. Si quieres que estén visibles todo el tiempo, haz clic derecho en la flecha expansora para abrir el administrador de iconos de la bandeja y luego fija los iconos que quieres mantener visibles. También puedes ocultar los que no quieres ver nunca.

### Esquinas de ventana redondeadas

El diseño predeterminado de Omarchy es de esquinas cuadradas, pero si quieres suavizarlo un poco, elige _Apariencia > Ventanas > Esquinas de ventana > Esquinas redondeadas_ en el menú de Omarchy, o ejecuta `omarchy hyprland corners rounded`. _Esquinas del tema_ vuelve a lo que use el tema.

Para elegir tu propio radio, quédate en _Esquinas del tema_ (`omarchy hyprland corners theme`), ya que Rounded y Sharp se cargan después de tu configuración y la sobrescriben. Luego quita el comentario de rounding en `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eliminar los espacios entre ventanas

En las pantallas de laptop, algunas personas prefieren no desperdiciar ni un píxel en espacios entre ventanas (ni siquiera en una barra superior, que puedes desactivar con `Super + Shift + Space`). Desactiva todos los espacios y bordes con _Apariencia > Ventanas > Desactivar espacios entre ventanas_ en el menú de Omarchy, o con `Super + Shift + Backspace`. Quedan desactivados hasta que los vuelvas a activar.

### Hacer las cosas más fáciles de ver

Omarchy tiene varios ajustes para cuando la pantalla es difícil de leer o está muy saturada:

- **Acerca toda la pantalla.** `Super + Ctrl + Z` hace zoom donde está el puntero, y la vista sigue al puntero mientras lo mueves. Presiónalo de nuevo para acercar más, y `Super + Ctrl + Alt + Z` para volver a alejar la vista por completo.
- **Texto más grande en todos lados.** El panel de pantalla en la barra superior tiene un ajuste de tamaño de texto que escala el texto en los menús y paneles propios de Omarchy, en las apps y en las terminales, sin hacer todo lo demás más grande. `omarchy display text size 16` lo hace desde una terminal, y `omarchy display text size reset` vuelve al valor anterior.
- **Todo más grande.** `Super + /` aumenta la escala de la pantalla paso a paso y `Super + Alt + /` la reduce. Consulta [monitores](34-monitors.md).
- **Sin movimiento.** _Apariencia > Desactivar animaciones_ en el menú de Omarchy desactiva las animaciones, el desenfoque y las sombras.
- **Ventanas sólidas.** _Apariencia > Ventanas > Opacidad de ventana > Ventanas opacas_ impide que se vea cualquier cosa a través de lo que estás leyendo.
- **Dictado en lugar de escribir.** Mantén presionada `Right Alt` y habla. Consulta [dictado](15-text-extraction-dictation.md).

Omarchy no incluye un lector de pantalla, un teclado en pantalla ni teclas persistentes.
