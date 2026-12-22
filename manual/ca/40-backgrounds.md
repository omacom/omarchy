# Fons

Cada tema inclou el seu propi conjunt de fons. Premeu `Super + Ctrl + W` per triar entre els del tema actual. Un tema que no té cap fons propi en rep un de dibuixat a partir dels seus colors: el logotip d'Omarchy amb el color d'accent del tema sobre el seu color de fons.

## Afegir els vostres propis

Els fons addicionals es guarden per tema, de manera que un que afegiu només apareix amb el tema al qual l'heu afegit. Per afegir-ne un:

1. Aneu a _Instal·la > Estil > Fons_ al menú d'Omarchy (`Super + Space`). Això obre la carpeta on es guarden els fons del tema actual.
2. Premeu `Super + Shift + F` per obrir un altre gestor de fitxers, trobeu el vostre fons i copieu-lo allà.
3. Premeu `Super + Ctrl + W`, i ja estarà inclòs entre les opcions.

Si n'afegiu un de propi a un tema que no en tenia cap, se substitueix el fons amb el logotip dibuixat.

Podeu trobar una col·lecció enorme de fons genials i ben seleccionats a [dharmx/walls](https://github.com/dharmx/walls).

## Fons de vídeo

Els fons també poden ser vídeos, no només imatges fixes. Deixeu un fitxer `mp4`, `m4v`, `mov`, `webm`, `mkv` o `avi` a la mateixa carpeta i apareixerà juntament amb les imatges.

Els vídeos els reprodueix el motor de fons de pantalla OWE. Descodifica el vídeo una sola vegada per a tots els monitors, reprodueix el seu so a través de la sortida d'àudio predeterminada i atura la reproducció sempre que no el pugui veure res. Un fons de pantalla de vídeo continua consumint molta més energia que un de fix.

La pantalla de bloqueig mostra un fotograma fix d'un fons de vídeo, de la mateixa manera que mostra un fotograma fix d'un GIF animat.

## Intros i bucles

Un tema pot donar a un fons fix dos tipus de vídeo d'acompanyament. Cap dels dos apareix al selector de fons.

| | Intro | Bucle |
| --- | --- | --- |
| Què és | Un vídeo curt que es reprodueix una vegada i després torna a la imatge fixa | Una versió tranquil·la de la mateixa imatge que es continua movent, mostrada en lloc de la imatge fixa |
| Fitxer per a `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quan es reprodueix | A l'arrencada, quan canvieu a un tema amb aquest fons seleccionat i quan trieu aquest fons. No quan actualitzeu un tema. | Sempre, després de la intro si n'hi ha una. Amb bateria, es mostra la imatge fixa en lloc seu, i el bucle torna quan connecteu l'equip. |

Triar _Aparença > Animacions desactivades_ desactiva tant les intros com els bucles, i Omarchy ho fa per defecte en una màquina virtual. Per desactivar només les intros, executeu `omarchy theme bg intro toggle`.
