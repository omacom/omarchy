# Fons

Cada tema inclou el seu propi conjunt de fons. Prem `Super + Ctrl + W` per triar entre els del tema actual. Un tema sense fons propis en rep un de dibuixat a partir dels seus colors: el logotip d'Omarchy en el color d'accent del tema sobre el seu color de fons.

## Afegir-ne de propis

Els fons addicionals es guarden per tema, així que un que afegeixes només apareix amb el tema al qual l'has afegit. Per afegir-ne un:

1. Vés a _Aparença > Fons > Instal·la_ al menú d'Omarchy (`Super + Space`). Això obre la carpeta on es guarden els fons del tema actual.
2. Prem `Super + Shift + F` per obrir un altre gestor de fitxers, troba el teu fons i copia-l'hi.
3. Prem `Super + Ctrl + W`, i ja estarà inclòs entre les opcions.

Si n'afegeixes un de propi a un tema que no en tenia cap, substitueix el fons del logotip dibuixat.

Pots trobar una col·lecció enorme de fons genials i seleccionats a [dharmx/walls](https://github.com/dharmx/walls).

## Fons en vídeo

Els fons també poden ser vídeos, no només imatges estàtiques. Deixa un fitxer `mp4`, `m4v`, `mov`, `webm`, `mkv` o `avi` a la mateixa carpeta i apareixerà al costat de les imatges.

Els vídeos els reprodueix el motor de fons de pantalla OWE. Descodifica el vídeo una vegada per a tots els monitors, en reprodueix el so a través de la sortida d'àudio per defecte i atura la reproducció sempre que res no el pot veure. Tot i així, un fons en vídeo consumeix molta més energia que un d'estàtic.

La pantalla de bloqueig mostra un fotograma estàtic d'un fons en vídeo, de la mateixa manera que mostra un fotograma estàtic d'un GIF animat.

## Introduccions i bucles

Un tema pot donar a un fons estàtic dos tipus de vídeo d'acompanyament. Cap dels dos no apareix al selector de fons.

| | Introducció | Bucle |
| --- | --- | --- |
| Què és | Un vídeo curt que es reprodueix una vegada i després torna a la imatge estàtica | Una versió tranquil·la de la mateixa imatge que no para de moure's, que es mostra en lloc de la imatge estàtica |
| Fitxer per a `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quan es reprodueix | A l'arrencada, en canviar a un tema amb aquest fons seleccionat i en triar aquest fons. No quan s'actualitza un tema. | Sempre, després de la introducció si n'hi ha una. Amb bateria, es mostra la imatge estàtica, i el bucle torna quan el connectes. |

Triar _Aparença > Animacions desactivades_ desactiva tant les introduccions com els bucles, i Omarchy ho fa per defecte en una màquina virtual. Per desactivar només les introduccions, executa `omarchy theme bg intro toggle`.
