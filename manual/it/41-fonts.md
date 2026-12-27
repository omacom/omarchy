# Font

Omarchy usa un unico font monospaziato per tutto: il terminale, la barra superiore e qualsiasi altra cosa ne richieda uno. Di base è JetBrainsMono Nerd Font, tranne nelle installazioni in cinese semplificato, che partono con Maple Mono CN (vedi sotto).

![Neovim che mostra codice Ruby in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Cambialo in _Aspetto > Font_ nel menu di Omarchy (`Super + Space`).

Installa altri popolari font per la programmazione tramite _Aspetto > Font > Installa_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN sono a un solo clic di distanza. Arrivano nelle loro versioni Nerd Font, che aggiungono i glifi delle icone su cui fanno affidamento la barra superiore e il terminale. Installarne uno imposta anche l'intero sistema su di esso, e puoi tornare indietro in qualsiasi momento da _Aspetto > Font_.

## Cinese, giapponese e coreano

Cinese, giapponese e coreano condividono molti caratteri, ma alcuni li disegnano in modo diverso, così lo stesso carattere risulta corretto a un lettore e straniero a un altro. Se scegli una di queste lingue in _Configurazione > Regione > Lingua_, o il suo metodo di input, le forme corrispondenti vengono impostate per te.

Per sceglierle tu stesso, esegui `omarchy font cjk` in un terminale con uno di questi argomenti:

| Argomento | Forme |
| --- | --- |
| `jp` | Giapponese |
| `kr` | Coreano |
| `sc` | Cinese semplificato |
| `tc` | Cinese tradizionale (Taiwan) |
| `hk` | Cinese tradizionale (Hong Kong) |
| `default` | La scelta del sistema, ovvero le forme giapponesi |

Due cose mantengono le proprie forme qualunque cosa tu imposti: il testo che una pagina web o un documento contrassegna con la propria lingua e l'intero desktop finché la sua lingua è una di queste tre.

Per un terminale che mostra il cinese, usa Maple Mono CN. Disegna da sé i caratteri Han, ciascuno largo esattamente due celle, nello stesso stile delle sue lettere latine e delle sue icone. Omarchy installato in cinese semplificato parte con questo font e cambiare lingua in seguito non cambia il font.

Maple Mono CN disegna sempre i caratteri Han nelle forme della Cina continentale. Quindi, ovunque sia il tuo font monospaziato, il testo Han monospaziato apparirà a modo suo, e né l'impostazione delle forme qui sopra né il tag di lingua di una pagina lo cambiano. Quelle agiscono solo sugli altri font.
