# Windows VM

Þegar til er Windows-forrit sem þú einfaldlega verður að hafa, eins og Microsoft Office, getur þú keyrt Windows 11 í sýndarvél (VM) beint á Omarchy-skjáborðinu þínu. Hún er ætluð fyrir venjuleg forrit: það er ekki hægt að leiða GPU í gegn, svo hún hentar ekki fyrir leiki eða myndbandsklippingu. Hún er í boði á x86_64- og aarch64-vélum (þar sem Windows 11 on Arm er sett upp á aarch64, þar á meðal Apple Silicon Mac-tölvum sem keyra Omarchy).

## Uppsetning

Áður en þú byrjar skaltu athuga tvennt:

- **Sýndarvæðing.** Vélin þín þarf KVM, sýndarvæðinguna sem er innbyggð í Linux, sem flestar vélar styðja. Á x86_64 er stundum slökkt á henni í BIOS; á aarch64 þarf Linux að ræsa með aðgangi að hypervisor-ham (EL2). Uppsetningarforritið lætur þig vita ef KVM er ekki tiltækt.
- **Diskpláss.** Þú þarft það pláss sem þú úthlutar Windows, auk um 10GB fyrir sjálfa ímyndina.

Síðan:

1. Veldu _Setja upp > Windows_ í Omarchy-valmyndinni (`Super + Space`).
2. Svarðu hversu mikið RAM, hversu marga CPU-kjarna og hversu mikið diskpláss á að afhenda (64GB eða meira er skynsamlegt lágmark).
3. Veldu Windows-notandanafn og lykilorð. Skildu þau eftir auð og þú færð `docker` / `admin`.
4. Bíddu eftir niðurhalinu. 10-15 mínútur er eðlilegt, og þú getur fylgst með framvindunni í vafranum á `http://127.0.0.1:8006`. Vafrinn biður um sama notandanafn og lykilorð áður en hann opnar stjórnborðið.

![Windows-skjáborð með Outlook opið, keyrandi í glugga á Omarchy](images/windows-vm.webp)

## Að nota það

Þegar það er sett upp skaltu ræsa _Windows_ í Omarchy-valmyndinni (`Super + Space`). Það ræsir VM-ið ef það er ekki þegar í gangi og tengir þig við það á fullum skjá yfir RDP, eigin fjarskjáborðssamskiptareglu Windows. Gefðu því 15-30 sekúndur við kaldræsingu.

Setan ber hljóð, hljóðnemann þinn og sameiginlega klippispjaldið, svo það að afrita texta á milli Linux og Windows virkar einfaldlega. Upplausnin fylgir glugganum þínum, og Omarchy sendir skjástærðarhlutfallið þitt í gegn, svo þetta er ekki óskýr grautur á HiDPI-skjá.

Þegar þú lokar glugganum slekkur VM-ið sjálfkrafa á sér. Ef þú vilt frekar láta það halda áfram að keyra, segjum að þú sért með eitthvað í gangi þar inni, skaltu ræsa það með `omarchy windows vm launch --keep-alive` í staðinn.

Hinar stýringarnar eru á sömu skipun:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Að deila skrám

Skráasafninu `~/Windows` í heimaskráasafninu þínu er sjálfkrafa deilt með VM-inu. Settu skrár þar ef þú vilt að Windows hafi aðgang að þeim. Eigin sýndardiskur VM-sins býr í `~/.windows`.

Windows nær ekki til neins annars í skráakerfinu þínu, svo þú ert öruggur fyrir öllu illu á Windows-megin. Ekkert á netinu þínu nær heldur til Windows: port þess svara aðeins á localhost, og vefstjórnborðið á porti 8006 biður um Windows-notandanafnið og lykilorðið, svo annar staðbundinn reikningur getur ekki stýrt VM-inu.

Báðar möppurnar geta verið symlinks að skráasöfnum sem þú átt, sem er handhægt þegar þú vilt hafa sýndardiskinn á stærra drifi. Uppsetningarforritið mælir laust pláss á skráakerfinu sem í raun geymir `~/.windows`. Haltu þeim tveimur sem aðskildum skráasöfnum, og settu ekki annað inni í hinu: fjarlæging tæmir diskskráasafnið og heldur því sameiginlega, og Omarchy neitar að fjarlægja nokkuð ef það getur ekki greint þau tvö í sundur.

## Leyfi

Útgáfan sem er sett upp er Windows 11 Pro, óvirkjuð. Þú þarft þinn eigin leyfislykil til að nota eiginleikana sem eru læstir á bak við hann.

Ef þessi tölva var afhent með Windows er OEM-lykillinn enn í fastbúnaðinum jafnvel eftir að Omarchy hefur verið sett upp. Prentaðu hann með `omarchy windows key`. Sá lykill er bundinn við þessa vél. Hann virkjar Windows sem er sett upp aftur á þessum vélbúnaði, en hann virkjar venjulega ekki VM-ið.

## Að breyta eða fjarlægja það

Til að breyta úthlutun auðlinda síðar skaltu keyra `omarchy windows vm install` í skjáhermi, sem endurskrifar stillingar VM-sins út frá svörunum þínum.

Docker Compose-skrá VM-sins býr á `/var/lib/omarchy/windows/docker-compose.yml` og er í eigu root, svo ferli sem keyrir sem þú getur ekki endurskrifað hana. Ef þú þarft að breyta henni handvirkt (til dæmis til að tengja USB-tæki), skaltu breyta henni með `sudo` og sjá alla valkostina á [Dockur Windows-verkefninu](https://github.com/dockur/windows).

Til að losna við allt saman skaltu nota _Fjarlægja > Windows_ í Omarchy-valmyndinni. Það eyðir diski VM-sins í `~/.windows` og öllu sem er sett upp inni í Windows, svo afritaðu allt sem þú þarft út úr VM-inu fyrst. Sameiginlega `~/Windows`-mappan þín er látin í friði.
