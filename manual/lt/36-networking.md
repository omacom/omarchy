# Tinklas

Kad prisijungtum prie Wi-Fi, spustelėk tinklo piktogramą [viršutinėje juostoje](09-the-top-bar.md) arba paspausk `Super + Ctrl + N`. Tas skydelis ieško Wi-Fi tinklų, rodo signalo stiprumą ir prisijungia. Su Ethernet nieko daryti nereikia: tiesiog įkišk kabelį ir veikia.

Jei mieliau liksi terminale, `nmtui` suteikia tuos pačius valdiklius, taip pat yra `omarchy network` komandų grupė, aprašyta [žemiau](#networking-from-the-terminal). Už viso to slypi NetworkManager – standartinė Linux tinklo paslauga.

## Prisijungimas prie viešbučių ir oro uostų Wi-Fi

Viešbučiai, oro uostai ir kavinės dažnai leidžia prisijungti prie jų Wi-Fi, bet blokuoja internetą, kol neprisijungi arba nepriimi jų sąlygų tinklalapyje. Omarchy pastebi, kai tinklas taip daro.

1. Įprastai prisijunk prie tinklo iš tinklo skydelio (`Super + Ctrl + N`).
2. Tinklas pažymimas _Reikia prisijungti_, o skydelyje rodomas mygtukas _Prisijungti prie tinklo_. Spustelėk jį.
3. Tinklo prisijungimo puslapis atsidaro mažame slankiojančiame lange. Prisijunk arba priimk sąlygas.
4. Kai tik prisijungsi prie interneto, langas užsidarys savaime.

Jei naudoji [Tailscale](#tailscale) išėjimo mazgą, Omarchy jį pristabdo, kol prisijungi, nes prisijungimo puslapio per tunelį pasiekti negalima, ir vėl įjungia tą patį išėjimo mazgą, kai prisijungi prie interneto. Pranešimas tau praneš, kai atliks abu veiksmus.

Jei skydelyje vietoj to rašoma _Ribota interneto prieiga_, tinklas neturi prisijungimo puslapio, kurį galėtų pasiūlyti. Jis prijungtas, bet internetas už jo neatsako.

## Dalijimasis savo Wi-Fi

Užuot garsiai skaitydamas ilgą slaptažodį, būdamas prisijungęs prie Wi-Fi, Omarchy meniu (`Super + Space`) paleisk _Sąranka > Tinklas > QR Code_. Taip ekrane parodomas QR kodas, kurį gali nuskaityti bet kuri telefono kamera ir prisijungti. Tai vienas iš tų dalykų, kuriuos naudosi dažniau, nei tikiesi, kai žinosi, kad jis čia yra.

Jei tau iš tikrųjų reikia paties slaptažodžio, `omarchy network password <interface>` jį atspausdina.

## Darbo ir universiteto Wi-Fi

Dėl eduroam ar darbo Wi-Fi vadovaukis savo institucijos Linux sąrankos instrukcijomis. Naudok jos pateiktą ryšio profilį arba NetworkManager programoje sukonfigūruok jos nurodytą autentifikavimo metodą, patikimą sertifikatą ir serverio pavadinimą.

Omarchy tinklo skydelis ir jo Wi-Fi komanda gali sukurti PEAP/MSCHAPv2 profilį iš vartotojo vardo ir slaptafrazės. Abu palieka serverio sertifikato nustatymus tuščius, todėl tavo kompiuteris negali patikrinti, ar tinklas priklauso tavo institucijai.

## Paslėpti tinklai

Tinklas, kuris netransliuoja savo pavadinimo, sąraše nebus, todėl prie jo jungiesi pagal pavadinimą iš terminalo:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jei būsi paprašytas, įvesk Wi-Fi slaptažodį. NetworkManager išsaugo ryšį kitam kartui.

## Statinis IP per Ethernet

Ethernet adresą gauna automatiškai. Jei reikia fiksuoto, pavyzdžiui, serveriui arba tinklui be DHCP, jį nustatyk iš terminalo:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atkuria automatinį adresų suteikimą, o `omarchy network ethernet status` parodo ryšio spartą ir esamą adresą. Jei nustatysi DNS su `--dns`, laidinis profilis tą nustatymą išsaugos. Norėdamas atkurti automatinį DNS visoje sistemoje, pasirink _Sąranka > Tinklas > DNS > DHCP_.

## Tinklas iš terminalo

Viskas, ką daro tinklo skydelis, turi komandą, kurią taip pat naudoja tavo agentas:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy network wifi status` | Radijas, ryšys, signalas, dažnių juosta ir IP |
| `omarchy network wifi list --rescan` | Netoliese esantys tinklai (`--known` skirtas išsaugotiems) |
| `omarchy network wifi connect <ssid>` | Prisijungti prie tinklo |
| `omarchy network wifi disconnect` | Atsijungti nuo dabartinio tinklo |
| `omarchy network wifi forget <ssid>` | Ištrinti išsaugotą tinklą |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radijas |
| `omarchy network ethernet status` | Laidinės sąsajos, ryšio sparta ir IP |
| `omarchy network ethernet static`, `dhcp` | Fiksuotas arba automatinis adresas |

Pridėk `--json` prie daugumos jų, kad gautum išvestį, kurią gali nuskaityti skriptas.

## DNS

Omarchy naudoja bet kokį DNS, kurį tavo tinklas pateikia per DHCP. Tai gali pakeisti visam kompiuteriui skiltyje _Sąranka > Tinklas > DNS_, kur Cloudflare ir Google pasiekiami vienu spustelėjimu. Pasirink _Pasirinktinis_, kad įvestum savo serverius.

Iš terminalo `omarchy dns` atspausdina dabartinį teikėją, o `omarchy dns Cloudflare` nustato vieną.

## Wi-Fi dažnių juostos fiksavimas

Jei tavo maršrutizatorius 2.4GHz, 5GHz ir 6GHz naudoja tą patį tinklo pavadinimą, tavo nešiojamasis kompiuteris kartais įsikibs į lėtąją. `omarchy network band` parodo, kurioje juostoje esi, o `omarchy network band 5` ją užfiksuoja. Naudok `auto`, kad vėl leistum jam rinktis pačiam.

Taip užfiksuojama juosta, o ne konkreti prieigos vieta, todėl ir toliau įprastai persijungi tarp AP.

## Kaip greitai tai veikia?

_Paleidiklis > Greičio testas > Tinklo greičio testas_ matuoja tavo tikrą įkėlimo ir atsisiuntimo spartą dviem matuokliais. Iš terminalo tai `omarchy network speedtest down` arba `up`. Ji matuoja pagal pačios Omarchy paslaugą ir skaičiuoja tik savo bandomuosius perdavimus, todėl kiti tuo pačiu metu vykstantys atsisiuntimai gali sulėtinti rezultatą, bet prie jo neprisideda. (Tame meniu šalia yra disko greičio testas, jei matuoji kitą siaurąją vietą.)

## Kompiuterio pervadinimas

Tavo kompiuterio pavadinimas yra tai, ką kitos mašinos mato tinkle ir Tailscale. Jį pasirinkai sąrankos metu ir jį pakeisi per Omarchy meniu _Sąranka > Tinklas > Kompiuterio pavadinimas_ arba terminale `omarchy setup hostname workshop`.

Pavadinime gali būti raidžių, skaičių ir brūkšnelių, iki 63 simbolių, ir jis negali prasidėti ar baigtis brūkšneliu.

## Ugniasienė

Ugniasienė įjungta pagal numatytuosius nustatymus ir blokuoja visą gaunamą srautą su viena išimtimi: prievadas 53317, todėl LocalSend failų bendrinimas (žr. [GUIs](20-guis.md)) veikia iš karto.

SSH, skirtas nuotoliniam prisijungimui prie šio kompiuterio, yra išjungtas, kol jo neįjungsi per _Sąranka > Sauga > SSHD_; tai paleidžia paslaugą, atidaro 22 prievadą su bandymų skaičiaus ribojimu prieš brutalios jėgos atakas ir autorizuoja raktą. Docker taip pat apribotas, todėl konteineriai negali netyčia atsiverti pasauliui. Visą istoriją žr. [sauga](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) yra mesh VPN, dėl kurio pasiekti visus savo kompiuterius ir serverius internetu yra paprasta ir saugu. Įdiek jį per _Įdiegimas > Paslauga > Tailscale_.

Tai suteikia tau Tailscale skydelį viršutinėje juostoje, kuris prijungia ir atjungia tavo tailnet (taip Tailscale vadina tavo privatų kompiuterių tinklą), perjungia paskyras ir parenka išėjimo mazgą. Tame sąraše rodomi ir tavo kompiuteriai, ir Mullvad regionai.

Skydelyje taip pat gali naršyti savo kompiuterius, ir būtent ten yra Taildrop – Tailscale failų siuntimo funkcija:

| Klavišas | Pasirinktam kompiuteriui |
| --- | --- |
| `s` | Siųsti jam failus |
| `c` | Kopijuoti jo IP |
| `n` | Kopijuoti jo pavadinimą |
| `d` | Kopijuoti jo visą DNS pavadinimą |

Terminale tam atitinka `omarchy tailscale send <machine> [file...]`. Tau atsiųsti failai automatiškai patenka į `~/Downloads`, o pranešimas apie atvykimą laukia, kol jį spustelėsi atidaryti arba atmesti, todėl failas, atsiradęs tau nesant, vis dar bus ten, kai grįši.

Jį įdiegus taip pat pridedama žiniatinklio programėlė Tailscale administratoriaus konsolei.

## Kiti VPN

Tailscale ir NordVPN diegimo programas rasi skiltyje _Įdiegimas > Paslauga_ (žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md)). VPN, kurį darbdavys ar teikėjas tau pateikia kaip konfigūracijos failą, naudoji NetworkManager tiesiogiai iš terminalo. Tinklo skydelis VPN ryšių nerodo, todėl juos įjungti ir išjungti taip pat tenka ten.

**WireGuard** nieko diegti nereikia. Su gautu `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ryšys pavadinamas pagal failą. NetworkManager įjungia automatinį prisijungimą importuotam tuneliui. Jei ryšį nori paleisti rankiniu būdu, paleisk `nmcli connection modify work connection.autoconnect no`. Originalų konfigūracijos failą laikyk privačiai, nes jame yra tavo privatus raktas.

**OpenVPN** pirmiausia reikia NetworkManager įskiepio, kuris nėra iš anksto įdiegtas:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` paprašo vartotojo vardo ir slaptažodžio, jei VPN jų reikalauja. `nmtui` taip pat gali įjungti ir išjungti abu tipus skiltyje _Aktyvuoti ryšį_.

## Kai nustoja veikti

Prieš perkraudamas, pabandyk atskirai iš naujo paleisti tik sugedusią dalį: Omarchy meniu _Atnaujinimas > Aparatūra > Wi-Fi_. Žr. [trikčių šalinimas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Norėdamas patikrinti, ar Wi-Fi ir Bluetooth aparatūra apskritai veikia, paleisk `omarchy rollcall`. Žr. [ar visa mano aparatūra veikia?](50-troubleshooting.md#is-all-my-hardware-working).
