# Tinklas

Norėdami prisijungti prie „Wi-Fi“, spustelėkite tinklo piktogramą [viršutinėje juostoje](09-the-top-bar.md) arba paspauskite `Super + Ctrl + N`. Tame skydelyje ieškoma „Wi-Fi“ tinklų, rodoma signalo stiprybė ir prisijungiama. Ethernet nieko nereikia: įjunkite kabelį ir viskas veikia.

Jei mieliau liekate terminale, `nmtui` suteikia tuos pačius valdiklius, taip pat yra `omarchy network` komandų grupė, aprašyta [toliau](#networking-from-the-terminal). Už viso to slypi NetworkManager – standartinė Linux tinklo paslauga.

## Prisijungimas prie viešbučių ir oro uostų „Wi-Fi“

Viešbučiai, oro uostai ir kavinės dažnai leidžia prisijungti prie jų „Wi-Fi“, bet blokuoja internetą, kol neprisijungsite arba nesutiksite su jų sąlygomis tinklalapyje. Omarchy pastebi, kai tinklas taip elgiasi.

1. Prisijunkite prie tinklo kaip įprastai iš tinklo skydelio (`Super + Ctrl + N`).
2. Tinklas pažymimas _Reikia prisijungti_, o skydelyje rodomas mygtukas _Prisijungti prie tinklo_. Spustelėkite jį.
3. Tinklo prisijungimo puslapis atsidaro mažame slankiajame lange. Prisijunkite arba sutikite su sąlygomis.
4. Kai būsite prisijungę, langas užsidarys pats.

Jei naudojate [Tailscale](#tailscale) išėjimo mazgą, Omarchy jį pristabdo, kol prisijungiate, nes prisijungimo puslapio per tunelį pasiekti negalima, ir tą patį išėjimo mazgą vėl įjungia, kai būsite prisijungę. Pranešimas jums pasako, kai ji atlieka abu veiksmus.

Jei skydelyje vietoj to rašoma _Ribota interneto prieiga_, tinklas neturi prisijungimo puslapio, kurį galėtų pasiūlyti. Jis prijungtas, bet internetas už jo neatsako.

## Dalijimasis savo „Wi-Fi“

Užuot garsiai skaitę ilgą slaptažodį, būdami prisijungę prie „Wi-Fi“, Omarchy meniu (`Super + Space`) paleiskite _Setup > Network > QR Code_. Taip ekrane atsiras QR kodas, kurį nuskenuoti galės bet kurio telefono kamera ir prisijungti. Tai vienas tų dalykų, kuriais naudositės dažniau, nei tikitės, kai sužinosite, kad tai yra.

Jei jums iš tikrųjų reikia paties slaptažodžio, jį išspausdina `omarchy network password <interface>`.

## Darbo ir universiteto „Wi-Fi“

Dėl eduroam ar darbo „Wi-Fi“ vadovaukitės savo institucijos Linux sąrankos instrukcijomis. Naudokite jos pateiktą ryšio profilį arba NetworkManager sukonfigūruokite jos nurodytą autentifikavimo metodą, patikimą sertifikatą ir serverio pavadinimą.

Omarchy tinklo skydelis ir jo „Wi-Fi“ komanda gali sukurti PEAP/MSCHAPv2 profilį iš vartotojo vardo ir slaptafrazės. Abu serverio sertifikato nustatymus palieka tuščius, todėl jūsų kompiuteris negali patikrinti, ar tinklas priklauso jūsų institucijai.

## Paslėpti tinklai

Tinklo, kuris nesiunčia savo pavadinimo, sąraše nebus, todėl prie jo jungiamasi pagal pavadinimą iš terminalo:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jei būsite paraginti, įveskite „Wi-Fi“ slaptažodį. NetworkManager išsaugo ryšį kitam kartui.

## Statinis IP per Ethernet

Ethernet adresą gauna automatiškai. Jei jums reikia fiksuoto, tarkime, serveriui arba tinklui be DHCP, nustatykite jį iš terminalo:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atkuria automatinį adresavimą, o `omarchy network ethernet status` rodo ryšio spartą ir dabartinį adresą. Jei DNS nustatote su `--dns`, laidinis profilis tą nustatymą išlaiko. Norėdami atkurti automatinį DNS visoje sistemoje, pasirinkite _Setup > Network > DNS > DHCP_.

## Tinklas iš terminalo

Viskam, ką daro tinklo skydelis, yra komanda – ja taip pat naudojasi jūsų agentas:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy network wifi status` | Radijas, ryšys, signalas, dažnių juosta ir IP |
| `omarchy network wifi list --rescan` | Netoliese esantys tinklai (`--known` – išsaugoti) |
| `omarchy network wifi connect <ssid>` | Prisijungti prie tinklo |
| `omarchy network wifi disconnect` | Atsijungti nuo dabartinio tinklo |
| `omarchy network wifi forget <ssid>` | Ištrinti išsaugotą tinklą |
| `omarchy network wifi on`, `off`, `toggle` | „Wi-Fi“ radijas |
| `omarchy network ethernet status` | Laidinės sąsajos, ryšio sparta ir IP |
| `omarchy network ethernet static`, `dhcp` | Fiksuotas arba automatinis adresas |

Prie daugumos jų pridėkite `--json`, kad gautųsi išvestis, kurią gali skaityti scenarijus.

## DNS

Omarchy naudoja bet kokį DNS, kurį jūsų tinklas pateikia per DHCP. Galite jį pakeisti visam kompiuteriui skiltyje _Setup > Network > DNS_, kur Cloudflare ir Google pasiekiami vienu spustelėjimu. Pasirinkite _Custom_, kad įvestumėte savo serverius.

Iš terminalo `omarchy dns` išspausdina dabartinį tiekėją, o `omarchy dns Cloudflare` jį nustato.

## „Wi-Fi“ dažnių juostos fiksavimas

Jei jūsų maršrutizatorius 2.4GHz, 5GHz ir 6GHz pateikia tuo pačiu tinklo pavadinimu, jūsų nešiojamasis kompiuteris kartais įsikibs į lėtąjį. `omarchy network band` parodo, kurioje juostoje esate, o `omarchy network band 5` ją užfiksuoja. Naudokite `auto`, kad vėl leistumėte jam rinktis pačiam.

Taip užfiksuojama juosta, o ne konkretus prieigos taškas, todėl tarp AP ir toliau klaidžiojate įprastai.

## Kaip greitai tai veikia?

_Trigger > Speed Test > Network_ matuoja tikrąją jūsų siuntimo ir atsisiuntimo spartą su pora ciferblatų. Iš terminalo tai yra `omarchy network speedtest down` arba `up`. Matuojama pagal pačios Omarchy paslaugą ir skaičiuojami tik jos pačios bandomieji perdavimai, todėl kiti tuo pačiu metu vykstantys atsisiuntimai gali rezultatą sulėtinti, bet prie jo nepridedami. (Tame meniu šalia yra disko spartos testas, jei matuojate kitą siaurąją vietą.)

## Kompiuterio pervardijimas

Jūsų kompiuterio pavadinimas yra tai, ką kiti kompiuteriai mato tinkle ir Tailscale. Jį pasirinkote sąrankos metu ir pakeičiate Omarchy meniu pasirinkę _Setup > Network > Hostname_ arba terminale įvedę `omarchy setup hostname workshop`.

Pavadinimą gali sudaryti raidės, skaičiai ir brūkšneliai, iki 63 simbolių, ir jis negali prasidėti ar baigtis brūkšneliu.

## Ugniasienė

Ugnasienė įjungta pagal numatytuosius nustatymus ir blokuoja visą įeinantį srautą su viena išimtimi: prievadu 53317, todėl LocalSend failų dalijimasis (žr. [GUI](20-guis.md)) veikia iš karto.

SSH, skirtas nuotoliniam prisijungimui prie šio kompiuterio, išjungtas, kol jo neįjungsite pasirinkdami _Setup > Security > SSH > Allow Logins_ – tai paleidžia paslaugą, atidaro 22 prievadą su spartos apribojimu nuo brute force atakų ir autorizuoja raktą. Docker taip pat apribotas, todėl konteineriai negali netyčia atsiskleisti pasauliui. Visą istoriją žr. [saugumas](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) yra mesh VPN, dėl kurio pasiekti visus savo kompiuterius ir serverius internetu tampa paprasta ir saugu. Įdiekite jį pasirinkdami _Install > Service > Tailscale_.

Taip viršutinėje juostoje atsiras Tailscale skydelis, kuris prijungia ir atjungia jūsų tailnet (Tailscale pavadinimas jūsų privačiam kompiuterių tinklui), perjungia paskyras ir parenka išėjimo mazgą. Tame sąraše rodomi ir jūsų kompiuteriai, ir Mullvad regionai.

Skydelyje taip pat naršomi jūsų kompiuteriai, ir būtent ten yra Taildrop – Tailscale failų siuntimas:

| Klavišas | Su pasirinktu kompiuteriu |
| --- | --- |
| `s` | Siųsti jam failus |
| `c` | Kopijuoti jo IP |
| `n` | Kopijuoti jo pavadinimą |
| `d` | Kopijuoti jo visą DNS pavadinimą |

Terminalo atitikmuo yra `omarchy tailscale send <machine> [file...]`. Jums atsiųsti failai automatiškai patenka į `~/Downloads`, o pranešimas apie atvykimą laukia, kol jį spustelėsite arba atmesite, todėl failas, atsiradęs jums nesant, vis tiek bus ten, kai grįšite.

Įdiegus taip pat pridedama žiniatinklio programa, skirta Tailscale administravimo konsolei.

### Kito tailnet pasiekimas

Tailscale vienu metu yra viename tailnet, todėl norint iš namų tailnet pasiekti darbo kompiuterius reikia perjunginėti pirmyn ir atgal. Tiltas jus nuo to išgelbėja. Tailscale skydelyje pasirinkite kitą ryšį ir paspauskite `b` (arba jo tilto mygtuką), naršyklėje prie jo prisijunkite, ir jo kompiuteriai atsakys per ssh adresu `<machine>.<tailnet>.local`, o Tailscale liks ten, kur yra:

```
ssh server.example.com.local
```

Tai apima viską, kas eina per ssh, pavyzdžiui, git, rsync, scp ir nuotolinius terminalus. Git nuotolinės saugyklos, pavyzdžiui, `https://server.example.com/app.git`, taip pat veikia standartiniame prievade. Jo svetainės atsidaro Chromium, Chrome ir Brave savo pavadinimais, pavyzdžiui, `https://server.example.com` arba kompiuterio `ts.net` pavadinimu, kai naršyklė po tilto sukūrimo paleidžiama iš naujo – Omarchy jums pasiūlys tai padaryti. Kol tiltas neveikia, tos svetainės jungiasi tiesiogiai, todėl jos vis tiek atsidaro, kai pats Tailscale yra tame tailnet. Tiltas kitame tailnet rodomas kaip atskiras kompiuteris, pavadintas pagal šį su `-bridge` gale, ir jis vėl paleidžiamas kaskart prisijungus, kol dar kartą paspausite `b`. Tai jį atjungia, o kitame tailnet esančiame kompiuterių sąraše jis lieka neprisijungęs, kol kas nors jo nepašalins administravimo konsolėje. Jo kompiuteriai taip pat rodomi skydelio skiltyje Machines pavadinimu, kuriuo juos pasiekia ssh, o Taildrop su jūsų įrenginiais ten veikia abiem kryptimis: siųskite jiems failus iš skydelio, o tai, ką jie siunčia tiltui, patenka į `~/Downloads` kaip ir visa kita. Terminalo atitikmuo yra `omarchy tailscale bridge add|remove|list`.

## Kiti VPN

Tailscale ir NordVPN turi diegimo programas skiltyje _Install > Service_ (žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md)). VPN, kurį darbdavys ar tiekėjas jums pateikia kaip konfigūracijos failą, naudojate NetworkManager tiesiogiai iš terminalo. Tinklo skydelyje VPN ryšių nėra, todėl juos įjungti ir išjungti taip pat tenka ten.

**WireGuard** nieko įdiegti nereikia. Su gautu `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ryšys pavadinamas pagal failą. NetworkManager įjungia automatinį importuoto tunelio prijungimą. Ryšiui, kurį norite paleisti rankiniu būdu, paleiskite `nmcli connection modify work connection.autoconnect no`. Originalų konfigūracijos failą laikykite privatų, nes jame yra jūsų privatus raktas.

**OpenVPN** pirmiausia reikia NetworkManager papildinio, kuris nėra iš anksto įdiegtas:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` paragina įvesti vartotojo vardą ir slaptažodį, jei VPN jų reikalauja. `nmtui` taip pat gali įjungti ir išjungti bet kurį iš šių tipų skiltyje _Activate a connection_.

## Kai nustoja veikti

Prieš paleisdami iš naujo, pabandykite iš naujo paleisti tik sugedusią dalį: Omarchy meniu _Update > Hardware > Wi-Fi_. Žr. [trikčių šalinimas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Norėdami patikrinti, ar „Wi-Fi“ ir Bluetooth aparatinė įranga apskritai veikia, paleiskite `omarchy rollcall`. Žr. [ar visa mano aparatinė įranga veikia?](50-troubleshooting.md#is-all-my-hardware-working).
