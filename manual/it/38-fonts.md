# Font

Omarchy usa JetBrainsMono Nerd Font come font sia del terminale che di sistema per impostazione predefinita, tranne in un'installazione in cinese semplificato, che parte con Maple Mono CN (vedi sotto).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Puoi cambiarlo dal menu _Aspetto > Font_ nel menu di Omarchy (`Super + Space`). Imposta il font monospaziato ovunque: nel terminale, nella barra e in qualsiasi altra cosa lo richieda.

Puoi installare altri font di programmazione popolari da _Installa > Stile > Font_ nel menu di Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN sono tutti a un clic di distanza, nelle loro versioni Nerd Font così che i glifi nella barra e nel terminale continuino a funzionare. Installarne uno imposta anche l'intero sistema su di esso, e puoi tornare indietro in qualsiasi momento da _Aspetto > Font_.

## Cinese, giapponese e coreano

Cinese, giapponese e coreano condividono molti caratteri ma ne disegnano alcuni in modo diverso, quindi lo stesso carattere sembra giusto a un lettore ed estraneo a un altro. Scegliere una di queste lingue in _Configurazione > Regione > Lingua_, o il suo metodo di inserimento, imposta le forme corrispondenti. Per sceglierle tu stesso, esegui `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) o `hk` (Hong Kong) in un terminale; `omarchy font cjk default` torna alla scelta del sistema, che sono le forme giapponesi. Il testo che una pagina web o un documento contrassegna con la propria lingua, e l'intero desktop mentre è in una di queste lingue, mantiene le forme di quella lingua.

Per un terminale che mostra il cinese, Maple Mono CN disegna da sé i caratteri Han, ciascuno largo esattamente due celle, nello stesso stile delle sue lettere latine e icone. Omarchy installato in cinese semplificato parte con esso; cambiare lingua in seguito non cambia il font. Poiché disegna gli Han da sé, nelle forme della Cina continentale, l'impostazione delle forme qui sopra, e la lingua con cui una pagina o un documento etichetta il suo testo, raggiungono solo i font di fallback: ovunque Maple Mono sia il font monospaziato, gli Han nel testo monospaziato sono disegnati a modo suo.
