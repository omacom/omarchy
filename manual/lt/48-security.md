# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_. Kur nešiojamojo kompiuterio praradimas negali virsti saugumo ekstremalia situacija. Taigi štai ką darome:

1. *Viso disko šifravimas įjungtas pagal numatytuosius nustatymus*: Tai svarbiausias žingsnis siekiant fiziškai apsaugoti jūsų duomenis. Jei jūsų kompiuteris pametamas arba pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup). Diegimo programa leidžia to atsisakyti vienkartiniams kompiuteriams (žr. [Pradžia](02-getting-started.md)); įdiegimas be šifravimo šios apsaugos neturi, ir kiekvienas, turintis diską, gali jį perskaityti.
2. *Užkarda įjungta pagal numatytuosius nustatymus*: Visas gaunamas srautas pagal numatytuosius nustatymus yra blokuojamas, su keliomis išimtimis: prievadas 53317, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio vardų serverį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams; ir daugiaadresis DNS (prievadas 5353), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus ir taip pat ten skelbia jūsų kompiuterio pavadinimą. Be jų, užkarda išlaiko standartinius UFW leidimus ping, adresui gauti iš jūsų maršrutizatoriaus (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungsite per _Setup > Security > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu prieš brute force atakas). Mes netgi apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų atviri pasauliui.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, ant kurios pastatyta Omarchy, yra riedančioji distribucija. Tai reiškia, kad bet koks aptiktas ir pataisytas saugumo pažeidžiamumas bet kuriame pakete greitai tampa prieinamas diegimui naudojant `omarchy-update`. Taip visada naudojate naujausias, saugiausias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM, o Apple Silicon – dar ir Asahi ALARM) ir savo pačios Omarchy paketų saugyklos. Galite diegti programinę įrangą tiesiogiai iš AUR, bet bazinis įdiegimas to nedaro – tik keli pasirenkami įdiegimai, pvz., trečiųjų šalių naršyklės, traukia iš AUR.
5. *Cloudflare mus saugo nuo DDoS*: Omarchy platinimo infrastruktūra – ISO atvaizdai, Omarchy paketai, Arch veidrodis – yra apsaugota už galingo Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Šifruotame įdiegime turite du slaptažodžius: vieną, kuris atrakina diską paleidimo metu, ir vieną, kuriuo prisijungiate ir naudojate `sudo`. Sąranka juos padaro vienodus. _Update > Password_ Omarchy meniu pakeičia abu iš karto, taigi jie lieka vienodi: jis paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad atitiktų. Be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį. Jei pakeitimas nutrūksta, vėl paleiskite _Update > Password_: jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs pakeitimą ir nustatys jūsų prisijungimo slaptažodį į jį. Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kitam žmogui, jums nereikia jo iš naujo diegti. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset` patvirtinimui, įveskite savo disko šifravimo slaptažodį, jei būsite paprašyti, ir paleiskite iš naujo. Tai ištrina visas naudotojų paskyras ir viską, esantį `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo kompiuterio tapatybę – tinklo ryšius, pagrindinio kompiuterio raktus ir viską. Kas paleidžiama iš naujo, yra pirmojo paleidimo sąrankos vedlys, paruoštas naujam savininkui įvesti savo vardą, slaptažodį ir šifravimo slaptažodį.

Tai veikia atkuriant pradinę momentinę kopiją, kurią padaro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske be šifravimo atstatymas yra ištrynimas, o ne saugus išvalymas, todėl jei duomenys buvo jautrūs, vietoj to atlikite naują įdiegimą.

## `sudo` be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ klausia, kiek laiko leisti prieigą: **15 minučių**, **1 valanda**, **1 diena** arba **Visam laikui**. Raudona įspėjimo piktograma atsiranda šalia kitų meniu juostos indikatorių, kol prieiga aktyvi. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iš karto po pabudimo iš pristabdymo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau laiko. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy nustatymų paketo atnaujinimas arba pašalinimas užbaigia bet kokį laikiną leidimą prieš pasikeičiant jo galiojimo palaikymui. Jei komanda praneša apie autorizacijos arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio yra neaktyvi.

Žiūrėkite į tai blaiviai: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti bet ką kaip root, neklausdama. Tai yra visa esmė, ir tai yra visa rizika.

## Pasirašymo raktai

Viešasis raktas visiems ISO parašams ir Omarchy saugyklos paketui yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` taip pat yra šis raktas ir jis bus naudojamas sklandžiai išleisti bet kokius galimus atnaujinimus.

Bet kurio ISO leidimo parašą galite rasti pridėję `.sig` prie jo URL, pvz., `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
