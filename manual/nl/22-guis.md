# GUI's

## Files

Files (Folio) is de grafische bestandsbeheerder. `Super + Shift + F` opent hem, en `Super + Shift + Alt + F` opent hem in de map waarin je terminal zich bevindt, wat je heel wat geklik bespaart. Met `Ctrl + L` kun je een pad typen, en met `Space` op een bestand krijg je een voorbeeld op ware grootte te zien zonder het te openen.

Steek een USB-stick of een SD-kaart in en hij wordt automatisch gemount, dus hij verschijnt gewoon in de zijbalk. Voor iets ingewikkelders — een schijf formatteren, de SMART-status controleren, partities maken — start je _Disks_ vanuit de applicatiestarter (`Super + Space`).

Een versleutelde schijf vraagt om haar wachtwoord wanneer ze wordt aangesloten. Om er een vanzelf te laten ontgrendelen, voeg je er een keyfile aan toe met `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` en zet je die keyfile op `~/.config/omarchy/drive-keys/<UUID>`, benoemd naar de UUID die `lsblk -dno UUID /dev/sdX1` afdrukt voor de versleutelde partitie, en alleen leesbaar door jou (`chmod 600`). Als die keyfile ontbreekt of wordt geweigerd, wordt je zoals gebruikelijk om het wachtwoord gevraagd.

Dubbelklikken volgt verstandige standaardinstellingen: afbeeldingen, video's en muziek openen in Omaview, PDF's in Document Viewer, Markdown in Omawrite, en platte tekst in je editor, Plain tenzij je een andere kiest onder _Setup > Defaults > Editor_.

## Disktree

Als de schijf volloopt en je geen idee hebt wat hem opslokt, start je [Disktree](https://github.com/tobi/disktree) vanuit de applicatiestarter (`Super + Space`). Het toont een grafische treemap van je thuismap. Grotere blokken nemen meer ruimte in; loop met het toetsenbord of de muis door mappen heen, markeer wat weg mag, en controleer je selecties voordat je iets verwijdert. Voer `disktree --disk` uit om de hele schijf te scannen.

## Obsidian

[Obsidian](https://obsidian.md/) is een gratis en zeer uitbreidbare notitieapplicatie die eenvoudige Markdown-bestanden gebruikt voor opslag.

Obsidian is gratis voor alle doeleinden, inclusief persoonlijk, commercieel en non-profit gebruik.

Obsidian biedt ook een [commerciële add-on voor synchroniseren](https://obsidian.md/sync) met mobiele apps op iOS en Android. (https://obsidian.md/pricing).

Je start Obsidian met `Super + Shift + O`. Om thema-synchronisatie te gebruiken, moet je onder instellingen het `Omarchy`-thema selecteren.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) is Omarchy's eigen doodsimpele Markdown-schrijfapp. Geen vaults, geen plugins, alleen jij en de woorden.

Je start Omawrite met `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) is Omarchy's eigen doodsimpele teksteditor voor configuratiebestanden, met gewone toetsen zoals `Ctrl + S`, `Ctrl + Z` en `Ctrl + F`. Het is de standaardeditor op nieuwe installaties, dus het is wat configuratie- en tekstbestanden opent tenzij je een andere kiest onder _Setup > Defaults > Editor_.

Je start Plain met `Super + Shift + N`, of als _Text Editor_ via de applicatiestarter (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) maakt afbeeldingen, videoclips en liedjes op je eigen machine met Omarchy's [lokale modellen](17-ai.md#local-models). Beschrijf een afbeelding en zie haar verschijnen, en verander haar daarna door te zeggen wat er moet veranderen.

Je start Fantasi via de applicatiestarter (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) speelt eindeloze muziek in het genre dat je kiest, gemaakt op je eigen machine door het lokale muziekmodel.

Je start Flowtunes via de applicatiestarter (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) is een eenvoudige tool voor beeldbewerking die geweldig is voor bijsnijden, formaat wijzigen en andere eenvoudige bewerkingen. Verwacht alleen geen Photoshop-alternatief. Maar hij heeft nog steeds een Magic Wand en lagen!

Je start Pinta via de applicatiestarter (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) is een theming-applicatie die kleuren uit een achtergrondafbeelding kan halen en er een compleet, samenhangend thema van kan maken. Het is de makkelijkste manier om [je eigen thema te maken](43-making-your-own-theme.md).

Je start Aether via de applicatiestarter (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) laat je bestanden sturen naar andere apparaten op hetzelfde netwerk waarop de app draait, zoals Apple's AirDrop. Hij is alleen wel cross-platform, dus je kunt bestanden sturen van en naar Windows, macOS, Android, iOS, en natuurlijk Linux.

Je kunt het Share-menu openen met `Super + Ctrl + S` of onder _Trigger > Share_ in het Omarchy-menu. Het geeft je vier opties:

- **Clipboard** stuurt wat je hebt gekopieerd als tekstbestand. Geweldig om een link of een fragment op je telefoon te krijgen zonder jezelf te e-mailen.
- **File** opent een bestandsselector waarin je er meerdere tegelijk kunt selecteren.
- **Folder** stuurt een hele map.
- **Receive** opent LocalSend zelf, zodat een ander apparaat iets naar jou kan sturen.

Hetzelfde werkt vanuit de terminal met `omarchy share clipboard`, `omarchy share file [path]` en `omarchy share folder [path]`. Laat het pad weg en je krijgt de selector.

Je kunt ook rechtstreeks vanuit de bestandsbeheerder sturen: rechtsklik op een selectie in Files en deel haar met LocalSend.

De firewall van Omarchy is standaard gesloten, behalve voor de poort van LocalSend, dus dit werkt meteen op een verse installatie. Zie [beveiliging](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) is een compleet kantoorpakket met tekstverwerker, spreadsheet, presentaties, tekenapplicatie en meer. Het is compatibel met bestanden uit Microsoft Office, dus dit is een geweldige manier om die Word-documenten te kunnen openen.

Je start LibreOffice via de applicatiestarter (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) is Omarchy's eigen doodsimpele presentatie-app. Je deck is één enkel Markdown-bestand met haar afbeeldingen en video's ernaast: schrijf elke dia onder een live voorbeeld, sleep dia's in de juiste volgorde, en presenteer daarna schermvullend of exporteer naar PDF en PowerPoint. Hij neemt zelfs je Omarchy-thema over.

Je start Hype via de applicatiestarter (`Super + Space`). Druk in de app op `?` om elke sneltoets te zien.

## Signed

[Signed](https://github.com/omacom/signed) is Omarchy's eigen doodsimpele manier om PDF's te ondertekenen en in te vullen. Zet je opgeslagen handtekening, tekst en de datum van vandaag waar je wilt op een pagina, en bewaar daarna een ondertekend exemplaar naast het origineel. Zie [PDF's invullen](27-filling-out-pdfs.md) voor hoe dat werkt.

Je start Signed via de applicatiestarter (`Super + Space`), of opent er een PDF mee vanuit de bestandsbeheerder.

## Game Vibes

Game Vibes, in de applicatiestarter (`Super + Space`), is waar Omarchy's kleine games wonen: Checkmate, een 3D-schaakspel tegen een vriend of de ingebouwde tegenstander; Cards, Klondike-solitaire; Death Wish, een pixelpreciese platformer van tien kamers vol pieken en zagen; en Neon Swarm, een arcade-shooter. Elk is één enkele webpagina die je thema volgt. Kies er een met de pijlen en `Enter`, en kom terug naar de lijst met `Esc` vanaf het titelscherm van een game of met `Q` terwijl hij gepauzeerd is. Hij opent schermvullend: `Super + F` maakt er een venster van, en `Super + W` sluit hem. Druk in de lijst op `N` om een nieuwe game met je agent te starten, of op `V` bij een game om hem te openen met de agentchat ernaast en er live aan door te werken.

De games die je met een agent maakt, verschijnen hier ook: kies _Make something cool → Game_ in het agentpaneel en beschrijf er een, of noem een game die al in Game Vibes staat om eraan door te werken. De agent kopieert hem naar `~/Games/vibes`, waar hij van jou is om te veranderen, en opent hem als hij klaar is. Je kunt die kopie zelf maken met `omarchy games vibes copy <game>`. Een game die iemand anders deelt, installeert net als een thema: kies _Install > Gaming > Game Vibes_ en plak haar git-adres, of voer `omarchy games vibes install <git-repo-url>` uit. _Remove > Gaming_ haalt er weer een uit, en _Update > Game Vibes Games_ haalt nieuwe versies op. Games gebruiken het exemplaar van three.js dat met Omarchy wordt meegeleverd, dus ze spelen zonder verbinding.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) is Omarchy's eigen doodsimpele rekenmachine, die in een zwevend venster opent.

Je start Omacalc met `Super + Shift + Q` (of de rekenmachinetoets, als je toetsenbord er een heeft).

## Signal

[Signal](https://signal.org/) is de pionier van E2E-versleutelde berichtgeving, en een geweldige communicatieoptie voor iedereen die liever niet via een van de grote techconglomeraten gaat.

Je start Signal met `Super + Shift + G`. Het maakt geen deel uit van de basisinstallatie, dus de eerste keer dat je daarop drukt, zal Omarchy aanbieden om het voor je te installeren (het staat ook onder _Install > Service_ in het Omarchy-menu).

## Omaview

[Omaview](https://github.com/omacom/omaview) is Omarchy's eigen doodsimpele afbeeldingenviewer en mediaspeler: één venster voor je foto's, video's en muziek. Open een foto en de pijltoetsen stappen door de rest van haar map, `N` en `P` doen dat voor alles, en `Ctrl + M` toont de hele map als raster. Hij toont ook HEIC-, AVIF- en JPEG XL-foto's, en gaat verder waar je was gebleven in alles wat lang duurt.

Druk op `F` voor schermvullend, `E` om een afbeelding te bewerken in Omasnap of een video bij te snijden in Omacut, `Ctrl + P` om een afbeelding af te drukken, en `Delete` om een bestand naar de Trash te verplaatsen (`Ctrl + Z` haalt het terug). Druk in de app op `?` om elke sneltoets te zien.

Je start Omaview als _Media Viewer_ via de applicatiestarter (`Super + Space`), of dubbelklik gewoon op een afbeelding, video of liedje in de bestandsbeheerder.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) is Omarchy's eigen doodsimpele videotrimmer. Als je alleen het begin en einde van een clip hoeft te knippen, verslaat hij het opstarten van een volledige video-editor.

Je start Omacut via de applicatiestarter (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) is Omarchy's eigen doodsimpele webcamrecorder. Kies één keer je camera en microfoon, druk daarna op `Space` om op te nemen, en nog een keer om dezelfde opname te pauzeren en te hervatten. Hij neemt altijd op in de hoogste resolutie van je camera, met een live microfoonmeter zodat je je niveaus kunt controleren voordat je begint.

Stop de opname en hij opent meteen in een ingebouwde editor. Dubbelklik op een clip om hem te splitsen, sleep aan de handgrepen om elk stuk bij te snijden, en verwijder de delen die je niet wilt. Bewaar hem daarna als MP4. Je originele opname wordt bewaard totdat je hem weggooit, dus je kunt altijd terugkomen en hem anders knippen.

Je start Monologue via de applicatiestarter (`Super + Space`).
