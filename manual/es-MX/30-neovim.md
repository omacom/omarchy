# Neovim

[Neovim](https://neovim.io/) es un editor de texto controlado por teclado que se ejecuta en la terminal. No es el editor predeterminado en las instalaciones nuevas (ese es [Plain](20-guis.md#plain)), pero viene instalado con una configuración completa, el paquete `omarchy-nvim`, ajustado con mucho cuidado para mostrar lo mejor de lo que es posible desde el primer momento. ¡Sin que tengas que escribir ni una sola línea de configuración! Está construido sobre [LazyVim](https://www.lazyvim.org/), una distribución de plugins y configuraciones de Neovim. Es increíble.

Neovim es una implementación moderna de [el editor vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) creado por Bill Joy allá por 1976. Es un editor modal donde el modo de inserción y el modo de comando están separados, y es casi un superpoder una vez que aprendes aunque sea solo una parte del increíblemente profundo conjunto de comandos de teclas. ¡Pero también tiene una curva de aprendizaje considerable!

## Cómo iniciar Neovim

Por lo general, lo más fácil es usar Neovim desde la terminal, ir al directorio en el que quieres trabajar y escribir `n`. La `n` es el alias de `nvim`, que abrirá el directorio actual de forma predeterminada. Puedes abrir un solo archivo con `n myfile.txt`.

`Super + Shift + N` abre tu editor predeterminado, que es Plain en las instalaciones nuevas. Elige Neovim en _Setup > Defaults > Editor_ para que abra Neovim en su lugar.

## Aprender vim

Si eres totalmente nuevo en la edición estilo vim, te recomiendo ver la serie [Vim As Your Editor de ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) en YouTube. Eso te enseñará lo básico. Solo ten en cuenta que, a diferencia de los editores más conocidos y familiares, te va a tomar más tiempo alcanzar un dominio básico de vim. Pero una vez que lo logres, la recompensa también es mayor.

Si quieres aprender el lenguaje básico de vim, escribí sobre [la sintaxis de tres partes](https://world.hey.com/dhh/wonderful-vi-a1d034d3) y cómo lograr esos combos tan increíbles.

Neovim es básicamente infinitamente configurable. Si de plano quieres volverte loco, puedes crear tu propia configuración de Neovim desde cero. Hay un curso excelente de [Typecraft sobre cómo configurar Neovim desde cero](https://www.youtube.com/watch?v=zHTeCSVAFNY). Y [ThePrimeagen también tiene uno](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Conceptos básicos de LazyVim

No te voy a enseñar vim en esta breve introducción, pero sí puedo mostrarte algunos conceptos básicos de LazyVim y cómo moverte.

Primero, Neovim tiene el concepto de la tecla líder. Básicamente es la puerta de entrada a todos los comandos. LazyVim la configuró como `Space`. Así que solo presiónala, espera un segundo y verás un montón de opciones explicadas ahí mismo.

Estos son algunos comandos básicos que uso todo el tiempo:

- `Space Space` - Busca cualquier archivo en el directorio actual con búsqueda difusa.
- `Space S G` - Busca en todos los archivos usando grep con una vista previa.
- `Space E` - Muestra u oculta el árbol de archivos.
- `Ctrl + W W` - Salta del árbol de archivos al editor y de regreso.
- `Shift + H` - Muévete a la izquierda entre las pestañas abiertas (vim las llama buffers).
- `Shift + L` - Muévete a la derecha entre las pestañas abiertas.
- `Space B D` - Cierra una pestaña.
- `Space B O` - Cierra todas las demás pestañas excepto la actual.
- `Space G G` - Abre LazyGit en un panel flotante desde el directorio actual.
- `Space U W` - Activa o desactiva el ajuste suave de línea.

Mientras estás en el árbol de archivos (`Space E` para mostrarlo, `Ctrl + W W` para saltar ahí), puedes agregar un archivo nuevo con `a` o un directorio nuevo con `A`. Presiona `?` mientras estás en el árbol para ver todos los comandos.

Puedes ver todos los comandos posibles en [la página de atajos de teclado de LazyVim](https://www.lazyvim.org/keymaps), y los de arriba también están en la referencia de [atajos de teclado](10-hotkeys.md#neovim-w-lazyvim).

## Usar Neovim para editar con sudo

Si necesitas editar archivos que solo puedes cambiar como administrador (root), ejecuta `sudoedit /etc/sudoers.d/00-sudo-only-file`. Abrirá tu editor predeterminado, así que configura Neovim en _Setup > Defaults > Editor_ si quieres usarlo ahí con todos tus plugins.
