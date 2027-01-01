# Systemögonblicksbilder

En ögonblicksbild är en sparad kopia av ditt system som du kan starta tillbaka in i när något går sönder. Omarchy tar automatiskt en före varje uppdatering, så en dålig uppdatering är aldrig mer än en omstart bort från att ångras. Du kan ta en egen när som helst med `omarchy snapshot create`.

En ögonblicksbild täcker systemet, inte dina egna filer. Den tar tillbaka rotfilsystemet, där operativsystemet och dess paket finns, men inte `/home`. Så den är lösningen för en trasig systemuppdatering, och inte ett sätt att återfå förlorade personliga filer. För dem behöver du en egen säkerhetskopia: se [ögonblicksbilder är inte säkerhetskopior](#snapshots-are-not-backups).

## Vilken starthanterare har du?

Starthanteraren är det lilla programmet som startar Omarchy när datorn slås på, och det är också där ögonblicksbilder listas vid starten. Omarchy använder en av två, och stegen skiljer sig åt. Kör `omarchy boot backend` för att se vilken du har:

| Den skriver ut | Du har | Finns på |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nya UEFI-installationer |
| `limine` | Limine | Äldre installationer, BIOS-maskiner och Intel-Macar |

## Med systemd-boot

1. **Starta från ögonblicksbilden.** Välj _System > Snapshots_ i Omarchy-menyn (`Super + Space`) och välj den ögonblicksbild du vill starta från. Datorn startar om in i den en gång. Om systemet inte startar tillräckligt långt för det håller du ned `Space` medan datorn startar för att se startmenyn, där varje ögonblicksbild listas med den nyaste först tillsammans med dess Omarchy-version och datum.
2. **Prova den.** En ögonblicksbild startar med ett tillfälligt lager ovanpå, så du kan använda den som vanligt, men allt du ändrar är borta vid nästa omstart.
3. **Gör den till ditt system.** Klicka på aviseringen som visas när du loggar in, välj _System > Snapshots > Restore This Snapshot_ eller kör `omarchy snapshot restore`. Återställningen sker medan datorn startar om.

Systemet så som det var före återställningen finns kvar i startmenyn som _Before restore_, och `omarchy snapshot restore backup` tar tillbaka det.

Från terminalen:

| Kommando | Vad det gör |
| --- | --- |
| `omarchy snapshot list` | Listar de ögonblicksbilder du kan starta från |
| `omarchy snapshot boot 12` | Startar om in i ögonblicksbild 12 en gång |
| `omarchy snapshot restore 12` | Gör ögonblicksbild 12 till systemet vid nästa omstart |
| `omarchy snapshot restore --cancel` | Låter dig ändra dig före den omstarten |

## Med Limine

1. **Öppna startmenyn.** Den är dold som standard, så tryck på valfri tangent så snart Limine startar för att visa den.
2. **Starta från ögonblicksbilden.** Välj den ögonblicksbild du vill starta från utifrån datum och version. Vilken version av Omarchy som gällde när ögonblicksbilden togs visas i det nedre vänstra hörnet.

   ![Startmenyn i Limine med en lista över daterade ögonblicksbilder under Omarchy](images/snapshots-bootloader.webp)

3. **Gör den till ditt system.** När du har loggat in dyker en avisering upp som talar om att du befinner dig i en startbar ögonblicksbild. Klicka på den för att starta återställningen, eller kör `omarchy snapshot restore`.

   ![En avisering som säger att du befinner dig i en ögonblicksbild och bör återställa den innan du startar om](images/snapshots-restore.webp)

En Limine-installation går över till systemd-boot när du kör _Setup > Security > Secure Boot_ (se [Secure Boot](49-security.md#secure-boot)). Den övergången går inte att ångra och raderar de ögonblicksbilder som togs före den, så se först till att du inte behöver någon av dem.

## Vad en återställning inte rör

Eftersom `/home` inte återställs kan två saker överraska dig efter en återställning:

- **Din katalog `~/.config` behålls som den är.** Om du går tillbaka till en tidigare version av ett bibliotek eller ett program som lagrar sina konfigurationsfiler i ett nyare format får du reda ut det manuellt.
- **Omarchys uppgifter om vilka migreringar som har körts behålls också.** De finns i din hemkatalog, så migreringar som kördes efter att ögonblicksbilden togs förblir markerade som klara, även om ändringarna de gjorde i rotfilsystemet har återställts, och nästa `omarchy update` kommer inte att köra dem igen. Så om du uppdaterar igen efter en återställning och något som en tidigare uppdatering hade ställt in fortfarande saknas är det den troliga orsaken.

## Ögonblicksbilder är inte säkerhetskopior

Ögonblicksbilder skyddar systemet, inte ditt arbete. De omfattar inte din hemkatalog, och de ligger på samma disk som allt annat, så de kan inte ta tillbaka en fil som du har raderat, och de är borta om disken dör eller den bärbara datorn blir stulen. Omarchy säkerhetskopierar inte dina filer åt dig. Du måste välja ett sätt och ställa in det.

Det som är värt att behålla finns allt i din hemkatalog: dina dokument, bilder och projekt, dina inställningar i `~/.config` och dina nycklar i `~/.ssh`. Tre enkla sätt att behålla en andra kopia:

- **Synka till molnet.** Installera Dropbox med _Install > Service > Dropbox_ och förvara dina dokument i dess mapp. Se [kommersiella appar och tjänster](22-commercial-apps-services.md).
- **Kopiera till en extern disk.** Anslut den och kontrollera var den visas i Files. Om den monteras på `/run/media/$USER/Backup` kör du `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Senare körningar kopierar ändrade filer och behåller filer som du har raderat från den bärbara datorn. Använd en krypterad disk om du kopierar känsliga filer, till exempel SSH-nycklar.
- **Kopiera till en annan dator.** Samma `rsync` fungerar över SSH: `rsync -a ~/Work/ nas:Work/`. För en mapp som du vill spegla kontinuerligt medan du arbetar, se `rsw` i [skalfunktioner](28-shell-functions.md).

Kod är säkrast om du pushar den till en git-fjärr. För vilka inställningsfiler som är dina att behålla, se [dotfiles](44-dotfiles.md).

Vilket du än väljer täcker en säkerhetskopia som ligger i samma väska som den bärbara datorn bara hälften av det som kan gå fel.
