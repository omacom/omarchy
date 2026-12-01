# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram darbui_ _Tikrame pasaulyje_ atlikti. Kai prarastas nešiojamasis kompiuteris negali sukelti saugumo ekstremalios situacijos. Taigi štai ką mes darome:

1. *Viso disko šifravimas visada įjungtas*: tai svarbiausias žingsnis siekiant užtikrinti fizinę jūsų duomenų apsaugą. Jei jūsų kompiuteris pamestas arba pavogtas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Ugniasienė įjungta pagal numatytuosius nustatymus*: visas gaunamas srautas pagal numatytuosius nustatymus yra blokuojamas, su keliomis išimtimis: 53317 prievadas, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio sprendiklį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams; ir daugiaadresis DNS (5353 prievadas), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus ir taip pat ten paskelbia jūsų kompiuterio pavadinimą. Be šių, ugniasienė išlaiko standartinius UFW leidimus ping, adresui iš jūsų maršruto parinktuvo gauti (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungsite per _Sąranka > Saugumas > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu prieš brutalios jėgos atakas). Mes net apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų atviri pasauliui.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, kuria remiasi Omarchy, yra nuolat atnaujinama distribucija. Tai reiškia, kad bet koks aptiktas ir bet kuriame pakete pataisytas saugumo pažeidžiamumas greitai tampa prieinamas įdiegti naudojant `omarchy-update`. Taip jūs visada naudojate naujausias, saugiausias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy Package Repository. Programinę įrangą galite įdiegti tiesiai iš AUR, bet bazinis įdiegimas to nedaro – tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, naudoja AUR.
5. *Cloudflare saugo mus nuo DDoS*: Omarchy platinimo infrastruktūra – ISO atvaizdai, Omarchy paketai, Arch veidrodis – yra apsaugota už tvirto Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Šifruotame įdiegime turite du slaptažodžius: vieną, kuris paleidimo metu atrakina diską, ir vieną, kuriuo prisijungiate ir naudojate `sudo`. Sąrankos metu jie nustatomi vienodi. _Atnaujinimas > Slaptažodis_ Omarchy meniu pakeičia abu iš karto, todėl jie lieka vienodi: paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad atitiktų. Be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį. Jei keitimas nutrūksta, dar kartą paleiskite _Atnaujinimas > Slaptažodis_: jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį pat. Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo įdiegti iš naujo. Paleiskite _Pašalinimas > Gamyklinis atkūrimas_ Omarchy meniu, įveskite `reset`, kad patvirtintumėte, jei prašoma, įveskite disko šifravimo slaptažodį ir paleiskite iš naujo. Tai ištrina visas naudotojų paskyras ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote po įdiegimo, ir išvalo kompiuterio tapatybę – tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pasileidžia, tai pirmojo paleidimo sąrankos vedlys, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis yra užšifruotas.

Tai veikia atkuriant pradinę momentinę kopiją, kurią sukuria diegimo programa, todėl tai prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leido senesnės diegimo programos, atkūrimas yra ištrynimas, o ne saugus išvalymas, todėl, jei duomenys buvo jautrūs, vietoj to atlikite švarų įdiegimą iš naujo.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Sąranka > Saugumas > Sudo be slaptažodžio_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valandai**, **1 dienai** arba **Visam laikui**. Kol prieiga yra aktyvi, šalia kitų meniu juostos indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba dar kartą paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iš karto po grįžimo iš pristabdymo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy nustatymų paketo atnaujinimas arba pašalinimas užbaigia bet kokį laikiną leidimą prieš pasikeičiant jo galiojimo pabaigos palaikymui. Jei komanda praneša apie autorizavimo arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio yra neaktyvi.

Žvelkite į tai blaiviai: kol ji įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti viską kaip root, nepaklausus. Tai ir yra visa esmė, ir tai taip pat yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kuriuos kompiuterius reikia paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinį kompiuterį, namų serverį arba tą, kurį perdavėte agentui. _Sąranka > Saugumas > Prisijungimas be slaptažodžio_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį – **Kitam paleidimui**, **Kitiems 3 paleidimams** arba **Visada**. Pabudimas iš miego režimo taip pat nustoja prašyti jūsų slaptažodžio. Paleiskite tai dar kartą, kad išjungtumėte, ir tai pašalins raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia.

## Pasirašymo raktai

Visų ISO parašų ir Omarchy saugyklos paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` šis raktas taip pat yra ir bus naudojamas sklandžiai įdiegti bet kokius galimus atnaujinimus.

Bet kurio ISO leidimo parašą galite rasti pridėdami `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
