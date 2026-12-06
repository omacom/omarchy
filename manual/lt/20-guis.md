# Darbalaukio programos

Tai grafinės programos, gaunamos kartu su Omarchy, skirtos dalykams, kurių verčiau nedaryti terminale. Dauguma paleidžiamos iš Omarchy meniu (`Super + Space`, tada įveskite pavadinimą), o tos, kurias naudosite kasdien, turi savo spartųjį klavišą. Naršyklės turi [savo atskirą skyrių](18-browsers.md), kaip ir [žiniatinklio programos](19-web-apps.md) bei [terminalo programos](29-tuis.md).

## Failai ir diskai

### Files

Files (Folio) yra grafinė failų tvarkyklė. `Super + Shift + F` ją atidaro, o `Super + Shift + Alt + F` atidaro ją kataloge, kuriame šiuo metu yra jūsų terminalas, ir tai sutaupo daug spustelėjimų. `Ctrl + L` leidžia įvesti kelią, o paspaudus `Space` ant bet kurio failo, jis peržiūrimas visu dydžiu jo neatidarant.

![Files, rodanti aplanką Pictures stulpeliais su pasirinkto paveikslėlio peržiūra ir informacija](images/guis-folio.webp)

Prijunkite USB atmintinę arba SD kortelę ir ji bus prijungta automatiškai, todėl tiesiog atsiras šoninėje juostoje. Jei reikia ko nors sudėtingesnio — formatuoti diską, patikrinti SMART būklę, kurti skaidinius — paleiskite _Disks_ iš Omarchy meniu (`Super + Space`). SMART yra paties disko būklės ataskaita.

Šifruotas diskas, kai jį prijungiate, paprašo slaptažodžio. Kad diskas atsirakintų pats:

1. Pridėkite prie jo raktų failą su `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Šifruoto skaidinio UUID sužinokite su `lsblk -dno UUID /dev/sdX1`.
3. Padėkite raktų failą į `~/.config/omarchy/drive-keys/<UUID>`, kad jį galėtumėte skaityti tik jūs (`chmod 600`).

Jei to raktų failo nėra arba jis atmetamas, jūsų kaip įprastai paprašoma slaptažodžio.

Dukart spustelėjus galioja protingos numatytosios nuostatos: paveikslėliai, vaizdo įrašai ir muzika atidaromi Omaview, PDF — Document Viewer, Markdown — Omawrite, o paprastas tekstas — jūsų redaktoriuje, Plain, nebent pasirinksite kitą per _Setup > Defaults > Editor_.

#### Kiti kompiuteriai, tinklo bendrinimai ir telefonai

Jūsų [Tailscale](36-networking.md#tailscale) tinkle esantys kompiuteriai Files šoninėje juostoje atsiranda patys ir atidaromi per SFTP. Tai lengviausias būdas pasiekti savo kompiuterius.

Norint pasiekti Windows bendrinimą arba NAS, iš pradžių reikia vienos komandos terminale. Omarchy turi viską, ko reikia jiems prijungti, bet Files tam neturi mygtuko:

```
gio mount smb://nas.local/photos
```

Jei bendrinimas jų reikalauja, jis paprašo naudotojo vardo ir slaptažodžio. Tada bendrinimas atsiranda kaip aplankas `/run/user/$UID/gvfs/`, kurį galite atidaryti Files paspaudę `Ctrl + L` ir įvedę tą kelią, o su `Ctrl + P` prisegti, kad kitą kartą užtektų vieno spustelėjimo. NFS veikia taip pat su `nfs://server/path`. `gio mount -u smb://nas.local/photos` jį atjungia.

Android telefonas taip pat veikia per USB kabelį. Kai telefonas paklaus, kam skirtas kabelis, nustatykite jį į _File transfer_, tada paleiskite `gio mount -li`, kad pamatytumėte jo adresą (jis prasideda `mtp://`), prijunkite jį su `gio mount`, ir jo atmintinė atsiras tame pačiame aplanke.

iPhone per kabelį nepalaikomi. Vietoj to naudokite [LocalSend](#localsend), kuris veikia su bet kuriuo telefonu tame pačiame Wi-Fi ir kuriam visai nereikia kabelio.

#### Failo atidarymas kitoje programoje

Norėdami atidaryti vieną failą kuo nors kitu, o ne numatytąja programa, dešiniuoju pelės klavišu spustelėkite jį Files (arba paspauskite `Alt + Enter`) ir pasirinkite atidaryti jį su kita programa.

Savo naršyklę, terminalą ir redaktorių pasirenkate per _Setup > Defaults_ Omarchy meniu, ir kiekviena programa laikosi šio pasirinkimo.

Bet kuriam kitam failo tipui numatytąją programą keičiate iš terminalo. Tarkime, norite, kad PDF būtų atidaromi Chrome, o ne Document Viewer:

1. Paklauskite, kokio tipo tai failas: `xdg-mime query filetype ~/Documents/report.pdf` atsako `application/pdf`.
2. Raskite programos pavadinimą: `ls /usr/share/applications ~/.local/share/applications` išvardija kiekvieną programą kaip `.desktop` failą, o Chrome yra `google-chrome.desktop`.
3. Sudėkite abu: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parodo, kas nustatyta šiuo metu.

### Disktree

Kai diskas prisipildo ir neturite supratimo, kas jį ryja, paleiskite [Disktree](https://github.com/tobi/disktree) iš Omarchy meniu (`Super + Space`). Ji rodo grafinį jūsų namų katalogo medžio žemėlapį. Didesni blokai užima daugiau vietos; klaviatūra arba pele vaikščiokite po katalogus, pažymėkite, kas turi išnykti, ir prieš ką nors pašalindami peržiūrėkite savo pasirinkimus. Paleiskite `disktree --disk`, kad nuskaitytumėte visą diską.

## Rašymas ir biuras

### Plain

[Plain](https://github.com/omacom/plain) yra nuosavas Omarchy mirtinai paprastas teksto redaktorius konfigūracijos failams, su įprastais klavišais, tokiais kaip `Ctrl + S`, `Ctrl + Z` ir `Ctrl + F`. Tai numatytasis redaktorius naujuose diegimuose, todėl būtent jis atidaro konfigūracijos ir teksto failus, nebent per _Setup > Defaults > Editor_ pasirinksite kitą.

![Plain, redaguojanti Lua konfigūracijos failą su failų sąrašu šoninėje juostoje](images/guis-plain.webp)

Plain paleidžiate su `Super + Shift + N` arba kaip _Text Editor_ per Omarchy meniu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) yra nuosava Omarchy mirtinai paprasta Markdown rašymo programa. Jokių saugyklų, jokių papildinių, tik jūs ir žodžiai.

Omawrite paleidžiate su `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) yra nemokama ir labai išplečiama užrašų programa, kuri saugojimui naudoja paprastus Markdown failus.

Obsidian nemokama visiems tikslams, įskaitant asmeninį, komercinį ir ne pelno naudojimą. Ji taip pat siūlo [komercinį sinchronizavimo priedą](https://obsidian.md/sync) su mobiliosiomis programomis iOS ir Android (žr. [kainodarą](https://obsidian.md/pricing)).

Obsidian paleidžiate su `Super + Shift + O`. Kad ji laikytųsi jūsų Omarchy temos, programoje per _Appearance > Themes_ pasirinkite Omarchy temą.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) yra visavertis biuro paketas su teksto procesoriumi, skaičiuokle, pristatymais, piešimo programa ir dar daugiau. Ji suderinama su Microsoft Office failais, tad tai puikus būdas atidaryti tuos Word dokumentus.

LibreOffice paleidžiate per Omarchy meniu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) yra nuosava Omarchy pristatymų programa. Jūsų skaidrių rinkinys yra vienas Markdown failas su paveikslėliais ir vaizdo įrašais šalia jo: kiekvieną skaidrę rašykite po tiesiogine peržiūra, vilkite skaidres į norimą tvarką, tada pristatykite visame ekrane arba eksportuokite į PDF ir PowerPoint. Ji net perima jūsų Omarchy temą.

![Hype, redaguojanti skaidrę, su skaidrių miniatiūromis kairėje ir skaidrės Markdown po peržiūra](images/guis-hype.webp)

Hype paleidžiate per Omarchy meniu (`Super + Space`). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

### Signed

[Signed](https://github.com/omacom/signed) yra nuosavas Omarchy būdas pasirašyti PDF ir juos užpildyti. Padėkite savo išsaugotą parašą, tekstą ir šiandienos datą bet kurioje puslapio vietoje, tada išsaugokite pasirašytą kopiją šalia originalo. Kaip tai daryti, žr. [PDF pildymas](21-filling-out-pdfs.md).

![Signed su nuomos sutartimi, užpildyta datomis ir parašu](images/guis-signed.webp)

Signed paleidžiate per Omarchy meniu (`Super + Space`) arba atidarote su ja PDF iš failų tvarkyklės.

## Paveikslėliai, vaizdo įrašai ir muzika

### Omaview

[Omaview](https://github.com/omacom/omaview) yra nuosava Omarchy paveikslėlių peržiūros ir medijos grotuvo programa: vienas langas jūsų nuotraukoms, vaizdo įrašams ir muzikai. Atidarykite nuotrauką ir rodyklių klavišai pereis per likusią jos aplanko dalį, `N` ir `P` tai daro bet kam, o `Ctrl + M` rodo visą aplanką kaip tinklelį. Ji taip pat rodo HEIC, AVIF ir JPEG XL nuotraukas ir tęsia nuo tos vietos, kur sustojote, bet kokiame ilgame įraše.

![Omaview, rodanti paveikslėlių aplanką kaip miniatiūrų tinklelį](images/guis-omaview.webp)

Paspauskite `F`, kad būtų visas ekranas, `E`, kad redaguotumėte paveikslėlį Omasnap arba apkarpytumėte vaizdo įrašą Omacut, `Ctrl + P`, kad atspausdintumėte paveikslėlį, ir `Delete`, kad perkeltumėte failą į šiukšliadėžę (`Ctrl + Z` jį grąžina). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

Omaview paleidžiate kaip _Media Viewer_ per Omarchy meniu (`Super + Space`) arba tiesiog dukart spustelėkite paveikslėlį, vaizdo įrašą ar dainą failų tvarkyklėje.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) yra nuosava Omarchy vaizdo įrašų karpyklė. Kai jums tereikia nukirpti klipo pradžią ir pabaigą, ji geriau nei paleisti visavertį vaizdo įrašų redaktorių.

Omacut paleidžiate per Omarchy meniu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) yra nuosava Omarchy internetinės kameros įrašymo programa. Kartą pasirinkite kamerą ir mikrofoną, tada paspauskite `Space`, kad įrašytumėte, ir dar kartą, kad pristabdytumėte ir tęstumėte tą patį įrašą. Ji visada įrašo didžiausia jūsų kameros raiška, su tiesioginiu mikrofono matuokliu, kad prieš pradėdami galėtumėte patikrinti lygius.

Sustabdykite įrašą ir jis iš karto atsidarys integruotame redaktoriuje. Dukart spustelėkite klipą, kad jį padalytumėte, vilkite rankenėles, kad apkarpytumėte kiekvieną dalį, ir pašalinkite dalis, kurių nenorite. Tada išsaugokite jį kaip MP4. Jūsų originalus įrašas saugomas, kol jį atmesite, todėl visada galite sugrįžti ir sukirpti jį kitaip.

Monologue paleidžiate per Omarchy meniu (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) yra paprastas paveikslėlių redagavimo įrankis, puikiai tinkantis apkirpti, keisti dydį ir atlikti kitus paprastus veiksmus. Tik nesitikėkite Photoshop alternatyvos. Bet ji vis tiek turi Magic Wand ir sluoksnius!

Pinta paleidžiate per Omarchy meniu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) kuria paveikslėlius, vaizdo klipus ir dainas jūsų pačių kompiuteryje su Omarchy [vietiniais modeliais](32-ai.md#local-models). Apibūdinkite paveikslėlį ir stebėkite, kaip jis atsiranda, tada keiskite jį pasakydami, kas turėtų pasikeisti.

![Fantasi, rodanti sugeneruotą paveikslėlį su ankstesniais rezultatais šone](images/guis-fantasi.webp)

Fantasi paleidžiate per Omarchy meniu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) groja nesibaigiančią jūsų pasirinkto žanro muziką, sukurtą jūsų pačių kompiuteryje vietinio muzikos modelio.

![Flowtunes, grojanti lo-fi melodiją su bangos forma ir atkūrimo valdikliais](images/guis-flowtunes.webp)

Flowtunes paleidžiate per Omarchy meniu (`Super + Space`).

## Bendrinimas ir susirašinėjimas

### LocalSend

[LocalSend](https://localsend.org/) leidžia siųsti failus į kitus tame pačiame tinkle esančius įrenginius, kuriuose veikia ši programa, kaip Apple AirDrop. Tačiau ji veikia keliose platformose, todėl galite siųsti failus į ir iš Windows, macOS, Android, iOS ir, žinoma, Linux.

Bendrinimo meniu galite atidaryti su `Super + Ctrl + S` arba per _Trigger > Share_ Omarchy meniu. Jis siūlo keturias parinktis:

- **Clipboard** siunčia viską, ką nukopijavote, kaip tekstinį failą. Puiku, norint perkelti nuorodą ar fragmentą į telefoną nesiunčiant sau el. laiško.
- **File** atidaro failų parinkiklį, kuriame galite pasirinkti kelis iš karto.
- **Folder** siunčia visą katalogą.
- **Receive** atidaro pačią LocalSend, kad kitas įrenginys galėtų jums ką nors atsiųsti.

Tas pats veikia iš terminalo su `omarchy share clipboard`, `omarchy share file [path]` ir `omarchy share folder [path]`. Praleiskite kelią ir gausite parinkiklį.

Taip pat galite siųsti tiesiai iš failų tvarkyklės: dešiniuoju pelės klavišu spustelėkite bet kurį pasirinkimą Files ir bendrinkite jį su LocalSend.

Omarchy užkarda pagal numatymą uždaryta, išskyrus LocalSend prievadą, todėl tai veikia iš karto naujame diegime. Žr. [saugumas](49-security.md).

### Signal

[Signal](https://signal.org/) yra ištisinio šifravimo susirašinėjimo pradininkė ir puikus bendravimo pasirinkimas visiems, kurie verčiau nesinaudotų vienu iš didžiųjų technologijų konglomeratų.

Signal paleidžiate su `Super + Shift + G`. Ji nėra bazinio diegimo dalis, todėl pirmą kartą tai paspaudus Omarchy pasiūlys ją jums įdiegti (ji taip pat yra per _Install > Service_ Omarchy meniu).

## Pagalbinės programos ir žaidimai

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) yra nuosavas Omarchy skaičiuotuvas, kuris atsidaro slankiajame lange.

Omacalc paleidžiate su `Super + Shift + Q` (arba skaičiuotuvo klavišu, jei jūsų klaviatūra tokį turi).

### Aether

[Aether](https://github.com/bjarneo/aether) yra temų programa, kuri gali išgauti spalvas iš fono paveikslėlio ir paversti jas visaverte, darnia tema. Tai lengviausias būdas [susikurti savo temą](43-making-your-own-theme.md).

Aether paleidžiate per Omarchy meniu (`Super + Space`).

### Game Vibes

Game Vibes, Omarchy meniu (`Super + Space`), yra vieta, kur gyvena maži Omarchy žaidimai. Kiekvienas yra vienas žiniatinklio puslapis, kuris laikosi jūsų temos:

![Game Vibes paleidyklė su pasirinktu Cards ir daugiau žaidimų dešinėje](images/guis-game-vibes.webp)

- **Checkmate** yra 3D šachmatų žaidimas prieš draugą arba integruotą priešininką.
- **Cards** yra Klondike solitaire.
- **Death Wish** yra pikselio tikslumo platforminis žaidimas iš dešimties kambarių, pilnas spyglių ir pjūklų.
- **Neon Swarm** yra arkadinis šaudyklės žaidimas.

Game Vibes atsidaro visame ekrane: `Super + F` padaro jį langu, o `Super + W` jį uždaro.

| Klavišas | Funkcija |
| --- | --- |
| Rodyklės ir `Return` | Pasirinkti žaidimą |
| `Esc` iš žaidimo titulinio ekrano arba `Q`, kol jis pristabdytas | Grįžti į sąrašą |
| `N` sąraše | Pradėti naują žaidimą su savo [agent](32-ai.md) |
| `V` ant žaidimo | Atidaryti jį su agent pokalbiu šalia ir toliau dirbti su juo tiesiogiai |

Žaidimai, kuriuos sukuriate su agent, taip pat atsiranda čia: agent skydelyje pasirinkite _Make something cool > Game_ ir apibūdinkite vieną, arba įvardykite žaidimą, jau esantį Game Vibes, kad toliau su juo dirbtumėte. Agent nukopijuoja jį į `~/Games/vibes`, kur jį galite keisti, ir atidaro jį, kai baigia. Tą kopiją galite pasidaryti patys su `omarchy games vibes copy <game>`.

Kito žmogaus bendrinamas žaidimas įdiegiamas kaip tema: pasirinkite _Install > Gaming > Game Vibes_ ir įklijuokite jo git adresą, arba paleiskite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ vėl jį pašalina, o _Update > Game Vibes Games_ atsisiunčia naujas versijas. Žaidimai naudoja three.js kopiją, gaunamą kartu su Omarchy, todėl jie žaidžiami be ryšio.
