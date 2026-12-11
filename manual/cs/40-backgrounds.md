# Pozadí

Každé téma se dodává s vlastní sadou pozadí. Stisknutím `Super + Ctrl + W` si vyberete mezi těmi pro vaše aktuální téma. Téma, které nemá žádná vlastní pozadí, dostane pozadí vykreslené z jeho barev: logo Omarchy v akcentové barvě tématu na jeho barvě pozadí.

## Přidání vlastních

Další pozadí se uchovávají zvlášť pro každé téma, takže to, které přidáte, se zobrazí pouze u tématu, ke kterému jste ho přidali. Postup přidání:

1. V nabídce Omarchy (`Super + Space`) přejděte na _Install > Style > Background_. Otevře se tím složka, ve které jsou uložena pozadí pro vaše aktuální téma.
2. Stisknutím `Super + Shift + F` spusťte dalšího správce souborů, najděte své pozadí a zkopírujte ho do této složky.
3. Stiskněte `Super + Ctrl + W` a pozadí bude zahrnuto mezi možnosti výběru.

Přidáním vlastního pozadí k tématu, které žádné nemělo, nahradíte vykreslené pozadí s logem.

Obrovskou sbírku skvělých pečlivě vybraných pozadí najdete v [dharmx/walls](https://github.com/dharmx/walls).

## Videopozadí

Pozadí mohou být stejně tak videa jako statické obrázky. Vložte do stejné složky soubor `mp4`, `m4v`, `mov`, `webm`, `mkv` nebo `avi` a objeví se vedle obrázků.

Videa přehrává engine tapet OWE. Video dekóduje jednou pro všechny monitory, jeho zvuk přehrává přes výchozí zvukový výstup a přehrávání zastaví, kdykoli ho nic nevidí. Videotapeta přesto spotřebovává mnohem více energie než statická tapeta.

Zamykací obrazovka zobrazuje statický snímek videopozadí, stejně jako zobrazuje statický snímek animovaného GIF.

## Intra a smyčky

Téma může ke statickému pozadí přidat dva druhy doprovodného videa. Ani jeden se nezobrazuje ve výběru pozadí.

| | Intro | Smyčka |
| --- | --- | --- |
| Co to je | Krátké video, které se přehraje jednou a poté se vrátí ke statickému obrázku | Tichá verze stejného obrázku, která se neustále pohybuje a zobrazuje se místo statického obrázku |
| Soubor pro `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kdy se přehrává | Při spuštění, při přepnutí na téma s vybraným tímto pozadím a při výběru tohoto pozadí. Ne při obnovení tématu. | Po celou dobu, po intru, pokud nějaké existuje. Při napájení z baterie se místo smyčky zobrazuje statický obrázek a smyčka se vrátí, jakmile zařízení připojíte k napájení. |

Volba _Appearance > Animations Off_ vypne intra i smyčky a Omarchy to ve virtuálním stroji dělá ve výchozím nastavení. Pokud chcete vypnout pouze intra, spusťte `omarchy theme bg intro toggle`.
