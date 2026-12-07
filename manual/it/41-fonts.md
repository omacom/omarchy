# Caratteri

Omarchy usa un unico carattere monospaziato per tutto: il terminale, la barra superiore e qualsiasi altra cosa ne richieda uno. Di serie è JetBrainsMono Nerd Font, tranne su un'installazione in cinese semplificato, che inizia con Maple Mono CN (vedi sotto).

![Neovim che mostra codice Ruby in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Cambialo sotto _Appearance > Font_ nel menu di Omarchy (`Super + Space`).

Installa altri popolari caratteri per la programmazione tramite _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN sono tutti a un clic di distanza. Arrivano nelle loro versioni Nerd Font, che aggiungono i glifi icona su cui fanno affidamento la barra superiore e il terminale. Installarne uno imposta anche l'intero sistema su di esso, e puoi tornare indietro in qualsiasi momento sotto _Appearance > Font_.

## Cinese, giapponese e coreano

Cinese, giapponese e coreano condividono molti caratteri ma ne disegnano alcuni in modo diverso, così lo stesso carattere appare giusto a un lettore ed estraneo a un altro. Scegliere una di queste lingue sotto _Setup > Region > Language_, o il suo metodo di inserimento, imposta per te le forme corrispondenti.

Per sceglierle tu stesso, esegui `omarchy font cjk` in un terminale con uno di questi:

| Argomento | Forme |
| --- | --- |
| `jp` | Giapponese |
| `kr` | Coreano |
| `sc` | Cinese semplificato |
| `tc` | Cinese tradizionale (Taiwan) |
| `hk` | Cinese tradizionale (Hong Kong) |
| `default` | La scelta del sistema, che corrisponde alle forme giapponesi |

Due cose mantengono le proprie forme qualunque cosa tu imposti: il testo che una pagina web o un documento contrassegna con la propria lingua, e l'intero desktop mentre la sua lingua è una di queste tre.

Per un terminale che mostra il cinese, usa Maple Mono CN. Disegna da sé i caratteri Han, ciascuno largo esattamente due celle, nello stesso stile delle sue lettere latine e delle sue icone. Omarchy installato in cinese semplificato inizia con esso, e cambiare lingua in seguito non cambia il carattere.

Maple Mono CN disegna sempre i caratteri Han nelle forme della Cina continentale. Così, ovunque sia il tuo carattere monospaziato, il testo Han monospaziato appare alla sua maniera, e né l'impostazione delle forme sopra né il tag di lingua proprio di una pagina cambiano questo. Queste agiscono solo sugli altri caratteri.
