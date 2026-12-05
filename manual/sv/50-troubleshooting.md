# Felsökning

Det här kapitlet är för när något är trasigt. Hitta ditt symtom nedan. För frågor av typen ”hur gör jag för att ...” kan du se [vanliga frågor](51-faq.md).

Om ditt problem inte finns här kör du `omarchy debug` i en terminal. Välj _Ladda upp logg_ och dela länken i #omarchy-help på [Discord](https://omarchy.org/discord). Om du är offline väljer du _Spara i aktuell katalog_ och delar loggen när du är online igen.

## Installation och uppstart

### USB-minnet startar inte

Stäng av **Secure Boot** i UEFI-inställningarna (firmwarens inställningsskärm, även kallad BIOS) innan du startar från minnet, men låt **TPM 2.0** vara på. Installationsprogrammet kan inte starta med Secure Boot på. Du [ställer in Secure Boot](49-security.md#secure-boot) igen när Omarchy väl är installerat. Se [Installera Omarchy](02-getting-started.md).

### Jag kan inte skriva in disklösenordet vid start

Du använder förmodligen ett Bluetooth-tangentbord. Disklösenordet kan inte anges från ett sådant vid start, precis som du inte kan använda ett Bluetooth-tangentbord för att gå in i BIOS på en PC. Använd ett tangentbord med kabel eller en 2.4GHz-dongel. Se [Installera Omarchy](02-getting-started.md).

### Windows har försvunnit från startmenyn

Kör `omarchy boot backend` för att se vilken bootloader du har. Med `systemd-boot` håller du in `Space` medan datorn startar för att visa menyn, och om Windows inte finns med i listan väljer du i stället Windows Boot Manager från datorns egen startmeny. Med `limine` kör du `limine-scan` för att lägga till Windows. Se [dubbelstart](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows frågar efter en BitLocker-återställningsnyckel

Det händer när Windows med BitLocker startas från Omarchys startmeny. Starta det från datorns egen startmeny i stället. Se [dubbelstart](04-dual-boot-install.md#turning-bitlocker-back-on).

### Installationen av Secure Boot misslyckas eller rapporterar ett fel

Se [felsökningstabellen för Secure Boot](49-security.md#troubleshooting).

## Uppdateringar

### En uppdatering förstörde mitt system

Rulla tillbaka till ögonblicksbilden som togs precis före uppdateringen: se [systemögonblicksbilder](48-system-snapshots.md). Om det inte löser problemet kör du `omarchy debug`, väljer _Ladda upp logg_ och delar länken i #omarchy-help på [Discord](https://omarchy.org/discord). Som sista utväg lägger `omarchy reinstall` tillbaka alla standardpaket och all standardkonfiguration, och skriver över dina egna konfigurationsändringar. Se [återställa till standardvärdena](44-dotfiles.md#resetting-to-the-defaults).

## Logga in

### Mitt lösenord nekas vid inloggning eller sudo

Du skrev förmodligen in det fel tio gånger och blev utelåst. Utlåsningen försvinner av sig själv efter två minuter.

Om du har ett annat administratörskonto trycker du på `Ctrl + Alt + F2` för att logga in med det vid en textkonsol och kör `sudo faillock --reset --user <your-username>`. Annars väntar du tills utlåsningen har försvunnit innan du försöker igen.

### Mitt lösenord accepteras, men jag kommer tillbaka till inloggningsskärmen

En trasig fil för sessionsmiljön kan hindra skrivbordet från att starta även när ditt lösenord är rätt. Det här är särskilt värt att kontrollera efter att du har redigerat `~/.config/uwsm/env.d/`.

Tryck på `Ctrl + Alt + F2`, logga in med ditt vanliga användarnamn och lösenord, och inspektera användarjournalen för den aktuella uppstarten:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Leta efter ett fel som namnger en av dina miljöfiler, som `bad substitution`, precis före ett meddelande om att markeringen för miljöutdata inte hittades. Flytta den filen ut ur `env.d` innan du försöker logga in igen. Om felet till exempel namnger `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, sessionshanteraren som startar skrivbordet, hoppar över en fil med ett syntaxfel, men ett allvarligt fel som bara visar sig medan filen körs, som `bad substitution`, kan ändå hindra skrivbordet från att starta. En återställning till en systemögonblicksbild reparerar inte de här filerna, eftersom `/home` inte rullas tillbaka.

När du kan logga in igen rättar du den sparade kopian innan du flyttar tillbaka den. `sh -n` fångar syntaxfel utan att köra filen, men kan inte fånga alla fel som uppstår när den läses in. Håll en fungerande terminal öppen medan du testar ändringar.

### Skrivbordet startar inte, eller maskinen har för lite minne för det

Tiny är Omarchy med allt utom fönsterhanteraren borttaget. Du får Hyprland med dina snabbtangenter och riktiga fönster, ett litet statusfält med arbetsytorna, klockan och batteriet, och en liten startare på `Super + Space` som öppnar appar och startar om eller stänger av. Det övre fältet, panelerna, aviseringarna och animationerna förblir avstängda.

Du vill ha det i två fall: som en väg tillbaka in när hela skrivbordet inte kommer igång, eller för att köra en maskin med mycket lite minne (en bärbar dator med 2 GB, en Raspberry Pi) eller en som ska ge allt sitt minne till ett enda jobb, som en lokal modell.

För att komma in för en enda uppstart, när skrivbordet är trasigt:

1. Ta fram startmenyn när datorn startar. På systemd-boot håller du in `Space`. På Limine trycker du på valfri tangent så snart den visas. (`omarchy boot backend` berättade vilket du har, tillbaka när allt fungerade; om du inte vet provar du båda.)
2. På systemd-boot väljer du _Tiny Omarchy_. På Limine trycker du på `e` på Omarchy-posten och lägger till `omarchy.tiny` i slutet av kärnans kommandorad.
3. Logga in, öppna en terminal och fixa det som är trasigt. Nästa uppstart är hela skrivbordet igen.

För att stanna i Tiny tills du säger något annat:

1. Öppna System-menyn (`Super + Escape`), håll in `Ctrl`, så förvandlas _Starta om_ till _Starta om till Tiny_. Eller kör `omarchy system tiny on`.
2. För att komma tillbaka kör du `omarchy system tiny off`, som startar om till hela skrivbordet.

`omarchy system tiny status` berättar vilket du är i och vilket nästa uppstart kommer att bli.

Några saker fungerar annorlunda i Tiny, eftersom delarna som normalt sköter dem inte körs:

- Att låsa med `Super + Ctrl + L`, stänga locket eller försätta maskinen i vila loggar ut dig till inloggningsskärmen. Ingenting låses när maskinen står oanvänd.
- Det finns inga aviseringar.
- Wi-Fi och Bluetooth ställs in från terminalen: `nmtui` för Wi-Fi, och `omarchy bluetooth start` för att sätta på Bluetooth innan du använder `omarchy bluetooth`.
- Allt som skulle visa en lösenordsfråga behöver i stället `sudo` i en terminal.
- Teman byts med `omarchy theme set`.

## Tangentbord och skärm

### Alla mina Super-snabbtangenter slutade fungera

På vissa bärbara datorer av typen ASUS ROG och TUF är `Fn + Super` en lättmissad kombination som växlar ett Windows-tangentlås i firmwaren (avsett för spelande, så att du inte lämnar ett spel av misstag). Ingenting på skärmen berättar att det har hänt. Medan låset är på skickar Super ingenting alls, så varje Omarchy-snabbtangent som använder Super slutar bara fungera, och det ser ut som om Hyprland har gått sönder.

Tryck på `Fn + Super` en gång innan du gräver i `~/.config/hypr/`, och om det inte ger tillbaka Super trycker du på den igen så att du inte lämnar låset på. Det här är inte Fn-lock, som bara ändrar vad F-tangentraden gör.

### Vissa appar är enorma på min skärm

GTK- och X11-appar ritas från början för en 2x-skärm. Om du har en 1x-skärm väljer du 1x för den i skärmpanelen (`Super + Ctrl + D`), och startar sedan om varje app som är för stor. Se [skärmar](34-monitors.md#when-some-apps-come-out-oversized).

För Spotify kan du använda `Ctrl + Minus` för att krympa gränssnittet (och `Ctrl + Plus` för att göra det större).

## Maskinvara

### Fungerar all min maskinvara?

Kör `omarchy rollcall` i en terminal. Den kontrollerar de saker som brukar saknas på ny eller ovanlig maskinvara, och säger godkänd, underkänd eller överhoppad för varje, med anledningen:

| Kontroll | Godkänd när |
| --- | --- |
| `wifi` | Wi-Fi-adaptern har en drivrutin och NetworkManager kan använda den |
| `bluetooth` | Bluetooth-styrenheten har en drivrutin och är påslagen |
| `audio-output` | Högtalare eller hörlurar når ljudsystemet |
| `audio-input` | Den inbyggda mikrofonen gör det också (bärbara datorer) |
| `panel` | Den inbyggda skärmen är ansluten (bärbara datorer) |
| `backlight` | Den inbyggda skärmens ljusstyrka kan ställas in (bärbara datorer) |
| `touchpad` | Den inbyggda styrplattan upptäcks (bärbara datorer) |
| `graphics` | Skrivbordet ritas av GPU:n, inte CPU:n |
| `battery` | Batteriladdning och batterihälsa kan läsas |
| `services` | Ingen systemtjänst har misslyckats |

Maskinvara som din maskin inte har hoppas över, och det gör också en radio som du själv har stängt av. Maskinvara som finns där utan en fungerande drivrutin är ett misslyckande.

Namnge kontrollerna för att bara köra vissa, som `omarchy rollcall wifi bluetooth`. Det ändrar ingenting och kräver inget lösenord.

Rapporten utelämnar allt personligt, som nätverksnamn, serienummer och ditt användarnamn, så du kan klistra in den rakt in i ett [GitHub-ärende](https://github.com/omacom/omarchy/issues) eller #omarchy-help på Discord.

### Wi-Fi, Bluetooth, ljudet eller styrplattan slutade precis fungera

Innan du startar om provar du att starta om den felande delen för sig. _Uppdatering > Maskinvara_ i Omarchy-menyn (`Super + Space`) har Wi-Fi, Bluetooth, Ljud och Styrplatta, och att läsa in en av dem på nytt löser de flesta ”det fungerade för fem minuter sedan”-situationer: ett Bluetooth-headset som inte vill ansluta igen, en styrplatta som dog efter vila, ljud som försvann när du kopplade ur en skärm.

### Mina externa högtalare spelar inte

Förmodligen för att de inte är inställda som primär utgång. Klicka på högtalarikonen på höger sida av det övre fältet, så öppnas volympanelen där du kan välja utgångsenhet (och mixa volymer per app också).

### Min bärbara dators högtalare låter fel

På vissa bärbara datorer tillämpar Omarchy automatiskt en högtalarinställning som korrigerar de inbyggda högtalarnas frekvenssvar. `omarchy audio tuning status` berättar om en sådan är aktiv på din maskin, och `omarchy audio tuning off` stänger av den om du hellre hör högtalarna råa.

### Vila och viloläge fungerar inte tillförlitligt

All maskinvara sover inte bra. Du kan dölja vila med `omarchy toggle suspend` och ta bort viloläge med `omarchy hibernation remove`. Se [energi, vila och viloläge](37-system-sleep.md).

### Kameran på min Intel Mac dyker inte upp

Dess firmware laddas ner när Macen väl har varit online. Se [FaceTime HD-kameran](05-mac-support.md#the-facetime-hd-camera).

## Appar

### 1Passwords auktoriseringsfrågor för SSH-agenten eller CLI:n visas inte

Det finns två möjliga anledningar:

1. Maskinvaruacceleration är avstängd. För att den fylliga godkännandefrågan ska visas måste _Inställningar > Avancerat > Använd maskinvaruacceleration_ vara påslaget i 1Password. Det här kräver en omstart för att börja fungera.
2. Du har inte startat 1Password sedan uppstarten. Starta det, så visas frågorna.

![1Passwords avancerade inställningar med Använd maskinvaruacceleration ikryssat](images/troubleshooting-1password.webp)
