# Namizne aplikacije

To so grafične aplikacije, ki pridejo z Omarchy, za stvari, ki jih raje ne počnete v terminalu. Večina se zažene iz menija Omarchy (`Super + Space`, nato vtipkajte ime), tiste, ki jih boste uporabljali vsak dan, pa imajo svojo bližnjico. Brskalniki imajo [svoje poglavje](18-browsers.md), prav tako [spletne aplikacije](19-web-apps.md) in [terminalske aplikacije](29-tuis.md).

## Datoteke in diski

### Files

Files (Folio) je grafični upravitelj datotek. Odprete ga s `Super + Shift + F`, s `Super + Shift + Alt + F` pa se odpre v imeniku, v katerem je trenutno vaš terminal, kar prihrani veliko klikanja. S `Ctrl + L` lahko vtipkate pot, s pritiskom na `Space` na kateri koli datoteki pa jo predogledate v polni velikosti, ne da bi jo odprli.

![Files prikazuje mapo Pictures v stolpcih s predogledom in podrobnostmi izbrane slike](images/guis-folio.webp)

Priključite ključek USB ali kartico SD in samodejno se priklopi, tako da se preprosto pokaže v stranski vrstici. Za kaj zahtevnejšega — formatiranje pogona, preverjanje zdravja SMART, ustvarjanje particij — zaženite _Disks_ iz menija Omarchy (`Super + Space`). SMART je pogonovo lastno poročilo o zdravju.

Šifriran pogon ob priključitvi zahteva geslo. Da se eden odklene sam:

1. Dodajte mu datoteko s ključem z `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Poiščite UUID šifrirane particije z `lsblk -dno UUID /dev/sdX1`.
3. Datoteko s ključem postavite v `~/.config/omarchy/drive-keys/<UUID>`, berljivo samo za vas (`chmod 600`).

Če te datoteke s ključem ni ali je zavrnjena, boste kot običajno pozvani k vnosu gesla.

Dvoklik sledi smiselnim privzetim nastavitvam: slike, videi in glasba se odprejo v Omaview, PDF-ji v Document Viewer, Markdown v Omawrite, navadno besedilo pa v vašem urejevalniku, Plain, razen če pod _Setup > Defaults > Editor_ izberete drugega.

#### Drugi računalniki, omrežne deljene mape in telefoni

Računalniki v vašem omrežju [Tailscale](36-networking.md#tailscale) se sami pokažejo v stranski vrstici aplikacije Files in se odprejo prek SFTP. To je najlažji način, da dosežete svoje računalnike.

Za deljeno mapo Windows ali NAS najprej potrebujete en ukaz v terminalu. Omarchy ima vse potrebno za njihov priklop, a Files za to nima gumba:

```
gio mount smb://nas.local/photos
```

Če deljena mapa to zahteva, vas vpraša po uporabniškem imenu in geslu. Deljena mapa se nato pojavi kot mapa pod `/run/user/$UID/gvfs/`, ki jo lahko odprete v Files tako, da pritisnete `Ctrl + L` in vtipkate to pot, ter jo pripnete s `Ctrl + P`, da bo naslednjič oddaljena en klik. NFS deluje enako z `nfs://server/path`. `gio mount -u smb://nas.local/photos` jo odklopi.

Telefon Android deluje enako prek kabla USB. Ko telefon vpraša, čemu je kabel namenjen, ga nastavite na _File transfer_, nato zaženite `gio mount -li`, da vidite njegov naslov (začne se z `mtp://`), ta naslov priklopite z `gio mount` in njegova shramba se pojavi v isti mapi.

iPhoni prek kabla niso podprti. Namesto tega uporabite [LocalSend](#localsend), ki deluje s katerim koli telefonom v istem omrežju Wi-Fi in sploh ne potrebuje kabla.

#### Odpiranje datoteke v drugi aplikaciji

Če želite eno datoteko odpreti v nečem drugem kot v privzeti aplikaciji, jo v Files kliknite z desno tipko (ali pritisnite `Alt + Enter`) in izberite, da jo odprete z drugo aplikacijo.

Brskalnik, terminal in urejevalnik izberete pod _Setup > Defaults_ v meniju Omarchy in vsaka aplikacija sledi tej izbiri.

Za katero koli drugo vrsto datoteke privzeto aplikacijo spremenite iz terminala. Recimo, da želite, da se PDF-ji odpirajo v Chrome namesto v Document Viewer:

1. Vprašajte, kakšna vrsta datoteke je: `xdg-mime query filetype ~/Documents/report.pdf` odgovori `application/pdf`.
2. Poiščite ime aplikacije: `ls /usr/share/applications ~/.local/share/applications` izpiše vsako aplikacijo kot datoteko `.desktop`, Chromeova je `google-chrome.desktop`.
3. Združite oboje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokaže, kaj je trenutno nastavljeno.

### Disktree

Ko se pogon napolni in nimate pojma, kaj ga žre, zaženite [Disktree](https://github.com/tobi/disktree) iz menija Omarchy (`Super + Space`). Pokaže grafični drevesni zemljevid vašega domačega imenika. Večji bloki zavzamejo več prostora; po imenikih se sprehajajte s tipkovnico ali miško, označite, kaj mora iti, in preglejte svoje izbire, preden kar koli odstranite. Zaženite `disktree --disk`, da pregledate celoten disk.

## Pisanje in pisarna

### Plain

[Plain](https://github.com/omacom/plain) je Omarchyjev lastni mrtvo preprosti urejevalnik besedila za konfiguracijske datoteke, z običajnimi tipkami, kot so `Ctrl + S`, `Ctrl + Z` in `Ctrl + F`. Na novih namestitvah je privzeti urejevalnik, zato odpira konfiguracijske in besedilne datoteke, razen če pod _Setup > Defaults > Editor_ izberete drugega.

![Plain ureja konfiguracijsko datoteko Lua s seznamom datotek v stranski vrstici](images/guis-plain.webp)

Plain zaženete s `Super + Shift + N` ali kot _Text Editor_ prek menija Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je Omarchyjeva lastna mrtvo preprosta aplikacija za pisanje v Markdownu. Brez trezorjev, brez vtičnikov, samo vi in besede.

Omawrite zaženete s `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je brezplačna in zelo razširljiva aplikacija za zapiske, ki za shranjevanje uporablja preproste datoteke Markdown.

Obsidian je brezplačen za vse namene, vključno z osebno, komercialno in nepridobitno uporabo. Ponuja tudi [komercialni dodatek za sinhronizacijo](https://obsidian.md/sync) z mobilnimi aplikacijami za iOS in Android (glejte [cene](https://obsidian.md/pricing)).

Obsidian zaženete s `Super + Shift + O`. Da bo sledil vaši temi Omarchy, v aplikaciji prek _Appearance > Themes_ izberite temo Omarchy.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je celoten pisarniški paket z urejevalnikom besedil, preglednicami, predstavitvami, aplikacijo za risanje in še več. Združljiv je z datotekami iz Microsoft Office, zato je odličen način, da lahko odpirate tiste Wordove dokumente.

LibreOffice zaženete prek menija Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je Omarchyjeva lastna aplikacija za predstavitve. Vaš komplet diapozitivov je ena sama datoteka Markdown s slikami in videi ob njej: vsak diapozitiv napišite pod živim predogledom, diapozitive povlecite v vrstni red, nato predstavljajte čez cel zaslon ali izvozite v PDF in PowerPoint. Uporabi celo vašo temo Omarchy.

![Hype ureja diapozitiv, s sličicami diapozitivov na levi in Markdownom diapozitiva pod predogledom](images/guis-hype.webp)

Hype zaženete prek menija Omarchy (`Super + Space`). Pritisnite `?` v njem, da vidite vse bližnjice.

### Signed

[Signed](https://github.com/omacom/signed) je Omarchyjev lastni način za podpisovanje PDF-jev in njihovo izpolnjevanje. Shranjeni podpis, besedilo in današnji datum postavite kamor koli na stran, nato shranite podpisano kopijo ob izvirniku. Glejte [Izpolnjevanje PDF-jev](21-filling-out-pdfs.md) za navodila, kako.

![Signed z najemno pogodbo, izpolnjeno z datumi in podpisom](images/guis-signed.webp)

Signed zaženete prek menija Omarchy (`Super + Space`) ali z njim odprete PDF iz upravitelja datotek.

## Slike, video in glasba

### Omaview

[Omaview](https://github.com/omacom/omaview) je Omarchyjev lastni pregledovalnik slik in predvajalnik predstavnosti: eno okno za vaše fotografije, videe in glasbo. Odprite fotografijo in puščične tipke se pomikajo po preostanku njene mape, `N` in `P` to počneta za kar koli, `Ctrl + M` pa pokaže celotno mapo kot mrežo. Pokaže tudi fotografije HEIC, AVIF in JPEG XL ter nadaljuje tam, kjer ste končali pri čem koli dolgem.

![Omaview prikazuje mapo slik kot mrežo sličic](images/guis-omaview.webp)

Pritisnite `F` za celozaslonski način, `E` za urejanje slike v Omasnap ali obrezovanje videa v Omacut, `Ctrl + P` za tiskanje slike in `Delete` za premik datoteke v koš (`Ctrl + Z` jo prinese nazaj). Pritisnite `?` v njem, da vidite vse bližnjice.

Omaview zaženete kot _Media Viewer_ prek menija Omarchy (`Super + Space`) ali preprosto dvokliknete sliko, video ali skladbo v upravitelju datotek.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je Omarchyjev lastni obrezovalnik videa. Ko morate posnetku samo odrezati začetek in konec, premaga zagon polnega urejevalnika videa.

Omacut zaženete prek menija Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je Omarchyjev lastni snemalnik spletne kamere. Enkrat izberite kamero in mikrofon, nato pritisnite `Space` za snemanje in še enkrat za premor in nadaljevanje istega posnetka. Vedno snema pri najvišji ločljivosti vaše kamere, z živim merilnikom mikrofona, da lahko pred začetkom preverite ravni.

Ustavite posnetek in takoj se odpre v vgrajenem urejevalniku. Dvokliknite posnetek, da ga razdelite, povlecite ročice, da obrežete vsak del, in odstranite dele, ki jih ne želite. Nato ga shranite kot MP4. Vaš izvirni posnetek se ohrani, dokler ga ne zavržete, tako da se lahko vedno vrnete in ga obrežete drugače.

Monologue zaženete prek menija Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) na vaši lastni napravi z Omarchyjevimi [lokalnimi modeli](32-ai.md#local-models) ustvarja slike, videoposnetke in skladbe. Opišite sliko in opazujte, kako se pojavi, nato jo spremenite tako, da poveste, kaj naj se spremeni.

![Fantasi prikazuje ustvarjeno sliko s prejšnjimi rezultati ob strani](images/guis-fantasi.webp)

Fantasi zaženete prek menija Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) predvaja neskončno glasbo v žanru, ki ga izberete, ki jo na vaši lastni napravi ustvari lokalni glasbeni model.

![Flowtunes predvaja lo-fi skladbo z valovno obliko in kontrolniki za predvajanje](images/guis-flowtunes.webp)

Flowtunes zaženete prek menija Omarchy (`Super + Space`).

## Deljenje in sporočanje

### LocalSend

[LocalSend](https://localsend.org/) vam omogoča pošiljanje datotek drugim napravam v istem omrežju, v katerih teče aplikacija, kot Applov AirDrop. Vendar deluje na več platformah, tako da lahko datoteke pošiljate v Windows, macOS, Android, iOS in seveda Linux ter iz njih.

Meni Share lahko odprete s `Super + Ctrl + S` ali pod _Trigger > Share_ v meniju Omarchy. Ponudi vam štiri možnosti:

- **Clipboard** pošlje vse, kar ste kopirali, kot besedilno datoteko. Odlično, da dobite povezavo ali delček na telefon, ne da bi si pošiljali e-pošto.
- **File** odpre izbirnik datotek, kjer lahko izberete več hkrati.
- **Folder** pošlje celoten imenik.
- **Receive** odpre pravi LocalSend, da vam lahko druga naprava nekaj pošlje.

Isto deluje iz terminala z `omarchy share clipboard`, `omarchy share file [path]` in `omarchy share folder [path]`. Če pot izpustite, dobite izbirnik.

Pošiljate lahko tudi neposredno iz upravitelja datotek: z desno tipko kliknite katero koli izbiro v Files in jo delite z LocalSend.

Požarni zid Omarchy je privzeto zaprt, razen za vrata LocalSend, zato to deluje takoj na sveži namestitvi. Glejte [varnost](49-security.md).

### Signal

[Signal](https://signal.org/) je pionir sporočanja s šifriranjem od konca do konca in odlična možnost komunikacije za vsakogar, ki raje ne bi šel prek enega od velikih tehnoloških konglomeratov.

Signal zaženete s `Super + Shift + G`. Ni del osnovne namestitve, zato vam bo Omarchy ob prvem pritisku ponudil, da ga namesti za vas (je tudi pod _Install > Service_ v meniju Omarchy).

## Pripomočki in igre

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je Omarchyjev lastni kalkulator, ki se odpre v plavajočem oknu.

Omacalc zaženete s `Super + Shift + Q` (ali s tipko za kalkulator, če jo vaša tipkovnica ima).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikacija za teme, ki lahko iz slike ozadja izlušči barve in jih spremeni v celotno, skladno temo. To je najlažji način, da [ustvarite svojo temo](43-making-your-own-theme.md).

Aether zaženete prek menija Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v meniju Omarchy (`Super + Space`) je kraj, kjer živijo Omarchyjeve majhne igre. Vsaka je ena sama spletna stran, ki sledi vaši temi:

![Zaganjalnik Game Vibes z izbrano igro Cards in več igrami na desni](images/guis-game-vibes.webp)

- **Checkmate** je 3D igra šaha proti prijatelju ali vgrajenemu nasprotniku.
- **Cards** je pasijansa Klondike.
- **Death Wish** je na slikovno piko natančna ploščadna igra z desetimi sobami, polnimi konic in žag.
- **Neon Swarm** je arkadna streljačina.

Game Vibes se odpre čez cel zaslon: `Super + F` ga spremeni v okno, `Super + W` pa ga zapre.

| Tipka | Funkcija |
| --- | --- |
| Puščice in `Return` | Izberite igro |
| `Esc` z naslovnega zaslona igre ali `Q`, ko je v premoru | Vrnite se na seznam |
| `N` na seznamu | Začnite novo igro s svojim [agentom](32-ai.md) |
| `T` na seznamu | Preklopite temo zaganjalnika: Cracktro, Synthwave, Arcade ali Terminal |
| `V` na igri | Odprite jo s klepetom z agentom ob njej in jo sproti razvijajte naprej |

Tudi igre, ki jih naredite z agentom, se pokažejo tu: v panelu agentov izberite _Vibe Studios > Game_ in eno opišite ali poimenujte igro, ki je že v Game Vibes, da nadaljujete delo na njej. Agent jo kopira v `~/Games/vibes`, kjer je vaša in jo lahko spreminjate, ter jo odpre, ko je končana. To kopijo lahko naredite sami z `omarchy games vibes copy <game>`.

Igra, ki jo deli nekdo drug, se namesti kot tema: izberite _Install > Gaming > Game Vibes_ in prilepite njen naslov git ali zaženite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ eno spet odstrani, _Update > Game Vibes Games_ pa prenese nove različice. Igre uporabljajo kopijo three.js, ki pride z Omarchy, zato delujejo brez povezave.
