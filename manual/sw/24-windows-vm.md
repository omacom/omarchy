# Windows VM

Unapokuwa na programu ya Windows ambayo lazima kabisa uwe nayo, kama Microsoft Office, unaweza kuendesha Windows 11 kwenye mashine pepe (VM) moja kwa moja kwenye eneo-kazi lako la Omarchy. Imeundwa kwa ajili ya programu za kawaida: hakuna GPU passthrough, hivyo haifai kwa michezo au uhariri wa video. Inapatikana kwenye mashine za x86_64 pekee.

## Kusakinisha

Kabla ya kuanza, angalia mambo mawili:

- **Virtualization.** Mashine yako inahitaji KVM, virtualization iliyojengwa ndani ya Linux, ambayo mashine nyingi zinaiunga mkono. Wakati mwingine imezimwa kwenye BIOS, na kisakinishaji kitakuambia ikiwa ndivyo ilivyo.
- **Nafasi ya diski.** Unahitaji kiasi chochote unachoipa Windows, pamoja na takriban 10GB kwa ajili ya taswira yenyewe.

Kisha:

1. Chagua _Install > Windows_ kutoka kwenye menyu ya Omarchy (`Super + Space`).
2. Jibu ni RAM kiasi gani, core ngapi za CPU, na nafasi kiasi gani ya diski ya kukabidhi (64GB au zaidi ndicho kiwango cha chini chenye maana).
3. Chagua jina la mtumiaji na nenosiri la Windows. Vikibaki wazi, utapata `docker` / `admin`.
4. Subiri upakuaji ukamilike. Dakika 10-15 ni kawaida, na unaweza kufuatilia maendeleo kwenye kivinjari katika `http://127.0.0.1:8006`. Kivinjari huomba jina la mtumiaji na nenosiri hivyo hivyo kabla ya kufungua console.

![Eneo-kazi la Windows lenye Outlook wazi, linaloendeshwa kwenye dirisha juu ya Omarchy](images/windows-vm.webp)

## Kuitumia

Ikishasakinishwa, zindua _Windows_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Hiyo huianzisha VM ikiwa bado haijaanza kufanya kazi na kukuunganisha nayo kwenye skrini nzima kupitia RDP, itifaki ya eneo-kazi la mbali ya Windows yenyewe. Ipe sekunde 15-30 inapoanza kutoka ikiwa imezimwa kabisa.

Kikao hicho hubeba sauti, maikrofoni yako, na clipboard inayoshirikiwa, hivyo kunakili maandishi kati ya Linux na Windows hufanya kazi tu bila shida. Azimio hufuata dirisha lako, na Omarchy hupitisha ukubwa wa onyesho lako, hivyo si ukungu usioeleweka kwenye skrini ya HiDPI.

Unapofunga dirisha, VM huzima kiotomatiki. Ikiwa ungependa kuiwacha ikiendelea kufanya kazi, tuseme una kitu kinafanya kazi humo ndani, izindue kwa `omarchy windows vm launch --keep-alive` badala yake.

Vidhibiti vingine viko kwenye amri hiyohiyo:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Kushiriki faili

Saraka ya `~/Windows` iliyoko kwenye saraka yako ya nyumbani hushirikiwa kiotomatiki na VM. Weka faili huko ikiwa unataka ziweze kufikiwa na Windows. Diski pepe ya VM yenyewe huishi kwenye `~/.windows`.

Windows haiwezi kufikia kitu kingine chochote kwenye mfumo wako wa faili, hivyo uko salama dhidi ya kitu chochote kibaya kutoka upande wa Windows. Hakuna kitu chochote kwenye mtandao wako kinachoweza kufikia Windows pia: port zake hujibu tu kwenye localhost, na console ya wavuti iliyoko kwenye port 8006 huomba jina la mtumiaji na nenosiri la Windows, hivyo akaunti nyingine ya ndani haiwezi kuiendesha VM.

Folda zote mbili zinaweza kuwa symlink za saraka unazozimiliki, jambo ambalo ni muhimu unapotaka diski pepe iwe kwenye hifadhi kubwa zaidi. Kisakinishaji hupima nafasi iliyo wazi kwenye mfumo wa faili unaoiweka kweli `~/.windows`. Ziweke hizo mbili kama saraka tofauti, na usiweke moja ndani ya nyingine: uondoaji hutakasa saraka ya diski na kuiacha ile inayoshirikiwa, na Omarchy hukataa kuondoa chochote ikiwa haiwezi kuzitofautisha hizo mbili.

## Leseni

Toleo lililosakinishwa ni Windows 11 Pro, ambalo halijaamilishwa. Utahitaji ufunguo wako mwenyewe wa leseni ili kutumia vipengele vilivyowekewa vizuizi.

Ikiwa kompyuta hii ilikuja na Windows, ufunguo wa OEM bado upo kwenye firmware hata baada ya kusakinisha Omarchy. Uchapiche kwa `omarchy windows key`. Ufunguo huo umefungwa kwenye mashine hii. Utaamilisha Windows iliyosakinishwa upya kwenye vifaa hivi, lakini kwa kawaida hautaamilisha VM.

## Kuibadilisha au kuiondoa

Ili kubadilisha ugawaji wa rasilimali baadaye, endesha `omarchy windows vm install` kwenye terminal, ambayo huandika upya usanidi wa VM kutokana na majibu yako.

Faili ya Docker Compose ya VM huishi kwenye `/var/lib/omarchy/windows/docker-compose.yml` na inamilikiwa na root, hivyo mchakato unaoendeshwa kama wewe hauwezi kuiandika upya. Ikiwa unahitaji kuihariri mwenyewe kwa mkono (kwa mfano ili kuambatanisha kifaa cha USB), ihariri kwa `sudo` na uone chaguo zote kwenye [mradi wa Dockur Windows](https://github.com/dockur/windows).

Ili kuondoa kitu hicho chote kabisa, tumia _Remove > Windows_ kutoka kwenye menyu ya Omarchy. Hiyo hufuta diski ya VM iliyoko kwenye `~/.windows` na kila kitu kilichosakinishwa ndani ya Windows, hivyo nakili chochote unachokihitaji kutoka kwenye VM kwanza. Folda yako inayoshirikiwa ya `~/Windows` huachwa kama ilivyo.
