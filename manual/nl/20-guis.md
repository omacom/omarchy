# Desktopapps

Dit zijn de grafische apps die bij Omarchy zitten, voor de dingen die je liever niet in een terminal doet. De meeste start je vanuit het Omarchy-menu (`Super + Space`, typ dan de naam), en de apps die je dagelijks gebruikt hebben een eigen sneltoets. Browsers hebben [hun eigen hoofdstuk](18-browsers.md), net als [webapps](19-web-apps.md) en [terminalapps](29-tuis.md).

## Bestanden en schijven

### Files

Files (Folio) is de grafische bestandsbeheerder. Met `Super + Shift + F` open je hem, en met `Super + Shift + Alt + F` open je hem in de map waarin je terminal zich bevindt, wat je een hoop geklik bespaart. Met `Ctrl + L` kun je een pad typen, en door op `Space` te drukken op een bestand bekijk je er een voorbeeld van op volledige grootte zonder het te openen.

![Files toont de map Pictures in kolommen met een voorbeeld en details van de geselecteerde afbeelding](images/guis-folio.webp)

Sluit een USB-stick of een SD-kaart aan en hij wordt automatisch gekoppeld, zodat hij gewoon in de zijbalk verschijnt. Voor alles wat meer omvat — een schijf formatteren, de SMART-status controleren, partities aanmaken — start je _Disks_ vanuit het Omarchy-menu (`Super + Space`). SMART is het eigen gezondheidsrapport van de schijf.

Een versleutelde schijf vraagt om zijn wachtwoord wanneer je hem aansluit. Zo laat je er een vanzelf ontgrendelen:

1. Voeg er een keyfile aan toe met `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zoek de UUID van de versleutelde partitie met `lsblk -dno UUID /dev/sdX1`.
3. Zet de keyfile op `~/.config/omarchy/drive-keys/<UUID>`, alleen leesbaar voor jou (`chmod 600`).

Als die keyfile ontbreekt of wordt geweigerd, wordt je zoals gebruikelijk om het wachtwoord gevraagd.

Dubbelklikken volgt verstandige standaardinstellingen: afbeeldingen, video's en muziek openen in Omaview, PDF's in Document Viewer, Markdown in Omawrite en platte tekst in je editor, Plain tenzij je een andere kiest onder _Setup > Defaults > Editor_.

#### Andere computers, netwerkshares en telefoons

Machines op je [Tailscale](36-networking.md#tailscale)-netwerk verschijnen vanzelf in de zijbalk van Files en openen via SFTP. Dat is de makkelijkste manier om je eigen computers te bereiken.

Voor een Windows-share of een NAS heb je eerst één commando in een terminal nodig. Omarchy levert alles mee wat nodig is om ze te koppelen, maar Files heeft er geen knop voor:

```
gio mount smb://nas.local/photos
```

Hij vraagt om een gebruikersnaam en wachtwoord als de share die wil. De share verschijnt daarna als een map onder `/run/user/$UID/gvfs/`, die je in Files kunt openen door op `Ctrl + L` te drukken en dat pad te typen, en kunt vastpinnen met `Ctrl + P` zodat het de volgende keer één klik is. NFS werkt op dezelfde manier met `nfs://server/path`. Met `gio mount -u smb://nas.local/photos` koppel je hem los.

Een Android-telefoon werkt op dezelfde manier via een USB-kabel. Zet de telefoon op _File transfer_ wanneer hij vraagt waar de kabel voor is, voer dan `gio mount -li` uit om zijn adres te zien (dat begint met `mtp://`), koppel dat met `gio mount`, en zijn opslag verschijnt in dezelfde map.

iPhones worden niet ondersteund via een kabel. Gebruik in plaats daarvan [LocalSend](#localsend), dat werkt met elke telefoon op dezelfde Wi-Fi en helemaal geen kabel nodig heeft.

#### Een bestand openen in een andere app

Om één bestand in iets anders dan de standaardapp te openen, klik je er met de rechtermuisknop op in Files (of druk je op `Alt + Enter`) en kies je om het met een andere app te openen.

Je browser, terminal en editor kies je onder _Setup > Defaults_ in het Omarchy-menu, en elke app volgt die keuze.

Voor elk ander soort bestand wijzig je de standaard vanuit een terminal. Stel dat je wilt dat PDF's in Chrome openen in plaats van in Document Viewer:

1. Vraag wat voor soort bestand het is: `xdg-mime query filetype ~/Documents/report.pdf` antwoordt `application/pdf`.
2. Zoek de naam van de app: `ls /usr/share/applications ~/.local/share/applications` toont elke app als een `.desktop`-bestand, en die van Chrome is `google-chrome.desktop`.
3. Voeg de twee samen: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` toont wat er op dit moment is ingesteld.

### Disktree

Wanneer de schijf volloopt en je geen idee hebt wat hem opslokt, start je [Disktree](https://github.com/tobi/disktree) vanuit het Omarchy-menu (`Super + Space`). Het toont een grafische treemap van je thuismap. Grotere blokken nemen meer ruimte in; loop met het toetsenbord of de muis mappen in, markeer wat weg moet en controleer je selecties voordat je iets verwijdert. Voer `disktree --disk` uit om de hele schijf te scannen.

## Schrijven en kantoor

### Plain

[Plain](https://github.com/omacom/plain) is Omarchy's eigen doodeenvoudige teksteditor voor configbestanden, met gewone toetsen zoals `Ctrl + S`, `Ctrl + Z` en `Ctrl + F`. Het is de standaardeditor op nieuwe installaties, dus het is wat config- en tekstbestanden opent tenzij je een andere kiest onder _Setup > Defaults > Editor_.

![Plain bewerkt een Lua-configbestand met een bestandenlijst in de zijbalk](images/guis-plain.webp)

Je start Plain met `Super + Shift + N`, of als _Text Editor_ via het Omarchy-menu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) is Omarchy's eigen doodeenvoudige Markdown-schrijfapp. Geen vaults, geen plugins, alleen jij en de woorden.

Je start Omawrite met `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) is een gratis en zeer uitbreidbare notitieapplicatie die eenvoudige Markdown-bestanden gebruikt voor opslag.

Obsidian is gratis voor alle doeleinden, inclusief persoonlijk, commercieel en non-profitgebruik. Het biedt ook een [commerciële add-on voor synchroniseren](https://obsidian.md/sync) met mobiele apps op iOS en Android (zie [prijzen](https://obsidian.md/pricing)).

Je start Obsidian met `Super + Shift + O`. Om het je Omarchy-thema te laten volgen, selecteer je het Omarchy-thema via _Appearance > Themes_ in de app.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) is een compleet kantoorpakket met tekstverwerker, spreadsheet, presentaties, tekenapplicatie en meer. Het is compatibel met bestanden uit Microsoft Office, dus dit is een uitstekende manier om die Word-documenten te kunnen openen.

Je start LibreOffice via het Omarchy-menu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) is Omarchy's eigen presentatieapp. Je deck is één enkel Markdown-bestand met de afbeeldingen en video's ernaast: schrijf elke dia onder een live voorbeeld, sleep dia's op volgorde en presenteer daarna fullscreen of exporteer naar PDF en PowerPoint. Hij neemt zelfs je Omarchy-thema over.

![Hype bewerkt een dia, met diaminiaturen links en de Markdown van de dia onder het voorbeeld](images/guis-hype.webp)

Je start Hype via het Omarchy-menu (`Super + Space`). Druk erin op `?` om elke sneltoets te zien.

### Signed

[Signed](https://github.com/omacom/signed) is Omarchy's eigen manier om PDF's te ondertekenen en in te vullen. Zet je opgeslagen handtekening, tekst en de datum van vandaag overal op een pagina en sla daarna een ondertekende kopie naast het origineel op. Zie [PDF's invullen](21-filling-out-pdfs.md) voor hoe dat gaat.

![Signed met een huurcontract ingevuld met datums en een handtekening](images/guis-signed.webp)

Je start Signed via het Omarchy-menu (`Super + Space`), of opent er een PDF mee vanuit de bestandsbeheerder.

## Afbeeldingen, video en muziek

### Omaview

[Omaview](https://github.com/omacom/omaview) is Omarchy's eigen afbeeldingenviewer en mediaspeler: één venster voor je foto's, video's en muziek. Open een foto en de pijltjestoetsen stappen door de rest van zijn map, `N` en `P` doen dat voor alles, en `Ctrl + M` toont de hele map als een raster. Hij toont ook HEIC-, AVIF- en JPEG XL-foto's en gaat verder waar je gebleven was bij alles wat lang is.

![Omaview toont een map met afbeeldingen als een raster van miniaturen](images/guis-omaview.webp)

Druk op `F` voor fullscreen, `E` om een afbeelding te bewerken in Omasnap of een video bij te knippen in Omacut, `Ctrl + P` om een afbeelding af te drukken en `Delete` om een bestand naar de Trash te verplaatsen (`Ctrl + Z` haalt het terug). Druk erin op `?` om elke sneltoets te zien.

Je start Omaview als _Media Viewer_ via het Omarchy-menu (`Super + Space`), of dubbelklikt gewoon op een afbeelding, video of nummer in de bestandsbeheerder.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) is Omarchy's eigen videotrimmer. Wanneer je alleen het begin en einde van een clip hoeft te knippen, is dat beter dan een volledige video-editor opstarten.

Je start Omacut via het Omarchy-menu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) is Omarchy's eigen webcamrecorder. Kies één keer je camera en microfoon, druk dan op `Space` om op te nemen, en nog een keer om dezelfde opname te pauzeren en te hervatten. Hij neemt altijd op in de hoogste resolutie van je camera, met een live microfoonmeter zodat je je niveaus kunt controleren voordat je begint.

Stop de opname en hij opent meteen in een ingebouwde editor. Dubbelklik op een clip om hem te splitsen, sleep de handgrepen om elk stuk bij te knippen en verwijder de delen die je niet wilt. Sla hem daarna op als een MP4. Je oorspronkelijke opname blijft bewaard totdat je hem weggooit, dus je kunt altijd terugkomen en hem anders knippen.

Je start Monologue via het Omarchy-menu (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) is een eenvoudig hulpmiddel voor beeldbewerking dat uitstekend is voor bijsnijden, formaat wijzigen en andere eenvoudige bewerkingen. Verwacht alleen geen Photoshop-alternatief. Maar hij heeft nog steeds een Magic Wand en lagen!

Je start Pinta via het Omarchy-menu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) maakt afbeeldingen, videoclips en nummers op je eigen machine met Omarchy's [lokale modellen](32-ai.md#local-models). Beschrijf een afbeelding en zie hem verschijnen, verander hem daarna door te zeggen wat er moet veranderen.

![Fantasi toont een gegenereerde afbeelding met eerdere resultaten aan de zijkant](images/guis-fantasi.webp)

Je start Fantasi via het Omarchy-menu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) speelt eindeloos muziek in het genre dat je kiest, gemaakt op je eigen machine door het lokale muziekmodel.

![Flowtunes speelt een lo-fi nummer met een golfvorm en afspeelknoppen](images/guis-flowtunes.webp)

Je start Flowtunes via het Omarchy-menu (`Super + Space`).

## Delen en berichten

### LocalSend

[LocalSend](https://localsend.org/) laat je bestanden sturen naar andere apparaten op hetzelfde netwerk die de app draaien, zoals Apple's AirDrop. Hij is wel cross-platform, dus je kunt bestanden sturen naar en vanaf Windows, macOS, Android, iOS en natuurlijk Linux.

Je kunt het menu Share openen met `Super + Ctrl + S` of onder _Trigger > Share_ in het Omarchy-menu. Het geeft je vier opties:

- **Clipboard** stuurt wat je gekopieerd hebt als een tekstbestand. Uitstekend om een link of een fragment op je telefoon te krijgen zonder jezelf te e-mailen.
- **File** opent een bestandskiezer waarin je er meerdere tegelijk kunt selecteren.
- **Folder** stuurt een volledige map.
- **Receive** opent LocalSend zelf zodat een ander apparaat iets naar jou kan sturen.

Hetzelfde werkt vanuit de terminal met `omarchy share clipboard`, `omarchy share file [path]` en `omarchy share folder [path]`. Laat het pad weg en je krijgt de kiezer.

Je kunt ook rechtstreeks vanuit de bestandsbeheerder sturen: klik met de rechtermuisknop op een selectie in Files en deel hem met LocalSend.

De firewall van Omarchy is standaard gesloten, behalve voor de poort van LocalSend, dus dit werkt direct op een nieuwe installatie. Zie [beveiliging](49-security.md).

### Signal

[Signal](https://signal.org/) is de pionier van end-to-end versleutelde berichten, en een uitstekende communicatieoptie voor iedereen die liever niet via een van de grote techconcerns gaat.

Je start Signal met `Super + Shift + G`. Het maakt geen deel uit van de basisinstallatie, dus de eerste keer dat je daarop drukt, biedt Omarchy aan om het voor je te installeren (het staat ook onder _Install > Service_ in het Omarchy-menu).

## Hulpprogramma's en games

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) is Omarchy's eigen rekenmachine, die opent in een zwevend venster.

Je start Omacalc met `Super + Shift + Q` (of de rekenmachinetoets, als je toetsenbord er een heeft).

### Aether

[Aether](https://github.com/bjarneo/aether) is een thema-applicatie die kleuren uit een achtergrondafbeelding kan halen en er een compleet, samenhangend thema van kan maken. Het is de makkelijkste manier om [je eigen thema te maken](43-making-your-own-theme.md).

Je start Aether via het Omarchy-menu (`Super + Space`).

### Game Vibes

Game Vibes, in het Omarchy-menu (`Super + Space`), is waar de kleine games van Omarchy wonen. Elk is één enkele webpagina die je thema volgt:

![De Game Vibes-launcher met Cards geselecteerd en meer games rechts](images/guis-game-vibes.webp)

- **Checkmate** is een 3D-schaakspel tegen een vriend of de ingebouwde tegenstander.
- **Cards** is Klondike solitaire.
- **Death Wish** is een pixelprecieze platformer van tien kamers vol stekels en zagen.
- **Neon Swarm** is een arcade shooter.

Game Vibes opent fullscreen: met `Super + F` maak je er een venster van, en met `Super + W` sluit je hem.

| Toets | Functie |
| --- | --- |
| Pijlen en `Return` | Kies een game |
| `Esc` vanaf het titelscherm van een game, of `Q` terwijl hij gepauzeerd is | Ga terug naar de lijst |
| `N` in de lijst | Start een nieuwe game met je [agent](32-ai.md) |
| `V` op een game | Open hem met de agentchat ernaast en blijf er live aan werken |

De games die je met een agent maakt, verschijnen hier ook: kies _Make something cool > Game_ in het agentspaneel en beschrijf er een, of noem een game die al in Game Vibes staat om eraan verder te werken. De agent kopieert hem naar `~/Games/vibes`, waar hij van jou is om te veranderen, en opent hem wanneer hij klaar is. Je kunt die kopie zelf maken met `omarchy games vibes copy <game>`.

Een game die iemand anders deelt, installeert als een thema: kies _Install > Gaming > Game Vibes_ en plak zijn git-adres, of voer `omarchy games vibes install <git-repo-url>` uit. Met _Remove > Gaming_ haal je er weer een uit, en _Update > Game Vibes Games_ haalt nieuwe versies op. Games gebruiken de kopie van three.js die bij Omarchy wordt geleverd, dus ze spelen zonder verbinding.
