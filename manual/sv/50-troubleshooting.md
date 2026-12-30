# Felsökning

Det här kapitlet är för när något är trasigt. Hitta ditt symptom nedan. För frågor av typen "hur gör jag..." ser du [FAQ:n](51-faq.md).

Om ditt problem inte finns här kör du `omarchy debug` i en terminal. Välj _Upload log_ och dela länken i #omarchy-help på [Discord](https://omarchy.org/discord). Om du är offline väljer du _Save in current directory_ och delar loggen när du är online igen.

## Installera och starta upp

### USB-minnet startar inte

Stäng av **Secure Boot** i dina UEFI-inställningar (skärmen för firmwareinställningar, även kallad BIOS) innan du startar från minnet, men låt **TPM 2.0** vara på. Installationsprogrammet kan inte starta med Secure Boot på. Du [ställer in Secure Boot](49-security.md#secure-boot) igen när Omarchy är installerat. Se [Installera Omarchy](02-getting-started.md).

### Jag kan inte skriva in disklösenordet vid start

Du använder förmodligen ett Bluetooth-tangentbord. Disklösenordet kan inte anges från ett sådant vid start, precis som du inte kan använda ett Bluetooth-tangentbord för att gå in i BIOS på en PC. Använd ett tangentbord med kabel eller en 2.4GHz-dongel. Se [Installera Omarchy](02-getting-started.md).

### Windows har försvunnit från startmenyn

Kör `omarchy boot backend` för att se vilken starthanterare du har. Med `systemd-boot` håller du ned `Space` medan datorn startar för att visa menyn, och om Windows inte finns med i listan väljer du i stället Windows Boot Manager från datorns egen startmeny. Med `limine` kör du `limine-scan` för att lägga till Windows. Se [dubbelstart](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows ber om en återställningsnyckel för BitLocker

Det händer när Windows med BitLocker startas från Omarchys startmeny. Starta det från datorns egen startmeny i stället. Se [dubbelstart](04-dual-boot-install.md#turning-bitlocker-back-on).

### Installationen av Secure Boot misslyckas eller rapporterar ett fel

Se [felsökningstabellen för Secure Boot](49-security.md#troubleshooting).

## Uppdateringar

### En uppdatering förstörde mitt system

Rulla tillbaka till ögonblicksbilden som togs precis före uppdateringen: se [systemögonblicksbilder](48-system-snapshots.md). Om det inte löser det kör du `omarchy debug`, väljer _Upload log_ och delar länken i #omarchy-help på [Discord](https://omarchy.org/discord). Som en sista utväg lägger `omarchy reinstall` tillbaka alla standardpaket och all standardkonfiguration och skriver över dina egna konfigurationsändringar. Se [återställa till standardvärdena](44-dotfiles.md#resetting-to-the-defaults).

## Logga in

### Mitt lösenord nekas vid inloggning eller sudo

Du skrev förmodligen fel tio gånger och blev utelåst. Utlåsningen försvinner av sig själv efter två minuter.

Om du har ett annat administratörskonto trycker du på `Ctrl + Alt + F2` för att logga in på det i en textkonsol och kör `sudo faillock --reset --user <your-username>`. Annars väntar du tills utelåsningen har försvunnit innan du försöker igen.

### Mitt lösenord accepteras, men jag kommer tillbaka till inloggningsskärmen

En trasig fil för sessionsmiljön kan hindra skrivbordet från att starta även när ditt lösenord är korrekt. Det är särskilt värt att kontrollera efter att du har redigerat `~/.config/uwsm/env.d/`.

Tryck på `Ctrl + Alt + F2`, logga in med ditt vanliga användarnamn och lösenord och inspektera användarjournalen för den aktuella starten:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Leta efter ett fel som namnger en av dina miljöfiler och flytta ut den filen från `env.d` innan du försöker logga in igen. Om felet till exempel namnger `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Ett allvarligt fel medan en åsidosättning körs kan hindra skrivbordet från att starta. En återställning till en systemögonblicksbild lämnar de här filerna i `/home` som de är.

När du kan logga in igen rättar du den sparade kopian innan du flyttar tillbaka den. `bash -n` fångar syntaxfel utan att köra filen. Håll en fungerande terminal öppen medan du testar ändringar.

### Skrivbordet startar inte, eller maskinen har för lite minne för det

Tiny är Omarchy med allt utom fönsterhanteraren borttaget. Du får Hyprland med dina snabbtangenter och riktiga fönster, en liten statusrad med arbetsytorna, klockan och batteriet, och en liten startare på `Super + Space` som öppnar appar och startar om eller stänger av. Den övre raden, panelerna, aviseringarna och animeringarna förblir avstängda.

Du vill ha det i två fall: som en väg tillbaka in när hela skrivbordet inte kommer upp, eller för att köra en maskin med mycket lite minne (en bärbar dator med 2 GB, en Raspberry Pi) eller en som ska ge allt sitt minne till ett enda jobb, som en lokal modell.

För att komma in för en enda start, när skrivbordet är trasigt:

1. Ta fram startmenyn när datorn startar. På systemd-boot håller du ned `Space`. På Limine trycker du på valfri tangent så snart den visas. (`omarchy boot backend` berättade vilket du har, när allt fortfarande fungerade; om du inte vet provar du båda.)
2. På systemd-boot väljer du _Tiny Omarchy_. På Limine trycker du på `e` på Omarchy-posten och lägger till `omarchy.tiny` i slutet av kärnans kommandorad.
3. Logga in, öppna en terminal och fixa det som är trasigt. Nästa start är hela skrivbordet igen.

För att stanna i Tiny tills du säger något annat:

1. Öppna System-menyn (`Super + Escape`), håll ned `Ctrl`, så förvandlas _Reboot_ till _Reboot into Tiny_. Eller kör `omarchy system tiny on`.
2. För att komma tillbaka kör du `omarchy system tiny off`, som startar om till hela skrivbordet.

`omarchy system tiny status` berättar vilket du är i och vilket nästa start kommer att vara.

Några saker fungerar annorlunda i Tiny, eftersom delarna som normalt sköter dem inte körs:

- Att låsa med `Super + Ctrl + L`, stänga locket eller gå ned i viloläge loggar ut dig till inloggningsskärmen. Ingenting låses när maskinen står overksam, men på en bärbar dator slocknar skärmen efter tio minuter utan att du skriver eller flyttar pekaren (att bara scrolla, klicka eller vidröra räcker inte), och valfri tangent tänder den igen. Videor och spel håller den tänd.
- Det finns inga aviseringar.
- Wi-Fi och Bluetooth ställs in från terminalen: `nmtui` för Wi-Fi, och `omarchy bluetooth start` för att slå på Bluetooth innan du använder `omarchy bluetooth`.
- Allt som skulle visa en lösenordsfråga kräver i stället `sudo` i en terminal.
- Teman byts med `omarchy theme set`.

## Tangentbord och skärm

### Alla mina Super-snabbtangenter har slutat fungera

På vissa bärbara datorer från ASUS ROG och TUF är `Fn + Super` en kombination som är lätt att missa och som slår på eller av ett lås för Windows-tangenten i firmwaren (avsett för spel, så att du inte lämnar ett spel av misstag). Ingenting på skärmen berättar att det har hänt. Medan låset är på skickar Super ingenting alls, så varje snabbtangent i Omarchy som använder Super slutar bara att fungera, och det ser ut som att Hyprland gick sönder.

Tryck på `Fn + Super` en gång innan du gräver i `~/.config/hypr/`, och om det inte får tillbaka Super trycker du på den igen så att du inte lämnar låset på. Det här är inte Fn-lock, som bara ändrar vad raden med F-tangenter gör.

### Vissa appar är för stora eller för små på min skärm

GTK- och X11-appar delar en skala över alla skärmar. Med flera skärmar anslutna kan appar se små ut på den tätare. Om appar är för stora kontrollerar du om det finns en åsidosättning av `GDK_SCALE` i `~/.config/hypr/monitors.lua`. Välj en skala för din skärm i skärmpanelen (`Super + Ctrl + D`) och starta om de berörda apparna. Se [skärmar](34-monitors.md#when-some-apps-come-out-oversized).

För Spotify kan du använda `Ctrl + Minus` för att krympa gränssnittet (och `Ctrl + Plus` för att göra det större).

## Hårdvara

### Fungerar all min hårdvara?

Kör `omarchy rollcall` i en terminal. Den kontrollerar de saker som brukar saknas på ny eller ovanlig hårdvara, och säger godkänt, underkänt eller hoppa över för var och en, med anledningen:

| Kontroll | Godkänns när |
| --- | --- |
| `wifi` | Wi-Fi-adaptern har en drivrutin och NetworkManager kan använda den |
| `bluetooth` | Bluetooth-styrenheten har en drivrutin och är påslagen |
| `audio-output` | Högtalare eller hörlurar når ljudsystemet |
| `audio-input` | Den inbyggda mikrofonen gör det också (bärbara datorer) |
| `panel` | Den inbyggda skärmen är ansluten (bärbara datorer) |
| `backlight` | Ljusstyrkan på den inbyggda skärmen kan ställas in (bärbara datorer) |
| `touchpad` | Den inbyggda styrplattan upptäcks (bärbara datorer) |
| `graphics` | Skrivbordet ritas av GPU:n, inte av CPU:n |
| `battery` | Batteriets laddning och hälsa kan läsas |
| `services` | Ingen systemtjänst har misslyckats |

Hårdvara som din maskin inte har hoppas över, och det gör även en radio som du själv har stängt av. Hårdvara som finns där utan en fungerande drivrutin är ett underkännande.

Namnge kontrollerna för att bara köra vissa, som `omarchy rollcall wifi bluetooth`. Den ändrar ingenting och behöver inget lösenord.

Rapporten utelämnar allt personligt, som nätverksnamn, serienummer och ditt användarnamn, så du kan klistra in den direkt i ett [GitHub-ärende](https://github.com/omacom/omarchy/issues) eller i #omarchy-help på Discord.

### Wi-Fi, Bluetooth, ljudet eller styrplattan slutade precis att fungera

Innan du startar om provar du att starta om den krånglande delen för sig. _Update > Hardware_ i Omarchy-menyn (`Super + Space`) har Wi-Fi, Bluetooth, Audio och Trackpad, och att läsa in en av dem på nytt löser de flesta situationer av typen "det fungerade för fem minuter sedan": ett Bluetooth-headset som inte vill ansluta igen, en styrplatta som dog efter ett viloläge, ljud som försvann när du kopplade ur en skärm.

### Mina externa högtalare spelar inte

Förmodligen för att de inte är inställda som primär utgång. Klicka på högtalarikonen på höger sida av den övre raden, så öppnas volympanelen där du kan välja utgångsenhet (och mixa volymer per app också).

### Högtalarna på min bärbara dator låter fel

På vissa bärbara datorer använder Omarchy automatiskt en högtalarinställning som korrigerar de inbyggda högtalarnas frekvenssvar. `omarchy audio tuning status` berättar om en sådan är aktiv på din maskin, och `omarchy audio tuning off` stänger av den om du hellre hör högtalarna råa.

### Viloläge eller dvala fungerar inte pålitligt

All hårdvara sover inte bra. Du kan dölja viloläge med `omarchy toggle suspend` och ta bort dvala med `omarchy hibernation remove`. Se [ström, sömn och dvala](37-system-sleep.md).

### Kameran på min Intel Mac dyker inte upp

Dess firmware laddas ned när Macen har varit online. Se [FaceTime HD-kameran](05-mac-support.md#the-facetime-hd-camera).

## Appar

### 1Passwords auktoriseringsfrågor för SSH-agenten eller CLI:t visas inte

Det finns två möjliga anledningar:

1. Hårdvaruacceleration är av. För att den utförliga godkännandefrågan ska visas måste _Settings > Advanced > Use Hardware Acceleration_ vara påslaget i 1Password. Det kräver en omstart för att börja fungera.
2. Du har inte startat 1Password sedan du startade datorn. Starta det, så visas frågorna.

![1Passwords avancerade inställningar med Use Hardware Acceleration ikryssat](images/troubleshooting-1password.webp)
