# Sigurnost

Omarchy sigurnost shvaća krajnje ozbiljno. Ovo je zamišljeno kao operacijski sustav koji možete koristiti za _Stvarni rad_ u _Stvarnom svijetu_. Gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Evo što radimo:

1. *Šifriranje cijelog diska uvijek je uključeno*: To je najvažniji korak za osiguravanje fizičke zaštite vaših podataka. Ako se vaše računalo izgubi ili ga ukradu, podaci su u potpunosti šifrirani pomoću standardnog LUKS-a (Linux Unified Key Setup).
2. *Vatrozid je prema zadanim postavkama omogućen*: Sav dolazni promet prema zadanim je postavkama blokiran, uz nekoliko iznimki: priključak 53317 za [LocalSend](https://localsend.org/); DNS upiti vlastitom resolveru računala na Docker bridge adresi (172.17.0.1), prihvaćeni iz raspona privatnih adresa koje Docker dodjeljuje svojim spremnicima; i multicast DNS (priključak 5353), koji pisačima i drugim uređajima na vašoj mreži omogućuje da se međusobno pronađu i tamo oglašava i naziv vašeg računala. Povrh toga, vatrozid zadržava UFW-ova standardna dopuštenja za ping, dobivanje adrese od vašeg usmjerivača (DHCP) i UPnP otkrivanje. Čak je i ssh isključen dok ga ne uključite putem _Postavljanje > Sigurnost > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara priključak 22 (s ograničenjem brzine protiv brute force napada). Čak zaključavamo i Docker pristup pomoću postavke [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bismo spriječili da vaši spremnici slučajno budu izloženi svijetu.
3. *Arch uvijek ima najnovija ažuriranja*: Arch, temeljna distribucija na kojoj je Omarchy izgrađen, distribucija je s kontinuiranim izdanjima. To znači da je svaka sigurnosna ranjivost koja se otkrije i zakrpa u bilo kojem paketu brzo dostupna za instalaciju pomoću `omarchy-update`. Na taj način uvijek koristite najnovije, najsigurnije verzije svega.
4. *Omarchy održava vlastite pakete i zrcalo*: Omarchy se prema zadanim postavkama oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (Arch Linux ARM-ovih na ARM računalima) i vlastitog Omarchy Package Repositoryja. Softver možete instalirati izravno iz AUR-a, ali osnovna instalacija to ne čini — samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.
5. *Cloudflare nas štiti od DDoS-a*: Omarchy distribucijska infrastruktura — ISO-i, Omarchy paketi, Arch zrcalo — zaštićena je iza Cloudflareova snažnog DDoS štita i hostana na njihovom CDN-u. To pruža izvrsnu dostupnost.

## Promjena vaših lozinki

Imate dvije lozinke na šifriranoj instalaciji: onu koja otključava disk pri pokretanju i onu kojom se prijavljujete i koristite `sudo`. Postavljanje ih čini jednakima. _Ažuriranje > Lozinka_ u izborniku Omarchy mijenja obje odjednom, tako da ostanu jednake: traži trenutnu lozinku diska, zatim novu, mijenja onu diska i zatim postavlja vašu lozinku za prijavu da se podudara. Bez šifriranja diska mijenja samo vašu lozinku za prijavu. Ako se promjena prekine, ponovno pokrenite _Ažuriranje > Lozinka_: traži lozinku koja sada otključava disk, dovršava promjenu i postavlja vašu lozinku za prijavu na nju. Za promjenu lozinke drugog šifriranog diska pokrenite `omarchy-drive-password` u terminalu.

## Predavanje računala koje ste već koristili

Ako svoje računalo predajete nekom drugom, ne morate ga ponovno instalirati. Pokrenite _Ukloni > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite svoju lozinku za šifriranje diska ako se to zatraži i ponovno pokrenite računalo. To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i briše identitet računala — mrežne veze, host ključeve i sve. Ono što se ponovno pokreće jest čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime, lozinku i lozinku za šifriranje.

Radi tako da vraća osnovnu snimku koju instalacijski program napravi, pa je dostupno samo na računalima instaliranima s Omarchy ISO-a. A na disku instaliranom bez šifriranja, kako su stariji instalacijski programi dopuštali, vraćanje je brisanje, a ne sigurno brisanje, pa ako su podaci bili osjetljivi, umjesto toga napravite svježu instalaciju.

## Sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kada AI agent za vas obavlja dugačak dio posla na sustavu. _Postavljanje > Sigurnost > Sudo bez lozinke_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Crvena ikona upozorenja pojavljuje se uz ostale pokazatelje na traci izbornika dok je pristup aktivan. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete proslijediti i vlastiti broj minuta (od 1 do 1440) pomoću `omarchy-sudo-passwordless 30` ili upotrijebiti `omarchy-sudo-passwordless permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Ažuriranje ili uklanjanje Omarchy paketa s postavkama završava svako privremeno odobrenje prije nego što se promijeni njegova podrška za istek. Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije nego što pokušate omogućiti drugo odobrenje; pogreška ne znači da je pristup bez lozinke neaktivan.

Budite jasni u vezi s ovim: dok je uključeno, sve što radi kao vaš korisnik može učiniti bilo što kao root, a da ga se ne pita. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Postavljanje > Sigurnost > Prijava bez lozinke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće ravno na vašu radnu površinu, za **Sljedeće pokretanje**, **Sljedeća 3 pokretanja** ili **Uvijek**. Buđenje iz spavanja također prestaje tražiti vašu lozinku. Pokrenite ga ponovno da biste ga isključili, što uklanja ključ s diska.

Dok je uključeno, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam je potrebno.

## Ključevi za potpisivanje

Javni ključ za sve ISO potpise i paket Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ovo sadrži i koristit će se za neprimjetno uvođenje svih potencijalnih ažuriranja.

Potpis za bilo koje ISO izdanje možete pronaći dodavanjem `.sig` njegovu URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
