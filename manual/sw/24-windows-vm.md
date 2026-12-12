# Windows VM

Unapokuwa na programu ya Windows ambayo ni lazima uwe nayo kabisa, kama Microsoft Office, unaweza kuendesha Windows 11 kwenye mashine pepe (VM) moja kwa moja kwenye eneo-kazi lako la Omarchy. Imeundwa kwa ajili ya programu za kawaida: hakuna GPU passthrough, kwa hivyo haifai kwa michezo ya video au kuhariri video. Inapatikana kwenye mashine za x86_64 na aarch64 (ikisakinisha Windows 11 kwa Arm kwenye aarch64, ikiwa ni pamoja na Apple Silicon Macs zinazoendesha Omarchy).

## Kusakinisha

Kabla ya kuanza, angalia mambo mawili:

- **Upepe.** Mashine yako inahitaji KVM, upepe uliojengwa ndani ya Linux, ambao mashine nyingi huuunga mkono. Kwenye x86_64 wakati mwingine huzimwa kwenye BIOS; kwenye aarch64 Linux lazima iwashwe ikiwa na ufikiaji wa hali ya hypervisor (EL2). Kisakinishi kitakuambia ikiwa KVM haipatikani.
- **Nafasi ya diski.** Utahitaji kiasi chochote unachoipa Windows, pamoja na takriban 10GB kwa ajili ya taswira yenyewe.

Kisha:

1. Chagua _Sakinisha > Windows_ kutoka kwenye menyu ya Omarchy (`Super + Space`).
2. Jibu ni RAM kiasi gani, ni cores ngapi za CPU, na ni nafasi kiasi gani ya diski ya kuikabidhi (64GB au zaidi ndiyo kiwango cha chini kinachofaa).
3. Chagua jina la mtumiaji na nenosiri la Windows. Acha hivyo viwili wazi na utapata `docker` / `admin`.
4. Subiri upakuaji. Dakika 10-15 ni kawaida, na unaweza kufuatilia maendeleo kwenye kivinjari katika `http://127.0.0.1:8006`. Kivinjari huomba jina lile lile la mtumiaji na nenosiri kabla ya kufungua console.

![Eneo-kazi la Windows likiwa na Outlook wazi, likifanya kazi ndani ya dirisha kwenye Omarchy](images/windows-vm.webp)

## Kuitumia

Ikishasakinishwa, zindua _Windows_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Hiyo huianzisha VM ikiwa bado haifanyi kazi na hukuunganisha nayo katika skrini nzima kupitia RDP, itifaki ya Windows yenyewe ya eneo-kazi la mbali. Ipe sekunde 15-30 inapoanza kwa mara ya kwanza bila kuwashwa awali.

Kipindi hiki hubeba sauti, maikrofoni yako, na clipboard ya pamoja, kwa hivyo kunakili maandishi kati ya Linux na Windows hufanya kazi tu. Azimio hufuata dirisha lako, na Omarchy hupitisha upanuzi wa onyesho lako, kwa hivyo si fujo lenye ukungu kwenye skrini ya HiDPI.

Unapofunga dirisha, VM huzimwa kiotomatiki. Ikiwa unapendelea kuiacha ikifanya kazi, tuseme una kitu kinachofanya kazi humo ndani, izindue kwa `omarchy windows vm launch --keep-alive` badala yake.

Vidhibiti vingine viko kwenye amri hiyohiyo:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Kushiriki faili

Saraka `~/Windows` katika saraka yako ya nyumbani hushirikiwa kiotomatiki na VM. Weka faili hapo ikiwa unataka zifikiwe na Windows. Diski pepe ya VM yenyewe huishi katika `~/.windows`.

Windows haiwezi kufikia kitu kingine chochote kwenye mfumo wako wa faili, kwa hivyo uko salama dhidi ya kitu chochote kibaya kilicho upande wa Windows. Hakuna kitu kwenye mtandao wako kinachoweza kufikia Windows pia: milango yake hujibu kwenye localhost tu, na console ya wavuti kwenye mlango 8006 huomba jina la mtumiaji na nenosiri la Windows, kwa hivyo akaunti nyingine ya ndani haiwezi kuendesha VM.

Folda zote mbili zinaweza kuwa symlink za saraka unazomiliki, jambo ambalo ni rahisi unapotaka diski pepe iwe kwenye diski kubwa zaidi. Kisakinishi hupima nafasi iliyo wazi kwenye mfumo wa faili ambao kwa hakika hushikilia `~/.windows`. Ziweke hizo mbili kama saraka tofauti, na usiweke moja ndani ya nyingine: uondoaji huifuta saraka ya diski na huacha ile ya pamoja, na Omarchy hukataa kuondoa chochote ikiwa haiwezi kuzitofautisha hizo mbili.

## Leseni

Toleo lililosakinishwa ni Windows 11 Pro, ambalo halijawashwa. Utahitaji ufunguo wako mwenyewe wa leseni ili kutumia vipengele vilivyozuiwa.

Ikiwa kompyuta hii ilikuja na Windows, ufunguo wa OEM bado uko kwenye firmware hata baada ya kusakinisha Omarchy. Uchapische kwa `omarchy windows key`. Ufunguo huo umefungamanishwa na mashine hii. Utawasha Windows iliyosakinishwa upya kwenye vifaa hivi, lakini kwa kawaida hautawasha VM.

## Kuibadilisha au kuiondoa

Ili kubadilisha ugawaji wa rasilimali baadaye, endesha `omarchy windows vm install` kwenye terminal, ambayo huandika upya usanidi wa VM kutoka kwenye majibu yako.

Faili ya Docker Compose ya VM iko katika `/var/lib/omarchy/windows/docker-compose.yml` na inamilikiwa na root, kwa hivyo mchakato unaoendeshwa kama wewe hauwezi kuiandika upya. Ikiwa unahitaji kuihariri mwenyewe (kwa mfano kupachika kifaa cha USB), ihariri kwa `sudo` na uone chaguo zote kwenye [mradi wa Dockur Windows](https://github.com/dockur/windows).

Ili kuiondoa kabisa, tumia _Ondoa > Windows_ kutoka kwenye menyu ya Omarchy. Hiyo hufuta diski ya VM katika `~/.windows` na kila kitu kilichosakinishwa ndani ya Windows, kwa hivyo nakili chochote unachohitaji kutoka kwenye VM kwanza. Folda yako ya pamoja `~/Windows` huachwa kama ilivyo.
