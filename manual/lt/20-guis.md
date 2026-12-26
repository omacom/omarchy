# Darbalaukio programos

Tai yra grafinės programos, pateikiamos su Omarchy, skirtos dalykams, kurių verčiau nedarytumėte terminale. Dauguma jų paleidžiama iš Omarchy meniu (`Super + Space`, tada įveskite pavadinimą), o tos, kurias naudosite kasdien, turi savo spartųjį klavišą. Naršyklės turi [atskirą skyrių](18-browsers.md), kaip ir [žiniatinklio programos](19-web-apps.md) bei [terminalo programos](29-tuis.md).

## Failai ir diskai

### Files

Files (Folio) yra grafinė failų tvarkyklė. `Super + Shift + F` ją atidaro, o `Super + Shift + Alt + F` atidaro ją kataloge, kuriame šiuo metu yra jūsų terminalas, todėl sutaupoma daug spustelėjimų. `Ctrl + L` leidžia įvesti kelią, o paspaudus `Space` ant bet kurio failo, jis peržiūrimas visu dydžiu jo neatidarant.

![Files, rodanti Pictures aplanką stulpeliais su pasirinkto paveikslėlio peržiūra ir informacija](images/guis-folio.webp)

Prijunkite USB atmintinę arba SD kortelę ir ji bus prijungta automatiškai, todėl tiesiog atsiras šoninėje juostoje. Jei reikia ko nors sudėtingesnio — formatuoti diską, patikrinti SMART būklę, kurti skaidinius — paleiskite _Disks_ iš Omarchy meniu (`Super + Space`). SMART yra paties disko būklės ataskaita.

Užšifruotas diskas, kai jį prijungiate, paprašo slaptažodžio. Kad diskas atsirakintų pats:

1. Pridėkite prie jo raktų failą su `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Raskite užšifruoto skaidinio UUID su `lsblk -dno UUID /dev/sdX1`.
3. Padėkite raktų failą į `~/.config/omarchy/drive-keys/<UUID>`, kad jį galėtumėte skaityti tik jūs (`chmod 600`).

Jei to raktų failo trūksta arba jis atmetamas, jūsų kaip įprasta paprašoma slaptažodžio.

Dukart spustelėjus taikomos protingos numatytosios parinktys: paveikslėliai, vaizdo įrašai ir muzika atidaromi programoje Omaview, PDF — Document Viewer, Markdown — Omawrite, o paprastas tekstas — jūsų redaktoriuje, Plain, nebent pasirinksite kitą per _Setup > Defaults > Editor_.

#### Kiti kompiuteriai, tinklo bendrinimai ir telefonai

Jūsų [Tailscale](36-networking.md#tailscale) tinkle esantys kompiuteriai patys atsiranda Files šoninėje juostoje ir atidaromi per SFTP. Tai paprasčiausias būdas pasiekti savo kompiuterius.

Norint pasiekti Windows bendrinimą arba NAS, pirmiausia terminale reikia vienos komandos. Omarchy turi viską, ko reikia jiems prijungti, bet Files tam neturi mygtuko:

```
gio mount smb://nas.local/photos
```

Jei bendrinimui jų reikia, jis paprašo vartotojo vardo ir slaptažodžio. Tada bendrinimas atsiranda kaip aplankas kataloge `/run/user/$UID/gvfs/`, kurį galite atidaryti programoje Files paspaudę `Ctrl + L` ir įvedę tą kelią, o su `Ctrl + P` prisegti, kad kitą kartą užtektų vieno spustelėjimo. NFS veikia taip pat su `nfs://server/path`. `gio mount -u smb://nas.local/photos` jį atjungia.

Android telefonas taip pat veikia per USB laidą. Kai telefonas paklausia, kam skirtas laidas, nustatykite jį į _File transfer_, tada paleiskite `gio mount -li`, kad pamatytumėte jo adresą (jis prasideda `mtp://`), prijunkite jį su `gio mount`, ir jo saugykla atsiras tame pačiame aplanke.

iPhone per laidą nepalaikomi. Vietoj to naudokite [LocalSend](#localsend), kuris veikia su bet kuriuo telefonu tame pačiame Wi-Fi tinkle ir kuriam laido visai nereikia.

#### Failo atidarymas kitoje programoje

Norėdami atidaryti vieną failą kuo nors kitu, o ne numatytąja programa, dešiniuoju pelės mygtuku spustelėkite jį programoje Files (arba paspauskite `Alt + Enter`) ir pasirinkite atidaryti jį su kita programa.

Jūsų naršyklė, terminalas ir redaktorius pasirenkami per _Setup > Defaults_ Omarchy meniu, ir kiekviena programa laikosi to pasirinkimo.

Bet kokio kito tipo failui numatytąją programą pakeisite iš terminalo. Tarkime, norite, kad PDF atsidarytų Chrome, o ne Document Viewer:

1. Paklauskite, kokio tipo yra failas: `xdg-mime query filetype ~/Documents/report.pdf` atsako `application/pdf`.
2. Raskite programos pavadinimą: `ls /usr/share/applications ~/.local/share/applications` išvardija kiekvieną programą kaip `.desktop` failą, o Chrome yra `google-chrome.desktop`.
3. Sujunkite abu: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parodo, kas nustatyta dabar.

### Disktree

Kai diskas prisipildo ir neturite supratimo, kas jį ryja, paleiskite [Disktree](https://github.com/tobi/disktree) iš Omarchy meniu (`Super + Space`). Jis parodo grafinį jūsų namų katalogo medžio žemėlapį. Didesni blokai užima daugiau vietos; klaviatūra arba pele vaikščiokite į katalogus, pažymėkite, kas turi išnykti, ir prieš ką nors pašalindami peržiūrėkite savo pasirinkimus. Paleiskite `disktree --disk`, kad nuskaitytumėte visą diską.

## Rašymas ir biuro programos

### Plain

[Plain](https://github.com/omacom/plain) yra nuosavas Omarchy itin paprastas teksto redaktorius konfigūracijos failams, su įprastais klavišais, tokiais kaip `Ctrl + S`, `Ctrl + Z` ir `Ctrl + F`. Tai numatytasis redaktorius naujuose diegimuose, todėl būtent jis atidaro konfigūracijos ir teksto failus, nebent pasirinksite kitą per _Setup > Defaults > Editor_.

![Plain, redaguojanti Lua konfigūracijos failą su failų sąrašu šoninėje juostoje](images/guis-plain.webp)

Plain paleidžiate su `Super + Shift + N` arba kaip _Text Editor_ per Omarchy meniu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) yra nuosava Omarchy itin paprasta Markdown rašymo programa. Jokių saugyklų, jokių papildinių, tik jūs ir žodžiai.

Omawrite paleidžiate su `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) yra nemokama ir labai išplečiama užrašų programa, kuri saugojimui naudoja paprastus Markdown failus.

Obsidian yra nemokama visiems tikslams, įskaitant asmeninį, komercinį ir ne pelno naudojimą. Ji taip pat siūlo [komercinį sinchronizavimo priedą](https://obsidian.md/sync) su mobiliosiomis programomis iOS ir Android sistemose (žr. [kainodarą](https://obsidian.md/pricing)).

Obsidian paleidžiate su `Super + Shift + O`. Kad ji sektų jūsų Omarchy temą, programoje per _Appearance > Themes_ pasirinkite Omarchy temą.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) yra visavertis biuro programų paketas su teksto procesoriumi, skaičiuokle, pristatymais, piešimo programa ir dar daugiau. Jis suderinamas su Microsoft Office failais, todėl tai puikus būdas atidaryti tuos Word dokumentus.

LibreOffice paleidžiate per Omarchy meniu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) yra nuosava Omarchy pristatymų programa. Jūsų skaidrių rinkinys yra vienas Markdown failas su paveikslėliais ir vaizdo įrašais šalia jo: rašykite kiekvieną skaidrę po tiesiogine peržiūra, vilkite skaidres į tvarką, tada pristatykite visame ekrane arba eksportuokite į PDF ir PowerPoint. Ji net perima jūsų Omarchy temą.

![Hype, redaguojanti skaidrę, su skaidrių miniatiūromis kairėje ir skaidrės Markdown po peržiūra](images/guis-hype.webp)

Hype paleidžiate per Omarchy meniu (`Super + Space`). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

### Signed

[Signed](https://github.com/omacom/signed) yra nuosavas Omarchy būdas pasirašyti PDF ir juos užpildyti. Padėkite savo išsaugotą parašą, tekstą ir šiandienos datą bet kurioje puslapio vietoje, tada išsaugokite pasirašytą kopiją šalia originalo. Kaip tai padaryti, žr. [PDF pildymas](21-filling-out-pdfs.md).

![Signed su išnuomojimo sutartimi, užpildyta datomis ir parašu](images/guis-signed.webp)

Signed paleidžiate per Omarchy meniu (`Super + Space`) arba atidarote su ja PDF iš failų tvarkyklės.

## Paveikslėliai, vaizdo įrašai ir muzika

### Omaview

[Omaview](https://github.com/omacom/omaview) yra nuosava Omarchy paveikslėlių peržiūros programa ir medijos leistuvas: vienas langas jūsų nuotraukoms, vaizdo įrašams ir muzikai. Atidarykite nuotrauką ir rodyklių klavišai pereina per likusią jos aplanko dalį, `N` ir `P` tai daro su bet kuo, o `Ctrl + M` parodo visą aplanką kaip tinklelį. Ji taip pat rodo HEIC, AVIF ir JPEG XL nuotraukas ir tęsia nuo tos vietos, kurioje baigėte bet ką ilgo.

![Omaview, rodanti paveikslėlių aplanką kaip miniatiūrų tinklelį](images/guis-omaview.webp)

Paspauskite `F`, kad įjungtumėte visą ekraną, `E`, kad redaguotumėte paveikslėlį programoje Omasnap arba apkarpytumėte vaizdo įrašą programoje Omacut, `Ctrl + P`, kad atsispausdintumėte paveikslėlį, ir `Delete`, kad perkeltumėte failą į šiukšliadėžę (`Ctrl + Z` jį sugrąžina). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

Omaview paleidžiate kaip _Media Viewer_ per Omarchy meniu (`Super + Space`) arba tiesiog dukart spustelėkite paveikslėlį, vaizdo įrašą ar dainą failų tvarkyklėje.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) yra nuosavas Omarchy vaizdo įrašų karpytuvas. Kai jums tereikia nukirpti klipo pradžią ir pabaigą, tai geriau, nei paleidinėti visavertį vaizdo redaktorių.

Omacut paleidžiate per Omarchy meniu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) yra nuosavas Omarchy internetinės kameros įrašytuvas. Kartą pasirinkite kamerą ir mikrofoną, tada paspauskite `Space`, kad įrašytumėte, ir dar kartą, kad pristabdytumėte ir tęstumėte tą patį įrašą. Jis visada įrašo didžiausia jūsų kameros raiška, su tiesioginiu mikrofono lygio matuokliu, kad prieš pradėdami galėtumėte patikrinti lygius.

Sustabdykite įrašą ir jis iškart atsidarys integruotame redaktoriuje. Dukart spustelėkite klipą, kad jį padalytumėte, vilkite rankenėles, kad apkarpytumėte kiekvieną dalį, ir pašalinkite dalis, kurių nenorite. Tada išsaugokite jį kaip MP4. Jūsų originalus įrašas išsaugomas, kol jo neišmesite, todėl visada galite sugrįžti ir sukirpti jį kitaip.

Monologue paleidžiate per Omarchy meniu (`Super + Space`).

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

[LocalSend](https://localsend.org/) leidžia siųsti failus į kitus įrenginius tame pačiame tinkle, kuriuose veikia ši programa, kaip Apple AirDrop. Tačiau ji veikia įvairiose platformose, todėl galite siųsti failus į Windows, macOS, Android, iOS ir, žinoma, Linux bei iš jų.

Bendrinimo meniu galite atidaryti su `Super + Ctrl + S` arba per _Trigger > Share_ Omarchy meniu. Jis suteikia keturias parinktis:

- **Clipboard** siunčia viską, ką nukopijavote, kaip teksto failą. Puikiai tinka, kad nuorodą ar fragmentą nusiųstumėte į telefoną nesiųsdami sau el. laiško.
- **File** atidaro failų pasirinkimo langą, kuriame galite pasirinkti kelis iš karto.
- **Folder** siunčia visą katalogą.
- **Receive** atidaro pačią LocalSend, kad kitas įrenginys galėtų ką nors atsiųsti jums.

Tas pats veikia iš terminalo su `omarchy share clipboard`, `omarchy share file [path]` ir `omarchy share folder [path]`. Nenurodykite kelio ir gausite pasirinkimo langą.

Taip pat galite siųsti tiesiai iš failų tvarkyklės: dešiniuoju pelės mygtuku spustelėkite bet kurį pasirinkimą programoje Files ir bendrinkite jį su LocalSend.

Omarchy užkarda pagal numatytuosius nustatymus yra uždara, išskyrus LocalSend prievadą, todėl tai veikia iškart naujame diegime. Žr. [saugumas](49-security.md).

### Signal

[Signal](https://signal.org/) yra ištisinio šifravimo susirašinėjimo pradininkė ir puikus bendravimo pasirinkimas visiems, kurie verčiau nesinaudotų vienu iš didžiųjų technologijų konglomeratų.

Signal paleidžiate su `Super + Shift + G`. Ji nėra bazinio diegimo dalis, todėl pirmą kartą paspaudus tai, Omarchy pasiūlys ją įdiegti už jus (ji taip pat yra per _Install > Service_ Omarchy meniu).

## Pagalbinės programos ir žaidimai

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) yra nuosava Omarchy skaičiuoklė, kuri atsidaro slankiajame lange.

Omacalc paleidžiate su `Super + Shift + Q` (arba skaičiuoklės klavišu, jei jūsų klaviatūra tokį turi).

### Aether

[Aether](https://github.com/bjarneo/aether) yra temų kūrimo programa, kuri gali išgauti spalvas iš fono paveikslėlio ir paversti jas visaverte, darnia tema. Tai paprasčiausias būdas [susikurti savo temą](43-making-your-own-theme.md).

Aether paleidžiate per Omarchy meniu (`Super + Space`).

### Game Vibes

Game Vibes Omarchy meniu (`Super + Space`) yra vieta, kur gyvena maži Omarchy žaidimai. Kiekvienas yra vienas žiniatinklio puslapis, kuris seka jūsų temą:

![Game Vibes paleidyklė su pasirinktu Cards ir daugiau žaidimų dešinėje](images/guis-game-vibes.webp)

- **Checkmate** yra 3D šachmatų žaidimas prieš draugą arba integruotą priešininką.
- **Cards** yra Klondike solitaire.
- **Death Wish** yra pikselių tikslumo platforminis žaidimas iš dešimties kambarių, pilnų spyglių ir pjūklų.
- **Neon Swarm** yra arkadinis šaudyklės žaidimas.

Game Vibes atsidaro visame ekrane: `Super + F` padaro ją langu, o `Super + W` ją uždaro.

| Klavišas | Funkcija |
| --- | --- |
| Rodyklių klavišai ir `Return` | Pasirinkti žaidimą |
| `Esc` iš žaidimo pavadinimo ekrano arba `Q`, kai jis pristabdytas | Grįžti į sąrašą |
| `N` sąraše | Pradėti naują žaidimą su savo [agentu](32-ai.md) |
| `T` sąraše | Perjungti paleidyklės temą: Cracktro, Synthwave, Arcade arba Terminal |
| `V` žaidime | Atidaryti jį su agento pokalbiu šalia ir toliau dirbti prie jo tiesiogiai |

Žaidimai, kuriuos sukuriate su agentu, taip pat atsiranda čia: agentų skydelyje pasirinkite _Vibe Studios > Game_ ir apibūdinkite vieną, arba nurodykite žaidimą, jau esantį Game Vibes, kad toliau prie jo dirbtumėte. Agentas nukopijuoja jį į `~/Games/vibes`, kur jis yra jūsų ir galite jį keisti, ir atidaro jį, kai baigia. Tą kopiją galite pasidaryti patys su `omarchy games vibes copy <game>`.

Kito bendrinamas žaidimas įdiegiamas kaip tema: pasirinkite _Install > Gaming > Game Vibes_ ir įklijuokite jo git adresą arba paleiskite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ vėl jį pašalina, o _Update > Game Vibes Games_ atsisiunčia naujas versijas. Žaidimai naudoja three.js kopiją, pateikiamą su Omarchy, todėl jie veikia be ryšio.
