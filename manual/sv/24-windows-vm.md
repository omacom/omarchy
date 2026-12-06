# Windows VM

När det finns ett Windows-program du absolut måste ha, som Microsoft Office, kan du köra Windows 11 i en virtuell maskin (VM) direkt på ditt Omarchy-skrivbord. Den är avsedd för vanliga program: det finns ingen GPU-passthrough, så den passar inte för spel eller videoredigering. Den finns bara för x86_64-maskiner.

## Installera

Innan du börjar, kontrollera två saker:

- **Virtualisering.** Din maskin behöver KVM, virtualiseringen som är inbyggd i Linux, vilket de flesta maskiner stöder. Den är ibland avstängd i BIOS, och installationsprogrammet talar om för dig om så är fallet.
- **Diskutrymme.** Du behöver så mycket som du ger Windows, plus ungefär 10GB för själva avbilden.

Sedan:

1. Välj _Install > Windows_ från Omarchy-menyn (`Super + Space`).
2. Svara på hur mycket RAM, hur många CPU-kärnor och hur mycket disk du vill ge den (64GB eller mer är det förnuftiga minimumet).
3. Välj ett Windows-användarnamn och lösenord. Lämna dem tomma så får du `docker` / `admin`.
4. Vänta på nedladdningen. 10-15 minuter är normalt, och du kan följa förloppet i webbläsaren på `http://127.0.0.1:8006`. Webbläsaren frågar efter samma användarnamn och lösenord innan den öppnar konsolen.

![Ett Windows-skrivbord med Outlook öppet, som körs i ett fönster på Omarchy](images/windows-vm.webp)

## Använda den

När den är installerad startar du _Windows_ från Omarchy-menyn (`Super + Space`). Det startar VM om den inte redan körs och ansluter dig till den i helskärm via RDP, Windows eget protokoll för fjärrskrivbord. Ge den 15-30 sekunder vid en kallstart.

Sessionen tar med ljud, din mikrofon och ett delat urklipp, så att kopiera text mellan Linux och Windows bara fungerar. Upplösningen följer ditt fönster, och Omarchy skickar vidare din bildskärmsskalning, så det blir inte en suddig röra på en HiDPI-skärm.

När du stänger fönstret stängs VM av automatiskt. Om du hellre låter den fortsätta köra, säg att du har något som jobbar på där inne, startar du den med `omarchy windows vm launch --keep-alive` i stället.

Resten av kontrollerna finns på samma kommando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dela filer

Katalogen `~/Windows` i din hemkatalog delas automatiskt med VM. Lägg filer där om du vill att de ska vara tillgängliga för Windows. VM:s egen virtuella disk bor i `~/.windows`.

Windows kan inte nå något annat i ditt filsystem, så du är säker från allt otäckt på Windows-sidan. Inget i ditt nätverk kan nå Windows heller: dess portar svarar bara på localhost, och webbkonsolen på port 8006 frågar efter Windows-användarnamnet och lösenordet, så ett annat lokalt konto kan inte styra VM.

Båda mapparna kan vara symlänkar till kataloger du äger, vilket är praktiskt när du vill ha den virtuella disken på en större enhet. Installationsprogrammet mäter ledigt utrymme på det filsystem som faktiskt innehåller `~/.windows`. Håll de två som separata kataloger, och lägg inte den ena inuti den andra: borttagning tömmer diskkatalogen och behåller den delade, och Omarchy vägrar ta bort något om den inte kan skilja de två åt.

## Licensiering

Versionen som installeras är Windows 11 Pro, oaktiverad. Du behöver din egen licensnyckel för att använda de låsta funktionerna.

Om den här datorn levererades med Windows finns OEM-nyckeln fortfarande i den fasta programvaran även efter att du installerat Omarchy. Skriv ut den med `omarchy windows key`. Den nyckeln är bunden till den här maskinen. Den aktiverar Windows som installerats om på den här hårdvaran, men den aktiverar vanligtvis inte VM.

## Ändra eller ta bort den

För att ändra resurstillsdelningen senare kör du `omarchy windows vm install` i en terminal, vilket skriver om konfigurationen för VM utifrån dina svar.

VM:s Docker Compose-fil finns på `/var/lib/omarchy/windows/docker-compose.yml` och ägs av root, så en process som körs som du inte kan skriva om den. Om du behöver redigera den för hand (till exempel för att montera en USB-enhet) redigerar du den med `sudo` och ser alla alternativ på [Dockur Windows-projektet](https://github.com/dockur/windows).

För att bli av med alltihop använder du _Remove > Windows_ från Omarchy-menyn. Det raderar VM:s disk i `~/.windows` och allt som installerats inuti Windows, så kopiera ut allt du behöver ur VM först. Din delade `~/Windows`-mapp lämnas i fred.
