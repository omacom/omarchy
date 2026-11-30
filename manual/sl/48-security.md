# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resno delo_ v _Resničnem svetu_. Kjer izguba prenosnika ne more povzročiti varnostne krize. Tukaj je torej, kaj počnemo:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za zaščito fizične varnosti vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mostu Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; in večvrstni DNS (vrata 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se med seboj najdejo, in tam tudi objavi ime vašega računalnika. Poleg teh požarni zid ohranja standardna dovoljenja UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Celo ssh je izklopljen, dokler ga ne vklopite prek _Nastavitev > Varnost > SSHD_, kar pooblasti vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). Z nastavitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker) celo zaklenemo dostop do Dockerja, da preprečimo, da bi bili vaši vsebniki po nesreči izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, osnovna distribucija, na kateri je zgrajen Omarchy, je sprotno posodabljana distribucija. To pomeni, da je vsaka varnostna ranljivost, ki je odkrita in popravljena v katerem koli paketu, hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljate najnovejše, najbolj varne različice vsega.
4. *Omarchy vzdržuje lastne pakete in zrcalo*: Omarchy se privzeto zanaša le na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM iz repozitorijev Arch Linux ARM ter Asahi ALARM na Apple Silicon) in iz lastnega repozitorija Omarchy Package Repository. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — le nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, črpa iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Infrastruktura za distribucijo Omarchy — ISO-ji, paketi Omarchy, zrcalo Arch — je zaščitena za mogočnim ščitom Cloudflare pred DDoS in gostuje na njihovem CDN. To zagotavlja vrhunsko razpoložljivost.

## Spreminjanje gesel

Pri šifrirani namestitvi imate dve gesli: eno, ki ob zagonu odklene pogon, in eno, s katerim se prijavite in uporabljate `sudo`. Namestitev ju nastavi na isto. _Posodobitev > Geslo_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema. Brez šifriranja pogona spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Posodobitev > Geslo_: vpraša vas za geslo, ki zdaj odklene pogon, dokonča spremembo in nanj nastavi vaše prijavno geslo. Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy-drive-password`.

## Predaja računalnika, ki ste ga že uporabljali

Če računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. V meniju Omarchy zaženite _Odstrani > Ponastavitev na tovarniške nastavitve_, za potrditev vnesite `reset`, vnesite geslo za šifriranje pogona, če ste pozvani, in znova zaženite računalnik. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto računalnika — omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za namestitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime, geslo in geslo za šifriranje.

Deluje tako, da obnovi osnovni posnetek, ki ga naredi namestitveni program, zato je na voljo le na računalnikih, nameščenih z ISO Omarchy. Na pogonu, nameščenem brez šifriranja, kot so dovoljevali starejši namestitveni programi, pa je ponastavitev izbris in ne varno brisanje, zato namesto tega naredite svežo namestitev, če so bili podatki občutljivi.

## sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje takrat, ko agent AI za vas opravlja daljše obdobje sistemskega dela. _Nastavitev > Varnost > sudo brez gesla_ vas vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Trajno**. Medtem ko je dostop aktiven, se ob drugih kazalnikih v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z `omarchy-sudo-passwordless 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz stanja mirovanja, ki je prekoračilo rok. Ponovni zagon računalnika ga predčasno konča. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev paketa z nastavitvami Omarchy konča vsako začasno dovoljenje, preden se spremeni njegova podpora za potek. Če ukaz poroča o napaki pri pooblastitvi ali čiščenju, jo odpravite, preden poskusite omogočiti drugo dovoljenje; napaka ne pomeni, da dostop brez gesla ni aktiven.

Bodite trezni glede tega: medtem ko je vklopljeno, lahko vse, kar se izvaja kot vaš uporabnik, brez vprašanja naredi karkoli kot root. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ko ni nikogar, ki bi vnesel geslo za disk: oddaljen računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Nastavitev > Varnost > Prijava brez gesla_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se računalnik zažene naravnost na vaše namizje, za **Naslednji zagon**, **Naslednje 3 zagone** ali **Vedno**. Tudi prebujanje iz spanja vas neha spraševati po geslu. Zaženite jo znova, da jo izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljena, šifriranje računalnika ne ščiti več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite jo le za toliko časa, kolikor jo potrebujete.

## Ključi za podpisovanje

Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in bo uporabljen za nemoteno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
