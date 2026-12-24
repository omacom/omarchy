# Portaretalls

Omarchy et ofereix un únic conjunt de dreceres de teclat per al portaretalls que funcionen (gairebé) a tot arreu, terminal inclòs, a més d'un historial del portaretalls que guarda tant text com imatges.

| Drecera | Funció |
| ------- | ----------- |
| `Super + A` | Selecciona-ho tot |
| `Super + C` | Copia |
| `Super + X` | Retalla |
| `Super + V` | Enganxa |
| `Super + Ctrl + V` | Historial del portaretalls |

Normalment a Linux, necessites `Ctrl + Shift + C/V` per copiar i enganxar al terminal i `Ctrl + C/V` per fer-ho a la resta de llocs. Això és difícil d'assimilar per a qualsevol que no hagi nascut i crescut amb Linux! I també ho és el canvi de Super a Ctrl, si vens del Mac. Les dreceres unificades resolen tots dos problemes.

Fes servir `Super + A` i després `Super + C` per copiar-ho tot en un camp de text amb el focus o en una altra aplicació que admeti `Ctrl + A`. En un terminal, `Ctrl + A` mou al principi de la línia d'ordres en lloc de seleccionar-ne el text.

_Nota que la majoria dels [agents de programació](32-ai.md) faran servir `Ctrl + V` per enganxar imatges, però `Super + V` per enganxar text._

### Historial del portaretalls

`Super + Ctrl + V` obre l'historial del portaretalls, que proporciona la shell d'Omarchy i funciona tant per a text com per a imatges.

| Tecla | Funció |
| --- | --- |
| `Return` | Enganxa l'entrada directament a l'aplicació on eres |
| `Shift + Return` | Només la copia al portaretalls |
| `Alt + Return` | L'obre |
| `Delete` | L'elimina de l'historial |
| `Shift + Delete` | Esborra tot l'historial |

![L'historial del portaretalls amb les còpies recents i una previsualització de l'element seleccionat](images/clipboard-history.webp)

També pots cercar a l'historial només començant a escriure:

![L'historial del portaretalls reduït a una sola entrada en escriure "reminder"](images/clipboard-history-search.webp)
