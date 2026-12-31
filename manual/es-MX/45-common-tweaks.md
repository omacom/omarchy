# Ajustes comunes

Estos son los pequeños cambios que la gente hace con más frecuencia al aspecto de Omarchy. Para saber dónde están los archivos de configuración y cómo funcionan, consulta [archivos de configuración](44-dotfiles.md).

De vez en cuando, una actualización del sistema tiene que restaurar un archivo de configuración a su estado original. Si esto sucede, tus cambios no se pierden, sino que se guardan en un archivo `.bak.<timestamp>` junto al original.

Si echas algo a perder, puedes restaurar un archivo de configuración individual mediante _Update > Config_ en el menú de Omarchy (`Super + Space`). Si _realmente_ echas todo a perder, consulta [restablecer los valores predeterminados](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar todos los iconos de la bandeja siempre

Por defecto, los iconos de la bandeja, como Dropbox, 1Password o Steam, están ocultos detrás de la flecha de expansión de la bandeja en la barra superior, que los muestra cuando pasas el cursor sobre ella. Si quieres que estén expuestos todo el tiempo, haz clic derecho en la flecha de expansión para abrir el administrador de iconos de la bandeja y luego fija los iconos que quieres mantener visibles. También puedes ocultar los que no quieres ver nunca.

### Esquinas de ventana redondeadas

El diseño predeterminado de Omarchy usa esquinas cuadradas, pero si quieres suavizarlo un poco, elige _Appearance > Windows > Corners > Rounded_ en el menú de Omarchy, o ejecuta `omarchy hyprland corners rounded`. _Theme_ vuelve a lo que use el tema.

Para elegir tu propio radio, mantente en _Theme_ (`omarchy hyprland corners theme`), ya que Rounded y Sharp se cargan después de tu configuración y la sobrescriben. Luego quita el comentario de rounding en `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eliminar los espacios entre ventanas

En las pantallas de laptop, algunas personas prefieren no desperdiciar ningún píxel en los espacios entre ventanas (ni siquiera en una barra superior, que puedes desactivar con `Super + Shift + Space`). Desactiva todos los espacios y bordes con _Appearance > Windows > Gaps Off_ en el menú de Omarchy, o con `Super + Shift + Backspace`. Se mantienen desactivados hasta que los vuelvas a activar.

### Hacer las cosas más fáciles de ver

Omarchy tiene varios ajustes para cuando la pantalla es difícil de leer o está demasiado saturada:

- **Ampliar toda la pantalla.** `Super + Ctrl + Z` hace zoom donde está el puntero y la vista sigue al puntero mientras te mueves. Presiónalo otra vez para ampliar más, y `Super + Ctrl + Alt + Z` para alejarte por completo.
- **Texto más grande en todas partes.** El panel de pantalla en la barra superior tiene un ajuste de tamaño de texto que escala el texto en los propios menús y paneles de Omarchy, en las apps y en las terminales, sin hacer todo lo demás más grande. `omarchy display text size 16` lo hace desde una terminal, y `omarchy display text size reset` vuelve al valor anterior.
- **Todo más grande.** `Super + /` sube la escala de la pantalla paso a paso y `Super + Alt + /` la baja. Consulta [monitores](34-monitors.md).
- **Sin movimiento.** _Appearance > Animations Off_ en el menú de Omarchy desactiva las animaciones, el desenfoque y las sombras.
- **Ventanas sólidas.** _Appearance > Windows > Opacity > Opaque_ impide que se vea cualquier cosa a través de lo que estás leyendo.
- **Dictado en lugar de escribir.** Mantén presionado `Right Alt` y habla. Consulta [dictado](15-text-extraction-dictation.md).

Omarchy no incluye un lector de pantalla, un teclado en pantalla ni teclas especiales.
