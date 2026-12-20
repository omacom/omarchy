# Klembord

Omarchy geeft je één set klembordsneltoetsen die (bijna) overal werkt, ook in de terminal, plus een klembordgeschiedenis die zowel tekst als afbeeldingen bewaart.

| Sneltoets | Functie |
| ------- | ----------- |
| `Super + A` | Alles selecteren |
| `Super + C` | Kopiëren |
| `Super + X` | Knippen |
| `Super + V` | Plakken |
| `Super + Ctrl + V` | Klembordgeschiedenis |

Normaal heb je op Linux `Ctrl + Shift + C/V` nodig om te kopiëren en plakken in de terminal en `Ctrl + C/V` om dat overal anders te doen. Dat is moeilijk wennen voor iedereen die niet met Linux geboren en getogen is! Net als de overstap van Super naar Ctrl als je van de Mac komt. De uniforme sneltoetsen verhelpen beide problemen.

Gebruik `Super + A` en daarna `Super + C` om alles te kopiëren in een gefocust tekstveld of een andere app die `Ctrl + A` ondersteunt. In een terminal ga je met `Ctrl + A` naar het begin van de opdrachtregel in plaats van de tekst ervan te selecteren.

_Let op: de meeste [codeeragents](32-ai.md) gebruiken `Ctrl + V` om afbeeldingen te plakken, maar `Super + V` om tekst te plakken._

### Klembordgeschiedenis

`Super + Ctrl + V` opent de klembordgeschiedenis, die wordt geleverd door de Omarchy-shell en zowel voor tekst als afbeeldingen werkt.

| Toets | Functie |
| --- | --- |
| `Return` | Plak het item rechtstreeks in de app waarin je was |
| `Shift + Return` | Kopieer het alleen naar het klembord |
| `Alt + Return` | Open het |
| `Delete` | Verwijder het uit de geschiedenis |
| `Shift + Delete` | Wis de volledige geschiedenis |

![De klembordgeschiedenis met een lijst van recente kopieën en een voorvertoning van het geselecteerde item](images/clipboard-history.webp)

Je kunt de geschiedenis ook doorzoeken door gewoon te beginnen met typen:

![De klembordgeschiedenis versmald tot één item door "reminder" te typen](images/clipboard-history-search.webp)
