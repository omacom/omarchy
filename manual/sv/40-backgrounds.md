# Bakgrunder

Varje tema levereras med sin egen uppsättning bakgrunder. Tryck på `Super + Ctrl + W` för att välja mellan dem för ditt aktuella tema. Ett tema utan egna bakgrunder får en som ritas från dess färger: Omarchy-logotypen i temats accentfärg på dess bakgrundsfärg.

## Lägg till dina egna

Extra bakgrunder sparas per tema, så en som du lägger till visas bara med det tema du lade till den för. Gör så här för att lägga till en:

1. Gå till _Install > Style > Background_ i Omarchy-menyn (`Super + Space`). Då öppnas mappen där bakgrunderna för ditt aktuella tema lagras.
2. Tryck på `Super + Shift + F` för att starta en annan filhanterare, hitta din bakgrund och kopiera över den.
3. Tryck på `Super + Ctrl + W`, så finns den med bland alternativen.

Om du lägger till en egen till ett tema som inte hade någon ersätter den den ritade logotypbakgrunden.

Du hittar en enorm samling coola, kuraterade bakgrunder i [dharmx/walls](https://github.com/dharmx/walls).

## Videobakgrunder

Bakgrunder kan vara videor såväl som stillbilder. Släpp en `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- eller `avi`-fil i samma mapp så dyker den upp bredvid bilderna.

Videor spelas upp av bakgrundsmotorn OWE. Den avkodar videon en gång för alla skärmar, spelar upp dess ljud via standardljudutgången och stoppar uppspelningen när ingenting kan se den. En videobakgrund drar fortfarande betydligt mer ström än en stillbild.

Låsskärmen visar en stillbild från en videobakgrund, på samma sätt som den visar en stillbild från en animerad GIF.

## Intron och loopar

Ett tema kan ge en stillbildsbakgrund två typer av kompletterande videor. Ingen av dem dyker upp i bakgrundsväljaren.

| | Intro | Loop |
| --- | --- | --- |
| Vad det är | En kort video som spelas en gång och sedan återgår till stillbilden | En lugn version av samma bild som fortsätter att röra sig, visad i stillbildens ställe |
| Fil för `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| När den spelas | Vid uppstart, när du byter till ett tema med den bakgrunden vald och när du väljer den bakgrunden. Inte när ett tema uppdateras. | Hela tiden, efter introt om det finns ett. På batteri visas stillbilden i stället, och loopen kommer tillbaka när du kopplar in strömmen. |

Om du väljer _Appearance > Animations Off_ stängs både intron och loopar av, och Omarchy gör detta som standard i en virtuell maskin. För att stänga av bara introna, kör `omarchy theme bg intro toggle`.
