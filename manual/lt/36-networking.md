# Tinklas

Norėdami prisijungti prie Wi-Fi, spustelėkite tinklo piktogramą [viršutinėje juostoje](09-the-top-bar.md) arba paspauskite `Super + Ctrl + N`. Tas skydelis ieško Wi-Fi tinklų, rodo signalo stiprumą ir prisijungia. Ethernet nieko nereikia: įjunkite kabelį ir viskas veikia.

Jei mieliau liekate terminale, `nmtui` suteikia tuos pačius valdiklius, taip pat yra ir `omarchy network` komandų grupė, aprašyta [toliau](#networking-from-the-terminal). Už viso to slypi NetworkManager – standartinė Linux tinklo paslauga.

## Prisijungimas prie viešbučių ir oro uostų Wi-Fi

Viešbučiai, oro uostai ir kavinės dažnai leidžia prisijungti prie jų Wi-Fi, bet blokuoja internetą, kol neprisijungsite arba nesutiksite su jų sąlygomis tinklalapyje. Omarchy pastebi, kai tinklas taip daro.

1. Kaip įprasta, prisijunkite prie tinklo iš tinklo skydelio (`Super + Ctrl + N`).
2. Tinklas pažymėtas _Reikia prisijungti_, o skydelyje rodomas mygtukas _Prisijungti prie tinklo_. Spustelėkite jį.
3. Mažame slankiajame lange atsidaro tinklo prisijungimo puslapis. Prisijunkite arba sutikite su sąlygomis.
4. Kai prisijungsite prie interneto, langas užsidarys savaime.

Jei naudojate [Tailscale](#tailscale) išėjimo mazgą, Omarchy jį pristabdo, kol prisijungiate, nes prisijungimo puslapio per tunelį pasiekti negalima, ir vėl įjungia tą patį išėjimo mazgą, kai tik prisijungiate prie interneto. Pranešimas praneš jums apie abu atvejus.

Jei skydelyje vietoj to rodoma _Ribota interneto prieiga_, tinklas neturi ką pasiūlyti kaip prisijungimo puslapio. Jis prijungtas, bet už jo esantis internetas neatsako.

## Wi-Fi bendrinimas

Užuot garsiai skaitę ilgą slaptažodį, būdami prisijungę prie Wi-Fi paleiskite _Sąranka > Tinklas > QR Code_ Omarchy meniu (`Super + Space`). Ekrane atsiras QR kodas, kurį gali nuskaityti bet kuri telefono kamera ir prisijungti. Tai vienas tų dalykų, kuriais naudositės dažniau, nei tikitės, kai jau žinosite, kad jis ten yra.

Jei iš tikrųjų reikia paties slaptažodžio, `omarchy network password <interface>` jį atspausdina.

## Darbo ir universiteto Wi-Fi

Jei naudojate eduroam arba darbo Wi-Fi, vadovaukitės savo institucijos Linux sąrankos instrukcijomis. NetworkManager naudokite jos pateiktą ryšio profilį arba sukonfigūruokite jos nurodytą tapatumo nustatymo metodą, patikimą sertifikatą ir serverio pavadinimą.

Omarchy tinklo skydelis ir jo Wi-Fi komanda gali sukurti PEAP/MSCHAPv2 profilį iš vartotojo vardo ir slaptafrazės. Abu serverio sertifikato nustatymus palieka tuščius, todėl jūsų kompiuteris negali patikrinti, ar tinklas priklauso jūsų institucijai.

## Paslėpti tinklai

Tinklo, kuris netransliuoja savo pavadinimo, sąraše nebus, todėl prie jo jungiatės pagal pavadinimą iš terminalo:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jei būsite paraginti, įveskite Wi-Fi slaptažodį. NetworkManager išsaugo ryšį kitam kartui.

## Statinis IP per Ethernet

Ethernet adresą gauna automatiškai. Jei reikia fiksuoto, pavyzdžiui, serveriui arba tinklui be DHCP, nustatykite jį iš terminalo:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atkuria automatinį adresų suteikimą, o `omarchy network ethernet status` rodo ryšio greitį ir dabartinį adresą. Jei DNS nustatote su `--dns`, laidinio ryšio profilis tą nustatymą išsaugo. Norėdami atkurti automatinį DNS visoje sistemoje, pasirinkite _Sąranka > Tinklas > DNS > DHCP_.

## Tinklas iš terminalo

Viską, ką daro tinklo skydelis, galima atlikti komanda, kurią taip pat naudoja jūsų agentas:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy network wifi status` | Radijas, ryšys, signalas, juosta ir IP |
| `omarchy network wifi list --rescan` | Netoliese esantys tinklai (`--known` – išsaugotiems) |
| `omarchy network wifi connect <ssid>` | Prisijungti prie tinklo |
| `omarchy network wifi disconnect` | Atsijungti nuo dabartinio tinklo |
| `omarchy network wifi forget <ssid>` | Ištrinti išsaugotą tinklą |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radijas |
| `omarchy network ethernet status` | Laidinės sąsajos, ryšio greitis ir IP |
| `omarchy network ethernet static`, `dhcp` | Fiksuotas arba automatinis adresas |

Prie daugumos jų pridėkite `--json`, kad gautumėte išvestį, kurią gali skaityti scenarijus.

## DNS

Omarchy naudoja tokį DNS, kokį jūsų tinklas pateikia per DHCP. Tai galite pakeisti visam kompiuteriui skiltyje _Sąranka > Tinklas > DNS_, kur Cloudflare ir Google pasiekiami vienu spustelėjimu. Pasirinkite _Pasirinktinis_, kad įvestumėte savo serverius.

Iš terminalo `omarchy dns` atspausdina dabartinį teikėją, o `omarchy dns Cloudflare` nustato vieną.

## Wi-Fi dažnių juostos fiksavimas

Jei jūsų maršruto parinktuvas 2.4GHz, 5GHz ir 6GHz pateikia tuo pačiu tinklo pavadinimu, jūsų nešiojamasis kompiuteris kartais įsikibs į lėtąjį. `omarchy network band` parodo, kurioje juostoje esate, o `omarchy network band 5` ją fiksuoja. Naudokite `auto`, kad vėl leistumėte jam rinktis pačiam.

Tai fiksuoja dažnių juostą, o ne konkretų prieigos tašką, todėl tarp AP ir toliau įprastai persijungiate.

## Kaip greitai veikia?

_Paleidiklis > Greičio testas > Tinklo greičio testas_ matuoja tikrąjį siuntimo ir atsisiuntimo greitį dviem ciferblatais. Iš terminalo tai yra `omarchy network speedtest down` arba `up`. Matuojama pagal pačios Omarchy paslaugą ir skaičiuojami tik jos pačios bandomieji persiuntimai, todėl kiti tuo pačiu metu vykstantys atsisiuntimai gali sulėtinti rezultatą, bet prie jo nepridedami. (Tame meniu šalia yra disko greičio testas, jei tikrinate kitą siaurąją vietą.)

## Kompiuterio pervardijimas

Jūsų kompiuterio pavadinimas yra tai, ką kiti kompiuteriai mato tinkle ir Tailscale. Jį pasirinkote sąrankos metu, o pakeisti galite Omarchy meniu pasirinkę _Sąranka > Tinklas > Kompiuterio pavadinimas_ arba terminale paleidę `omarchy setup hostname workshop`.

Pavadinimą gali sudaryti raidės, skaičiai ir brūkšneliai, iki 63 simbolių, ir jis negali prasidėti ar baigtis brūkšneliu.

## Užkarda

Užkarda pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su viena išimtimi: 53317 prievadu, todėl LocalSend failų bendrinimas (žr. [GUI](20-guis.md)) veikia iš karto.

SSH, skirtas nuotoliniu būdu prisijungti prie šio kompiuterio, yra išjungtas, kol jo neįjungsite pasirinkę _Sąranka > Saugumas > SSH > Leisti SSH prisijungimus_, o tai paleidžia paslaugą, atidaro 22 prievadą, kurio greitis ribojamas apsisaugant nuo brutalios jėgos atakų, ir autorizuoja raktą. Docker taip pat apribotas, todėl konteineriai negali netyčia atsiverti pasauliui. Visą istoriją žr. [saugume](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) yra tinklinis VPN, dėl kurio pasiekti visus savo kompiuterius ir serverius internetu yra paprasta ir saugu. Įdiekite jį pasirinkę _Įdiegti > Paslauga > Tailscale_.

Taip viršutinėje juostoje atsiras Tailscale skydelis, kuris prijungia ir atjungia jūsų tailnet (taip Tailscale vadina jūsų privatų kompiuterių tinklą), perjungia paskyras ir parenka išėjimo mazgą. Tame sąraše matomi ir jūsų kompiuteriai, ir Mullvad regionai.

Skydelyje taip pat galima naršyti jūsų kompiuterius, ir būtent ten yra Taildrop – Tailscale failų siuntimas:

| Klavišas | Su pasirinktu kompiuteriu |
| --- | --- |
| `s` | Siųsti jam failus |
| `c` | Kopijuoti jo IP |
| `n` | Kopijuoti jo pavadinimą |
| `d` | Kopijuoti jo visą DNS pavadinimą |

Terminalo atitikmuo yra `omarchy tailscale send <machine> [file...]`. Jums atsiųsti failai automatiškai patenka į `~/Downloads`, o pranešimas apie atvykimą laukia, kol jį spustelėsite ir atidarysite arba atmesite, todėl failas, atsiradęs jums nesant, vis dar bus ten, kai grįšite.

Jį įdiegus taip pat pridedama žiniatinklio programa, skirta Tailscale administratoriaus konsolei.

## Kiti VPN

Tailscale ir NordVPN turi diegimo programas skiltyje _Įdiegti > Paslauga_ (žr. [komercines programas ir paslaugas](22-commercial-apps-services.md)). VPN, kurį darbdavys ar teikėjas jums pateikia kaip konfigūracijos failą, naudojate NetworkManager tiesiogiai iš terminalo. Tinklo skydelyje VPN ryšiai nerodomi, todėl juos įjungti ir išjungti taip pat reikia ten.

**WireGuard** nieko įdiegti nereikia. Su jums duotu `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ryšys pavadinamas pagal failą. NetworkManager importuotam tuneliui įjungia automatinį prisijungimą. Jei ryšį norite paleisti rankiniu būdu, paleiskite `nmcli connection modify work connection.autoconnect no`. Originalų konfigūracijos failą laikykite privačiai, nes jame yra jūsų privatusis raktas.

**OpenVPN** pirmiausia reikia NetworkManager papildinio, kuris nėra iš anksto įdiegtas:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` paragina įvesti vartotojo vardą ir slaptažodį, jei VPN jų reikalauja. `nmtui` taip pat gali įjungti ir išjungti abu tipus skiltyje _Aktyvuoti ryšį_.

## Kai nustoja veikti

Prieš paleisdami iš naujo, pabandykite atskirai iš naujo paleisti tik tą dalį, kuri kelia problemų: Omarchy meniu pasirinkite _Atnaujinti > Aparatinė įranga > Wi-Fi_. Žr. [gedimų šalinimą](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Norėdami patikrinti, ar Wi-Fi ir Bluetooth aparatinė įranga apskritai veikia, paleiskite `omarchy rollcall`. Žr. [ar visa mano aparatinė įranga veikia?](50-troubleshooting.md#is-all-my-hardware-working).
