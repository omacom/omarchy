# Bakgrunder

Varje tema levereras med sin egen uppsättning bakgrunder. Tryck på `Super + Ctrl + W` för att välja mellan dem för ditt aktuella tema. Ett tema utan egna bakgrunder får en som ritas utifrån dess färger: Omarchy-logotypen i temats accentfärg på dess bakgrundsfärg.

## Lägga till egna

Extra bakgrunder sparas per tema, så en du lägger till visas bara med det tema du lade till den i. Gör så här för att lägga till en:

1. Gå till _Utseende > Bakgrund > Installera_ i Omarchy-menyn (`Super + Space`). Det öppnar mappen där bakgrunderna för ditt aktuella tema lagras.
2. Tryck på `Super + Shift + F` för att starta en annan filhanterare, leta upp din bakgrund och kopiera över den.
3. Tryck på `Super + Ctrl + W`, så finns den med bland valen.

Om du lägger till en egen till ett tema som inte hade någon ersätter den den ritade logotypbakgrunden.

Du hittar en enorm samling coola, handplockade bakgrunder i [dharmx/walls](https://github.com/dharmx/walls).

## Videobakgrunder

Bakgrunder kan vara videor lika väl som stillbilder. Släpp en `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- eller `avi`-fil i samma mapp så visas den bredvid bilderna.

Videor spelas upp av bakgrundsmotorn OWE. Den avkodar videon en gång för alla skärmar, spelar upp ljudet via standardljudutgången och stoppar uppspelningen när ingenting kan se den. En videobakgrund drar ändå betydligt mer ström än en stillbild.

Låsskärmen visar en stillbildsruta från en videobakgrund, på samma sätt som den visar en stillbildsruta från en animerad GIF.

## Intro och loopar

Ett tema kan ge en stillbakgrund två sorters följesvideor. Ingen av dem visas i bakgrundsväljaren.

| | Intro | Loop |
| --- | --- | --- |
| Vad det är | En kort video som spelas en gång och sedan återgår till stillbilden | En lugn version av samma bild som fortsätter röra sig och visas i stillbildens ställe |
| Fil för `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| När den spelas | Vid uppstart, när du byter till ett tema med den bakgrunden vald och när du väljer den bakgrunden. Inte när du uppdaterar ett tema. | Hela tiden, efter introt om det finns ett. På batteri visas stillbilden i stället, och loopen kommer tillbaka när du ansluter strömmen. |

Om du väljer _Utseende > Animationer av_ stängs både intron och loopar av, och Omarchy gör det som standard i en virtuell maskin. För att stänga av bara introna kör du `omarchy theme bg intro toggle`.
