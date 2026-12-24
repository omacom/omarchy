# Darbalaukio programos

Tai yra grafinės programos, kurios pateikiamos su Omarchy, skirtos dalykams, kurių verčiau nedarytumėte terminale. Dauguma jų paleidžiamos iš Omarchy meniu (`Super + Space`, tada įveskite pavadinimą), o tos, kurias naudosite kasdien, turi savo spartųjį klavišą. Naršyklės turi [atskirą skyrių](18-browsers.md), kaip ir [žiniatinklio programos](19-web-apps.md) bei [terminalo programos](29-tuis.md).

## Failai ir diskai

### Files

Files (Folio) yra grafinė failų tvarkyklė. `Super + Shift + F` ją atidaro, o `Super + Shift + Alt + F` ją atidaro kataloge, kuriame šiuo metu yra jūsų terminalas, o tai sutaupo daug spustelėjimų. `Ctrl + L` leidžia įvesti kelią, o paspaudus `Space` ant bet kurio failo, jis peržiūrimas visu dydžiu jo neatidarant.

![Files, rodanti Pictures aplanką stulpeliais su pasirinkto vaizdo peržiūra ir informacija](images/guis-folio.webp)

Prijunkite USB atmintinę arba SD kortelę ir ji bus prijungta automatiškai, todėl tiesiog atsiras šoninėje juostoje. Jei reikia ko nors sudėtingesnio — formatuoti diską, patikrinti SMART būklę, kurti skaidinius — paleiskite _Disks_ iš Omarchy meniu (`Super + Space`). SMART yra paties disko būklės ataskaita.

Užšifruotas diskas, kai jį prijungiate, paprašo slaptažodžio. Kad jis atsirakintų pats:

1. Pridėkite prie jo raktinį failą su `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Raskite užšifruoto skaidinio UUID su `lsblk -dno UUID /dev/sdX1`.
3. Įdėkite raktinį failą į `~/.config/omarchy/drive-keys/<UUID>`, kad jį galėtumėte skaityti tik jūs (`chmod 600`).

Jei to raktinio failo trūksta arba jis atmetamas, kaip įprasta, jūsų paprašoma slaptažodžio.

Dukart spustelėjus taikomi protingi numatytieji nustatymai: paveikslėliai, vaizdo įrašai ir muzika atidaromi Omaview, PDF failai — Document Viewer, Markdown — Omawrite, o paprastas tekstas — jūsų redaktoriuje, Plain, nebent pasirinksite kitą skiltyje _Setup > Defaults > Editor_.

#### Kiti kompiuteriai, tinklo bendrinimai ir telefonai

Jūsų [Tailscale](36-networking.md#tailscale) tinkle esančios mašinos pačios atsiranda Files šoninėje juostoje ir atidaromos per SFTP. Tai lengviausias būdas pasiekti savo kompiuterius.

Norint prijungti Windows bendrinimą arba NAS, pirmiausia reikia vienos komandos terminale. Omarchy pateikiama su tuo, ko reikia jiems prijungti, bet Files tam neturi mygtuko:

```
gio mount smb://nas.local/photos
```

Jei bendrinimui jų reikia, ji paprašo naudotojo vardo ir slaptažodžio. Tada bendrinimas atsiranda kaip aplankas skiltyje `/run/user/$UID/gvfs/`, kurį galite atidaryti Files paspausdami `Ctrl + L` ir įvesdami tą kelią, bei prisegti su `Ctrl + P`, kad kitą kartą užtektų vieno spustelėjimo. NFS veikia taip pat su `nfs://server/path`. `gio mount -u smb://nas.local/photos` jį atjungia.

Android telefonas veikia taip pat per USB laidą. Nustatykite telefoną į _File transfer_, kai jis paklausia, kam skirtas laidas, tada paleiskite `gio mount -li`, kad pamatytumėte jo adresą (jis prasideda `mtp://`), prijunkite jį su `gio mount`, ir jo saugykla atsiras tame pačiame aplanke.

iPhone per laidą nepalaikomi. Vietoj to naudokite [LocalSend](#localsend), kuris veikia su bet kuriuo telefonu tame pačiame Wi-Fi tinkle ir kuriam laido visai nereikia.

#### Failo atidarymas kita programa

Norėdami atidaryti vieną failą kuo nors kitu, o ne numatytąja programa, dešiniuoju pelės mygtuku spustelėkite jį Files (arba paspauskite `Alt + Enter`) ir pasirinkite atidaryti jį kita programa.

Jūsų naršyklė, terminalas ir redaktorius pasirenkami skiltyje _Setup > Defaults_ Omarchy meniu, ir kiekviena programa laikosi to pasirinkimo.

Bet kokio kito tipo failui numatytąją programą pakeičiate iš terminalo. Tarkime, norite, kad PDF failai būtų atidaromi Chrome, o ne Document Viewer:

1. Paklauskite, kokio tipo tai failas: `xdg-mime query filetype ~/Documents/report.pdf` atsako `application/pdf`.
2. Raskite programos pavadinimą: `ls /usr/share/applications ~/.local/share/applications` išvardija kiekvieną programą kaip `.desktop` failą, o Chrome failas yra `google-chrome.desktop`.
3. Sujunkite abu: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parodo, kas nustatyta dabar.

### Disktree

Kai diskas prisipildo ir neturite supratimo, kas jį užima, paleiskite [Disktree](https://github.com/tobi/disktree) iš Omarchy meniu (`Super + Space`). Ji rodo grafinį jūsų namų katalogo medžio žemėlapį. Didesni blokai užima daugiau vietos; klaviatūra arba pele vaikščiokite po katalogus, pažymėkite, kas turi būti pašalinta, ir prieš ką nors šalindami peržiūrėkite savo pasirinkimus. Paleiskite `disktree --disk`, kad nuskaitytumėte visą diską.

## Rašymas ir biuras

### Plain

[Plain](https://github.com/omacom/plain) yra pačios Omarchy visiškai paprastas teksto redaktorius konfigūracijos failams, su įprastais klavišais, tokiais kaip `Ctrl + S`, `Ctrl + Z` ir `Ctrl + F`. Tai yra numatytasis redaktorius naujuose diegimuose, todėl būtent jis atidaro konfigūracijos ir teksto failus, nebent pasirinksite kitą skiltyje _Setup > Defaults > Editor_.

![Plain redaguoja Lua konfigūracijos failą su failų sąrašu šoninėje juostoje](images/guis-plain.webp)

Plain paleidžiate su `Super + Shift + N` arba kaip _Text Editor_ per Omarchy meniu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) yra pačios Omarchy visiškai paprasta Markdown rašymo programa. Jokių saugyklų, jokių papildinių, tik jūs ir žodžiai.

Omawrite paleidžiate su `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) yra nemokama ir labai išplečiama užrašų programa, kuri saugojimui naudoja paprastus Markdown failus.

Obsidian nemokama visiems tikslams, įskaitant asmeninį, komercinį ir nepelno naudojimą. Ji taip pat siūlo [komercinį sinchronizavimo priedą](https://obsidian.md/sync) su mobiliosiomis programomis iOS ir Android (žr. [kainodara](https://obsidian.md/pricing)).

Obsidian paleidžiate su `Super + Shift + O`. Kad ji sektų jūsų Omarchy temą, programoje per _Appearance > Themes_ pasirinkite Omarchy temą.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) yra pilnas biuro paketas su teksto rengykle, skaičiuokle, pristatymais, piešimo programa ir dar daugiau. Ji suderinama su Microsoft Office failais, todėl tai puikus būdas atidaryti tuos Word dokumentus.

LibreOffice paleidžiate per Omarchy meniu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) yra pačios Omarchy pristatymų programa. Jūsų skaidrių rinkinys yra vienas Markdown failas, o jo vaizdai ir vaizdo įrašai yra šalia jo: rašykite kiekvieną skaidrę po tiesiogine peržiūra, vilkite skaidres į tvarką, tada pristatykite per visą ekraną arba eksportuokite į PDF ir PowerPoint. Ji net perima jūsų Omarchy temą.

![Hype redaguoja skaidrę, su skaidrių miniatiūromis kairėje ir skaidrės Markdown po peržiūra](images/guis-hype.webp)

Hype paleidžiate per Omarchy meniu (`Super + Space`). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

### Signed

[Signed](https://github.com/omacom/signed) yra pačios Omarchy būdas pasirašyti PDF failus ir juos užpildyti. Įdėkite savo išsaugotą parašą, tekstą ir šiandienos datą bet kurioje puslapio vietoje, tada išsaugokite pasirašytą kopiją šalia originalo. Kaip tai padaryti, žr. [PDF užpildymas](21-filling-out-pdfs.md).

![Signed su nuomos sutartimi, užpildyta datomis ir parašu](images/guis-signed.webp)

Signed paleidžiate per Omarchy meniu (`Super + Space`) arba atidarote su ja PDF iš failų tvarkyklės.

## Paveikslėliai, vaizdo įrašai ir muzika

### Omaview

[Omaview](https://github.com/omacom/omaview) yra pačios Omarchy paveikslėlių peržiūros programa ir medijos grotuvas: vienas langas jūsų nuotraukoms, vaizdo įrašams ir muzikai. Atidarykite nuotrauką ir rodyklių klavišai žingsnis po žingsnio peržiūrės likusią jos aplanko dalį, `N` ir `P` tai daro bet kam, o `Ctrl + M` rodo visą aplanką kaip tinklelį. Ji taip pat rodo HEIC, AVIF ir JPEG XL nuotraukas ir tęsia nuo tos vietos, kurioje sustojote bet kokiame ilgame įraše.

![Omaview rodo paveikslėlių aplanką kaip miniatiūrų tinklelį](images/guis-omaview.webp)

Paspauskite `F`, kad būtų per visą ekraną, `E`, kad redaguotumėte paveikslėlį Omasnap arba apkarpytumėte vaizdo įrašą Omacut, `Ctrl + P`, kad atsispausdintumėte paveikslėlį, ir `Delete`, kad perkeltumėte failą į šiukšliadėžę (`Ctrl + Z` jį sugrąžina). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

Omaview paleidžiate kaip _Media Viewer_ per Omarchy meniu (`Super + Space`) arba tiesiog dukart spustelėkite paveikslėlį, vaizdo įrašą ar dainą failų tvarkyklėje.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) yra pačios Omarchy vaizdo įrašų karpyklė. Kai jums tereikia nukirpti klipo pradžią ir pabaigą, ji pranoksta viso vaizdo redaktoriaus paleidimą.

Omacut paleidžiate per Omarchy meniu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) yra pačios Omarchy internetinės kameros įrašymo programa. Kartą pasirinkite kamerą ir mikrofoną, tada paspauskite `Space`, kad įrašytumėte, ir dar kartą, kad pristabdytumėte ir tęstumėte tą patį įrašą. Ji visada įrašo aukščiausia jūsų kameros raiška, su tiesioginiu mikrofono matuokliu, kad prieš pradėdami galėtumėte patikrinti lygius.

Sustabdykite įrašą ir jis iškart atsidarys integruotame redaktoriuje. Dukart spustelėkite klipą, kad jį padalytumėte, vilkite rankenėles, kad apkarpytumėte kiekvieną dalį, ir pašalinkite dalis, kurių nenorite. Tada išsaugokite jį kaip MP4. Jūsų originalus įrašas saugomas, kol jo neatsisakysite, todėl visada galėsite grįžti ir supjaustyti jį kitaip.

Monologue paleidžiate per Omarchy meniu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) jūsų pačių mašinoje su Omarchy [vietiniais modeliais](32-ai.md#local-models) kuria paveikslėlius, vaizdo klipus ir dainas. Aprašykite paveikslėlį ir stebėkite, kaip jis atsiranda, tada keiskite jį pasakydami, kas turėtų pasikeisti.

![Fantasi rodo sugeneruotą vaizdą su ankstesniais rezultatais šone](images/guis-fantasi.webp)

Fantasi paleidžiate per Omarchy meniu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) groja nesibaigiančią jūsų pasirinktą žanro muziką, jūsų pačių mašinoje sukurtą vietinio muzikos modelio.

![Flowtunes groja lo-fi melodiją su bangos forma ir atkūrimo valdikliais](images/guis-flowtunes.webp)

Flowtunes paleidžiate per Omarchy meniu (`Super + Space`).

## Bendrinimas ir susirašinėjimas

### LocalSend

[LocalSend](https://localsend.org/) leidžia siųsti failus į kitus įrenginius tame pačiame tinkle, kuriuose veikia programa, kaip Apple AirDrop. Tačiau ji yra daugiaplatformė, todėl galite siųsti failus į Windows, macOS, Android, iOS ir, žinoma, Linux bei iš jų.

Share meniu galite atidaryti su `Super + Ctrl + S` arba skiltyje _Trigger > Share_ Omarchy meniu. Jis suteikia keturias parinktis:

- **Clipboard** siunčia viską, ką nukopijavote, kaip tekstinį failą. Puikiai tinka nuorodai ar fragmentui perkelti į telefoną nesiunčiant sau el. laiško.
- **File** atidaro failų rinkiklį, kuriame galite pasirinkti kelis iš karto.
- **Folder** siunčia visą katalogą.
- **Receive** atidaro tikrąją LocalSend, kad kitas įrenginys galėtų ką nors jums atsiųsti.

Tas pats veikia iš terminalo su `omarchy share clipboard`, `omarchy share file [path]` ir `omarchy share folder [path]`. Nenurodykite kelio ir gausite rinkiklį.

Taip pat galite siųsti tiesiai iš failų tvarkyklės: dešiniuoju pelės mygtuku spustelėkite bet kokį pasirinkimą Files ir bendrinkite jį su LocalSend.

Omarchy ugniasienė pagal numatytuosius nustatymus uždaryta, išskyrus LocalSend prievadą, todėl tai veikia iškart naujame diegime. Žr. [saugumas](49-security.md).

### Signal

[Signal](https://signal.org/) yra visiško šifravimo susirašinėjimo pradininkė ir puikus bendravimo variantas visiems, kurie pageidauja nesinaudoti vienu iš didžiųjų technologijų konglomeratų.

Signal paleidžiate su `Super + Shift + G`. Ji nėra bazinio diegimo dalis, todėl pirmą kartą paspaudus, Omarchy pasiūlys ją jums įdiegti (ji taip pat yra skiltyje _Install > Service_ Omarchy meniu).

## Pagalbinės programos ir žaidimai

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) yra pačios Omarchy skaičiuotuvas, kuris atsidaro slankiajame lange.

Omacalc paleidžiate su `Super + Shift + Q` (arba skaičiuotuvo klavišu, jei jūsų klaviatūra tokį turi).

### Aether

[Aether](https://github.com/bjarneo/aether) yra temų programa, kuri gali išgauti spalvas iš fono vaizdo ir paversti jas pilna, vientisa tema. Tai lengviausias būdas [sukurti savo temą](43-making-your-own-theme.md).

Aether paleidžiate per Omarchy meniu (`Super + Space`).

### Game Vibes

Game Vibes, Omarchy meniu (`Super + Space`), yra vieta, kurioje gyvena maži Omarchy žaidimai. Kiekvienas yra vienas tinklalapis, kuris seka jūsų temą:

![Game Vibes paleidimo programa su pasirinktu Cards ir daugiau žaidimų dešinėje](images/guis-game-vibes.webp)

- **Checkmate** yra 3D šachmatų žaidimas prieš draugą arba integruotą varžovą.
- **Cards** yra Klondike solitaire.
- **Death Wish** yra pikselių tikslumo platforminis žaidimas iš dešimties kambarių, pilnas spyglių ir pjūklų.
- **Neon Swarm** yra arkadinis šaudyklės žaidimas.

Game Vibes atsidaro per visą ekraną: `Super + F` padaro ją langu, o `Super + W` ją uždaro.

| Klavišas | Funkcija |
| --- | --- |
| Rodyklės ir `Return` | Pasirinkti žaidimą |
| `Esc` iš žaidimo pavadinimo ekrano arba `Q`, kai jis pristabdytas | Grįžti į sąrašą |
| `N` sąraše | Pradėti naują žaidimą su savo [agentu](32-ai.md) |
| `T` sąraše | Perjungti paleidimo programos temą: Cracktro, Synthwave, Arcade arba Terminal |
| `V` žaidime | Atidaryti jį su agento pokalbiu šalia ir toliau su juo dirbti tiesiogiai |

Žaidimai, kuriuos sukuriate su agentu, taip pat atsiranda čia: agentų skydelyje pasirinkite _Make something cool > Game_ ir aprašykite žaidimą, arba įvardykite žaidimą, jau esantį Game Vibes, kad toliau su juo dirbtumėte. Agentas nukopijuoja jį į `~/Games/vibes`, kur jis yra jūsų ir galite jį keisti, ir atidaro jį, kai baigia. Tą kopiją galite pasidaryti patys su `omarchy games vibes copy <game>`.

Žaidimas, kuriuo dalijasi kas nors kitas, įdiegiamas kaip tema: pasirinkite _Install > Gaming > Game Vibes_ ir įklijuokite jo git adresą, arba paleiskite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ vėl jį pašalina, o _Update > Game Vibes Games_ atsisiunčia naujas versijas. Žaidimai naudoja three.js kopiją, kuri pateikiama su Omarchy, todėl jie veikia be ryšio.
