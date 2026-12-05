# Grafični vmesniki

## Files

Files (Folio) je grafični upravitelj datotek. `Super + Shift + F` ga odpre, `Super + Shift + Alt + F` pa ga odpre v imeniku, v katerem je trenutno vaš terminal, kar prihrani veliko klikanja. `Ctrl + L` vam omogoča vnos poti, s pritiskom na `Space` pa si katero koli datoteko ogledate v predogledu v polni velikosti, ne da bi jo odprli.

Priključite ključek USB ali kartico SD in samodejno se priklopi, tako da se kar prikaže v stranski vrstici. Za kaj zahtevnejšega — formatiranje pogona, preverjanje stanja SMART, ustvarjanje particij — zaženite _Disks_ iz zaganjalnika aplikacij (`Super + Space`).

Šifriran pogon ob priključitvi zahteva geslo. Da se bo odklepal sam, mu dodajte datoteko s ključem z `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` in to datoteko s ključem postavite v `~/.config/omarchy/drive-keys/<UUID>`, poimenovano z UUID-jem, ki ga za šifrirano particijo izpiše `lsblk -dno UUID /dev/sdX1`, in berljivo samo za vas (`chmod 600`). Če te datoteke s ključem ni ali je zavrnjena, boste kot običajno pozvani k vnosu gesla.

Dvoklik sledi smiselnim privzetim nastavitvam: slike, videoposnetki in glasba se odprejo v Omaview, PDF-ji v Document Viewer, Markdown v Omawrite, navadno besedilo pa v vašem urejevalniku, Plain, razen če pod _Setup > Defaults > Editor_ izberete drugega.

## Disktree

Ko se pogon napolni in nimate pojma, kaj ga žre, zaženite [Disktree](https://github.com/tobi/disktree) iz zaganjalnika aplikacij (`Super + Space`). Prikaže grafični drevesni zemljevid vašega domačega imenika. Večji bloki zavzamejo več prostora; s tipkovnico ali miško se sprehodite po imenikih, označite, kaj mora iti, in preglejte svoje izbire, preden kar koli odstranite. Zaženite `disktree --disk`, da pregledate celoten disk.

## Obsidian

[Obsidian](https://obsidian.md/) je brezplačna in zelo razširljiva aplikacija za zapiske, ki za shranjevanje uporablja preproste datoteke Markdown.

Obsidian je brezplačen za vse namene, vključno z osebno, komercialno in neprofitno uporabo.

Obsidian ponuja tudi [komercialni dodatek za sinhronizacijo](https://obsidian.md/sync) z mobilnimi aplikacijami v sistemih iOS in Android. (https://obsidian.md/pricing).

Obsidian zaženete s `Super + Shift + O`. Če želite uporabljati sinhronizacijo teme, morate v nastavitvah izbrati temo `Omarchy`.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je Omarchyjeva lastna izjemno preprosta aplikacija za pisanje v Markdownu. Brez trezorjev, brez vtičnikov, samo vi in besede.

Omawrite zaženete s `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) je Omarchyjev lastni izjemno preprosti urejevalnik besedila za konfiguracijske datoteke, z običajnimi tipkami, kot so `Ctrl + S`, `Ctrl + Z` in `Ctrl + F`. Je privzeti urejevalnik na novih namestitvah, tako da je to tisti, ki odpre konfiguracijske in besedilne datoteke, razen če pod _Setup > Defaults > Editor_ izberete drugega.

Plain zaženete s `Super + Shift + N` ali kot _Text Editor_ prek zaganjalnika aplikacij (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) ustvarja slike, videoposnetke in pesmi na vašem lastnem računalniku z Omarchyjevimi [lokalnimi modeli](17-ai.md#local-models). Opišite sliko in opazujte, kako nastane, nato pa jo spremenite tako, da poveste, kaj naj se spremeni.

Fantasi zaženete prek zaganjalnika aplikacij (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) predvaja neskončno glasbo v žanru, ki ga izberete, ustvarjeno na vašem lastnem računalniku z lokalnim glasbenim modelom.

Flowtunes zaženete prek zaganjalnika aplikacij (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) je osnovno orodje za urejanje slik, ki je odlično za obrezovanje, spreminjanje velikosti in druge osnovne obdelave. Samo ne pričakujte alternative Photoshopu. Ampak ima še vedno Magic Wand in plasti!

Pinta zaženete prek zaganjalnika aplikacij (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) je aplikacija za teme, ki lahko iz ozadne slike izvleče barve in jih spremeni v celovito, skladno temo. To je najlažji način, da [izdelate svojo temo](43-making-your-own-theme.md).

Aether zaženete prek zaganjalnika aplikacij (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) vam omogoča pošiljanje datotek drugim napravam v istem omrežju, v katerih je zagnana aplikacija, podobno kot Apple AirDrop. Je pa medplatformski, tako da lahko pošiljate datoteke v Windows, macOS, Android, iOS in seveda Linux ter iz njih.

Meni Share lahko odprete s `Super + Ctrl + S` ali pod _Trigger > Share_ v meniju Omarchy. Ponuja vam štiri možnosti:

- **Clipboard** pošlje, kar ste kopirali, kot besedilno datoteko. Odlično za prenos povezave ali izseka na telefon, ne da bi si pošiljali e-pošto.
- **File** odpre izbirnik datotek, v katerem lahko izberete več datotek hkrati.
- **Folder** pošlje celoten imenik.
- **Receive** odpre pravi LocalSend, tako da vam lahko druga naprava kaj pošlje.

Isto deluje iz terminala z `omarchy share clipboard`, `omarchy share file [path]` in `omarchy share folder [path]`. Če pot izpustite, dobite izbirnik.

Pošiljate lahko tudi neposredno iz upravitelja datotek: v Files z desno tipko kliknite katero koli izbiro in jo delite z LocalSend.

Požarni zid v Omarchyju je privzeto zaprt, razen za vrata LocalSend, tako da to deluje takoj na sveži namestitvi. Glejte [varnost](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) je celoten pisarniški paket s programom za obdelavo besedil, preglednicami, predstavitvami, risarsko aplikacijo in še več. Združljiv je z datotekami iz Microsoft Office, tako da je to odličen način za odpiranje tistih Wordovih dokumentov.

LibreOffice zaženete prek zaganjalnika aplikacij (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) je Omarchyjeva lastna izjemno preprosta aplikacija za predstavitve. Vaša predstavitev je ena sama datoteka Markdown s slikami in videoposnetki ob njej: vsak diapozitiv napišete pod predogledom v živo, diapozitive povlečete v vrstni red, nato pa predstavljate čez cel zaslon ali izvozite v PDF in PowerPoint. Upošteva celo vašo temo Omarchy.

Hype zaženete prek zaganjalnika aplikacij (`Super + Space`). V njem pritisnite `?`, da vidite vse bližnjice.

## Signed

[Signed](https://github.com/omacom/signed) je Omarchyjev lastni izjemno preprosti način za podpisovanje PDF-jev in njihovo izpolnjevanje. Shranjeni podpis, besedilo in današnji datum postavite kamor koli na stran, nato pa shranite podpisano kopijo ob izvirnik. Glejte [Izpolnjevanje PDF-jev](27-filling-out-pdfs.md) za navodila.

Signed zaženete prek zaganjalnika aplikacij (`Super + Space`) ali z njim odprete PDF iz upravitelja datotek.

## Game Vibes

Game Vibes v zaganjalniku aplikacij (`Super + Space`) je kraj, kjer živijo majhne igre Omarchyja: Checkmate, 3D igra šaha proti prijatelju ali vgrajenemu nasprotniku; Cards, pasijansa Klondike; Death Wish, do piksla natančna ploščadna igra z desetimi sobami, polnimi konic in žag; in Neon Swarm, arkadna streljačina. Vsaka je ena sama spletna stran, ki sledi vaši temi. Eno izberete s puščicami in `Enter`, na seznam pa se vrnete s `Esc` z naslovnega zaslona igre ali s `Q`, ko je v premoru. Odpre se čez cel zaslon: `Super + F` jo spremeni v okno, `Super + W` pa jo zapre. V seznamu pritisnite `N`, da začnete novo igro s svojim agentom, ali `V` pri igri, da jo odprete s klepetom z agentom ob strani in na njej delate v živo.

Tudi igre, ki jih izdelate z agentom, se prikažejo tukaj: v plošči z agenti izberite _Make something cool → Game_ in eno opišite ali poimenujte igro, ki je že v Game Vibes, da nadaljujete delo na njej. Agent jo kopira v `~/Games/vibes`, kjer je vaša in jo lahko spreminjate, in jo odpre, ko konča. To kopijo lahko naredite sami z `omarchy games vibes copy <game>`. Igra, ki jo deli nekdo drug, se namesti kot tema: izberite _Install > Gaming > Game Vibes_ in prilepite njen git naslov ali zaženite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ eno spet odstrani, _Update > Game Vibes Games_ pa pridobi nove različice. Igre uporabljajo kopijo three.js, ki je priložena Omarchyju, tako da delujejo brez povezave.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je Omarchyjev lastni izjemno preprosti kalkulator, ki se odpre v plavajočem oknu.

Omacalc zaženete s `Super + Shift + Q` (ali s tipko za kalkulator, če jo vaša tipkovnica ima).

## Signal

[Signal](https://signal.org/) je pionir sporočanja s šifriranjem E2E in odlična možnost komunikacije za vsakogar, ki raje ne bi šel prek enega od velikih tehnoloških konglomeratov.

Signal zaženete s `Super + Shift + G`. Ni del osnovne namestitve, tako da vam bo Omarchy ob prvem pritisku te kombinacije ponudil, da ga namesti za vas (na voljo je tudi pod _Install > Service_ v meniju Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) je Omarchyjev lastni izjemno preprosti pregledovalnik slik in predvajalnik predstavnosti: eno okno za vaše fotografije, videoposnetke in glasbo. Odprite fotografijo in puščične tipke stopajo skozi preostale v njeni mapi, `N` in `P` to počneta za kar koli, `Ctrl + M` pa prikaže celotno mapo kot mrežo. Prikaže tudi fotografije HEIC, AVIF in JPEG XL ter pri vsem dolgem nadaljuje tam, kjer ste končali.

Pritisnite `F` za celozaslonski način, `E` za urejanje slike v Omasnap ali obrezovanje videa v Omacut, `Ctrl + P` za tiskanje slike in `Delete`, da datoteko premaknete v Koš (`Ctrl + Z` jo vrne). V njem pritisnite `?`, da vidite vse bližnjice.

Omaview zaženete kot _Media Viewer_ prek zaganjalnika aplikacij (`Super + Space`) ali pa v upravitelju datotek preprosto dvokliknete sliko, videoposnetek ali pesem.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) je Omarchyjev lastni izjemno preprosti obrezovalnik videa. Ko morate posnetku samo odrezati začetek in konec, premaga zagon polnega urejevalnika videa.

Omacut zaženete prek zaganjalnika aplikacij (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) je Omarchyjev lastni izjemno preprosti snemalnik s spletno kamero. Enkrat izberite kamero in mikrofon, nato pritisnite `Space` za snemanje in ponovno za premor in nadaljevanje istega posnetka. Vedno snema pri najvišji ločljivosti vaše kamere, z merilnikom mikrofona v živo, tako da lahko pred začetkom preverite ravni.

Ustavite posnetek in takoj se odpre v vgrajenem urejevalniku. Dvokliknite posnetek, da ga razdelite, povlecite ročice, da obrežete vsak del, in odstranite dele, ki jih ne želite. Nato ga shranite kot MP4. Vaš izvirni posnetek se hrani, dokler ga ne zavržete, tako da se lahko vedno vrnete in ga obrežete drugače.

Monologue zaženete prek zaganjalnika aplikacij (`Super + Space`).
