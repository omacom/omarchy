# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možeš koristiti za _Pravi posao_ u _Pravom svijetu_. Gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Evo što radimo:

1. *Cjelovito šifriranje diska uvijek je uključeno*: ovo je najvažniji korak za osiguravanje fizičke zaštite tvojih podataka. Ako ti se računalo izgubi ili ga ukradu, podaci su potpuno šifrirani pomoću standardnog LUKS-a (Linux Unified Key Setup).
2. *Vatrozid je omogućen prema zadanim postavkama*: sav dolazni promet prema zadanim je postavkama blokiran, uz nekoliko iznimaka: priključak 53317 za [LocalSend](https://localsend.org/); DNS upiti prema vlastitom razrješivaču računala na adresi Docker mosta (172.17.0.1), prihvaćeni iz raspona privatnih adresa koje Docker daje svojim spremnicima; i višesmjerni DNS (priključak 5353), koji pisačima i drugim uređajima na tvojoj mreži omogućuje da pronađu jedni druge i ondje također objavljuje ime tvog računala. Povrh toga, vatrozid zadržava standardne UFW-ove dozvole za ping, dobivanje adrese od tvog usmjerivača (DHCP) i otkrivanje UPnP-a. Čak je i ssh isključen dok ga ne uključiš putem _Setup > Security > SSHD_, što autorizira tvoj SSH ključ, isključuje prijave lozinkom i tek tada otvara priključak 22 (s ograničenjem brzine protiv napada grubom silom). Čak zaključavamo i pristup Dockeru pomoću postavki [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bismo spriječili da tvoji spremnici slučajno budu izloženi svijetu.
3. *Arch uvijek ima najnovija ažuriranja*: Arch, temeljna distribucija na kojoj je izgrađen Omarchy, distribucija je s kontinuiranim izdanjima. To znači da je svaka sigurnosna ranjivost koja se otkrije i zakrpa u bilo kojem paketu brzo dostupna za instalaciju pomoću `omarchy-update`. Na taj način uvijek koristiš najnovije, najsigurnije verzije svega.
4. *Omarchy održava vlastite pakete i zrcalo*: Omarchy se prema zadanim postavkama oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (Arch Linux ARM-ovih na ARM računalima) i vlastitog repozitorija Omarchy Package Repository. Softver možeš instalirati izravno iz AUR-a, ali osnovna instalacija to ne čini — samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.
5. *Cloudflare nas štiti od DDoS-a*: distribucijska infrastruktura Omarchyja — ISO-ovi, paketi Omarchyja, Archovo zrcalo — zaštićena je iza moćnog Cloudflareovog štita od DDoS-a i smještena na njihovom CDN-u. To pruža izvrsnu dostupnost.

## Mijenjanje lozinki

Na šifriranoj instalaciji imaš dvije lozinke: onu koja otključava pogon pri pokretanju i onu kojom se prijavljuješ i kojom koristiš `sudo`. Postavljanje ih čini istima. _Update > Password_ u izborniku Omarchy mijenja obje odjednom, pa ostaju iste: traži trenutnu lozinku pogona, zatim novu, mijenja lozinku pogona, a zatim postavlja tvoju lozinku za prijavu da se podudara s njom. Bez šifriranja pogona mijenja samo tvoju lozinku za prijavu. Ako se promjena prekine, ponovno pokreni _Update > Password_: traži lozinku koja sada otključava pogon, dovršava promjenu i postavlja tvoju lozinku za prijavu na nju. Za promjenu lozinke drugog šifriranog pogona pokreni `omarchy-drive-password` u terminalu.

## Predavanje računala koje si već koristio

Ako svoje računalo predaješ nekome drugome, ne moraš ga ponovno instalirati. Pokreni _Remove > Factory Reset_ u izborniku Omarchy, upiši `reset` za potvrdu, unesi lozinku za šifriranje pogona ako se to zatraži i ponovno pokreni računalo. To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje si napravio od instalacije te briše identitet računala — mrežne veze, ključeve domaćina i sve ostalo. Ono što se ponovno pokrene jest čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava pogon ako je šifriran.

Djeluje tako da vraća osnovnu snimku koju napravi instalacijski program, pa je dostupno samo na računalima instaliranima s Omarchy ISO-a. A na pogonu instaliranom bez šifriranja, kako su stariji instalacijski programi dopuštali, vraćanje na tvorničke postavke brisanje je, a ne sigurno brisanje, pa ako su podaci bili osjetljivi, umjesto toga napravi svježu instalaciju.

## sudo bez lozinke

Ponekad želiš da `sudo` prestane tražiti lozinku, najčešće kada AI agent za tebe obavlja dugačak dio posla na sustavu. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minutes**, **1 Hour**, **1 Day** ili **Permanently**. Crvena ikona upozorenja pojavljuje se pokraj ostalih pokazatelja na traci izbornika dok je pristup aktivan. Klikni je ili ponovno pokreni naredbu da isključiš pristup. Također možeš proslijediti vlastiti broj minuta (od 1 do 1440) s `omarchy-sudo-passwordless 30` ili upotrijebiti `omarchy-sudo-passwordless permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućiš.

Ažuriranje ili uklanjanje Omarchyjevog paketa postavki završava svako privremeno odobrenje prije nego što se promijeni njegova podrška za istjecanje. Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješi je prije nego što pokušaš omogućiti drugo odobrenje; pogreška ne znači da je pristup bez lozinke neaktivan.

Budi bistre glave po tom pitanju: dok je uključen, sve što radi kao tvoj korisnik može učiniti bilo što kao root, a da ga se ne pita. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje si predao agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku pokretanja, pa se računalo pokreće ravno na tvoju radnu površinu, za **Next boot**, **Next 3 boots** ili **Always**. Buđenje iz stanja mirovanja također prestaje tražiti tvoju lozinku. Pokreni ga ponovno da ga isključiš, što uklanja ključ s diska.

Dok je uključena, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključi je samo onoliko dugo koliko ti je potrebna.

## Ključevi za potpisivanje

Javni ključ za sve potpise ISO-a i pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjeri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također sadrži ovaj ključ i koristit će se za besprijekorno uvođenje svih potencijalnih ažuriranja.

Potpis za bilo koje izdanje ISO-a možeš pronaći dodavanjem `.sig` njegovom URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
