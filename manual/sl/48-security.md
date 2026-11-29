# Varnost

Omarchy jemlje varnost izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _Resnično delo_ v _Resničnem svetu_. Kjer izguba prenosnika ne more voditi v varnostno krizo. Evo, kaj storimo:

1. *Šifriranje celotnega diska je privzeto vklopljeno*: To je najpomembnejši korak za zaščito fizične varnosti vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup). Namestitveni program vam omogoča izklop te možnosti za stroje za enkratno uporabo (glejte [Začetek](02-getting-started.md)); namestitev brez šifriranja nima nobene od te zaščite in vsak, ki ima disk, ga lahko prebere.
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mosta Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; in večvrstni DNS (vrata 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se najdejo med seboj, in tam tudi objavi ime vašega računalnika. Poleg tega požarni zid ohranja standardna dovoljenja UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Tudi ssh je izklopljen, dokler ga ne vklopite prek _Nastavitev > Varnost > SSHD_, kar pooblasti vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (s hitrostno omejitvijo proti napadom z grobo silo). Z nastavitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker) celo zaklenemo dostop Dockerja, da preprečimo nenamerno izpostavljenost vaših vsebnikov svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, osnovna distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija. To pomeni, da je vsaka odkrita in odpravljena varnostna ranljivost v katerem koli paketu hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljate najnovejše, najbolj varne različice vsega.
4. *Omarchy vzdržuje lastne pakete in zrcalo*: Omarchy privzeto uporablja le pakete iz Archovih lastnih repozitorijev core/extra/multilib (na strojih ARM iz repozitorijev Arch Linux ARM, ter Asahi ALARM na Apple Silicon) in svojega lastnega Omarchy Package Repository. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — le nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, črpa iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Distribucijska infrastruktura Omarchyja — ISO-ji, paketi Omarchy in zrcalo Arch — je zaščitena za mogočnim ščitom Cloudflare proti DDoS in gostuje na njihovem CDN. To zagotavlja vrhunsko razpoložljivost.

## Spreminjanje vaših gesel

Na šifrirani namestitvi imate dve gesli: eno, ki ob zagonu odklene disk, in drugo, s katerim se prijavite in uporabljate `sudo`. Nastavitev ju naredi enaki. _Posodobitev > Geslo_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: zaprosi za trenutno geslo diska, nato za novo, spremeni geslo diska in nato vaše prijavno geslo nastavi tako, da se ujema. Brez šifriranja diska spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Posodobitev > Geslo_: zaprosi za geslo, ki zdaj odklene disk, dokonča spremembo in vaše prijavno geslo nastavi nanj. Če želite spremeniti geslo drugega šifriranega diska, v terminalu zaženite `omarchy-drive-password`.

## Predaja računalnika, ki ste ga že uporabljali

Če računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. V meniju Omarchy zaženite _Odstrani > Ponastavitev na tovarniške nastavitve_, vnesite `reset` za potrditev, po potrebi vnesite geslo za šifriranje diska in znova zaženite. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto računalnika — omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev iz prvega zagona, pripravljen, da novi lastnik vnese svoje ime, geslo in geslo za šifriranje.

Deluje tako, da obnovi osnovni posnetek, ki ga naredi namestitveni program, zato je na voljo le na računalnikih, nameščenih z ISO Omarchy. Na disku brez šifriranja pa je ponastavitev brisanje in ne varno izbrisovanje, zato, če so bili podatki občutljivi, namesto tega naredite svežo namestitev.

## Sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje, ko agent AI za vas opravlja daljše sistemsko delo. _Nastavitev > Varnost > Sudo brez gesla_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Trajno**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z `omarchy-sudo-passwordless 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, vključno z neposredno po nadaljevanju iz mirovanja, ki je preseglo rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev paketa z nastavitvami Omarchyja konča vsako začasno dovoljenje, preden se spremeni njegova podpora za potek. Če ukaz poroča o napaki pri pooblastilu ali čiščenju, jo odpravite, preden poskusite omogočiti drugo dovoljenje; napaka ne pomeni, da dostop brez gesla ni aktiven.

Pri tem imejte odprte oči: medtem ko je vklopljeno, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi karkoli kot root. To je ves smisel in to je tudi vse tveganje.

## Podpisni ključi

Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in bo uporabljen za brezšivno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
