# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_ atlikti. Kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Štai ką mes darome:

1. *Viso disko šifravimas visada įjungtas*: Tai svarbiausias žingsnis fiziškai apsaugant jūsų duomenis. Jei jūsų kompiuteris pasimeta arba pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Ugniasienė įjungta pagal numatytuosius nustatymus*: Visas įeinantis srautas pagal numatytuosius nustatymus blokuojamas, su keliomis išimtimis: 53317 prievadas, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio vardų serverį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams; ir daugiaadresis DNS (5353 prievadas), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus ir taip pat ten paskelbia jūsų kompiuterio pavadinimą. Be šių, ugniasienė palieka standartinius UFW leidimus ping, adresui iš jūsų maršruto parinktuvo gauti (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungiate per _Setup > Security > SSHD_, o tai autorizuoja jūsų SSH raktą, išjungia prisijungimą slaptažodžiu ir tik tada atidaro 22 prievadą (bandymų dažnis ribojamas, kad būtų apsisaugota nuo brute force). Mes net apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų atverti pasauliui.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, ant kurios pastatyta Omarchy, yra nuolatinio atnaujinimo distribucija. Tai reiškia, kad bet koks saugumo pažeidžiamumas, kuris aptinkamas ir pataisomas bet kuriame pakete, greitai tampa prieinamas įdiegti naudojant `omarchy-update`. Taip visada naudojate naujausias, saugiausias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose — Arch Linux ARM) ir savo pačios Omarchy Package Repository. Programinę įrangą galite įdiegti tiesiai iš AUR, bet bazinis įdiegimas to nedaro — tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, traukia iš AUR.
5. *Cloudflare saugo mus nuo DDoS*: Omarchy platinimo infrastruktūra — ISO atvaizdai, Omarchy paketai, Arch veidrodys — yra apsaugota už galingo Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų prieinamumą.

## Slaptažodžių keitimas

Užšifruotame įdiegime turite du slaptažodžius: vieną, kuris paleidžiant atrakina diską, ir kitą, kuriuo prisijungiate ir naudojate `sudo`. Sąranka padaro juos vienodus. _Update > Password_ Omarchy meniu pakeičia abu iš karto, kad jie liktų vienodi: ji paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį pat. Be disko šifravimo ji pakeičia tik jūsų prisijungimo slaptažodį. Jei keitimas nutrūksta, vėl paleiskite _Update > Password_: ji paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį pat. Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kažkam kitam, jums nereikia jo įdiegti iš naujo. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset`, kad patvirtintumėte, jei prašoma, įveskite disko šifravimo slaptažodį ir paleiskite iš naujo. Tai ištrina kiekvieną naudotojo paskyrą ir viską, esantį `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote po įdiegimo, ir išvalo kompiuterio tapatybę — tinklo ryšius, pagrindinio kompiuterio raktus ir viską. Tai, kas įsijungs, bus pirmojo paleidimo sąrankos vedlys, pasiruošęs naujajam savininkui įvesti savo vardą, slaptažodį ir šifravimo slaptažodį.

Tai veikia atkuriant pradinę momentinę kopiją, kurią padaro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leido senesnės diegimo programos, atstatymas yra ištrynimas, o ne saugus išvalymas, todėl, jei duomenys buvo jautrūs, vietoj to atlikite švarų įdiegimą iš naujo.

## sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valanda**, **1 diena** arba **Visam laikui**. Raudona įspėjimo piktograma atsiranda šalia kitų meniu juostos indikatorių, kol prieiga aktyvi. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite perduoti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iš karto po pabudimo iš pristabdymo, per kurį terminas buvo peržengtas. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau laiko. Nuolatinė prieiga išlieka po paleidimų iš naujo ir lieka įjungta, kol jos neišjungsite.

Omarchy nustatymų paketo atnaujinimas arba pašalinimas užbaigia bet kokį laikiną leidimą prieš pasikeičiant jo galiojimo palaikymui. Jei komanda praneša apie autorizacijos arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio neaktyvi.

Būkite dėl šito atviri sau: kol tai įjungta, bet kas, veikiantis jūsų naudotojo teisėmis, gali padaryti bet ką kaip root, nebūdamas paprašytas. Tai ir yra visa esmė, ir tai taip pat yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi įsijungti, kai nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba tas, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, kuris atrakina diską, į paleidimo atvaizdą, kad kompiuteris įsijungtų tiesiai į jūsų darbalaukį, **Kitam paleidimui**, **Kitiems 3 paleidimams** arba **Visada**. Pabudimas iš miego taip pat nustoja prašyti jūsų slaptažodžio. Paleiskite ją vėl, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tik tiek laiko, kiek jums reikia.

## Pasirašymo raktai

Viešasis raktas visiems ISO parašams ir Omarchy saugyklos paketui yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra ir bus naudojamas sklandžiai išleisti bet kokius galimus atnaujinimus.

Parašą bet kuriam ISO leidimui galite rasti pridėję `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
