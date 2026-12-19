# Darbalaukio programos

Tai grafinės programos, kurios pateikiamos kartu su Omarchy, skirtos dalykams, kurių nenorite daryti terminale. Dauguma jų paleidžiamos iš Omarchy meniu (`Super + Space`, tada įveskite pavadinimą), o tos, kurias naudosite kasdien, turi savo spartųjį klavišą. Naršyklės turi [savo skyrių](18-browsers.md), kaip ir [žiniatinklio programos](19-web-apps.md) bei [terminalo programos](29-tuis.md).

## Failai ir diskai

### Files

Files (Folio) yra grafinė failų tvarkyklė. `Super + Shift + F` ją atidaro, o `Super + Shift + Alt + F` atidaro ją kataloge, kuriame šiuo metu yra jūsų terminalas, todėl sutaupoma daug spustelėjimų. `Ctrl + L` leidžia įvesti kelią, o paspaudus `Space` ant bet kurio failo, jis parodomas visu dydžiu jo neatidarant.

![Files, rodanti aplanką Pictures stulpeliais su pasirinkto paveikslėlio peržiūra ir informacija](images/guis-folio.webp)

Prijunkite USB atmintinę arba SD kortelę ir ji bus prijungta automatiškai, todėl tiesiog atsiras šoninėje juostoje. Jei reikia ko nors sudėtingesnio — formatuoti diską, patikrinti SMART būklę, kurti skaidinius — paleiskite _Disks_ iš Omarchy meniu (`Super + Space`). SMART yra paties disko būklės ataskaita.

Užšifruotas diskas, kai jį prijungiate, paprašo slaptažodžio. Kad diskas atsirakintų pats:

1. Pridėkite prie jo raktų failą naudodami `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Raskite užšifruoto skaidinio UUID naudodami `lsblk -dno UUID /dev/sdX1`.
3. Padėkite raktų failą į `~/.config/omarchy/drive-keys/<UUID>`, kad jį galėtumėte skaityti tik jūs (`chmod 600`).

Jei to raktų failo nėra arba jis atmetamas, jūsų, kaip įprasta, paprašoma slaptažodžio.

Dukart spustelėjus taikomos protingos numatytosios nuostatos: paveikslėliai, vaizdo įrašai ir muzika atidaromi programoje Omaview, PDF failai — Document Viewer, Markdown — Omawrite, o paprastas tekstas — jūsų redaktoriuje, Plain, nebent skiltyje _Setup > Defaults > Editor_ pasirinksite kitą.

#### Kiti kompiuteriai, tinklo bendrinami aplankai ir telefonai

Jūsų [Tailscale](36-networking.md#tailscale) tinkle esantys įrenginiai patys atsiranda Files šoninėje juostoje ir atidaromi per SFTP. Tai lengviausias būdas pasiekti savo kompiuterius.

Windows bendrinamam aplankui arba NAS pirmiausia reikia vienos komandos terminale. Omarchy pateikiama su viskuo, ko reikia jiems prijungti, bet Files tam neturi mygtuko:

```
gio mount smb://nas.local/photos
```

Jei bendrinamas aplankas jų reikalauja, jis paprašys vartotojo vardo ir slaptažodžio. Tada bendrinamas aplankas atsiranda kaip aplankas kataloge `/run/user/$UID/gvfs/`, kurį galite atidaryti programoje Files paspaudę `Ctrl + L` ir įvedę tą kelią, o su `Ctrl + P` jį prisegti, kad kitą kartą užtektų vieno spustelėjimo. NFS veikia taip pat su `nfs://server/path`. Komanda `gio mount -u smb://nas.local/photos` jį atjungia.

Android telefonas taip pat veikia per USB kabelį. Kai telefonas paklaus, kam skirtas kabelis, nustatykite jį į _File transfer_, tada paleiskite `gio mount -li`, kad pamatytumėte jo adresą (jis prasideda `mtp://`), prijunkite jį su `gio mount` ir jo atmintinė atsiras tame pačiame aplanke.

iPhone telefonai per kabelį nepalaikomi. Vietoj to naudokite [LocalSend](#localsend), kuri veikia su bet kuriuo telefonu tame pačiame Wi-Fi tinkle ir kuriai kabelio visai nereikia.

#### Failo atidarymas kitoje programoje

Norėdami atidaryti vieną failą ne numatytojoje, o kitoje programoje, dešiniuoju pelės mygtuku spustelėkite jį programoje Files (arba paspauskite `Alt + Enter`) ir pasirinkite atidaryti jį su kita programa.

Jūsų naršyklė, terminalas ir redaktorius pasirenkami Omarchy meniu skiltyje _Setup > Defaults_, ir kiekviena programa laikosi šio pasirinkimo.

Bet kokio kito tipo failui numatytąją programą pakeisite iš terminalo. Tarkime, norite, kad PDF failai atsidarytų Chrome, o ne Document Viewer:

1. Paklauskite, kokio tipo tai failas: `xdg-mime query filetype ~/Documents/report.pdf` atsako `application/pdf`.
2. Raskite programos pavadinimą: `ls /usr/share/applications ~/.local/share/applications` išvardija kiekvieną programą kaip `.desktop` failą, o Chrome yra `google-chrome.desktop`.
3. Sujunkite abu: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parodo, kas nustatyta dabar.

### Disktree

Kai diskas prisipildo ir neturite supratimo, kas jį ėda, paleiskite [Disktree](https://github.com/tobi/disktree) iš Omarchy meniu (`Super + Space`). Ji parodo grafinį jūsų namų katalogo medžio žemėlapį. Didesni blokai užima daugiau vietos; vaikščiokite po katalogus klaviatūra arba pele, pažymėkite, ką reikia išmesti, ir peržiūrėkite savo pasirinkimus prieš ką nors pašalindami. Paleiskite `disktree --disk`, kad nuskaitytumėte visą diską.

## Rašymas ir biuras

### Plain

[Plain](https://github.com/omacom/plain) yra pačios Omarchy sukurtas mirtinai paprastas teksto redaktorius konfigūracijos failams, su įprastais klavišais, tokiais kaip `Ctrl + S`, `Ctrl + Z` ir `Ctrl + F`. Tai numatytasis redaktorius naujuose diegimuose, todėl būtent jis atidaro konfigūracijos ir teksto failus, nebent skiltyje _Setup > Defaults > Editor_ pasirinksite kitą.

![Plain, redaguojanti Lua konfigūracijos failą su failų sąrašu šoninėje juostoje](images/guis-plain.webp)

Plain paleidžiate su `Super + Shift + N` arba kaip _Text Editor_ per Omarchy meniu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) yra pačios Omarchy sukurta mirtinai paprasta Markdown rašymo programa. Jokių saugyklų, jokių papildinių, tik jūs ir žodžiai.

Omawrite paleidžiate su `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) yra nemokama ir labai išplečiama užrašų programa, kuri saugojimui naudoja paprastus Markdown failus.

Obsidian nemokama visiems tikslams, įskaitant asmeninį, komercinį ir ne pelno siekiantį naudojimą. Ji taip pat siūlo [komercinį sinchronizavimo papildinį](https://obsidian.md/sync) su mobiliosiomis programėlėmis iOS ir Android (žr. [kainodarą](https://obsidian.md/pricing)).

Obsidian paleidžiate su `Super + Shift + O`. Kad ji sektų jūsų Omarchy temą, programoje per _Appearance > Themes_ pasirinkite Omarchy temą.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) yra pilnas biuro programų paketas su teksto procesoriumi, skaičiuokle, pristatymais, piešimo programa ir dar daugiau. Jis suderinamas su Microsoft Office failais, todėl tai puikus būdas atidaryti tuos Word dokumentus.

LibreOffice paleidžiate per Omarchy meniu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) yra pačios Omarchy sukurta pristatymų programa. Jūsų pristatymas yra vienas Markdown failas, o jo paveikslėliai ir vaizdo įrašai yra šalia jo: rašykite kiekvieną skaidrę po tiesiogine peržiūra, vilkite skaidres į norimą tvarką, tada pristatykite visame ekrane arba eksportuokite į PDF ir PowerPoint. Ji net perima jūsų Omarchy temą.

![Hype, redaguojanti skaidrę, su skaidrių miniatiūromis kairėje ir skaidrės Markdown po peržiūra](images/guis-hype.webp)

Hype paleidžiate per Omarchy meniu (`Super + Space`). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

### Signed

[Signed](https://github.com/omacom/signed) yra pačios Omarchy sukurtas būdas pasirašyti PDF failus ir juos užpildyti. Padėkite savo išsaugotą parašą, tekstą ir šiandienos datą bet kurioje puslapio vietoje, tada išsaugokite pasirašytą kopiją šalia originalo. Kaip tai padaryti, žr. [PDF užpildymas](21-filling-out-pdfs.md).

![Signed su nuomos sutartimi, užpildyta datomis ir parašu](images/guis-signed.webp)

Signed paleidžiate per Omarchy meniu (`Super + Space`) arba atidarote PDF su ja iš failų tvarkyklės.

## Paveikslėliai, vaizdo įrašai ir muzika

### Omaview

[Omaview](https://github.com/omacom/omaview) yra pačios Omarchy sukurta paveikslėlių peržiūros programa ir medijos grotuvas: vienas langas jūsų nuotraukoms, vaizdo įrašams ir muzikai. Atidarykite nuotrauką ir rodyklių klavišai žingsniuos per likusią jos aplanko dalį, `N` ir `P` tai daro su bet kuo, o `Ctrl + M` parodo visą aplanką kaip tinklelį. Ji taip pat rodo HEIC, AVIF ir JPEG XL nuotraukas ir tęsia nuo tos vietos, kurioje baigėte bet ką ilgo.

![Omaview, rodanti paveikslėlių aplanką kaip miniatiūrų tinklelį](images/guis-omaview.webp)

Paspauskite `F`, kad būtų visas ekranas, `E`, kad redaguotumėte paveikslėlį programoje Omasnap arba apkarpytumėte vaizdo įrašą programoje Omacut, `Ctrl + P`, kad atspausdintumėte paveikslėlį, ir `Delete`, kad perkeltumėte failą į šiukšliadėžę (`Ctrl + Z` jį grąžina). Paspauskite `?` joje, kad pamatytumėte kiekvieną spartųjį klavišą.

Omaview paleidžiate kaip _Media Viewer_ per Omarchy meniu (`Super + Space`) arba tiesiog dukart spustelėkite paveikslėlį, vaizdo įrašą ar dainą failų tvarkyklėje.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) yra pačios Omarchy sukurta vaizdo įrašų karpyklė. Kai jums tereikia nukirpti klipo pradžią ir pabaigą, ji pranašesnė už pilno vaizdo redaktoriaus paleidimą.

Omacut paleidžiate per Omarchy meniu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) yra pačios Omarchy sukurta internetinės kameros įrašymo programa. Vieną kartą pasirinkite kamerą ir mikrofoną, tada paspauskite `Space`, kad įrašytumėte, ir dar kartą, kad pristabdytumėte ir tęstumėte tą patį įrašą. Ji visada įrašo aukščiausia jūsų kameros raiška, su tiesioginiu mikrofono lygio matuokliu, kad prieš pradėdami galėtumėte patikrinti lygius.

Sustabdykite įrašą ir jis iškart atsidarys įmontuotame redaktoriuje. Dukart spustelėkite klipą, kad jį padalintumėte, vilkite rankenėles, kad apkarpytumėte kiekvieną dalį, ir pašalinkite dalis, kurių nenorite. Tada išsaugokite jį kaip MP4. Jūsų originalus įrašas saugomas tol, kol jį išmesite, todėl visada galite sugrįžti ir sukirpti jį kitaip.

Monologue paleidžiate per Omarchy meniu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) kuria paveikslėlius, vaizdo klipus ir dainas jūsų pačių įrenginyje su Omarchy [vietiniais modeliais](32-ai.md#local-models). Apibūdinkite paveikslėlį ir stebėkite, kaip jis atsiranda, tada keiskite jį pasakydami, kas turėtų pasikeisti.

![Fantasi, rodanti sugeneruotą paveikslėlį su ankstesniais rezultatais šone](images/guis-fantasi.webp)

Fantasi paleidžiate per Omarchy meniu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) groja begalinę jūsų pasirinkto žanro muziką, sukurtą jūsų pačių įrenginyje vietinio muzikos modelio.

![Flowtunes, grojanti lo-fi kūrinį su bangos forma ir atkūrimo valdikliais](images/guis-flowtunes.webp)

Flowtunes paleidžiate per Omarchy meniu (`Super + Space`).

## Bendrinimas ir susirašinėjimas

### LocalSend

[LocalSend](https://localsend.org/) leidžia siųsti failus į kitus įrenginius tame pačiame tinkle, kuriuose veikia ši programa, kaip Apple AirDrop. Tačiau ji yra daugiaplatformė, todėl galite siųsti failus į Windows, macOS, Android, iOS ir, žinoma, Linux bei iš jų.

Bendrinimo meniu galite atidaryti su `Super + Ctrl + S` arba Omarchy meniu skiltyje _Trigger > Share_. Jis siūlo keturias parinktis:

- **Clipboard** siunčia viską, ką nukopijavote, kaip teksto failą. Puikiai tinka nuorodai ar fragmentui perkelti į telefoną nesiunčiant sau el. laiško.
- **File** atidaro failų parinkiklį, kuriame galite pasirinkti kelis iš karto.
- **Folder** siunčia visą katalogą.
- **Receive** atidaro pačią LocalSend, kad kitas įrenginys galėtų jums ką nors atsiųsti.

Tas pats veikia iš terminalo su `omarchy share clipboard`, `omarchy share file [path]` ir `omarchy share folder [path]`. Praleiskite kelią ir gausite parinkiklį.

Taip pat galite siųsti tiesiai iš failų tvarkyklės: dešiniuoju pelės mygtuku spustelėkite bet kokį pasirinkimą programoje Files ir bendrinkite jį su LocalSend.

Omarchy užkarda pagal numatytuosius nustatymus uždaryta, išskyrus LocalSend prievadą, todėl tai veikia iškart naujame diegime. Žr. [saugumą](49-security.md).

### Signal

[Signal](https://signal.org/) yra ištisinio šifravimo susirašinėjimo pradininkė ir puikus bendravimo pasirinkimas visiems, kurie pageidauja nesinaudoti vienu iš didžiųjų technologijų konglomeratų.

Signal paleidžiate su `Super + Shift + G`. Ji nėra bazinio diegimo dalis, todėl pirmą kartą paspaudus tai, Omarchy pasiūlys ją jums įdiegti (ji taip pat yra Omarchy meniu skiltyje _Install > Service_). 

## Pagalbinės programos ir žaidimai

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) yra pačios Omarchy sukurtas skaičiuotuvas, kuris atsidaro slankiajame lange.

Omacalc paleidžiate su `Super + Shift + Q` (arba skaičiuotuvo klavišu, jei jūsų klaviatūra jį turi).

### Aether

[Aether](https://github.com/bjarneo/aether) yra temų kūrimo programa, kuri gali išgauti spalvas iš fono paveikslėlio ir paversti jas pilna, darna tema. Tai lengviausias būdas [susikurti savo temą](43-making-your-own-theme.md).

Aether paleidžiate per Omarchy meniu (`Super + Space`).

### Game Vibes

Game Vibes, Omarchy meniu (`Super + Space`), yra vieta, kurioje gyvena maži Omarchy žaidimai. Kiekvienas yra vienas žiniatinklio puslapis, kuris seka jūsų temą:

![Game Vibes paleidimo programa su pasirinktu Cards ir daugiau žaidimų dešinėje](images/guis-game-vibes.webp)

- **Checkmate** yra 3D šachmatų žaidimas prieš draugą arba įmontuotą priešininką.
- **Cards** yra Klondike pasjansas.
- **Death Wish** yra pikselių tikslumo platforminis žaidimas iš dešimties kambarių, pilnas spyglių ir pjūklų.
- **Neon Swarm** yra arkadinė šaudyklė.

Game Vibes atsidaro visame ekrane: `Super + F` paverčia ją langu, o `Super + W` ją uždaro.

| Klavišas | Funkcija |
| --- | --- |
| Rodyklės ir `Return` | Pasirinkti žaidimą |
| `Esc` iš žaidimo titulinio ekrano arba `Q`, kai jis pristabdytas | Grįžti į sąrašą |
| `N` sąraše | Pradėti naują žaidimą su savo [agentu](32-ai.md) |
| `V` ant žaidimo | Atidaryti jį su agento pokalbiu šalia ir toliau dirbti su juo tiesiogiai |

Žaidimai, kuriuos sukuriate su agentu, taip pat atsiranda čia: agentų skydelyje pasirinkite _Make something cool > Game_ ir apibūdinkite vieną arba įvardykite žaidimą, jau esantį Game Vibes, kad toliau su juo dirbtumėte. Agentas nukopijuoja jį į `~/Games/vibes`, kur jis yra jūsų ir galite jį keisti, ir atidaro jį, kai baigia. Tą kopiją galite pasidaryti patys su `omarchy games vibes copy <game>`.

Žaidimas, kuriuo pasidalija kas nors kitas, įdiegiamas kaip tema: pasirinkite _Install > Gaming > Game Vibes_ ir įklijuokite jo git adresą arba paleiskite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ vėl jį pašalina, o _Update > Game Vibes Games_ atsisiunčia naujas versijas. Žaidimai naudoja three.js kopiją, pateikiamą su Omarchy, todėl jie veikia be ryšio.
