# GUIs

## Files

Files (Folio) yra grafinė failų tvarkyklė. `Super + Shift + F` ją atidaro, o `Super + Shift + Alt + F` atidaro ją kataloge, kuriame šiuo metu yra jūsų terminalas, ir tai sutaupo daug spustelėjimų. `Ctrl + L` leidžia įvesti kelią, o paspaudus `Space` ant bet kurio failo, jis peržiūrimas visu dydžiu jo neatidarant.

Prijunkite USB atmintinę ar SD kortelę ir ji bus prijungta automatiškai, todėl tiesiog atsiras šoninėje juostoje. Jei reikia ko nors sudėtingesnio — suformatuoti diską, patikrinti SMART būklę, sukurti skaidinius — paleiskite _Disks_ iš programų paleidyklės (`Super + Space`).

Užšifruotas diskas jį prijungus paprašo slaptažodžio. Kad diskas atsirakintų pats, pridėkite prie jo raktinį failą naudodami `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ir padėkite tą raktinį failą į `~/.config/omarchy/drive-keys/<UUID>`, pavadintą pagal UUID, kurį užšifruotam skaidiniui išspausdina `lsblk -dno UUID /dev/sdX1`, ir pasiekiamą tik jums (`chmod 600`). Jei to raktinio failo nėra arba jis atmetamas, jūsų kaip įprastai paprašys slaptažodžio.

Dukart spustelėjus taikomos protingos numatytosios parinktys: paveikslėliai, vaizdo įrašai ir muzika atidaromi programoje Omaview, PDF — programoje Document Viewer, Markdown — programoje Omawrite, o paprastas tekstas — jūsų redaktoriuje, Plain, nebent skiltyje _Setup > Defaults > Editor_ pasirinksite kitą.

## Disktree

Kai diskas prisipildo ir neturite jokio supratimo, kas jį ryja, paleiskite [Disktree](https://github.com/tobi/disktree) iš programų paleidyklės (`Super + Space`). Ji rodo grafinį jūsų namų katalogo medžio žemėlapį. Didesni blokai užima daugiau vietos; klaviatūra ar pele eikite į katalogus, pažymėkite, ką reikia pašalinti, ir prieš ką nors pašalindami peržiūrėkite savo pasirinkimus. Norėdami nuskaityti visą diską, paleiskite `disktree --disk`.

## Obsidian

[Obsidian](https://obsidian.md/) yra nemokama ir labai išplečiama užrašų programa, saugojimui naudojanti paprastus Markdown failus.

Obsidian yra nemokama visais tikslais, įskaitant asmeninį, komercinį ir ne pelno naudojimą.

Obsidian taip pat siūlo [komercinį sinchronizavimo priedą](https://obsidian.md/sync) su mobiliosiomis programėlėmis, skirtomis iOS ir Android. (https://obsidian.md/pricing).

Obsidian paleidžiate paspaudę `Super + Shift + O`. Norėdami naudoti temų sinchronizavimą, nustatymuose turite pasirinkti temą `Omarchy`.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) yra pačios Omarchy sukurta itin paprasta Markdown rašymo programa. Jokių saugyklų, jokių papildinių, tik jūs ir žodžiai.

Omawrite paleidžiate paspaudę `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) yra pačios Omarchy sukurta itin paprasta teksto rengyklė konfigūracijos failams, su įprastais klavišais, tokiais kaip `Ctrl + S`, `Ctrl + Z` ir `Ctrl + F`. Naujuose diegimuose tai yra numatytoji rengyklė, todėl būtent ji atidaro konfigūracijos ir teksto failus, nebent skiltyje _Setup > Defaults > Editor_ pasirinksite kitą.

Plain paleidžiate paspaudę `Super + Shift + N` arba kaip _Text Editor_ per programų paleidyklę (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) kuria paveikslėlius, vaizdo klipus ir dainas jūsų pačių kompiuteryje naudodama Omarchy [vietinius modelius](17-ai.md#local-models). Aprašykite paveikslėlį ir stebėkite, kaip jis atsiranda, tada keiskite jį pasakydami, kas turėtų pasikeisti.

Fantasi paleidžiate per programų paleidyklę (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) groja nesibaigiančią jūsų pasirinkto žanro muziką, sukurtą jūsų pačių kompiuteryje vietinio muzikos modelio.

Flowtunes paleidžiate per programų paleidyklę (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) yra paprastas vaizdų redagavimo įrankis, puikiai tinkantis apkarpyti, keisti dydį ir atlikti kitus paprastus veiksmus. Tik nesitikėkite Photoshop alternatyvos. Bet ji vis tiek turi Magic Wand ir sluoksnius!

Pinta paleidžiate per programų paleidyklę (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) yra temų kūrimo programa, galinti išgauti spalvas iš fono paveikslėlio ir paversti jas visaverte, darnia tema. Tai lengviausias būdas [sukurti savo temą](43-making-your-own-theme.md).

Aether paleidžiate per programų paleidyklę (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) leidžia siųsti failus į kitus tame pačiame tinkle veikiančius įrenginius su šia programa, panašiai kaip Apple AirDrop. Tačiau ji veikia įvairiose platformose, todėl galite siųsti failus į Windows, macOS, Android, iOS ir, žinoma, Linux bei iš jų.

Share meniu galite atidaryti paspaudę `Super + Ctrl + S` arba Omarchy meniu pasirinkę _Trigger > Share_. Jis siūlo keturias parinktis:

- **Clipboard** siunčia viską, ką nukopijavote, kaip teksto failą. Puikiai tinka norint perkelti nuorodą ar fragmentą į telefoną nesiunčiant sau el. laiško.
- **File** atidaro failų parinkiklį, kuriame galite pasirinkti kelis failus vienu metu.
- **Folder** siunčia visą katalogą.
- **Receive** atidaro pačią LocalSend, kad kitas įrenginys galėtų ką nors atsiųsti jums.

Tą patį galite padaryti iš terminalo naudodami `omarchy share clipboard`, `omarchy share file [path]` ir `omarchy share folder [path]`. Nenurodykite kelio ir gausite parinkiklį.

Siųsti galite ir tiesiai iš failų tvarkyklės: dešiniuoju pelės mygtuku spustelėkite bet kurį pasirinkimą programoje Files ir bendrinkite jį su LocalSend.

Omarchy užkarda pagal numatytuosius nustatymus yra uždara, išskyrus LocalSend prievadą, todėl naujame diegime tai veikia iš karto. Žr. [saugumą](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) yra visavertis biuro programų paketas su tekstų procesoriumi, skaičiuokle, pristatymais, piešimo programa ir dar daugiau. Jis suderinamas su Microsoft Office failais, todėl tai puikus būdas atidaryti tuos Word dokumentus.

LibreOffice paleidžiate per programų paleidyklę (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) yra pačios Omarchy sukurta itin paprasta pristatymų programa. Jūsų pristatymas yra vienas Markdown failas, o jo paveikslėliai ir vaizdo įrašai yra šalia jo: rašykite kiekvieną skaidrę po tiesiogine peržiūra, vilkite skaidres į norimą tvarką, tada pristatykite visame ekrane arba eksportuokite į PDF ir PowerPoint. Ji netgi perima jūsų Omarchy temą.

Hype paleidžiate per programų paleidyklę (`Super + Space`). Paspauskite joje `?`, kad pamatytumėte visus sparčiuosius klavišus.

## Signed

[Signed](https://github.com/omacom/signed) yra pačios Omarchy sukurtas itin paprastas būdas pasirašyti PDF ir juos užpildyti. Padėkite išsaugotą parašą, tekstą ir šiandienos datą bet kurioje puslapio vietoje, tada išsaugokite pasirašytą kopiją šalia originalo. Kaip tai padaryti, žr. [PDF pildymas](27-filling-out-pdfs.md).

Signed paleidžiate per programų paleidyklę (`Super + Space`) arba atidarote su ja PDF iš failų tvarkyklės.

## Game Vibes

Game Vibes programų paleidyklėje (`Super + Space`) yra vieta, kurioje gyvena maži Omarchy žaidimai: Checkmate, 3D šachmatai prieš draugą arba įtaisytąjį priešininką; Cards, Klondike pasjansas; Death Wish, pikselių tikslumo platforminis žaidimas su dešimčia kambarių, pilnų smaigų ir pjūklų; ir Neon Swarm, arkadinis šaudyklės žaidimas. Kiekvienas jų yra vienas tinklalapis, kuris prisitaiko prie jūsų temos. Pasirinkite vieną rodyklėmis ir `Enter`, o iš žaidimo pavadinimo ekrano paspaudę `Esc` arba jam pristabdytam paspaudę `Q` grįžkite į sąrašą. Jis atidaromas visame ekrane: `Super + F` paverčia jį langu, o `Super + W` jį uždaro. Paspauskite sąraše `N`, kad pradėtumėte naują žaidimą su savo agentu, arba ant žaidimo paspauskite `V`, kad atidarytumėte jį su agento pokalbiu šalia ir toliau su juo dirbtumėte tiesiogiai.

Čia taip pat rodomi žaidimai, kuriuos sukuriate su agentu: agentų skydelyje pasirinkite _Make something cool → Game_ ir aprašykite žaidimą arba nurodykite žaidimą, jau esantį Game Vibes, kad toliau su juo dirbtumėte. Agentas nukopijuoja jį į `~/Games/vibes`, kur galite jį keisti, ir baigęs jį atidaro. Tą kopiją galite pasidaryti patys naudodami `omarchy games vibes copy <game>`. Kito žmogaus bendrinamas žaidimas įdiegiamas kaip tema: pasirinkite _Install > Gaming > Game Vibes_ ir įklijuokite jo git adresą arba paleiskite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ vėl jį pašalina, o _Update > Game Vibes Games_ atsisiunčia naujas versijas. Žaidimai naudoja su Omarchy pateikiamą three.js kopiją, todėl jie veikia be ryšio.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) yra pačios Omarchy sukurta itin paprasta skaičiuoklė, atidaroma slankiajame lange.

Omacalc paleidžiate paspaudę `Super + Shift + Q` (arba skaičiuoklės klavišą, jei jūsų klaviatūra tokį turi).

## Signal

[Signal](https://signal.org/) yra E2E šifruotų žinučių pradininkė ir puikus bendravimo pasirinkimas visiems, kurie verčiau nesinaudotų vienu iš didžiųjų technologijų konglomeratų.

Signal paleidžiate paspaudę `Super + Shift + G`. Ji nėra bazinio diegimo dalis, todėl pirmą kartą tai paspaudus Omarchy pasiūlys ją jums įdiegti (ji taip pat yra Omarchy meniu skiltyje _Install > Service_).

## Omaview

[Omaview](https://github.com/omacom/omaview) yra pačios Omarchy sukurta itin paprasta paveikslėlių peržiūros programa ir medijos leistuvė: vienas langas jūsų nuotraukoms, vaizdo įrašams ir muzikai. Atidarykite nuotrauką ir rodyklių klavišai žingsnis po žingsnio peržiūrės likusius jos aplanko failus, `N` ir `P` tai daro su bet kuo, o `Ctrl + M` rodo visą aplanką kaip tinklelį. Ji taip pat rodo HEIC, AVIF ir JPEG XL nuotraukas ir tęsia nuo tos vietos, kurioje sustojote, bet kuriame ilgame įraše.

Paspauskite `F` visam ekranui, `E`, kad redaguotumėte paveikslėlį programoje Omasnap arba apkarpytumėte vaizdo įrašą programoje Omacut, `Ctrl + P`, kad atsispausdintumėte paveikslėlį, ir `Delete`, kad perkeltumėte failą į šiukšlinę (`Ctrl + Z` jį sugrąžina). Paspauskite joje `?`, kad pamatytumėte visus sparčiuosius klavišus.

Omaview paleidžiate kaip _Media Viewer_ per programų paleidyklę (`Super + Space`) arba tiesiog dukart spustelėkite paveikslėlį, vaizdo įrašą ar dainą failų tvarkyklėje.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) yra pačios Omarchy sukurta itin paprasta vaizdo įrašų karpyklė. Kai jums tereikia nukirpti klipo pradžią ir pabaigą, ji pranoksta visavertės vaizdo rengyklės paleidimą.

Omacut paleidžiate per programų paleidyklę (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) yra pačios Omarchy sukurta itin paprasta internetinės kameros įrašymo programa. Vieną kartą pasirinkite kamerą ir mikrofoną, tada paspauskite `Space`, kad įrašytumėte, ir dar kartą, kad pristabdytumėte ir tęstumėte tą patį įrašą. Ji visada įrašo didžiausia jūsų kameros skiriamąja geba, su tiesioginiu mikrofono lygio matuokliu, kad prieš pradėdami galėtumėte patikrinti lygius.

Sustabdykite įrašą ir jis iš karto atsidarys įtaisytoje rengyklėje. Dukart spustelėkite klipą, kad jį padalytumėte, vilkite rankenėles, kad apkarpytumėte kiekvieną dalį, ir pašalinkite nenorimas dalis. Tada išsaugokite jį kaip MP4. Originalus įrašas saugomas tol, kol jo neišmetate, todėl visada galite sugrįžti ir sukirpti jį kitaip.

Monologue paleidžiate per programų paleidyklę (`Super + Space`).
