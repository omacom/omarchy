# Zwischenablage

Omarchy gibt dir einen Satz Tastenkürzel für die Zwischenablage, die (fast) überall funktionieren, auch im Terminal, plus einen Verlauf der Zwischenablage, der sowohl Text als auch Bilder speichert.

| Tastenkürzel | Funktion |
| ------- | ----------- |
| `Super + A` | Alles auswählen |
| `Super + C` | Kopieren |
| `Super + X` | Ausschneiden |
| `Super + V` | Einfügen |
| `Super + Ctrl + V` | Verlauf der Zwischenablage |

Normalerweise brauchst du unter Linux `Ctrl + Shift + C/V`, um im Terminal zu kopieren und einzufügen, und `Ctrl + C/V`, um es überall sonst zu tun. Daran muss sich erst einmal gewöhnen, wer nicht mit Linux aufgewachsen ist! Genauso der Wechsel von Super zu Ctrl, wenn du vom Mac kommst. Die einheitlichen Tastenkürzel lösen beide Probleme.

Verwende `Super + A` und dann `Super + C`, um alles in einem fokussierten Textfeld oder einer anderen App zu kopieren, die `Ctrl + A` unterstützt. In einem Terminal springt `Ctrl + A` an den Anfang der Befehlszeile, statt ihren Text auszuwählen.

_Beachte, dass die meisten [Coding-Agenten](32-ai.md) `Ctrl + V` zum Einfügen von Bildern verwenden, aber `Super + V` zum Einfügen von Text._

### Verlauf der Zwischenablage

`Super + Ctrl + V` öffnet den Verlauf der Zwischenablage, der von der Omarchy-Shell bereitgestellt wird und sowohl für Text als auch für Bilder funktioniert.

| Taste | Funktion |
| --- | --- |
| `Return` | Den Eintrag direkt in die App einfügen, in der du gerade warst |
| `Shift + Return` | Ihn nur in die Zwischenablage kopieren |
| `Alt + Return` | Ihn öffnen |
| `Delete` | Ihn aus dem Verlauf entfernen |
| `Shift + Delete` | Den gesamten Verlauf leeren |

![Der Verlauf der Zwischenablage mit den letzten Kopien und einer Vorschau des ausgewählten Eintrags](images/clipboard-history.webp)

Du kannst den Verlauf auch durchsuchen, indem du einfach anfängst zu tippen:

![Der Verlauf der Zwischenablage, durch Eingabe von "reminder" auf einen Eintrag eingegrenzt](images/clipboard-history-search.webp)
