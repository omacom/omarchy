# Tinklas

Norėdami prisijungti prie Wi-Fi, spustelėkite tinklo piktogramą [viršutinėje juostoje](09-the-top-bar.md) arba paspauskite `Super + Ctrl + N`. Tame skydelyje ieškoma Wi-Fi tinklų, rodoma signalo stiprybė ir jungiamasi prie tinklo. Ethernet nieko nereikia: įjunkite kabelį ir viskas veikia.

Jei mieliau liekate terminale, `nmtui` suteikia tas pačias valdymo galimybes, be to, yra ir `omarchy network` komandų grupė, aprašyta [toliau](#networking-from-the-terminal). Už viso to slypi NetworkManager – standartinė Linux tinklo paslauga.

## Prisijungimas prie viešbučių ir oro uostų Wi-Fi

Viešbučiai, oro uostai ir kavinės dažnai leidžia prisijungti prie jų Wi-Fi, bet blokuoja internetą, kol neprisijungsite arba nesutiksite su jų sąlygomis tinklalapyje. Omarchy pastebi, kai tinklas taip elgiasi.

1. Kaip įprastai prisijunkite prie tinklo iš tinklo skydelio (`Super + Ctrl + N`).
2. Tinklas pažymimas _Reikia prisijungti_, o skydelyje rodomas mygtukas _Prisijungti prie tinklo_. Spustelėkite jį.
3. Tinklo prisijungimo puslapis atsidaro mažame slankiojančiame lange. Prisijunkite arba sutikite su sąlygomis.
4. Langas pats užsidaro, kai esate prisijungę.

Jei naudojate [Tailscale](#tailscale) išėjimo mazgą, Omarchy jį pristabdo, kol prisijungiate, nes prisijungimo puslapio per tunelį pasiekti negalima, ir tą patį išėjimo mazgą vėl įjungia, kai prisijungiate. Pranešimas jums pasakys, kai tai padarys abu kartus.

Jei skydelyje vietoj to sakoma _Ribota interneto prieiga_, tinklas neturi ką pasiūlyti prisijungimo puslapio. Jis prijungtas, bet internetas už jo neatsako.

## Jūsų Wi-Fi bendrinimas

Užuot garsiai skaitę ilgą slaptažodį, būdami prisijungę prie Wi-Fi Omarchy meniu (`Super + Space`) paleiskite _Sąranka > Tinklas > QR kodas_. Taip ekrane parodomas QR kodas, kurį nuskenuoti ir prisijungti gali bet kuri telefono kamera. Tai vienas tų dalykų, kuriais naudositės dažniau, nei tikitės, kai tik sužinosite, kad tai yra.

Jei iš tikrųjų reikia paties slaptažodžio, jį išspausdina `omarchy network password <interface>`.

## Darbo ir universiteto Wi-Fi

Dėl eduroam ar darbo Wi-Fi vadovaukitės savo įstaigos Linux sąrankos instrukcijomis. NetworkManager naudokite jos pateiktą ryšio profilį arba sukonfigūruokite jos nurodytą autentifikavimo metodą, patikimą sertifikatą ir serverio pavadinimą.

Omarchy tinklo skydelis ir jo Wi-Fi komanda gali sukurti PEAP/MSCHAPv2 profilį iš vartotojo vardo ir slaptafrazės. Abu serverio sertifikato nustatymus palieka tuščius, todėl jūsų kompiuteris negali patikrinti, ar tinklas priklauso jūsų įstaigai.

## Paslėpti tinklai

Tinklo, kuris nesiunčia savo pavadinimo, sąraše nebus, todėl prie jo jungiamasi pagal pavadinimą iš terminalo:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jei būsite paraginti, įveskite Wi-Fi slaptažodį. NetworkManager išsaugo ryšį kitam kartui.

## Statinis IP per Ethernet

Ethernet adresą gauna automatiškai. Jei reikia fiksuoto, tarkime, serveriui arba tinklui be DHCP, jį nustatykite iš terminalo:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` grąžina automatinį adresų suteikimą, o `omarchy network ethernet status` rodo ryšio spartą ir dabartinį adresą. Jei DNS nustatote su `--dns`, laidinis profilis tą nustatymą išsaugo. Norėdami grąžinti automatinį DNS visoje sistemoje, pasirinkite _Sąranka > Tinklas > DNS > DHCP_.

## Tinklas iš terminalo

Viską, ką daro tinklo skydelis, galima padaryti komanda, kurią naudoja ir jūsų agentas:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy network wifi status` | Radijas, ryšys, signalas, juosta ir IP |
| `omarchy network wifi list --rescan` | Artimiausi tinklai (`--known`, jei norite išsaugotų) |
| `omarchy network wifi connect <ssid>` | Prisijungti prie tinklo |
| `omarchy network wifi disconnect` | Atsijungti nuo dabartinio tinklo |
| `omarchy network wifi forget <ssid>` | Ištrinti išsaugotą tinklą |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radijas |
| `omarchy network ethernet status` | Laidinės sąsajos, ryšio sparta ir IP |
| `omarchy network ethernet static`, `dhcp` | Fiksuotas arba automatinis adresas |

Prie daugumos jų pridėkite `--json`, jei norite išvesties, kurią gali skaityti skriptas.

## DNS

Omarchy naudoja bet kokį DNS, kurį jūsų tinklas perduoda per DHCP. Jį visam kompiuteriui galite pakeisti skiltyje _Sąranka > Tinklas > DNS_, kur Cloudflare ir Google pasiekiami vienu spustelėjimu. Pasirinkite _Pasirinktinis_, jei norite įvesti savo serverius.

Iš terminalo `omarchy dns` išspausdina dabartinį teikėją, o `omarchy dns Cloudflare` nustato vieną iš jų.

## Wi-Fi juostos fiksavimas

Jei jūsų maršrutizatorius 2.4GHz, 5GHz ir 6GHz sujungia į tą patį tinklo pavadinimą, jūsų nešiojamasis kompiuteris kartais įsikibs į lėtąją juostą. `omarchy network band` parodo, kurioje juostoje esate, o `omarchy network band 5` ją fiksuoja. Naudokite `auto`, jei norite, kad vėl rinktųsi pats.

Tai fiksuoja juostą, o ne konkretų prieigos tašką, todėl tarp AP ir toliau klajojate kaip įprastai.

## Koks jo greitis?

Paleidiklis > Greičio testas > Tinklo greičio testas_ pamatuoja tikrą jūsų siuntimo ir atsisiuntimo spartą su pora ciferblatų. Iš terminalo tai yra `omarchy network speedtest down` arba `up`. Jis matuoja pagal pačios Omarchy paslaugą ir skaičiuoja tik savo bandomuosius perdavimus, todėl kiti tuo pačiu metu vykstantys atsisiuntimai gali rezultatą sulėtinti, bet prie jo nepridedami. (Tame meniu šalia jo yra disko greičio testas, jei matuojate kitą siaurąją vietą.)

## Jūsų kompiuterio pervardijimas

Jūsų kompiuterio pavadinimas yra tai, ką kiti kompiuteriai mato tinkle ir Tailscale. Jį pasirinkote sąrankos metu, o keičiate per _Sąranka > Tinklas > Prieglobos pavadinimas_ Omarchy meniu arba terminale su `omarchy setup hostname workshop`.

Pavadinimą gali sudaryti raidės, skaičiai ir brūkšneliai, jis gali būti iki 63 simbolių ilgio ir negali prasidėti ar baigtis brūkšneliu.

## Užkarda

Užkarda pagal numatymą įjungta ir blokuoja visą gaunamą srautą, su viena išimtimi: 53317 prievadu, kad LocalSend failų bendrinimas (žr. [GUI](20-guis.md)) veiktų iš karto.

SSH, skirtas nuotoliniu būdu prisijungti prie šio kompiuterio, yra išjungtas, kol jo neįjungsite per _Sąranka > Sauga > SSH > Leisti SSH prisijungimus_, o tai paleidžia paslaugą, atidaro 22 prievadą, apribodama jo naudojimo dažnį apsaugai nuo brutalios jėgos atakų, ir autorizuoja raktą. Docker taip pat apribotas, todėl konteineriai negali netyčia atsiverti pasauliui. Visą istoriją žr. [sauga](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) yra tinklinis VPN, dėl kurio pasiekti visus savo kompiuterius ir serverius internetu yra paprasta ir saugu. Jį įdiekite per _Diegti > Paslauga > Tailscale_.

Taip viršutinėje juostoje gaunate Tailscale skydelį, kuris prijungia ir atjungia jūsų tailnet (Tailscale taip vadina jūsų privatų kompiuterių tinklą), perjungia paskyras ir parenka išėjimo mazgą. Tame sąraše rodomi ir jūsų kompiuteriai, ir Mullvad regionai.

Skydelyje taip pat naršoma po jūsų kompiuterius, ir būtent ten gyvena Taildrop – Tailscale failų siuntimas:

| Klavišas | Su pasirinktu kompiuteriu |
| --- | --- |
| `s` | Siųsti jam failus |
| `c` | Kopijuoti jo IP |
| `n` | Kopijuoti jo pavadinimą |
| `d` | Kopijuoti jo visą DNS pavadinimą |

Terminalo atitikmuo yra `omarchy tailscale send <machine> [file...]`. Jums atsiųsti failai automatiškai patenka į `~/Downloads`, o pranešimas apie atvykimą laukia, kol jį spustelėsite arba atmestumėte, todėl failas, atsiradęs jums nesant, vis dar bus ten, kai grįšite.

Įdiegus taip pat pridedama žiniatinklio programa, skirta Tailscale administravimo konsolei.

### Kito tailnet pasiekimas

Tailscale vienu metu būna viename tailnet, todėl norint iš namų tailnet pasiekti darbo kompiuterius, tenka perjunginėti pirmyn ir atgal. Tiltas jus nuo to išgelbsti. Tailscale skydelyje pasirinkite kitą ryšį ir paspauskite `b` (arba jo tilto mygtuką), prisijunkite prie jo naršyklėje, ir jo kompiuteriai atsakys per ssh adresu `<machine>.<tailnet>.local`, kol Tailscale lieka, kur buvo:

```
ssh server.example.com.local
```

Tai apima viską, kas eina per ssh, pavyzdžiui, git, rsync, scp ir nuotolinius terminalus. Jo svetainės Chromium, Chrome ir Brave atsidaro savo pavadinimais, pavyzdžiui, `https://server.example.com` arba kompiuterio `ts.net` pavadinimu, kai naršyklė po tilto sukūrimo paleidžiama iš naujo, ką Omarchy pasiūlo padaryti už jus. Kol tiltas neveikia, tos svetainės jungiasi tiesiogiai, todėl jos vis tiek atsidaro, kai pats Tailscale yra tame tailnet. Tiltas kitame tailnet pasirodo kaip atskiras kompiuteris, pavadintas šio vardu su `-bridge` gale, ir jis vėl paleidžiamas kiekvieno prisijungimo metu, kol dar kartą nepaspausite `b`. Taip jis atsijungia, dėl ko kito tailnet kompiuterių sąraše jis lieka neprisijungęs, kol kas nors jo nepašalins administravimo konsolėje. Jo kompiuteriai skydelio skiltyje Įrenginiai taip pat rodomi pavadinimu, kuriuo juos pasiekia ssh, o Taildrop su jūsų įrenginiais ten veikia į abi puses: siųskite jiems failus iš skydelio, o tai, ką jie siunčia tiltui, patenka į `~/Downloads` kaip ir visa kita. Terminalo atitikmuo yra `omarchy tailscale bridge add|remove|list`.

## Kiti VPN

Tailscale ir NordVPN diegimo programos yra skiltyje _Diegti > Paslauga_ (žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md)). VPN, kurį jūsų darbdavys ar teikėjas jums perduoda kaip konfigūracijos failą, iš terminalo naudojate tiesiogiai per NetworkManager. Tinklo skydelyje VPN ryšiai nerodomi, todėl juos įjungti ir išjungti taip pat tenka ten.

**WireGuard** nereikia nieko diegti. Su gautu `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ryšys pavadinamas pagal failą. NetworkManager įgalina automatinį prisijungimą prie importuoto tunelio. Jei ryšį norite paleisti rankiniu būdu, paleiskite `nmcli connection modify work connection.autoconnect no`. Originalų konfigūracijos failą laikykite privačiai, nes jame yra jūsų privatus raktas.

**OpenVPN** pirmiausia reikia NetworkManager papildinio, kuris nėra iš anksto įdiegtas:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` paragina įvesti vartotojo vardą ir slaptažodį, jei VPN jų reikalauja. `nmtui` taip pat gali įjungti ir išjungti abu tipus skiltyje _Aktyvinti ryšį_.

## Kai nustoja veikti

Prieš paleisdami iš naujo, pabandykite iš naujo paleisti tik sugedusią dalį: Omarchy meniu _Atnaujinti > Aparatūra > Wi-Fi_. Žr. [trikčių šalinimas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Norėdami patikrinti, ar Wi-Fi ir Bluetooth aparatūra apskritai veikia, paleiskite `omarchy rollcall`. Žr. [ar visa mano aparatūra veikia?](50-troubleshooting.md#is-all-my-hardware-working).
