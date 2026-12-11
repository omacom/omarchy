# Ström, viloläge och dvala

Det här kapitlet handlar om hur din dator sparar ström: energiprofilen den kör med, viloläge (sömn, där din session behålls i minnet) och dvala (din session sparas till disk och datorn stängs av). Viloläge är på som standard. Dvala kräver ett kommando för att ställas in. Om något av dem krånglar på din hårdvara kan du stänga av det.

### Energiprofiler

En energiprofil väger prestanda mot batteritid. På en bärbar dator kommer Omarchy ihåg din profil separat för när den är inkopplad och när den körs på batteri, och växlar mellan de två när du kopplar in och ur. Direkt ur lådan betyder det prestanda på nätström och balanserat på batteri.

Det snabbaste sättet att ändra den är energipanelen i det övre fältet (`Super + Ctrl + P`), som listar profilerna din dator erbjuder. På bärbara datorer som stöds ställer den också in en laddningsgräns, med uppladdning till 100% för när du reser.

![Energipanelen som visar batteriladdning, hälsa, en dags batterihistorik och de tre energiprofilerna](images/power-panel.webp)

Från terminalen:

| Kommando | Vad det gör |
| --- | --- |
| `omarchy powerprofiles list` | Visar profilerna din dator erbjuder |
| `omarchy powerprofiles set autodetect power-saver` | Ställer in profilen för det läge du befinner dig i just nu |
| `omarchy powerprofiles set battery power-saver` | Ställer in profilen för ett läge efter namn, utan att koppla ur något |

Vad du än väljer är det vad du får tillbaka nästa gång du befinner dig i det läget.

På en dator med väldigt lite minne, eller en som ska ge allt den har till ett enda jobb, kan du köra Omarchy helt utan det övre fältet, panelerna och animationerna. Se [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Aktivera/avaktivera viloläge

Viloläge finns i systemmenyn, under _System_ i Omarchy-menyn eller med `Super + Esc`. Att stänga locket på en bärbar dator på batteri försätter den också i viloläge (se [skärmar](34-monitors.md#extending-and-mirroring-laptop-displays) för vad locket gör när du är inkopplad).

Om viloläget inte fungerar pålitligt på din dator kör du `omarchy toggle suspend` i terminalen för att dölja alternativet från systemmenyn. Samma kommando tar tillbaka det.

### Aktivera/avaktivera dvala

Dvala är inte inställd förrän du ber om det:

1. Se till att du har diskutrymme. Dvala skapar en `/swap`-volym på din startenhet i samma storlek som ditt RAM, så på en 32GB-dator behöver du alltid ha 32GB+ ledigt för den.
2. Kör `omarchy hibernation setup` i terminalen.
3. Leta efter alternativet för dvala i systemmenyn (_System_ eller `Super + Esc`) och se om det fungerar pålitligt på ditt system.

Om det inte gör det tar du bort det igen med `omarchy hibernation remove`.

Dvala fungerar med båda starthanterarna (systemd-boot eller Limine), men inte medan [Secure Boot](49-security.md#secure-boot) är på, och det är inte tillgängligt på Apple Silicon-Macar.

### NVIDIA DGX Spark och andra GB10-datorer

På NVIDIA GB10-datorer, som DGX Spark och ASUS Ascent GX10, är viloläge och dvala avstängda, precis som i NVIDIA:s DGX OS, eftersom vila ännu inte har visat sig fungera på den hårdvaran. Växlingen för viloläge och inställningen av dvala gäller inte där.

För att slå på vila igen ändå tar du bort `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`. Viloläget kommer då tillbaka till menyn, och dvala kan ställas in som på andra datorer. Att köra `sudo omarchy apply hardware --install-user "$USER"` sätter tillbaka filen.
