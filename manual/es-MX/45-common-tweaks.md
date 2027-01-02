# Ajustes comunes

Estos son los pequeños cambios que la gente hace con más frecuencia en Omarchy. Para saber dónde están los archivos de configuración y cómo funcionan, consulta [archivos de configuración](44-dotfiles.md).

En ocasiones, una actualización del sistema tiene que restaurar una configuración a su estado original. Si esto ocurre, tus cambios no se pierden, sino que se guardan en un archivo `.bak.<timestamp>` junto al original.

Si arruinas algo, puedes restaurar una configuración individual mediante _Actualizar > Configuración_ en el menú de Omarchy (`Super + Space`). Si _de verdad_ arruinas todo, consulta [restablecer los valores predeterminados](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar todos los iconos de la bandeja siempre

Por defecto, los iconos de la bandeja, como Dropbox, 1Password o Steam, están ocultos detrás de la flecha expansora de la bandeja en la barra superior, que los revela cuando pasas el cursor sobre ella. Si quieres tenerlos visibles todo el tiempo, haz clic derecho en la flecha expansora para abrir el administrador de iconos de la bandeja, y luego fija los iconos que quieres mantener visibles. También puedes ocultar los que nunca quieres ver.

### Esquinas redondeadas de las ventanas

El diseño predeterminado de Omarchy es de esquinas cuadradas, pero si quieres suavizarlo un poco, elige _Apariencia > Ventanas > Esquinas > Redondeadas_ en el menú de Omarchy, o ejecuta `omarchy hyprland corners rounded`. _Tema_ vuelve a lo que use el tema.

Para elegir tu propio radio, mantente en _Tema_ (`omarchy hyprland corners theme`), ya que Redondeadas y Rectas se cargan después de tu configuración y la sobrescriben. Luego quita el comentario de rounding en `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eliminar los espacios entre ventanas

En pantallas de laptop, algunas personas prefieren no desperdiciar ni un píxel en espacios entre ventanas (ni siquiera en una barra superior, que puedes desactivar con `Super + Shift + Space`). Desactiva todos los espacios y bordes con _Apariencia > Ventanas > Desactivar espacios_ en el menú de Omarchy, o `Super + Shift + Backspace`. Permanecen desactivados hasta que los vuelves a activar.

### Hacer que las cosas sean más fáciles de ver

Omarchy tiene un puñado de ajustes para cuando la pantalla es difícil de leer o está demasiado saturada:

- **Amplía toda la pantalla.** `Super + Ctrl + Z` amplía donde está el puntero, y la vista sigue al puntero conforme te mueves. Presiónalo de nuevo para ampliar más, y `Super + Ctrl + Alt + Z` para volver por completo a la vista normal.
- **Texto más grande en todas partes.** El panel de pantalla en la barra superior tiene un ajuste de tamaño de texto que escala el texto en los menús y paneles propios de Omarchy, en las aplicaciones y en las terminales, sin hacer todo lo demás más grande. `omarchy display text size 16` lo hace desde una terminal, y `omarchy display text size reset` lo restablece.
- **Todo más grande.** `Super + /` aumenta paso a paso la escala de la pantalla y `Super + Alt + /` la reduce paso a paso. Consulta [monitores](34-monitors.md).
- **Sin movimiento.** _Apariencia > Desactivar animaciones_ en el menú de Omarchy desactiva las animaciones, el desenfoque y las sombras.
- **Ventanas sólidas.** _Apariencia > Ventanas > Opacidad > Opaco_ impide que cualquier cosa se transparente detrás de lo que estás leyendo.
- **Dictado en lugar de escribir.** Mantén presionada `Right Alt` y habla. Consulta [dictado](15-text-extraction-dictation.md).

Omarchy no incluye un lector de pantalla, un teclado en pantalla ni teclas persistentes.

### Idioma y región

Omarchy habla 50 idiomas, el mismo conjunto que omarchy.org, y el inglés es el predeterminado. Para cambiar, abre el menú de Omarchy y ve a _Configuración > Región > Idioma_, o ejecuta `omarchy language <code>` en una terminal (`omarchy language list` muestra los códigos). El menú, el escritorio y las notificaciones propias de Omarchy cambian de idioma inmediatamente, y todas las aplicaciones que abras después también lo seguirán. Las aplicaciones que ya estaban abiertas cambian una vez que las reinicias.

![El menú de Omarchy cambiando entre inglés, catalán, griego, polaco y cingalés](images/language-menu.webp)

Para mantener el idioma pero escribir fechas, horas, números, dinero, unidades y tamaños de papel como lo hace otra región (inglés con fechas europeas y un reloj de 24 horas, por ejemplo), elige una región en _Configuración > Región > Formatos_, donde cada opción muestra un ejemplo, o ejecuta `omarchy region formats <code>` (`omarchy region formats list` muestra los códigos). _Igual que el idioma_ vuelve a los formatos propios del idioma. Al igual que un cambio de idioma, alcanza a las aplicaciones que abras después.

Omarchy viene en dos ediciones. La edición para China tiene los servidores espejo de Omarchy para China (los servidores desde donde se descargan las actualizaciones), y aplicaciones que funcionan en China continental en lugar de las bloqueadas, con sus atajos de teclado. La edición global es todo lo demás. El instalador elige la edición para China a partir de una zona horaria de China continental.

Para cambiar, elige _China_ o _Global_ en _Configuración > Región > Edición_, o ejecuta `omarchy region set cn` o `omarchy region set global`. Añade las aplicaciones y los atajos de teclado de la edición y actualiza el sistema desde sus servidores espejo de inmediato; las herramientas para desarrolladores como npm, pip y Go lo siguen después de tu próximo reinicio.
