# Namizne aplikacije

To so grafične aplikacije, ki jih dobite z Omarchy, za stvari, ki jih raje ne počnete v terminalu. Večina se zažene iz menija Omarchy (`Super + Space`, nato vtipkate ime), tiste, ki jih boste uporabljali vsak dan, pa imajo svojo bližnjico. Brskalniki imajo [svoje poglavje](18-browsers.md), prav tako [spletne aplikacije](19-web-apps.md) in [terminalske aplikacije](29-tuis.md).

## Datoteke in diski

### Files

Files (Folio) je grafični upravitelj datotek. `Super + Shift + F` ga odpre, `Super + Shift + Alt + F` pa ga odpre v imeniku, v katerem je trenutno vaš terminal, kar prihrani veliko klikanja. `Ctrl + L` vam omogoča vnos poti, pritisk tipke `Space` na kateri koli datoteki pa datoteko predogleda v polni velikosti, ne da bi jo odprl.

![Files prikazuje mapo Pictures v stolpcih s predogledom in podrobnostmi izbrane slike](images/guis-folio.webp)

Priključite USB ključek ali kartico SD in samodejno se priklopi, tako da se preprosto pokaže v stranski vrstici. Za kaj zahtevnejšega — formatiranje pogona, preverjanje zdravja SMART, ustvarjanje particij — zaženite _Disks_ iz menija Omarchy (`Super + Space`). SMART je pogonovo lastno poročilo o zdravju.

Šifriran pogon ob priključitvi zahteva svoje geslo. Da se eden odklene sam:

1. Dodajte mu datoteko s ključem z `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Poiščite UUID šifrirane particije z `lsblk -dno UUID /dev/sdX1`.
3. Datoteko s ključem postavite v `~/.config/omarchy/drive-keys/<UUID>`, berljivo samo vam (`chmod 600`).

Če ta datoteka s ključem manjka ali je zavrnjena, boste kot običajno vprašani za geslo.

Dvoklik sledi smiselnim privzetim nastavitvam: slike, videoposnetki in glasba se odprejo v Omaview, PDF-ji v Document Viewer, Markdown v Omawrite, navadno besedilo pa v vašem urejevalniku, Plain, razen če pod _Setup > Defaults > Editor_ izberete drugega.

#### Drugi računalniki, omrežne skupne rabe in telefoni

Naprave v vašem omrežju [Tailscale](36-networking.md#tailscale) se same pokažejo v stranski vrstici Files in se odprejo prek SFTP. To je najlažji način, da dosežete svoje računalnike.

Za skupno rabo Windows ali NAS je najprej potreben en ukaz v terminalu. Omarchy prinaša vse potrebno za njihov priklop, vendar Files za to nima gumba:

```
gio mount smb://nas.local/photos
```

Vpraša za uporabniško ime in geslo, če ju skupna raba zahteva. Skupna raba se nato pokaže kot mapa pod `/run/user/$UID/gvfs/`, ki jo lahko odprete v Files tako, da pritisnete `Ctrl + L` in vtipkate to pot, ter jo pripnete s `Ctrl + P`, da bo naslednjič oddaljena en klik. NFS deluje enako z `nfs://server/path`. `gio mount -u smb://nas.local/photos` jo odklopi.

Telefon Android deluje enako prek kabla USB. Telefon nastavite na _File transfer_, ko vpraša, čemu je kabel namenjen, nato zaženite `gio mount -li`, da vidite njegov naslov (začne se z `mtp://`), ga priklopite z `gio mount` in njegova shramba se pokaže v isti mapi.

iPhoni prek kabla niso podprti. Namesto tega uporabite [LocalSend](#localsend), ki deluje s katerim koli telefonom v istem omrežju Wi-Fi in sploh ne potrebuje kabla.

#### Odpiranje datoteke v drugi aplikaciji

Če želite eno datoteko odpreti v nečem drugem kot v privzeti aplikaciji, jo v Files kliknite z desno tipko (ali pritisnite `Alt + Enter`) in izberite, da jo odprete z drugo aplikacijo.

Vaš brskalnik, terminal in urejevalnik izberete pod _Setup > Defaults_ v meniju Omarchy in vsaka aplikacija sledi tej izbiri.

Za katero koli drugo vrsto datoteke privzeto aplikacijo spremenite iz terminala. Recimo, da želite, da se PDF-ji odprejo v Chrome namesto v Document Viewer:

1. Vprašajte, kakšna vrsta datoteke je: `xdg-mime query filetype ~/Documents/report.pdf` odgovori `application/pdf`.
2. Poiščite ime aplikacije: `ls /usr/share/applications ~/.local/share/applications` navede vsako aplikacijo kot datoteko `.desktop`, Chromeova pa je `google-chrome.desktop`.
3. Združite oboje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokaže, kaj je trenutno nastavljeno.

### Disktree

Ko se pogon napolni in nimate pojma, kaj ga žre, zaženite [Disktree](https://github.com/tobi/disktree) iz menija Omarchy (`Super + Space`). Pokaže grafični drevesni zemljevid vašega domačega imenika. Večji bloki zavzamejo več prostora; po imenikih se sprehajate s tipkovnico ali miško, označite, kaj mora iti, in preglejte svoje izbire, preden karkoli odstranite. Zaženite `disktree --disk`, da pregledate celoten disk.

## Pisanje in pisarna

### Plain

[Plain](https://github.com/omacom/plain) je Omarchyjev lasten mrtvo preprost urejevalnik besedila za konfiguracijske datoteke, z običajnimi tipkami, kot so `Ctrl + S`, `Ctrl + Z` in `Ctrl + F`. To je privzeti urejevalnik na novih namestitvah, zato odpira konfiguracijske in besedilne datoteke, razen če pod _Setup > Defaults > Editor_ izberete drugega.

![Plain ureja konfiguracijsko datoteko Lua s seznamom datotek v stranski vrstici](images/guis-plain.webp)

Plain zaženete s `Super + Shift + N` ali kot _Text Editor_ prek menija Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je Omarchyjeva lastna mrtvo preprosta aplikacija za pisanje v Markdownu. Brez trezorjev, brez vtičnikov, samo vi in besede.

Omawrite zaženete s `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je brezplačna in zelo razširljiva aplikacija za zapiske, ki za shranjevanje uporablja preproste datoteke Markdown.

Obsidian je brezplačen za vse namene, vključno z osebno, komercialno in neprofitno uporabo. Ponuja tudi [komercialni dodatek za sinhronizacijo](https://obsidian.md/sync) z mobilnimi aplikacijami v sistemih iOS in Android (glejte [cene](https://obsidian.md/pricing)).

Obsidian zaženete s `Super + Shift + O`. Da sledi vaši temi Omarchy, v aplikaciji izberite temo Omarchy prek _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je celoten pisarniški paket z urejevalnikom besedil, preglednicami, predstavitvami, aplikacijo za risanje in še več. Združljiv je z datotekami iz Microsoft Office, zato je to odličen način, da lahko odpirate tiste dokumente Word.

LibreOffice zaženete prek menija Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je Omarchyjeva lastna aplikacija za predstavitve. Vaša predstavitev je ena sama datoteka Markdown s slikami in videoposnetki ob njej: vsak diapozitiv napišete pod živim predogledom, diapozitive povlečete v vrstni red, nato predstavite celozaslonsko ali izvozite v PDF in PowerPoint. Pobere celo vašo temo Omarchy.

![Hype ureja diapozitiv, s sličicami diapozitivov na levi in Markdownom diapozitiva pod predogledom](images/guis-hype.webp)

Hype zaženete prek menija Omarchy (`Super + Space`). V njem pritisnite `?`, da vidite vsako bližnjico.

### Signed

[Signed](https://github.com/omacom/signed) je Omarchyjev lasten način za podpisovanje PDF-jev in njihovo izpolnjevanje. Svoj shranjeni podpis, besedilo in današnji datum postavite kamor koli na stran, nato pa podpisano kopijo shranite ob izvirnik. Glejte [Izpolnjevanje PDF-jev](21-filling-out-pdfs.md) za navodila.

![Signed z najemno pogodbo, izpolnjeno z datumi in podpisom](images/guis-signed.webp)

Signed zaženete prek menija Omarchy (`Super + Space`) ali pa z njim odprete PDF iz upravitelja datotek.

## Slike, video in glasba

### Omaview

[Omaview](https://github.com/omacom/omaview) je Omarchyjev lasten pregledovalnik slik in predvajalnik medijev: eno okno za vaše fotografije, videoposnetke in glasbo. Odprite fotografijo in puščične tipke se pomikajo po preostalih v njeni mapi, `N` in `P` to storita za karkoli, `Ctrl + M` pa pokaže celotno mapo kot mrežo. Prikazuje tudi fotografije HEIC, AVIF in JPEG XL ter nadaljuje tam, kjer ste končali pri čemer koli dolgem.

![Omaview prikazuje mapo slik kot mrežo sličic](images/guis-omaview.webp)

Pritisnite `F` za celozaslonski način, `E` za urejanje slike v Omasnap ali obrezovanje videoposnetka v Omacut, `Ctrl + P` za tiskanje slike in `Delete`, da datoteko premaknete v Trash (`Ctrl + Z` jo prinese nazaj). V njem pritisnite `?`, da vidite vsako bližnjico.

Omaview zaženete kot _Media Viewer_ prek menija Omarchy (`Super + Space`) ali pa preprosto dvokliknete sliko, videoposnetek ali pesem v upravitelju datotek.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je Omarchyjev lasten obrezovalnik videoposnetkov. Kadar potrebujete le to, da odrežete začetek in konec posnetka, premaga zagon celotnega urejevalnika videoposnetkov.

Omacut zaženete prek menija Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je Omarchyjev lasten snemalnik s spletno kamero. Enkrat izberite kamero in mikrofon, nato pritisnite `Space` za snemanje in še enkrat za premor in nadaljevanje istega posnetka. Vedno snema v najvišji ločljivosti vaše kamere, z živim merilnikom mikrofona, da lahko pred začetkom preverite ravni.

Ustavite posnetek in takoj se odpre v vgrajenem urejevalniku. Dvokliknite posnetek, da ga razdelite, povlecite ročice, da obrežete vsak del, in odstranite dele, ki jih ne želite. Nato ga shranite kot MP4. Vaš izvirni posnetek se hrani, dokler ga ne zavržete, zato se lahko vedno vrnete in ga odrežete drugače.

Monologue zaženete prek menija Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) ustvarja slike, videoposnetke in pesmi na vašem lastnem računalniku z Omarchyjevimi [lokalnimi modeli](32-ai.md#local-models). Opišite sliko in opazujte, kako se pokaže, nato pa jo spremenite tako, da poveste, kaj naj se spremeni.

![Fantasi prikazuje ustvarjeno sliko s prejšnjimi rezultati ob strani](images/guis-fantasi.webp)

Fantasi zaženete prek menija Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) predvaja neskončno glasbo v žanru, ki ga izberete, ustvarjeno na vašem lastnem računalniku z lokalnim glasbenim modelom.

![Flowtunes predvaja lo-fi melodijo z valovno obliko in kontrolami za predvajanje](images/guis-flowtunes.webp)

Flowtunes zaženete prek menija Omarchy (`Super + Space`).

## Deljenje in sporočanje

### LocalSend

[LocalSend](https://localsend.org/) vam omogoča pošiljanje datotek drugim napravam v istem omrežju, v katerih teče aplikacija, kot Applov AirDrop. Je pa medplatformski, tako da lahko datoteke pošiljate v Windows, macOS, Android, iOS in seveda Linux ter iz njih.

Meni Share lahko odprete s `Super + Ctrl + S` ali pod _Trigger > Share_ v meniju Omarchy. Ponudi vam štiri možnosti:

- **Clipboard** pošlje vse, kar ste kopirali, kot besedilno datoteko. Odlično za to, da povezavo ali izrezek spravite na telefon, ne da bi si pošiljali e-pošto.
- **File** odpre izbirnik datotek, v katerem lahko izberete več hkrati.
- **Folder** pošlje celoten imenik.
- **Receive** odpre pravi LocalSend, da vam lahko druga naprava nekaj pošlje.

Isto deluje iz terminala z `omarchy share clipboard`, `omarchy share file [path]` in `omarchy share folder [path]`. Pustite pot prazno in dobite izbirnik.

Pošiljate lahko tudi naravnost iz upravitelja datotek: v Files kliknite katero koli izbiro z desno tipko in jo delite z LocalSend.

Požarni zid Omarchy je privzeto zaprt, razen za vrata LocalSend, zato to na sveži namestitvi deluje takoj. Glejte [varnost](49-security.md).

### Signal

[Signal](https://signal.org/) je pionir šifriranega sporočanja od konca do konca in odlična možnost komunikacije za vsakogar, ki raje ne bi šel prek enega od velikih tehnoloških konglomeratov.

Signal zaženete s `Super + Shift + G`. Ni del osnovne namestitve, zato vam bo Omarchy ob prvem pritisku ponudil, da ga namesti za vas (je tudi pod _Install > Service_ v meniju Omarchy).

## Pripomočki in igre

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je Omarchyjev lasten kalkulator, ki se odpre v plavajočem oknu.

Omacalc zaženete s `Super + Shift + Q` (ali s tipko za kalkulator, če jo vaša tipkovnica ima).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikacija za teme, ki lahko iz slike ozadja izvleče barve in jih spremeni v celotno, povezano temo. To je najlažji način, da [naredite svojo temo](43-making-your-own-theme.md).

Aether zaženete prek menija Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v meniju Omarchy (`Super + Space`) je kraj, kjer živijo Omarchyjeve majhne igre. Vsaka je ena sama spletna stran, ki sledi vaši temi:

![Zaganjalnik Game Vibes z izbrano igro Cards in več igrami na desni](images/guis-game-vibes.webp)

- **Checkmate** je 3D igra šaha proti prijatelju ali vgrajenemu nasprotniku.
- **Cards** je pasijansa Klondike.
- **Death Wish** je pikselsko natančna ploščadna igra z desetimi sobami, polnimi konic in žag.
- **Neon Swarm** je arkadna streljačina.

Game Vibes se odpre celozaslonsko: `Super + F` ga spremeni v okno, `Super + W` pa ga zapre.

| Tipka | Funkcija |
| --- | --- |
| Puščice in `Return` | Izberite igro |
| `Esc` z naslovnega zaslona igre ali `Q`, ko je v premoru | Vrnite se na seznam |
| `N` na seznamu | Začnite novo igro s svojim [agentom](32-ai.md) |
| `T` na seznamu | Zamenjajte temo zaganjalnika: Cracktro, Synthwave, Arcade ali Terminal |
| `V` na igri | Odprite jo s klepetom z agentom ob njej in na njej še naprej delajte v živo |

Tudi igre, ki jih naredite z agentom, se pokažejo tukaj: v plošči agentov izberite _Make something cool > Game_ in eno opišite ali pa poimenujte igro, ki je že v Game Vibes, da na njej delate naprej. Agent jo kopira v `~/Games/vibes`, kjer je vaša za spreminjanje, in jo odpre, ko konča. To kopijo lahko naredite sami z `omarchy games vibes copy <game>`.

Igra, ki jo deli nekdo drug, se namesti kot tema: izberite _Install > Gaming > Game Vibes_ in prilepite njen naslov git ali zaženite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ eno spet odstrani, _Update > Game Vibes Games_ pa priskrbi nove različice. Igre uporabljajo kopijo three.js, ki jo dobite z Omarchy, zato igrajo brez povezave.
