# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _Pravi posao_ u _Pravom svijetu_. Gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Evo što radimo:

1. *Šifriranje cijelog diska uključeno je prema zadanim postavkama*: Ovo je najvažniji korak za fizičku zaštitu vaših podataka. Ako se vaše računalo izgubi ili ga ukradu, podaci su potpuno šifrirani standardnim LUKS-om (Linux Unified Key Setup). Instalacijski program omogućuje vam da to isključite za računala za jednokratnu uporabu (pogledajte [Početak rada](02-getting-started.md)); instalacija bez šifriranja nema ništa od ove zaštite i svatko tko ima disk može ga pročitati.
2. *Vatrozid je omogućen prema zadanim postavkama*: Sav dolazni promet prema zadanim postavkama je blokiran, uz nekoliko iznimaka: priključak 53317 za [LocalSend](https://localsend.org/); DNS upiti prema vlastitom razrješitelju računala na adresi Docker mosta (172.17.0.1), prihvaćeni iz privatnih raspona adresa koje Docker daje svojim spremnicima; i multicast DNS (priključak 5353), koji pisačima i drugim uređajima na vašoj mreži omogućuje da se međusobno pronađu, a tamo i objavljuje ime vašeg računala. Povrh toga, vatrozid zadržava standardna UFW dopuštenja za ping, dobivanje adrese od vašeg usmjerivača (DHCP) i UPnP otkrivanje. Čak je i ssh isključen dok ga ne uključite putem _Postavljanje > Sigurnost > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara priključak 22 (s ograničenjem brzine protiv napada grubom silom). Čak i zaključavamo pristup Dockeru pomoću postavki [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bismo spriječili da vaši spremnici slučajno budu izloženi svijetu.
3. *Arch uvijek ima najnovija ažuriranja*: Arch, temeljna distribucija na kojoj je izgrađen Omarchy, distribucija je s kontinuiranim izdanjima. To znači da je svaka sigurnosna ranjivost koja se otkrije i zakrpa u bilo kojem paketu brzo dostupna za instalaciju pomoću `omarchy-update`. Na taj način uvijek koristite najnovije, najsigurnije verzije svega.
4. *Omarchy održava vlastite pakete i zrcalo*: Omarchy se prema zadanim postavkama oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima Arch Linux ARM, plus Asahi ALARM na Apple Siliconu) i vlastitog repozitorija paketa Omarchy Package Repository. Softver možete instalirati izravno iz AUR-a, ali osnovna instalacija to ne čini — samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.
5. *Cloudflare nas štiti od DDoS-a*: Distribucijska infrastruktura Omarchyja — ISO-i, paketi Omarchyja, Arch zrcalo — zaštićena je iza Cloudflareova snažnog DDoS štita i smještena na njihovom CDN-u. To pruža izvrsnu dostupnost.

## Mijenjanje lozinki

Imate dvije lozinke na šifriranoj instalaciji: onu koja otključava disk pri pokretanju i onu kojom se prijavljujete i koristite `sudo`. Postavljanje ih čini istima. _Ažuriranje > Lozinka_ u izborniku Omarchy mijenja obje odjednom, pa ostaju iste: traži trenutnu lozinku diska, zatim novu, mijenja onu diska, a zatim vašu lozinku za prijavu postavlja da odgovara. Bez šifriranja diska mijenja samo vašu lozinku za prijavu. Ako se promjena prekine, ponovno pokrenite _Ažuriranje > Lozinka_: traži lozinku koja sada otključava disk, dovršava promjenu i postavlja vašu lozinku za prijavu na nju. Za promjenu lozinke drugog šifriranog diska pokrenite `omarchy-drive-password` u terminalu.

## Predavanje računala koje ste već koristili

Ako svoje računalo predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Uklanjanje > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za šifriranje diska ako se to zatraži i ponovno pokrenite računalo. To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i briše identitet računala — mrežne veze, ključeve glavnog računala i sve ostalo. Ono što se ponovno pokrene je čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime, lozinku i lozinku za šifriranje.

Radi tako da vraća osnovnu snimku koju instalacijski program napravi, pa je dostupan samo na računalima instaliranim s ISO-a Omarchyja. A na disku bez šifriranja vraćanje je brisanje, a ne sigurno brisanje, pa ako su podaci bili osjetljivi, umjesto toga napravite svježu instalaciju.

## sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kada AI agent za vas obavlja dugačak dio posla na sustavu. _Postavljanje > Sigurnost > sudo bez lozinke_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Crvena ikona upozorenja pojavljuje se pokraj ostalih pokazatelja na traci izbornika dok je pristup aktivan. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete proslijediti i vlastiti broj minuta (od 1 do 1440) pomoću `omarchy-sudo-passwordless 30` ili upotrijebiti `omarchy-sudo-passwordless permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Ažuriranje ili uklanjanje paketa postavki Omarchyja završava svako privremeno dopuštenje prije nego što se promijeni njegova podrška za istek. Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije nego što pokušate omogućiti drugo dopuštenje; pogreška ne znači da je pristup bez lozinke neaktivan.

Budite potpuno svjesni ovoga: dok je uključeno, sve što se izvodi kao vaš korisnik može raditi bilo što kao root, a da ga se to ne pita. To je cijela poanta, a to je i cijeli rizik.

## Ključevi za potpisivanje

Javni ključ za sve potpise ISO-a i pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i koristit će se za neometano uvođenje svih mogućih ažuriranja.

Potpis za bilo koje izdanje ISO-a možete pronaći dodavanjem `.sig` njegovu URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
