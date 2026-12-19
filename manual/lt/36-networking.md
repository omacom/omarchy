# Tinklas

Norėdami prisijungti prie Wi-Fi, spustelėkite tinklo piktogramą [viršutinėje juostoje](09-the-top-bar.md) arba paspauskite `Super + Ctrl + N`. Tas skydelis ieško Wi-Fi tinklų, rodo signalo stiprumą ir prisijungia. Ethernet nereikia nieko: įjunkite laidą ir viskas veikia.

Jei mieliau liekate terminale, `nmtui` suteikia tuos pačius valdiklius, be to, yra ir `omarchy network` komandų grupė, aprašyta [toliau](#networking-from-the-terminal). Už viso to slypi NetworkManager, standartinė Linux tinklo paslauga.

## Prisijungimas prie viešbučių ir oro uostų Wi-Fi

Viešbučiai, oro uostai ir kavinės dažnai leidžia prisijungti prie jų Wi-Fi, bet blokuoja internetą, kol neprisijungsite arba nesutiksite su jų sąlygomis tinklalapyje. Omarchy pastebi, kai tinklas taip daro.

1. Prisijunkite prie tinklo kaip įprasta iš tinklo skydelio (`Super + Ctrl + N`).
2. Tinklas pažymimas _Reikia prisijungti_, o skydelyje rodomas mygtukas _Prisijungti prie tinklo_. Spustelėkite jį.
3. Tinklo prisijungimo puslapis atsidaro mažame slankiojančiame lange. Prisijunkite arba sutikite su sąlygomis.
4. Langas užsidaro pats, kai tik prisijungiate prie interneto.

Jei naudojate [Tailscale](#tailscale) išėjimo mazgą, Omarchy jį pristabdo, kol prisijungiate, nes prisijungimo puslapio per tunelį pasiekti neįmanoma, ir vėl įjungia tą patį išėjimo mazgą, kai tik prisijungiate prie interneto. Pranešimas jums praneša, kai ji atlieka abu veiksmus.

Jei skydelyje vietoj to sakoma _Ribota interneto prieiga_, tinklas neturi jokio prisijungimo puslapio. Jis prijungtas, bet už jo esantis internetas neatsako.

## Dalijimasis savo Wi-Fi

Užuot garsiai skaitę ilgą slaptažodį, būdami prisijungę prie Wi-Fi paleiskite _Sąranka > Tinklas > QR kodas_ Omarchy meniu (`Super + Space`). Ekrane atsiras QR kodas, kurį gali nuskaityti bet kuri telefono kamera ir prisijungti. Tai vienas tų dalykų, kuriais naudositės dažniau, nei tikitės, kai tik sužinosite, kad jis čia yra.

Jei jums iš tikrųjų reikia paties slaptažodžio, `omarchy network password <interface>` jį išspausdina.

## Darbo ir universiteto Wi-Fi

Dėl eduroam ar darbo Wi-Fi vadovaukitės savo įstaigos Linux sąrankos instrukcijomis. Naudokite jos pateiktą ryšio profilį arba NetworkManager sukonfigūruokite jos nurodytą tapatybės nustatymo metodą, patikimą sertifikatą ir serverio pavadinimą.

Omarchy tinklo skydelis ir jo Wi-Fi komanda gali sukurti PEAP/MSCHAPv2 profilį iš vartotojo vardo ir slaptafrazės. Abu palieka serverio sertifikato nustatymus tuščius, todėl jūsų kompiuteris negali patikrinti, ar tinklas priklauso jūsų įstaigai.

## Paslėpti tinklai

Tinklo, kuris netransliuoja savo pavadinimo, sąraše nebus, todėl prie jo jungiatės pagal pavadinimą iš terminalo:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jei būsite paraginti, įveskite Wi-Fi slaptažodį. NetworkManager išsaugo ryšį kitam kartui.

## Statinis IP per Ethernet

Ethernet adresą gauna automatiškai. Jei reikia fiksuoto, tarkime, serveriui arba tinklui be DHCP, nustatykite jį iš terminalo:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atkuria automatinį adresavimą, o `omarchy network ethernet status` rodo ryšio greitį ir dabartinį adresą. Jei nustatote DNS su `--dns`, laidinis profilis tą nustatymą išlaiko. Norėdami atkurti automatinį DNS visoje sistemoje, pasirinkite _Sąranka > Tinklas > DNS > DHCP_.

## Tinklas iš terminalo

Viskas, ką daro tinklo skydelis, turi komandą, kurią taip pat naudoja jūsų agentas:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy network wifi status` | Radijas, ryšys, signalas, dažnių juosta ir IP |
| `omarchy network wifi list --rescan` | Netoliese esantys tinklai (`--known` išsaugotiems) |
| `omarchy network wifi connect <ssid>` | Prisijungti prie tinklo |
| `omarchy network wifi disconnect` | Palikti dabartinį tinklą |
| `omarchy network wifi forget <ssid>` | Ištrinti išsaugotą tinklą |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radijas |
| `omarchy network ethernet status` | Laidinės sąsajos, ryšio greitis ir IP |
| `omarchy network ethernet static`, `dhcp` | Fiksuotas arba automatinis adresas |

Pridėkite `--json` prie daugumos jų, kad gautumėte išvestį, kurią gali skaityti scenarijus.

## DNS

Omarchy naudoja bet kurį DNS, kurį jūsų tinklas pateikia per DHCP. Galite jį perrašyti visam kompiuteriui skiltyje _Sąranka > Tinklas > DNS_, kur Cloudflare ir Google yra vienu spustelėjimu. Pasirinkite _Pasirinktinis_, kad įvestumėte savo serverius.

Iš terminalo `omarchy dns` išspausdina dabartinį teikėją, o `omarchy dns Cloudflare` vieną nustato.

## Wi-Fi dažnių juostos prisegimas

Jei jūsų maršruto parinktuvas 2.4GHz, 5GHz ir 6GHz deda po tuo pačiu tinklo pavadinimu, jūsų nešiojamasis kompiuteris kartais įsikibs į lėtąją. `omarchy network band` rodo, kurioje dažnių juostoje esate, o `omarchy network band 5` ją prisega. Naudokite `auto`, kad vėl leistumėte jam pasirinkti pačiam.

Tai prisega dažnių juostą, o ne konkretų prieigos tašką, todėl ir toliau įprastai keliaujate tarp AP.

## Kaip greitai tai veikia?

_Paleidiklis > Greičio testas > Tinklo greičio testas_ matuoja jūsų tikrąjį siuntimo ir atsisiuntimo greitį su dviem skalėmis. Iš terminalo tai yra `omarchy network speedtest down` arba `up`. Matuojama pagal pačios Omarchy paslaugą ir skaičiuojami tik jos pačios bandomieji perdavimai, todėl kiti tuo pačiu metu vykstantys atsisiuntimai gali sulėtinti rezultatą, bet prie jo nepridedami. (Tame meniu šalia yra disko greičio testas, jei tikrinate kitą siaurąją vietą.)

## Kompiuterio pervadinimas

Jūsų kompiuterio pavadinimas yra tai, ką kiti kompiuteriai mato tinkle ir Tailscale. Jį pasirinkote sąrankos metu, o pakeičiate per _Sąranka > Tinklas > Pagrindinio kompiuterio pavadinimas_ Omarchy meniu arba `omarchy setup hostname workshop` terminale.

Pavadinime gali būti raidžių, skaičių ir brūkšnelių, iki 63 simbolių, ir jis negali prasidėti ar baigtis brūkšneliu.

## Ugniasienė

Ugniasienė pagal numatytuosius nustatymus įjungta ir blokuoja visą gaunamą srautą, su viena išimtimi: 53317 prievadu, todėl LocalSend failų dalijimasis (žr. [GUIs](20-guis.md)) veikia iš karto.

SSH, skirtas nuotoliniu būdu prisijungti prie šio kompiuterio, išjungtas, kol jo neįjungsite per _Sąranka > Sauga > SSH > Leisti SSH prisijungimus_, o tai paleidžia paslaugą, atidaro 22 prievadą su apribotu greičiu nuo brutalios jėgos atakų ir autorizuoja raktą. Docker taip pat užrakintas, todėl konteineriai negali netyčia atsiverti pasauliui. Visą istoriją žr. [sauga](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) yra mesh VPN, kuris leidžia paprastai ir saugiai pasiekti visus jūsų kompiuterius ir serverius internetu. Įdiekite jį per _Įdiegti > Paslauga > Tailscale_.

Tai suteikia jums Tailscale skydelį viršutinėje juostoje, kuris prijungia ir atjungia jūsų tailnet (Tailscale pavadinimas jūsų privačiam kompiuterių tinklui), perjungia paskyras ir parenka išėjimo mazgą. Tame sąraše rodomi ir jūsų kompiuteriai, ir Mullvad regionai.

Skydelyje taip pat galima naršyti savo kompiuterius, ir būtent ten yra Taildrop, Tailscale failų siuntimas:

| Klavišas | Pasirinktame kompiuteryje |
| --- | --- |
| `s` | Siųsti jam failus |
| `c` | Kopijuoti jo IP |
| `n` | Kopijuoti jo pavadinimą |
| `d` | Kopijuoti visą jo DNS pavadinimą |

Terminalo atitikmuo yra `omarchy tailscale send <machine> [file...]`. Jums siunčiami failai automatiškai atsiduria `~/Downloads`, o pranešimas apie atvykimą laukia, kol jį spustelėsite ir atidarysite arba atmessite, todėl failas, kuris atsiranda, kol jūsų nėra, vis dar bus ten, kai grįšite.

Įdiegus taip pat pridedama žiniatinklio programėlė, skirta Tailscale administravimo konsolei.

### Kito tailnet pasiekimas

Tailscale vienu metu yra viename tailnet, todėl norint iš namų tailnet pasiekti darbo kompiuterius, reikia persijunginėti pirmyn ir atgal. Tiltas jus nuo to išgelbsti. Tailscale skydelyje pasirinkite kitą ryšį ir paspauskite `b` (arba jo tilto mygtuką), prisijunkite prie jo naršyklėje, ir jo kompiuteriai atsakys per ssh adresu `<machine>.<tailnet>.local`, o Tailscale liks ten, kur yra:

```
ssh server.example.com.local
```

Tai apima viską, kas eina per ssh, pavyzdžiui, git, rsync, scp ir nuotolinius terminalus. Git nuotolinės saugyklos, pavyzdžiui, `https://server.example.com/app.git`, taip pat veikia standartiniame prievade. Jo svetainės atsidaro Chromium, Chrome ir Brave savo pavadinimais, pavyzdžiui, `https://server.example.com` arba kompiuterio `ts.net` pavadinimu, kai naršyklė po tilto sukūrimo paleidžiama iš naujo, o Omarchy siūlo tai padaryti už jus. Kol tiltas neveikia, tos svetainės jungiasi tiesiogiai, todėl jos vis tiek atsidaro, kai pats Tailscale yra tame tailnet. Tiltas kitame tailnet rodomas kaip atskiras kompiuteris, pavadintas šio vardu su `-bridge` gale, ir jis vėl paleidžiamas kiekvieną kartą prisijungus, kol dar kartą nepaspausite `b`. Tai jį atjungia, todėl jis lieka kito tailnet kompiuterių sąraše kaip neprisijungęs, kol kas nors jo nepašalins administravimo konsolėje. Jo kompiuteriai taip pat rodomi skydelio skiltyje Kompiuteriai pavadinimu, kuriuo ssh juos pasiekia, o Taildrop ten veikia su jūsų įrenginiais abiem kryptimis: siųskite jiems failus iš skydelio, o tai, ką jie siunčia tiltui, atsiduria `~/Downloads` kaip ir visa kita. Terminalo atitikmuo yra `omarchy tailscale bridge add|remove|list`.

## Kiti VPN

Tailscale ir NordVPN turi diegimo programas skiltyje _Įdiegti > Paslauga_ (žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md)). VPN, kurį darbdavys ar teikėjas jums perduoda kaip konfigūracijos failą, naudojate NetworkManager tiesiogiai iš terminalo. Tinklo skydelyje VPN ryšiai nerodomi, todėl juos įjungti ir išjungti taip pat reikia ten.

**WireGuard** nereikia nieko įdiegti. Su jums duotu `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ryšys pavadinamas pagal failą. NetworkManager įjungia automatinį prisijungimą importuotam tuneliui. Ryšiui, kurį norite paleisti rankiniu būdu, paleiskite `nmcli connection modify work connection.autoconnect no`. Originalų konfigūracijos failą laikykite privačiai, nes jame yra jūsų privatus raktas.

**OpenVPN** pirmiausia reikia NetworkManager papildinio, kuris nėra iš anksto įdiegtas:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` paragina įvesti vartotojo vardą ir slaptažodį, jei VPN jų reikalauja. `nmtui` taip pat gali įjungti ir išjungti bet kurį iš jų skiltyje _Aktyvuoti ryšį_.

## Kai nustoja veikti

Prieš paleisdami iš naujo, pabandykite atskirai paleisti iš naujo tik neveikiančią dalį: _Atnaujinti > Aparatūra > Wi-Fi_ Omarchy meniu. Žr. [trikčių šalinimas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Norėdami patikrinti, ar Wi-Fi ir Bluetooth aparatūra apskritai veikia, paleiskite `omarchy rollcall`. Žr. [ar visa mano aparatūra veikia?](50-troubleshooting.md#is-all-my-hardware-working).
