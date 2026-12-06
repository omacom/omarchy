# Windows VM

Þegar til er Windows-forrit sem þú verður algjörlega að hafa, eins og Microsoft Office, getur þú keyrt Windows 11 í sýndarvél (VM) beint á Omarchy-skjáborðinu þínu. Hún er ætluð fyrir venjuleg forrit: það er ekkert GPU passthrough, svo hún hentar ekki í tölvuleiki eða myndbandsklippingu. Hún er aðeins í boði á x86_64 vélum.

## Uppsetning

Áður en þú byrjar skaltu athuga tvennt:

- **Sýndarvæðing.** Vélin þín þarf KVM, sýndarvæðinguna sem er innbyggð í Linux, sem flestar vélar styðja. Hún er stundum slökkt í BIOS og uppsetningarforritið lætur þig vita ef svo er.
- **Diskpláss.** Þú þarft það pláss sem þú gefur Windows, auk um það bil 10GB fyrir sjálfa myndina.

Síðan:

1. Veldu _Setja upp > Windows_ úr Omarchy-valmyndinni (`Super + Space`).
2. Svaraðu hversu mikið RAM, hversu marga CPU kjarna og hversu mikinn disk þú ætlar að afhenda (64GB eða meira er skynsamlegt lágmark).
3. Veldu Windows-notandanafn og lykilorð. Skildu þau eftir auð og þú færð `docker` / `admin`.
4. Bíddu eftir niðurhalinu. 10-15 mínútur er eðlilegt og þú getur fylgst með framvindunni í vafranum á `http://127.0.0.1:8006`. Vafrinn biður um sama notandanafn og lykilorð áður en hann opnar stjórnborðið.

![Windows-skjáborð með Outlook opið, keyrandi í glugga á Omarchy](images/windows-vm.webp)

## Notkun

Þegar hún er uppsett skaltu ræsa _Windows_ úr Omarchy-valmyndinni (`Super + Space`). Það ræsir VM ef hún er ekki þegar í gangi og tengir þig við hana á fullum skjá yfir RDP, eigin fjarskjáborðssamskiptareglu Windows. Gefðu henni 15-30 sekúndur í kaldri ræsingu.

Lotan flytur hljóð, hljóðnemann þinn og sameiginlegt klippiborð, svo það að afrita texta á milli Linux og Windows virkar bara. Upplausnin fylgir glugganum þínum og Omarchy sendir skjákvarðann þinn í gegn, svo þetta er ekki óskýrt drasl á HiDPI-skjá.

Þegar þú lokar glugganum slekkur VM á sér sjálfkrafa. Ef þú vilt frekar halda henni í gangi, segjum að þú sért með eitthvað í gangi þar inni, skaltu ræsa hana með `omarchy windows vm launch --keep-alive` í staðinn.

Restin af stýringunum er á sömu skipun:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Að deila skrám

Mappan `~/Windows` í heimamöppunni þinni deilist sjálfkrafa með VM. Settu skrár þar ef þú vilt að Windows hafi aðgang að þeim. Eigin sýndardiskur VM býr í `~/.windows`.

Windows getur ekki nálgast neitt annað á skráakerfinu þínu, svo þú þarft ekki að hafa áhyggjur af neinu slæmu á Windows-hliðinni. Ekkert á netinu þínu getur heldur náð til Windows: port þess svara aðeins á localhost og vefstjórnborðið á porti 8006 biður um Windows-notandanafnið og lykilorðið, svo annar staðbundinn aðgangur getur ekki stýrt VM.

Báðar möppurnar geta verið symlinks að möppum sem þú átt, sem er handhægt þegar þú vilt hafa sýndardiskinn á stærra drifi. Uppsetningarforritið mælir laust pláss á skráakerfinu sem geymir í raun `~/.windows`. Haltu þessum tveimur sem aðskildum möppum og settu ekki aðra inni í hinni: fjarlæging tæmir diskamöppuna en heldur þeirri sameiginlegu, og Omarchy neitar að fjarlægja nokkuð ef það getur ekki greint þær tvær í sundur.

## Leyfi

Útgáfan sem er sett upp er Windows 11 Pro, óvirkjuð. Þú þarft þinn eigin leyfislykil til að nota eiginleikana sem krefjast leyfis.

Ef þessi tölva kom með Windows er OEM-lykillinn enn í fastbúnaðinum, jafnvel eftir uppsetningu Omarchy. Prentaðu hann út með `omarchy windows key`. Sá lykill er bundinn við þessa vél. Hann virkjar Windows sem sett er upp aftur á þessum vélbúnaði, en hann virkjar venjulega ekki VM.

## Að breyta eða fjarlægja

Til að breyta úthlutun auðlinda síðar skaltu keyra `omarchy windows vm install` í terminal, sem endurskrifar stillingar VM út frá svörunum þínum.

Docker Compose-skrá VM er á `/var/lib/omarchy/windows/docker-compose.yml` og er í eigu root, svo ferli sem keyrir sem þú getur ekki endurskrifað hana. Ef þú þarft að breyta henni handvirkt (til dæmis til að tengja USB-tæki), skaltu breyta henni með `sudo` og sjá alla valkostina á [Dockur Windows verkefninu](https://github.com/dockur/windows).

Til að losna við allt saman skaltu nota _Fjarlægja > Windows_ úr Omarchy-valmyndinni. Það eyðir diski VM í `~/.windows` og öllu sem sett er upp inni í Windows, svo afritaðu allt sem þú þarft út úr VM fyrst. Sameiginlegu `~/Windows` möppunni þinni er haldið eftir í friði.
