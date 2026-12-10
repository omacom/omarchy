# Felsökning

Det här kapitlet är för när något är trasigt. Hitta ditt symtom nedan. För "hur gör jag..."-frågor, se [FAQ:n](51-faq.md).

Om ditt problem inte finns här kör du `omarchy debug` i en terminal. Välj _Upload log_ och dela länken i #omarchy-help på [Discord](https://omarchy.org/discord). Om du är offline väljer du _Save in current directory_ och delar loggen när du är tillbaka online.

## Installation och uppstart

### USB-minnet startar inte

Stäng av **Secure Boot** i dina UEFI-inställningar (skärmen för firmwareinställningar, även kallad BIOS) innan du startar från minnet, men låt **TPM 2.0** vara på. Installationsprogrammet kan inte starta med Secure Boot på. Du [ställer in Secure Boot](49-security.md#secure-boot) igen när Omarchy väl är installerat. Se [Installera Omarchy](02-getting-started.md).

### Jag kan inte skriva in disklösenordet vid start

Du använder förmodligen ett Bluetooth-tangentbord. Disklösenordet kan inte anges från ett sådant vid start, precis som du inte kan använda ett Bluetooth-tangentbord för att gå in i BIOS på en PC. Använd ett tangentbord med kabel eller en 2.4GHz-dongel. Se [Installera Omarchy](02-getting-started.md).

### Windows är borta från startmenyn

Kör `omarchy boot backend` för att se vilken bootloader du har. Med `systemd-boot` håller du ned `Space` medan datorn startar för att visa menyn, och om Windows inte finns med i listan väljer du Windows Boot Manager från datorns egen startmeny i stället. Med `limine` kör du `limine-scan` för att lägga till Windows. Se [dubbelstart](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows frågar efter en BitLocker-återställningsnyckel

Det händer när Windows med BitLocker startas från Omarchys startmeny. Starta det från datorns egen startmeny i stället. Se [dubbelstart](04-dual-boot-install.md#turning-bitlocker-back-on).

### Installationen av Secure Boot misslyckas eller rapporterar ett fel

Se [felsökningstabellen för Secure Boot](49-security.md#troubleshooting).

## Uppdateringar

### En uppdatering förstörde mitt system

Rulla tillbaka till ögonblicksbilden som togs precis före uppdateringen: se [systemögonblicksbilder](48-system-snapshots.md). Om det inte löser det kör du `omarchy debug`, väljer _Upload log_ och delar länken i #omarchy-help på [Discord](https://omarchy.org/discord). Som sista utväg sätter `omarchy reinstall` tillbaka alla standardpaket och all standardkonfiguration och skriver över dina egna konfigurationsändringar. Se [återställa till standardvärdena](44-dotfiles.md#resetting-to-the-defaults).

## Logga in

### Mitt lösenord avvisas vid inloggning eller sudo

Du skrev det förmodligen fel tio gånger och blev utelåst. Utlåsningen försvinner av sig själv efter två minuter.

Om du har ett annat administratörskonto trycker du på `Ctrl + Alt + F2` för att logga in på det vid en textkonsol och kör `sudo faillock --reset --user <your-username>`. Annars väntar du tills utlåsningen försvinner innan du försöker igen.

### Mitt lösenord accepteras, men jag kommer tillbaka till inloggningsskärmen

En trasig fil för sessionsmiljön kan hindra skrivbordet från att starta även när ditt lösenord är korrekt. Det är särskilt värt att kontrollera efter att du har redigerat `~/.config/uwsm/env.d/`.

Tryck på `Ctrl + Alt + F2`, logga in med ditt vanliga användarnamn och lösenord och granska användarjournalen för den aktuella uppstarten:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Leta efter ett fel som namnger en av dina miljöfiler, till exempel `bad substitution`, precis före ett meddelande om att markeringen för env-utdata inte hittades. Flytta ut den filen från `env.d` innan du försöker logga in igen. Om felet till exempel namnger `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, sessionshanteraren som startar skrivbordet, hoppar över en fil med ett syntaxfel, men ett allvarligt fel som bara visar sig medan filen körs, som `bad substitution`, kan fortfarande hindra skrivbordet från att starta. En återställning till en systemögonblicksbild reparerar inte dessa filer, eftersom `/home` inte återställs.

När du kan logga in igen rättar du den sparade kopian innan du flyttar tillbaka den. `sh -n` fångar syntaxfel utan att köra filen, men kan inte fånga alla fel som uppstår när den läses in. Ha en fungerande terminal öppen medan du testar ändringar.

### Skrivbordet startar inte, eller maskinen har för lite minne för det

Tiny är Omarchy med allt utom fönsterhanteraren borttaget. Du får Hyprland med dina snabbtangenter och riktiga fönster, en liten statusrad med arbetsytorna, klockan och batteriet, och en liten startare på `Super + Space` som öppnar appar och startar om eller stänger av. Den övre raden, panelerna, aviseringarna och animationerna förblir avstängda.

Du vill ha det i två fall: som en väg tillbaka in när det fullständiga skrivbordet inte kommer upp, eller för att köra en maskin med väldigt lite minne (en bärbar dator med 2 GB, en Raspberry Pi) eller en som ska ge allt sitt minne till ett enda jobb, som en lokal modell.

För att komma in för en enda uppstart, när skrivbordet är trasigt:

1. Ta fram startmenyn när datorn startar. På systemd-boot håller du ned `Space`. På Limine trycker du på valfri tangent så snart den visas. (`omarchy boot backend` talade om vilken du har, tillbaka när saker fortfarande fungerade; om du inte vet provar du båda.)
2. På systemd-boot väljer du _Tiny Omarchy_. På Limine trycker du på `e` på Omarchy-posten och lägger till `omarchy.tiny` i slutet av kärnans kommandorad.
3. Logga in, öppna en terminal och fixa det som är trasigt. Nästa uppstart är det fullständiga skrivbordet igen.

För att stanna i Tiny tills du säger något annat:

1. Öppna System-menyn (`Super + Escape`), håll ned `Ctrl`, så förvandlas _Reboot_ till _Reboot into Tiny_. Eller kör `omarchy system tiny on`.
2. För att komma tillbaka kör du `omarchy system tiny off`, som startar om till det fullständiga skrivbordet.

`omarchy system tiny status` talar om vilket du är i och vilket nästa uppstart blir.

Några saker fungerar annorlunda i Tiny, eftersom delarna som normalt sköter dem inte körs:

- Att låsa med `Super + Ctrl + L`, stänga locket eller gå ner i vänteläge loggar ut dig till inloggningsskärmen. Ingenting låses när maskinen står oanvänd, men på en bärbar dator släcks skärmen efter tio minuter utan att du skriver eller flyttar pekaren (att bara scrolla, klicka eller röra vid räcker inte), och valfri tangent tänder den igen. Videor och spel håller den tänd.
- Det finns inga aviseringar.
- Wi-Fi och Bluetooth ställs in från terminalen: `nmtui` för Wi-Fi, och `omarchy bluetooth start` för att slå på Bluetooth innan du använder `omarchy bluetooth`.
- Allt som skulle visa en lösenordsfråga kräver i stället `sudo` i en terminal.
- Teman byts med `omarchy theme set`.

## Tangentbord och skärm

### Alla mina Super-snabbtangenter slutade fungera

På vissa bärbara ASUS ROG- och TUF-datorer är `Fn + Super` en tangentkombination som är lätt att missa och som slår av och på ett Windows-tangentlås i firmware (avsett för spelande så att du inte lämnar ett spel av misstag). Ingenting på skärmen talar om att det har hänt. Medan låset är på skickar Super ingenting alls, så varje snabbtangent i Omarchy som använder Super bara slutar fungera, och det ser ut som att Hyprland gick sönder.

Tryck på `Fn + Super` en gång innan du gräver i `~/.config/hypr/`, och om det inte får tillbaka Super trycker du på den igen så att du inte lämnar låset på. Det här är inte Fn-lock, som bara ändrar vad F-tangentraden gör.

### Vissa appar är enorma på min skärm

GTK- och X11-appar ritas från början för en 2x-skärm. Om du sitter på en 1x-skärm väljer du 1x för den i skärmpanelen (`Super + Ctrl + D`), och startar sedan om alla appar som är för stora. Se [skärmar](34-monitors.md#when-some-apps-come-out-oversized).

För Spotify kan du använda `Ctrl + Minus` för att krympa gränssnittet (och `Ctrl + Plus` för att göra det större).

## Hårdvara

### Fungerar all min hårdvara?

Kör `omarchy rollcall` i en terminal. Det kontrollerar sakerna som brukar saknas på ny eller ovanlig hårdvara, och anger pass, fail eller skip för varje, med orsaken:

| Kontroll | Godkänd när |
| --- | --- |
| `wifi` | Wi-Fi-adaptern har en drivrutin och NetworkManager kan använda den |
| `bluetooth` | Bluetooth-styrenheten har en drivrutin och är påslagen |
| `audio-output` | Högtalare eller hörlurar når ljudsystemet |
| `audio-input` | Den inbyggda mikrofonen gör det också (bärbara datorer) |
| `panel` | Den inbyggda skärmen är ansluten (bärbara datorer) |
| `backlight` | Den inbyggda skärmens ljusstyrka kan ställas in (bärbara datorer) |
| `touchpad` | Den inbyggda pekplattan upptäcks (bärbara datorer) |
| `graphics` | Skrivbordet ritas av GPU, inte CPU |
| `battery` | Batteriladdning och batterihälsa kan läsas |
| `services` | Ingen systemtjänst har misslyckats |

Hårdvara som din maskin inte har hoppas över, och det gör även en radio som du själv har stängt av. Hårdvara som finns där utan en fungerande drivrutin är ett misslyckande.

Namnge kontrollerna för att bara köra några, som `omarchy rollcall wifi bluetooth`. Det ändrar ingenting och kräver inget lösenord.

Rapporten utelämnar allt personligt, som nätverksnamn, serienummer och ditt användarnamn, så du kan klistra in den rakt i ett [GitHub-ärende](https://github.com/omacom/omarchy/issues) eller #omarchy-help på Discord.

### Wi-Fi, Bluetooth, ljudet eller pekplattan slutade plötsligt fungera

Innan du startar om provar du att starta om den felande delen för sig. _Update > Hardware_ i Omarchy-menyn (`Super + Space`) har Wi-Fi, Bluetooth, Audio och Trackpad, och att ladda om en av dem löser de flesta "det fungerade för fem minuter sedan"-situationer: ett Bluetooth-headset som inte återansluter, en pekplatta som dog efter ett vänteläge, ljud som försvann när du kopplade ur en skärm.

### Mina externa högtalare spelar inte

Förmodligen för att de inte är inställda som primär utgång. Klicka på högtalarikonen på höger sida av den övre raden, så öppnas volympanelen där du kan välja utgångsenhet (och mixa volymen per app också).

### Min bärbara dators högtalare låter konstigt

På vissa bärbara datorer tillämpar Omarchy automatiskt en högtalarkalibrering som korrigerar de inbyggda högtalarnas frekvenssvar. `omarchy audio tuning status` talar om huruvida en sådan är aktiv på din maskin, och `omarchy audio tuning off` stänger av den om du hellre hör högtalarna råa.

### Vänteläge eller viloläge fungerar inte tillförlitligt

All hårdvara sover inte bra. Du kan dölja vänteläge med `omarchy toggle suspend` och ta bort viloläge med `omarchy hibernation remove`. Se [ström, sömn och viloläge](37-system-sleep.md).

### Kameran på min Intel Mac syns inte

Dess firmware laddas ner när Macen väl har varit online. Se [FaceTime HD-kameran](05-mac-support.md#the-facetime-hd-camera).

## Appar

### Auktoriseringsfrågorna från 1Password för SSH-agenten eller CLI visas inte

Det finns två möjliga orsaker:

1. Hårdvaruacceleration är avstängd. För att den utförliga godkännandefrågan ska visas måste _Settings > Advanced > Use Hardware Acceleration_ vara påslagen i 1Password. Det kräver en omstart för att börja fungera.
2. Du har inte startat 1Password sedan du startade datorn. Starta det, så visas frågorna.

![1Passwords avancerade inställningar med Use Hardware Acceleration ikryssad](images/troubleshooting-1password.webp)
