# Windows VM

När det finns ett Windows-program du absolut måste ha, som Microsoft Office, kan du köra Windows 11 i en virtuell maskin (VM) direkt på ditt Omarchy-skrivbord. Den är avsedd för vanliga program: det finns ingen GPU passthrough, så den lämpar sig inte för spel eller videoredigering. Den finns tillgänglig på x86_64- och aarch64-maskiner (installera Windows 11 on Arm på aarch64, inklusive Apple Silicon-Macar som kör Omarchy).

## Installera

Innan du börjar, kontrollera två saker:

- **Virtualisering.** Din maskin behöver KVM, virtualiseringen som är inbyggd i Linux, vilket de flesta maskiner har stöd för. På x86_64 är den ibland avstängd i BIOS; på aarch64 måste Linux starta med åtkomst till hypervisor-läget (EL2). Installationsprogrammet talar om för dig om KVM inte är tillgängligt.
- **Diskutrymme.** Du behöver så mycket som du ger Windows, plus cirka 10GB för själva avbildningen.

Sedan:

1. Välj _Install > Windows_ från Omarchy-menyn (`Super + Space`).
2. Ange hur mycket RAM, hur många CPU-kärnor och hur mycket diskutrymme du vill överlåta (64GB eller mer är en rimlig undre gräns).
3. Välj ett användarnamn och lösenord för Windows. Lämnar du dem blanka får du `docker` / `admin`.
4. Vänta på nedladdningen. 10-15 minuter är normalt, och du kan följa förloppet i webbläsaren på `http://127.0.0.1:8006`. Webbläsaren frågar efter samma användarnamn och lösenord innan den öppnar konsolen.

![Ett Windows-skrivbord med Outlook öppet, som körs i ett fönster på Omarchy](images/windows-vm.webp)

## Använda den

När den är installerad startar du _Windows_ från Omarchy-menyn (`Super + Space`). Det startar VM:en om den inte redan körs och ansluter dig till den i helskärm över RDP, Windows eget protokoll för fjärrskrivbord. Ge den 15-30 sekunder vid en kallstart.

Sessionen för med sig ljud, din mikrofon och ett delat urklipp, så att kopiera text mellan Linux och Windows bara fungerar. Upplösningen följer ditt fönster, och Omarchy för vidare din bildskärmsskalning, så det blir inte en suddig röra på en HiDPI-skärm.

När du stänger fönstret stängs VM:en av automatiskt. Om du hellre vill låta den fortsätta köra, säg att du har något som arbetar på därinne, startar du den i stället med `omarchy windows vm launch --keep-alive`.

Övriga kommandon finns på samma kommando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dela filer

Katalogen `~/Windows` i din hemkatalog delas automatiskt med VM:en. Lägg filer där om du vill att de ska vara tillgängliga för Windows. VM:ens egen virtuella disk ligger i `~/.windows`.

Windows kan inte nå något annat i ditt filsystem, så du är skyddad från allt otäckt på Windows-sidan. Inget på ditt nätverk kan nå Windows heller: dess portar svarar bara på localhost, och webbkonsolen på port 8006 frågar efter användarnamnet och lösenordet för Windows, så ett annat lokalt konto inte kan styra VM:en.

Båda mapparna kan vara symlänkar till kataloger som du äger, vilket är praktiskt när du vill ha den virtuella disken på en större enhet. Installationsprogrammet mäter ledigt utrymme på det filsystem som faktiskt innehåller `~/.windows`. Håll de två som separata kataloger, och placera inte den ena inuti den andra: borttagning tömmer diskkatalogen och behåller den delade, och Omarchy vägrar att ta bort något om det inte kan skilja de två åt.

## Licensiering

Versionen som installeras är Windows 11 Pro, oaktiverad. Du behöver din egen licensnyckel för att använda de spärrade funktionerna.

Om den här datorn levererades med Windows finns OEM-nyckeln fortfarande kvar i firmware även efter att du har installerat Omarchy. Skriv ut den med `omarchy windows key`. Den nyckeln är knuten till den här maskinen. Den aktiverar Windows som installeras om på den här hårdvaran, men den aktiverar vanligtvis inte VM:en.

## Ändra eller ta bort den

För att ändra resursallokeringen senare kör du `omarchy windows vm install` i en terminal, vilket skriver om VM:ens konfiguration utifrån dina svar.

VM:ens Docker Compose-fil ligger i `/var/lib/omarchy/windows/docker-compose.yml` och ägs av root, så en process som körs som du inte kan skriva om den. Om du behöver redigera den för hand (till exempel för att montera en USB-enhet) redigerar du den med `sudo` och ser alla alternativ hos [Dockur Windows-projektet](https://github.com/dockur/windows).

För att bli av med alltihop använder du _Remove > Windows_ från Omarchy-menyn. Det raderar VM:ens disk i `~/.windows` och allt som installerats inuti Windows, så kopiera ut allt du behöver från VM:en först. Din delade `~/Windows`-mapp lämnas i fred.
