# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možeš koristiti za _Pravi Posao_ u _Pravom Svijetu_. Gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Evo što radimo:

1. *Enkripcija cijelog diska uvijek je uključena*: Ovo je najvažniji korak za fizičku zaštitu tvojih podataka. Ako se tvoje računalo izgubi ili ga ukradu, podaci su potpuno kriptirani standardnim LUKS-om (Linux Unified Key Setup).
2. *Vatrozid je omogućen prema zadanim postavkama*: Sav dolazni promet blokiran je prema zadanim postavkama, uz nekoliko iznimki: port 53317 za [LocalSend](https://localsend.org/); DNS upiti prema vlastitom resolveru računala na adresi Docker bridgea (172.17.0.1), prihvaćeni iz privatnih raspona adresa koje Docker daje svojim kontejnerima; i multicast DNS (port 5353), koji omogućuje pisačima i drugim uređajima na tvojoj mreži da pronađu jedni druge i također tamo oglašava ime tvog računala. Povrh toga, vatrozid zadržava standardna UFW dopuštenja za ping, dobivanje adrese od tvog routera (DHCP) i UPnP otkrivanje. Čak je i ssh isključen dok ga ne uključiš putem _Setup > Security > SSHD_, što autorizira tvoj SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (s ograničenjem brzine protiv brute force napada). Čak i pristup Dockeru zaključavamo pomoću postavke [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bismo spriječili da tvoji kontejneri slučajno budu izloženi svijetu.
3. *Arch uvijek ima najnovija ažuriranja*: Arch, distribucija na kojoj je Omarchy izgrađen, rolling je distribucija. To znači da je svaka sigurnosna ranjivost koja se otkrije i zakrpa u bilo kojem paketu brzo dostupna za instalaciju pomoću `omarchy-update`. Na taj način uvijek koristiš najnovije, najsigurnije verzije svega.
4. *Omarchy održava vlastite pakete i mirror*: Omarchy se prema zadanim postavkama oslanja samo na pakete iz Archovih vlastitih core/extra/multilib repozitorija (na ARM strojevima Arch Linux ARM, plus Asahi ALARM na Apple Siliconu) i na vlastiti Omarchy Package Repository. Softver možeš instalirati izravno iz AUR-a, ali osnovna instalacija to ne čini — samo nekoliko opcionalnih instalacija, poput preglednika trećih strana, povlači iz AUR-a.
5. *Cloudflare nas štiti od DDoS-a*: Distribucijska infrastruktura Omarchyja — ISO-i, paketi Omarchyja, Arch mirror — zaštićena je iza Cloudflareova snažnog DDoS štita i hostana na njihovom CDN-u. To pruža izvrsnu dostupnost.

## Mijenjanje lozinki

Imaš dvije lozinke na kriptiranoj instalaciji: onu koja otključava disk pri pokretanju i onu kojom se prijavljuješ i koristiš `sudo`. Setup ih postavlja istima. _Update > Password_ u izborniku Omarchyja mijenja obje odjednom, pa ostaju iste: traži trenutnu lozinku diska, zatim novu, mijenja lozinku diska i zatim postavlja tvoju lozinku za prijavu da se podudara. Bez enkripcije diska mijenja samo tvoju lozinku za prijavu. Ako se promjena prekine, ponovno pokreni _Update > Password_: traži lozinku koja sada otključava disk, dovršava promjenu i postavlja tvoju lozinku za prijavu na nju. Za promjenu lozinke drugog kriptiranog diska pokreni `omarchy-drive-password` u terminalu.

## Predavanje stroja koji si već koristio

Ako svoj stroj predaješ nekome drugome, ne moraš ga ponovno instalirati. Pokreni _Remove > Factory Reset_ u izborniku Omarchyja, upiši `reset` za potvrdu, unesi lozinku za enkripciju diska ako se zatraži i ponovno pokreni računalo. To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje si napravio od instalacije i briše identitet stroja — mrežne veze, host ključeve i sve. Ono što se ponovno pokrene jest čarobnjak za postavljanje s prvog pokretanja, spreman da novi vlasnik unese svoje ime, lozinku i lozinku za enkripciju.

Radi tako da vraća osnovnu snimku koju instalater napravi, pa je dostupan samo na strojevima instaliranima s Omarchy ISO-a. A na disku instaliranom bez enkripcije, kako su stariji instalateri dopuštali, resetiranje je brisanje, a ne sigurno brisanje, pa ako su podaci bili osjetljivi, umjesto toga napravi svježu instalaciju.

## sudo bez lozinke

Ponekad želiš da `sudo` prestane pitati, najčešće kada AI agent za tebe radi dugačak dio posla na sustavu. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Crvena ikona upozorenja pojavljuje se pokraj ostalih indikatora na traci izbornika dok je pristup aktivan. Klikni je ili ponovno pokreni naredbu da isključiš pristup. Možeš proslijediti i vlastiti broj minuta (od 1 do 1440) s `omarchy-sudo-passwordless 30` ili upotrijebiti `omarchy-sudo-passwordless permanent`.

Vremenski ograničen pristup istječe automatski, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućiš.

Ažuriranje ili uklanjanje paketa postavki Omarchyja završava svako privremeno odobrenje prije nego što se promijeni njegova podrška za istek. Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješi je prije nego što pokušaš omogućiti drugo odobrenje; pogreška ne znači da je pristup bez lozinke neaktivan.

Budi trezven oko ovoga: dok je uključeno, sve što radi kao tvoj korisnik može napraviti bilo što kao root bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neki se strojevi moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeni stroj, kućni poslužitelj ili onaj koji si predao agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se stroj pokreće ravno na tvoju radnu površinu, za **Sljedeće pokretanje**, **Sljedeća 3 pokretanja** ili **Uvijek**. Buđenje iz spavanja također prestaje tražiti tvoju lozinku. Pokreni ga ponovno da ga isključiš, što uklanja ključ s diska.

Dok je uključeno, enkripcija više ne štiti stroj od nekoga tko ga uzme: ključ putuje s njim. Uključi ga samo onoliko dugo koliko ti treba.

## Ključevi za potpisivanje

Javni ključ za sve potpise ISO-a i paket repozitorija Omarchyja je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjeri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i koristit će se za neprimjetno uvođenje svih mogućih budućih ažuriranja.

Potpis za svako izdanje ISO-a možeš pronaći dodavanjem `.sig` na njegov URL, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
