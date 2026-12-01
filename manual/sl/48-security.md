# Varnost

Omarchy varnost jemlje izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _resnično delo_ v _resničnem svetu_. Kjer izguba prenosnika ne more voditi v varnostno katastrofo. Takole to počnemo:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za varovanje fizične zaščite vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mostu Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; in večvrstni DNS (vrata 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se medsebojno najdejo, in tam tudi objavi ime vašega računalnika. Poleg teh požarni zid ohranja standardna dovoljenja UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Celo ssh je izklopljen, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom s surovo silo). Dostop do Dockerja celo zaklenemo z namestitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker), da preprečimo, da bi bili vaši vsebniki po nesreči izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, osnovna distribucija, na kateri je zgrajen Omarchy, je sproti posodabljana distribucija. To pomeni, da je vsaka varnostna ranljivost, ki je odkrita in odpravljena v katerem koli paketu, hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljate najnovejše, najvarnejše različice vsega.
4. *Omarchy vzdržuje svoje lastne pakete in ogledalo*: Omarchy privzeto uporablja le pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija Omarchy Package Repository. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — le nekaj izbirnih namestitev, kot so brskalniki tretjih ponudnikov, vleče iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Distribucijska infrastruktura Omarchyja — ISO-ji, paketi Omarchy in Archovo ogledalo — je zaščitena za Cloudflarovim mogočnim ščitom pred DDoS in gostuje na njihovem CDN. To zagotavlja odlično razpoložljivost.

## Spreminjanje gesel

Na šifrirani namestitvi imate dve gesli: eno, ki ob zagonu odklene pogon, in eno, s katerim se prijavite in uporabljate `sudo`. Nastavitev ju določi za enaki. _Update > Password_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: zaprosi za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema z njim. Brez šifriranja pogona spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Update > Password_: zaprosi za geslo, ki zdaj odklene pogon, dokonča spremembo in nanj nastavi vaše prijavno geslo. Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy-drive-password`.

## Predaja računalnika, ki ste ga že uporabljali

Če računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. Zaženite _Remove > Factory Reset_ v meniju Omarchy, vtipkajte `reset` za potrditev, vnesite geslo za šifriranje pogona, če boste zanj zaprošeni, in znova zaženite računalnik. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto računalnika — omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime, geslo in geslo za šifriranje.

Deluje tako, da obnovi osnovni posnetek, ki ga ustvari namestitveni program, zato je na voljo le na računalnikih, nameščenih z ISO-ja Omarchy. Na pogonu, nameščenem brez šifriranja, kot so to dovoljevali starejši namestitveni programi, pa je ponastavitev brisanje in ne varno brisanje, zato, če so bili podatki občutljivi, raje izvedite svežo namestitev.

## sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent umetne inteligence za vas opravlja dolgo sistemsko delo. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 Hour**, **1 Day** ali **Permanently**. Medtem ko je dostop aktiven, se ob drugih kazalnikih v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Svoje število minut (od 1 do 1440) lahko posredujete tudi z `omarchy-sudo-passwordless 30` ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz zaustavitve, med katero je rok potekel. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev Omarchyjevega paketa z nastavitvami konča vsako začasno odobritev, preden se spremeni njena podpora za potek. Če ukaz poroča o napaki pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite omogočiti drugo odobritev; napaka ne pomeni, da dostop brez gesla ni aktiven.

Pri tem imejte odprte oči: dokler je vklopljeno, lahko vse, kar teče kot vaš uporabnik, kot root počne karkoli, ne da bi bilo zaprošeno. To je ves smisel in tudi vse tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo za disk: oddaljeni računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se računalnik zažene naravnost na vaše namizje, za **Next boot**, **Next 3 boots** ali **Always**. Tudi ob prebujanju iz spanja vas preneha spraševati po geslu. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Dokler je vklopljeno, šifriranje računalnika ne ščiti več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite ga le za toliko časa, kolikor ga potrebujete.

## Podpisni ključi

Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in bo uporabljen za nemoteno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
