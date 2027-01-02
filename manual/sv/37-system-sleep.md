# Energi, viloläge och dvala

Det här kapitlet handlar om hur din dator sparar ström: vilken energiprofil den kör med, viloläge (där din session behålls i minnet) och dvala (där din session sparas till disk och datorn stängs av). Viloläge är på som standard. Dvala kräver ett kommando för att sättas upp. Om något av dem krånglar på din hårdvara kan du stänga av det.

### Energiprofiler

En energiprofil väger prestanda mot batteritid. På en bärbar dator kommer Omarchy ihåg din profil separat för när den är inkopplad och när den körs på batteri, och växlar mellan de två när du kopplar in eller ur. Från start betyder det prestanda på AC och balanserat på batteri.

Det snabbaste sättet att ändra den är energipanelen i det översta fältet (`Super + Ctrl + P`), som listar profilerna din dator erbjuder. Om din bärbara dator har en prestandatangent går den igenom dem i tur och ordning. På bärbara datorer som stöds ställer den också in en laddningsgräns, med påfyllning till 100% för när du reser.

![Energipanelen som visar batteriladdning, hälsa, en dags batterihistorik och de tre energiprofilerna](images/power-panel.webp)

Från terminalen:

| Kommando | Vad det gör |
| --- | --- |
| `omarchy powerprofiles list` | Visar profilerna din dator erbjuder |
| `omarchy powerprofiles set autodetect power-saver` | Ställer in profilen för det läge du befinner dig i just nu |
| `omarchy powerprofiles set battery power-saver` | Ställer in profilen för ett läge utifrån namn, utan att koppla ur något |

Vad du än väljer är det du får tillbaka nästa gång du befinner dig i det läget.

På en dator med väldigt lite minne, eller en som ska ge allt den har till ett enda jobb, kan du köra Omarchy helt utan det översta fältet, panelerna och animationerna. Se [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slå på/av viloläge

Viloläge finns i systemmenyn, under _System_ i Omarchy-menyn eller på `Super + Esc`. Att stänga locket på en bärbar dator som körs på batteri försätter den också i viloläge (se [skärmar](34-monitors.md#extending-and-mirroring-laptop-displays) för vad locket gör när du är inkopplad).

Om viloläge inte fungerar konsekvent på din dator kör du `omarchy toggle suspend` i terminalen för att dölja alternativet från systemmenyn. Samma kommando tar tillbaka det.

### Slå på/av dvala

Dvala är inte uppsatt förrän du ber om det:

1. Se till att du har diskutrymmet. Dvala skapar en `/swap`-volym på din startenhet i samma storlek som ditt RAM, så på en dator med 32GB behöver du alltid ha 32GB+ ledigt för det.
2. Kör `omarchy hibernation setup` i terminalen.
3. Leta efter alternativet för dvala i systemmenyn (_System_ eller `Super + Esc`) och se om det fungerar konsekvent på ditt system.

Om det inte gör det tar du bort det igen med `omarchy hibernation remove`.

Dvala fungerar med båda starthanterarna (systemd-boot eller Limine), men inte medan [Secure Boot](49-security.md#secure-boot) är på, och det är inte tillgängligt på Apple Silicon-Macar.

### NVIDIA DGX Spark och andra GB10-datorer

På NVIDIA GB10-datorer, som DGX Spark och ASUS Ascent GX10, är viloläge och dvala avstängda, precis som i NVIDIAs DGX OS, eftersom vila ännu inte har visat sig fungera på den hårdvaran. Omkopplaren för viloläge och uppsättningen av dvala gäller inte där.

För att slå på vila igen ändå tar du bort `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`. Viloläge kommer då tillbaka till menyn, och dvala kan sättas upp som på andra datorer. Att köra `sudo omarchy apply hardware --install-user "$USER"` lägger tillbaka filen.
