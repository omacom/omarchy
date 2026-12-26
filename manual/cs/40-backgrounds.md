# Pozadí

Každé téma přichází s vlastní sadou pozadí. Stisknutím `Super + Ctrl + W` si můžete vybrat mezi pozadími pro vaše aktuální téma. Téma, které nemá žádná vlastní pozadí, dostane pozadí vykreslené z jeho barev: logo Omarchy v akcentové barvě tématu na jeho barvě pozadí.

## Přidání vlastních

Další pozadí se ukládají pro každé téma zvlášť, takže pozadí, které přidáte, se zobrazí jen u tématu, ke kterému jste ho přidali. Postup přidání:

1. V nabídce Omarchy (`Super + Space`) přejděte do _Vzhled > Pozadí > Instalovat_. Otevře se tím složka, ve které jsou uložena pozadí pro vaše aktuální téma.
2. Stisknutím `Super + Shift + F` spusťte dalšího správce souborů, najděte své pozadí a zkopírujte ho tam.
3. Stiskněte `Super + Ctrl + W` a pozadí bude zahrnuto mezi možnosti.

Přidání vlastního pozadí k tématu, které žádné nemělo, nahradí vykreslené pozadí s logem.

Obrovskou sbírku skvělých pečlivě vybraných pozadí najdete v [dharmx/walls](https://github.com/dharmx/walls).

## Pozadí z videí

Pozadím mohou být i videa, nejen statické obrázky. Vložte do stejné složky soubor `mp4`, `m4v`, `mov`, `webm`, `mkv` nebo `avi` a objeví se vedle obrázků.

Videa přehrává engine tapet OWE. Dekóduje video jednou pro všechny monitory, přehrává jeho zvuk přes výchozí zvukový výstup a zastaví přehrávání, kdykoli ho nic nevidí. Videotapeta přesto spotřebovává mnohem více energie než statická.

Uzamykací obrazovka zobrazí statický snímek videopozadí, stejně jako zobrazí statický snímek animovaného GIF.

## Intra a smyčky

Téma může statickému pozadí přiřadit dva druhy doprovodného videa. Ani jeden se nezobrazuje ve výběru pozadí.

| | Intro | Smyčka |
| --- | --- | --- |
| Co to je | Krátké video, které se přehraje jednou a poté se vrátí ke statickému obrázku | Tichá verze stejného obrázku, která se neustále hýbe a zobrazuje se místo statického obrázku |
| Soubor pro `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kdy se přehrává | Při spuštění systému, při přepnutí na téma s vybraným tímto pozadím a při výběru tohoto pozadí. Ne při obnovení tématu. | Pořád, po intru, pokud nějaké existuje. Při napájení z baterie se místo něj zobrazí statický obrázek a smyčka se vrátí, jakmile zařízení zapojíte do zásuvky. |

Výběr _Vzhled > Vypnout animace_ vypne intra i smyčky a Omarchy to ve virtuálním počítači dělá ve výchozím nastavení. Pokud chcete vypnout jen intra, spusťte `omarchy theme bg intro toggle`.
