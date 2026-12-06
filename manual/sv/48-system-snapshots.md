# Systemögonblicksbilder

En ögonblicksbild är en sparad kopia av ditt system som du kan starta tillbaka in i när något går sönder. Omarchy tar en automatiskt före varje uppdatering, så en dålig uppdatering är aldrig mer än en omstart bort från att ångras. Du kan ta en egen när som helst med `omarchy snapshot create`.

En ögonblicksbild omfattar systemet, inte dina egna filer. Den tar tillbaka rotfilsystemet, där operativsystemet och dess paket finns, men inte `/home`. Så den är lösningen på en trasig systemuppdatering, och inte ett sätt att få tillbaka förlorade personliga filer. För dem behöver du en egen säkerhetskopia: se [ögonblicksbilder är inte säkerhetskopior](#snapshots-are-not-backups).

## Vilken starthanterare har du?

Starthanteraren är det lilla program som startar Omarchy när datorn slås på, och det är också där ögonblicksbilderna listas vid start. Omarchy använder en av två, och stegen skiljer sig åt. Kör `omarchy boot backend` för att se vilken du har:

| Den skriver ut | Du har | Finns på |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nya UEFI-installationer |
| `limine` | Limine | Äldre installationer, BIOS-datorer och Intel-Macar |

## Med systemd-boot

1. **Starta ögonblicksbilden.** Välj _System > Snapshots_ i Omarchy-menyn (`Super + Space`) och välj den ögonblicksbild du vill starta in i. Datorn startar om in i den en gång. Om systemet inte startar tillräckligt långt för det håller du ned `Space` medan datorn startar för att se startmenyn, där varje ögonblicksbild listas med den nyaste först tillsammans med dess Omarchy-version och datum.
2. **Prova den.** En ögonblicksbild startar med ett tillfälligt lager ovanpå, så du kan använda den som vanligt, men allt du ändrar är borta vid nästa omstart.
3. **Gör den till ditt system.** Klicka på aviseringen som visas när du loggar in, välj _System > Snapshots > Restore This Snapshot_, eller kör `omarchy snapshot restore`. Återställningen sker medan datorn startar om.

Systemet som det var före återställningen finns kvar i startmenyn som _Before restore_, och `omarchy snapshot restore backup` sätter tillbaka det.

Från terminalen:

| Kommando | Vad det gör |
| --- | --- |
| `omarchy snapshot list` | Listar de ögonblicksbilder du kan starta |
| `omarchy snapshot boot 12` | Startar om in i ögonblicksbild 12 en gång |
| `omarchy snapshot restore 12` | Gör ögonblicksbild 12 till systemet vid nästa omstart |
| `omarchy snapshot restore --cancel` | Ändrar dig före den omstarten |

## Med Limine

1. **Öppna startmenyn.** Den är dold som standard, så tryck på valfri tangent så snart Limine startar för att ta fram den.
2. **Starta ögonblicksbilden.** Välj den ögonblicksbild du vill starta in i utifrån datum och version. Vilken version av Omarchy som gällde vid tidpunkten för ögonblicksbilden visas i det nedre vänstra hörnet.

![Limine-startmenyn med en lista med daterade ögonblicksbilder under Omarchy](images/snapshots-bootloader.webp)

3. **Gör den till ditt system.** När du har loggat in dyker en avisering upp som talar om för dig att du befinner dig i en startbar ögonblicksbild. Klicka på den för att starta återställningen, eller kör `omarchy snapshot restore`.

![En avisering som säger att du är i en ögonblicksbild och bör återställa den innan du startar om](images/snapshots-restore.webp)

En Limine-installation flyttar till systemd-boot när du kör _Setup > Security > Secure Boot_ (se [Secure Boot](49-security.md#secure-boot)). Den flytten kan inte ångras och raderar de ögonblicksbilder som togs före den, så se till att du inte behöver någon av dem först.

## Vad en återställning inte rör

Eftersom `/home` inte rullas tillbaka kan två saker överraska dig efter en återställning:

- **Din katalog `~/.config` behålls som den är.** Om du rullar tillbaka till en tidigare version av ett bibliotek eller ett program som lagrar sina konfigurationsfiler i ett nyare format måste du reda ut det manuellt.
- **Omarchys register över vilka migreringar som har körts behålls också.** Det finns i din hemkatalog, så migreringar som kördes efter att ögonblicksbilden togs förblir markerade som klara, även om de ändringar de gjorde i rotfilsystemet har rullats tillbaka, och nästa `omarchy update` kommer inte att köra dem igen. Så om du uppdaterar igen efter en återställning och något som en tidigare uppdatering hade ställt in fortfarande saknas är det den troliga orsaken.

## Ögonblicksbilder är inte säkerhetskopior

Ögonblicksbilder skyddar systemet, inte ditt arbete. De inkluderar inte din hemkatalog, och de finns på samma enhet som allt annat, så de kan inte ta tillbaka en fil du raderade, och de är borta om enheten dör eller den bärbara datorn blir stulen. Omarchy säkerhetskopierar inte dina filer åt dig. Du måste välja ett sätt och ställa in det.

Sakerna som är värda att behålla finns alla i din hemkatalog: dina dokument, bilder och projekt, dina inställningar i `~/.config` och dina nycklar i `~/.ssh`. Tre enkla sätt att behålla en andra kopia:

- **Synka till molnet.** Installera Dropbox med _Install > Service > Dropbox_ och behåll dina dokument i dess mapp. Se [kommersiella appar och tjänster](22-commercial-apps-services.md).
- **Kopiera till en extern enhet.** Anslut den och kontrollera var den visas i Files. Om den monteras på `/run/media/$USER/Backup` kör du `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Senare körningar kopierar ändrade filer och behåller filer som du har raderat från den bärbara datorn. Använd en krypterad enhet om du kopierar känsliga filer, såsom SSH-nycklar.
- **Kopiera till en annan dator.** Samma `rsync` fungerar över SSH: `rsync -a ~/Work/ nas:Work/`. För en mapp som du vill spegla kontinuerligt medan du arbetar, se `rsw` i [skalfunktioner](28-shell-functions.md).

Kod är säkrast pushad till en git-remote. För vilka inställningsfiler som är dina att behålla, se [dotfiles](44-dotfiles.md).

Oavsett vilket du väljer täcker en säkerhetskopia som ligger i samma väska som den bärbara datorn bara hälften av vad som kan gå fel.
