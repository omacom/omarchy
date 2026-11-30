# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ atlikti _tikrame pasaulyje_. Kur praradus nešiojamąjį kompiuterį negali kilti saugumo ekstremali situacija. Taigi štai ką mes darome:

1. *Viso disko šifravimas visada įjungtas*: Tai svarbiausias žingsnis fiziškai apsaugant jūsų duomenis. Jei jūsų kompiuteris pasimeta arba yra pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Ugniasienė įjungta pagal numatytuosius nustatymus*: Visas gaunamas srautas pagal numatytuosius nustatymus yra blokuojamas, su keliomis išimtimis: 53317 prievadas, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio resolverį Docker bridge adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams; ir multicast DNS (5353 prievadas), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus, taip pat ten skelbia jūsų kompiuterio pavadinimą. Be jų, ugniasienė išlaiko standartinius UFW leidimus ping, adresui iš jūsų maršrutizatoriaus gauti (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungsite per _Sąranka > Saugumas > SSHD_, o tai autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio ribojimu nuo brute force). Mes netgi apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų atviri pasauliui.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, ant kurios pastatyta Omarchy, yra nuolat atnaujinama distribucija. Tai reiškia, kad bet kuri saugumo spraga, kuri yra aptinkama ir pataisoma bet kuriame pakete, greitai tampa prieinama įdiegti naudojant `omarchy-update`. Taip jūs visada naudojate naujausias, saugiasias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM, o Apple Silicon kompiuteriuose – dar ir Asahi ALARM) ir savo pačios Omarchy Package Repository. Programinę įrangą galite įdiegti tiesiogiai iš AUR, bet bazinis įdiegimas to nedaro – tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, ima iš AUR.
5. *Cloudflare mus saugo nuo DDoS*: Omarchy platinimo infrastruktūra – ISO atvaizdai, Omarchy paketai, Arch veidrodis – yra apsaugota už galingo Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Šifruotame įdiegime turite du slaptažodžius: vieną, kuris paleidžiant atrakina diską, ir vieną, kuriuo prisijungiate ir kurį naudojate su `sudo`. Sąranka padaro juos vienodus. Omarchy meniu esantis _Atnaujinimas > Slaptažodis_ pakeičia abu iš karto, todėl jie lieka vienodi: jis paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį patį. Be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį. Jei keitimas yra nutraukiamas, paleiskite _Atnaujinimas > Slaptažodis_ dar kartą: jis paprašys slaptažodžio, kuriuo diskas atrakinamas dabar, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį pagal jį. Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo įdiegti iš naujo. Omarchy meniu paleiskite _Pašalinti > Gamyklinis atstatymas_, patvirtinimui įveskite `reset`, jei būsite paprašyti, įveskite disko šifravimo slaptažodį ir paleiskite iš naujo. Tai ištrina visas naudotojų paskyras ir viską, esantį `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo kompiuterio tapatybę – tinklo ryšius, host raktus ir visa kita. Kai jis vėl pasileis, pasirodys sąrankos vedlys iš pirmojo paleidimo, pasirengęs naujajam savininkui įvesti savo vardą, slaptažodį ir šifravimo slaptažodį.

Tai veikia atkuriant bazinę momentinę kopiją, kurią padaro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leido senesnės diegimo programos, atstatymas yra ištrynimas, o ne saugus išvalymas, todėl jei duomenys buvo jautrūs, vietoj to atlikite švarų įdiegimą.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` liautųsi klausinėti, dažniausiai kai dirbtinio intelekto agentas už jus atlieka ilgą sistemos darbo atkarpą. _Sąranka > Saugumas > Sudo be slaptažodžio_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valanda**, **1 diena** arba **Visam laikui**. Kol prieiga aktyvi, šalia kitų meniu juostos indikatorių rodoma raudona įspėjamoji piktograma. Spustelėkite ją arba paleiskite komandą dar kartą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, taip pat ir iš karto atnaujinus darbą po sustabdymo, kuris peržengė terminą. Paleidus kompiuterį iš naujo, ji baigiasi anksčiau laiko. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol jos neišjungsite.

Omarchy nustatymų paketo atnaujinimas arba pašalinimas nutraukia bet kurį laikiną leidimą prieš pasikeičiant jo galiojimo pabaigos palaikymui. Jei komanda praneša apie autorizavimo arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio yra neaktyvi.

Žiūrėkite į tai blaiviai: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali be klausimų daryti bet ką kaip root. Tame ir yra visa esmė, ir tame pat – visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi pasileisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba toks, kurį perdavėte agentui. _Sąranka > Saugumas > Prisijungimas be slaptažodžio_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl kompiuteris pasileidžia tiesiai į jūsų darbalaukį **kitam paleidimui**, **kitiems 3 paleidimams** arba **visada**. Pažadintas iš miego jis taip pat liaujasi prašyti jūsų slaptažodžio. Paleiskite jį dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia.

## Pasirašymo raktai

Visų ISO parašų ir Omarchy repo paketo viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketas taip pat jį turi ir bus naudojamas sklandžiai išleisti bet kokius galimus atnaujinimus.

Bet kurios ISO laidos parašą galite rasti prie jos URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
