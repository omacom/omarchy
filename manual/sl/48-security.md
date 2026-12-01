# Varnost

Omarchy varnost jemlje izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljaš za _resnično delo_ v _resničnem svetu_. Kjer izguba prenosnika ne more povzročiti varnostne krize. Tukaj je, kaj naredimo:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za fizično zaščito tvojih podatkov. Če računalnik izgubiš ali ti ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mostu Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; in multicast DNS (vrata 5353), ki tiskalnikom in drugim napravam v tvojem omrežju omogoča, da se med seboj najdejo, in tam tudi razglasi ime tvojega računalnika. Poleg tega požarni zid ohranja standardna dovoljenja UFW za ping, pridobivanje naslova od usmerjevalnika (DHCP) in odkrivanje UPnP. Celo ssh je izklopljen, dokler ga ne vklopiš prek _Setup > Security > SSHD_, kar pooblasti tvoj ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). Z namestitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker) celo zaklenemo dostop do Dockerja, da preprečimo, da bi bili tvoji vsebniki nenamerno izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, temeljna distribucija, na kateri je zgrajen Omarchy, je sprotna distribucija. To pomeni, da je vsaka varnostna ranljivost, ki jo odkrijejo in popravijo v katerem koli paketu, hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljaš najnovejše, najbolj varne različice vsega.
4. *Omarchy vzdržuje svoje pakete in zrcalo*: Omarchy se privzeto zanaša le na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy Package Repository. Programsko opremo lahko namestiš neposredno iz AUR, a osnovna namestitev tega ne stori — le nekaj neobveznih namestitev, denimo brskalniki tretjih ponudnikov, črpa iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Distribucijska infrastruktura Omarchyja — datoteke ISO, paketi Omarchy in zrcalo Arch — je zaščitena za mogočnim Cloudflareovim ščitom proti DDoS in gostuje v njihovem CDN. To zagotavlja izjemno razpoložljivost.

## Spreminjanje gesel

Pri šifrirani namestitvi imaš dve gesli: eno, ki ob zagonu odklene pogon, in eno, s katerim se prijaviš in uporabljaš `sudo`. Namestitveni postopek ju naredi enaki. _Update > Password_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: vpraša po trenutnem geslu pogona, nato po novem, spremeni geslo pogona in nato nastavi tvoje prijavno geslo, da se ujema. Brez šifriranja pogona spremeni samo tvoje prijavno geslo. Če je sprememba prekinjena, znova zaženi _Update > Password_: vpraša po geslu, ki zdaj odklene pogon, dokonča spremembo in tvoje prijavno geslo nastavi nanj. Za spremembo gesla drugega šifriranega pogona v terminalu zaženi `omarchy-drive-password`.

## Predaja naprave, ki si jo že uporabljal

Če napravo predajaš nekomu drugemu, ti je ni treba znova namestiti. Zaženi _Remove > Factory Reset_ v meniju Omarchy, vtipkaj `reset` za potrditev, vnesi geslo za šifriranje pogona, če te vpraša, in znova zaženi napravo. To izbriše vsak uporabniški račun in vse v `/home`, odvrže vse pakete in sistemske spremembe, ki si jih naredil od namestitve, ter počisti identiteto naprave — omrežne povezave, ključe gostitelja in vse. Po ponovnem zagonu se prikaže čarovnik za nastavitev iz prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Deluje tako, da obnovi osnovni posnetek, ki ga ustvari namestitveni program, zato je na voljo le na napravah, nameščenih z ISO-ja Omarchy. Na pogonu, nameščenem brez šifriranja, kot so to dovoljevali starejši namestitveni programi, pa je ponastavitev brisanje in ne varno brisanje, zato, če so bili podatki občutljivi, raje izvedi svežo namestitev.

## Sudo brez gesla

Včasih želiš, da `sudo` preneha spraševati, najpogosteje, ko agent UI zate opravlja dolg sklop sistemskega dela. _Setup > Security > Passwordless Sudo_ te vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 Hour**, **1 Day** ali **Permanently**. Dokler je dostop aktiven, se ob drugih kazalnikih v menijski vrstici prikaže rdeča opozorilna ikona. Klikni nanjo ali znova zaženi ukaz, da dostop izklopiš. Svoje število minut (od 1 do 1440) lahko podaš tudi z `omarchy-sudo-passwordless 30` ali uporabiš `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz začasne ustavitve, med katero je rok potekel. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočiš.

Posodobitev ali odstranitev paketa z nastavitvami Omarchy konča vsako začasno dovoljenje, preden se spremeni njegova podpora za iztek. Če ukaz javi napako pri avtorizaciji ali čiščenju, jo odpravi, preden poskušaš omogočiti novo dovoljenje; napaka ne pomeni, da dostop brez gesla ni aktiven.

Glej na to trezno: dokler je vklopljeno, lahko vse, kar teče kot tvoj uporabnik, naredi vse kot root, ne da bi bilo vprašano. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko tam ni nikogar, ki bi vtipkal geslo diska: oddaljena naprava, domači strežnik ali takšna, ki si jo predal agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na tvoje namizje, za **Next boot**, **Next 3 boots** ali **Always**. Tudi ob prebujanju iz spanja te ne bo več spraševal po geslu. Ponovno ga zaženi, da ga izklopiš, s čimer se ključ odstrani z diska.

Dokler je vklopljeno, šifriranje naprave ne ščiti več pred nekom, ki jo vzame: ključ potuje z njo. Vklopi ga le za toliko časa, kolikor ga potrebuješ.

## Podpisni ključi

Javni ključ za vse podpise ISO in paket repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preveri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Ta ključ vsebuje tudi paket `omarchy/omarchy-keyring` in bo uporabljen za nemoteno uvajanje vseh morebitnih posodobitev.

Podpis za katero koli izdajo ISO lahko najdeš tako, da njenemu URL-ju dodaš `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
