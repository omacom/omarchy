# Säkerhet

Omarchy tar säkerhet på största allvar. Det här är menat att vara ett operativsystem som du kan använda för att göra _Real Work_ i _Real World_. Där en förlorad laptop inte kan leda till en säkerhetskris. Så här gör vi:

1. *Fullständig diskkryptering är alltid på*: Det här är det viktigaste steget för att säkra det fysiska skyddet av dina data. Om din dator tappas bort eller blir stulen är datan fullständigt krypterad med standard-LUKS (Linux Unified Key Setup).
2. *Brandväggen är aktiverad som standard*: All inkommande trafik blockeras som standard, med några få undantag: port 53317 för [LocalSend](https://localsend.org/); DNS-frågor till datorns egen resolver på Docker-bridgeadressen (172.17.0.1), som accepteras från de privata adressintervall som Docker ger sina containrar; och multicast DNS (port 5353), vilket låter skrivare och andra enheter på ditt nätverk hitta varandra och även annonserar din dators namn där. Utöver dem behåller brandväggen UFW:s standardtillåtelser för ping, för att få en adress från din router (DHCP) och för UPnP-upptäckt. Till och med ssh är avstängt tills du slår på det via _Setup > Security > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force). Vi låser till och med ner Docker-åtkomsten med [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att förhindra att dina containrar av misstag exponeras mot världen.
3. *Arch har alltid de senaste uppdateringarna*: Arch, den underliggande distribution som Omarchy bygger på, är en rullande distribution. Det betyder att varje säkerhetssårbarhet som upptäcks och åtgärdas i något paket snabbt finns tillgänglig att installera med `omarchy-update`. På så sätt kör du alltid de senaste, säkraste versionerna av allt.
4. *Omarchy underhåller sina egna paket och sin egen spegel*: Omarchy förlitar sig som standard bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARM:s på ARM-datorer, plus Asahi ALARM på Apple Silicon) och sitt eget Omarchy Package Repository. Du kan installera programvara direkt från AUR, men basinstallationen gör det inte — bara några få valfria installationer, som webbläsarna från tredje part, hämtar från AUR.
5. *Cloudflare skyddar oss från DDoS*: Omarchys distributionsinfrastruktur — ISO-filerna, Omarchy-paketen, Arch-spegeln — skyddas bakom Cloudflares formidabla DDoS-sköld och driftas på deras CDN. Det ger suverän tillgänglighet.

## Ändra dina lösenord

Du har två lösenord på en krypterad installation: det som låser upp disken vid uppstart, och det som du loggar in och använder `sudo` med. Installationen gör dem till samma. _Update > Password_ i Omarchy-menyn ändrar båda samtidigt, så att de förblir samma: den frågar efter det aktuella diskutrymmeslösenordet, sedan det nya, ändrar diskens och sätter sedan ditt inloggningslösenord så att det matchar. Utan diskkryptering ändrar den bara ditt inloggningslösenord. Om en ändring avbryts kör du _Update > Password_ igen: den frågar efter lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det. För att ändra lösenordet för en annan krypterad disk kör du `omarchy-drive-password` i en terminal.

## Lämna vidare en dator som du redan har använt

Om du lämnar över din dator till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad och starta om. Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen och rensar datorns identitet — nätverksanslutningar, värdnycklar och allt. Det som startar upp igen är installationsguiden från första uppstarten, redo för sin nya ägare att ange sitt eget namn, lösenord och krypteringslösenord.

Det fungerar genom att återställa baslinjeögonblicksbilden som installationsprogrammet tar, så det är bara tillgängligt på datorer som installerats från Omarchy ISO. Och på en disk som installerats utan kryptering, som äldre installationsprogram tillät, är en återställning radering snarare än säker radering, så om datan var känslig gör du en nyinstallation i stället.

## Sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra menyradsindikatorerna medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy-sudo-passwordless 30`, eller använda `omarchy-sudo-passwordless permanent`.

Tidsbegränsad åtkomst upphör automatiskt, även omedelbart efter återgång från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

Att uppdatera eller ta bort Omarchys inställningspaket avslutar varje tillfällig tillåtelse innan dess stöd för utgång ändras. Om kommandot rapporterar ett auktoriserings- eller rensningsfel löser du det innan du försöker aktivera en annan tillåtelse; ett fel betyder inte att åtkomst utan lösenord är inaktiv.

Var nykter om det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Inloggning utan lösenord

Vissa datorer måste starta utan att någon är där för att skriva in disklösenordet: en fjärrdator, en hemserver eller en som du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbilden, så att datorn startar rakt till ditt skrivbord, för **Nästa uppstart**, **Nästa 3 uppstarter** eller **Alltid**. Att vakna från viloläge slutar också fråga efter ditt lösenord. Kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det.

## Signeringsnycklar

Den publika nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller även den här och kommer att användas för att rulla ut eventuella uppdateringar sömlöst.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` i dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
