# Systemvila

Omarchy har vänteläge aktiverat som standard, och viloläge så snart det har konfigurerats, men om du får problem med något av dem på din dator kan du stänga av dem.

På NVIDIA GB10-datorer, som DGX Spark och ASUS Ascent GX10, är vänteläge och viloläge avstängda, precis som i NVIDIA:s DGX OS, eftersom vila ännu inte har visat sig fungera på den hårdvaran. Växlingen för vänteläge och konfigurationen av viloläge gäller inte där. För att slå på vila igen tar du bort `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`; då kommer Suspend tillbaka till menyn, och viloläge kan konfigureras som på andra datorer. Om du kör `sudo omarchy apply hardware --install-user "$USER"` läggs filen tillbaka.

### Effektprofiler

På en bärbar dator minns Omarchy din effektprofil separat för när datorn är ansluten till ström och när den körs på batteri, och växlar mellan de två när du ansluter och kopplar ur. Direkt ur lådan betyder det prestanda på växelström och balanserat på batteri.

Det snabbaste sättet att ändra det är effektpanelen i den övre listen (`Super + Ctrl + P`), som listar profilerna din dator erbjuder. På bärbara datorer som stöds ställer den också in en laddningsgräns, med uppladdning till 100% för när du ska resa.

Du kan se vad din dator erbjuder med `omarchy powerprofiles list`, och ställa in den du vill ha för det läge du befinner dig i just nu med `omarchy powerprofiles set autodetect power-saver`. För att ställa in det andra läget utan att koppla ur något anger du det direkt: `omarchy powerprofiles set battery power-saver`. Vad du än väljer är det du får tillbaka nästa gång du befinner dig i det läget.

### Växla vänteläge

Du växlar vänteläge genom att köra `omarchy toggle suspend` från terminalen. Det visar/döljer bara alternativet under _System_ (eller `Super + Esc`), och sedan kan du se om det fungerar konsekvent på ditt system. Om inte kan du dölja det igen med samma kommando.

### Växla viloläge

Du konfigurerar viloläge genom att köra `omarchy hibernation setup` från terminalen (det är inte tillgängligt på Apple Silicon-Macar). Viloläge skapar en /swap-undervolym på din startenhet med storleken på din fysiska RAM-tilldelning, så se till att du har gott om utrymme över. På en 32GB-dator behöver du alltid ha 32GB+ ledigt för den här volymen. Viloläge fungerar med både systemd-boot och Limine, men inte medan [Secure Boot](48-security.md#secure-boot) är på.

När det är konfigurerat ser du alternativet för viloläge under _System_ (eller `Super + Esc`), och sedan kan du se om det fungerar konsekvent på ditt system. Om inte kan du ta bort det igen genom att köra `omarchy hibernation remove`.
