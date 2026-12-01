# Säkerhet

Omarchy tar säkerhet på största allvar. Det här ska vara ett operativsystem som du kan använda för att utföra _riktigt arbete_ i _verkliga världen_. Där en förlorad bärbar dator inte kan leda till en säkerhetskris. Så här gör vi:

1. *Fullständig diskkryptering är alltid på*: Det här är det viktigaste steget för att säkra det fysiska skyddet av dina data. Om din dator försvinner eller blir stulen är uppgifterna helt krypterade med standard-LUKS (Linux Unified Key Setup).
2. *Brandväggen är aktiverad som standard*: All inkommande trafik blockeras som standard, med några få undantag: port 53317 för [LocalSend](https://localsend.org/); DNS-frågor till datorns egen resolver på Docker-bryggadressen (172.17.0.1), som accepteras från de privata adressintervall som Docker ger sina containrar; och multicast-DNS (port 5353), som låter skrivare och andra enheter på ditt nätverk hitta varandra och även tillkännager din dators namn där. Utöver dem behåller brandväggen UFW:s standardtillåtelser för ping, att få en adress från din router (DHCP) och UPnP-upptäckt. Till och med ssh är avstängt tills du aktiverar det via _Inställningar > Säkerhet > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force). Vi låser till och med ner Docker-åtkomst med [ufw-docker](https://github.com/chaifeng/ufw-docker)-konfigurationen för att förhindra att dina containrar av misstag exponeras mot världen.
3. *Arch har alltid de senaste uppdateringarna*: Arch, den underliggande distron som Omarchy bygger på, är en rullande distribution. Det betyder att alla säkerhetsbrister som upptäcks och åtgärdas i något paket snabbt blir tillgängliga för installation med `omarchy-update`. På så sätt kör du alltid de senaste och säkraste versionerna av allt.
4. *Omarchy underhåller sina egna paket och sin egen spegel*: Omarchy förlitar sig som standard bara på paket från Archs egna core/extra/multilib-paketförråd (Arch Linux ARM:s på ARM-datorer) och sitt eget Omarchy Package Repository. Du kan installera programvara direkt från AUR, men grundinstallationen gör det inte — endast ett fåtal valfria installationer, som webbläsarna från tredje part, hämtar från AUR.
5. *Cloudflare skyddar oss mot DDoS*: Omarchys distributionsinfrastruktur — ISO-filerna, Omarchy-paketen, Arch-spegeln — skyddas bakom Cloudflares formidabla DDoS-sköld och driftas på deras CDN. Det ger utmärkt tillgänglighet.

## Ändra dina lösenord

Du har två lösenord på en krypterad installation: det som låser upp disken vid start och det som du loggar in och använder `sudo` med. Installationsprogrammet gör dem till samma. _Uppdatera > Lösenord_ i Omarchy-menyn ändrar båda samtidigt, så att de förblir samma: det frågar efter det aktuella disklösenordet, sedan det nya, ändrar diskens och ställer sedan in ditt inloggningslösenord så att det matchar. Utan diskkryptering ändrar det bara ditt inloggningslösenord. Om en ändring avbryts kör du _Uppdatera > Lösenord_ igen: det frågar efter lösenordet som låser upp disken nu, slutför ändringen och ställer in ditt inloggningslösenord till det. För att ändra lösenordet för en annan krypterad disk kör du `omarchy-drive-password` i en terminal.

## Lämna vidare en dator som du redan har använt

Om du ska lämna över din dator till någon annan behöver du inte installera om den. Kör _Ta bort > Fabriksåterställning_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad och starta om. Det raderar alla användarkonton och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen och rensar datorns identitet — nätverksanslutningar, värdnycklar och allt. Det som startar igen är installationsguiden från första starten, redo för den nya ägaren att ange sitt eget namn, lösenord och krypteringslösenord.

Det fungerar genom att återställa den baslinjeögonblicksbild som installationsprogrammet tar, så det är bara tillgängligt på datorer som har installerats från Omarchy-ISO:n. Och på en disk som har installerats utan kryptering, vilket äldre installationsprogram tillät, är en återställning en radering snarare än en säker radering, så om uppgifterna var känsliga bör du göra en nyinstallation i stället.

## Sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent utför ett långt systemarbete åt dig. _Inställningar > Säkerhet > Sudo utan lösenord_ frågar hur länge åtkomsten ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i menyraden medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy-sudo-passwordless 30`, eller använda `omarchy-sudo-passwordless permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter att datorn återupptas från ett viloläge som passerade tidsgränsen. Omstart av datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

Att uppdatera eller ta bort Omarchys inställningspaket avslutar alla tillfälliga tillstånd innan stödet för att de ska upphöra ändras. Om kommandot rapporterar ett auktoriserings- eller rensningsfel ska du åtgärda det innan du försöker aktivera ett annat tillstånd; ett fel betyder inte att åtkomsten utan lösenord är inaktiv.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Inloggning utan lösenord

Vissa datorer måste starta utan att någon är där och skriver in disklösenordet: en fjärrdator, en hemserver eller en som du har lämnat över till en agent. _Inställningar > Säkerhet > Inloggning utan lösenord_ lägger en nyckel som låser upp disken i startavbildningen, så att datorn startar direkt till ditt skrivbord, för **Nästa start**, **Nästa 3 starter** eller **Alltid**. Att väcka datorn från viloläge slutar också att fråga efter ditt lösenord. Kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det.

## Signeringsnycklar

Den offentliga nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller även den och kommer att användas för att rulla ut eventuella uppdateringar sömlöst.

Du kan hitta signaturen för alla ISO-utgåvor genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
