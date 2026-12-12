# Instali Omarchy

Sur Apple Silicon Mac, vi instalas rekte el macOS anstataŭe, sen ISO aŭ USB-memorilo. Vidu [Omarchy por Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Sur aliaj subtenataj maŝinoj, Omarchy instaliĝas de USB-memorilo en malpli ol minuto sur la plej rapidaj modernaj maŝinoj kaj ne pli ol 5 minutojn eĉ sur pli malnova komputilo. La instalado ĉiam estas plene ĉifrita, kaj tutdiska instalo viŝas la elektitan diskon, do certiĝu, ke vi faris sekurkopion antaŭ ol uzi ekzistantan!

1. [Elŝutu la Omarchy-ISO](https://omarchy.org/) por via maŝino (vidu [kiun ISO](#which-iso) sube).
2. Metu ĝin sur USB-memorilon. Uzu [Rufus](https://rufus.ie/) en Windows, [balenaEtcher](https://etcher.balena.io/) en Mac, aŭ [caligula](https://github.com/ifd3f/caligula) en Linukso.
3. Malŝaltu **Secure Boot** en viaj UEFI-agordoj (la firmvara ekrano, kiun pli malnovaj komputiloj nomas BIOS), sed lasu **TPM 2.0** ŝaltita. Omarchy subtenas Secure Boot, sed la USB-memorilo mem ankoraŭ ne povas starti kun ĝi ŝaltita, do vi [agordas ĝin](49-security.md#secure-boot) post kiam Omarchy estas instalita.
4. Startu de la memorilo.
5. Respondu la agordajn demandojn, kaj konfirmu ilin tiel:

![La revizia tabelo de la instalilo kun viaj respondoj, kun Jes kaj "Ne, ŝanĝi ĝin" sube](images/install-config.webp)

6. Elektu diskon por via instalado, kaj komforte rigardu la instaladon okazi.

![La instalilo raportanta, ke Omarchy estis instalita en 2,51 sekundoj, kun butono Rekomenci nun](images/install-done.webp)

Nun vi pretas por Omarchy!

Ĉu ankoraŭ ne preta instali? Premu `Space` en la bonvena ekrano de la instalilo por provi la plenan labortablon de Omarchy sen tuŝi viajn diskojn. La aparataro kaj peliloj de via maŝino estas agorditaj por la seanco, do vi povas reale testi Wi-Fi, sonon, etosojn kaj aplikaĵojn.

### Kiu ISO

Ekzistas tri ISO-oj, do elektu tiun por via maŝino:

- **x86** por komputiloj kun procesoro Intel aŭ AMD.
- **ARM** por NVIDIA DGX Spark, tekokomputiloj RTX Spark de ASUS kaj Dell, kaj Raspberry Pi 4.
- **Snapdragon** por tekokomputiloj kun procesoro Qualcomm Snapdragon.

En kontinenta Ĉinio, elŝutu la ISO-ojn de la ĉina eldono el [omarchy.cn](https://omarchy.cn/) anstataŭe.

### Tuta disko aŭ duobla starto

La instalilo proponas du specojn de instalo:

- **Tutdiska instalo** transprenas la tutan diskon kaj viŝas ĝin.
- **Liberspaca instalo** metas Omarchy en la nealokitan spacon de disko. Tiel vi duoble startas apud Windows aŭ alia operaciumo. Vi unue devos malŝalti BitLocker en Windows. Vidu [duoblan starton](04-dual-boot-install.md).

### Uzu kablan aŭ 2.4ghz-klavaron!

La tutdiska ĉifrado ne permesos al vi enigi la pasvorton per Bluetooth-klavaro ĉe starto, same kiel vi ne povas uzi Bluetooth-klavaron por eniri la BIOS-on en komputilo. Vi bezonos klavaron, kiu aŭ uzas 2.4ghz-ricevilon aŭ kablon (kiu ĉiuokaze estas multe pli agrabla por latenteco!). Persone mi amas la [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalo por alia posedanto

Se vi agordas maŝinon por iu alia (familiano, nova dungito, aĉetanto), vi ne devus respondi la personajn demandojn en ties nomo. Premu `Ctrl + C` en la tute unua ekrano de la instalilo (la elekto de klavaro), kaj Omarchy proponos prepari la maŝinon por alia posedanto anstataŭe.

La sistemo instaliĝas tuj, sed ĉia persona agordo (klavararanĝo, uzantnomo, pasvorto) estas prokrastata ĝis la maŝino startas unuafoje. La disko restas ĉifrita, kaj la pasvorto, kiun la nova posedanto elektas ĉe tiu unua starto, fariĝas ankaŭ la ĉifra pasvorto.

Maŝino, kiun vi jam uzis, ankaŭ povas esti transdonata sen reinstalado. Vidu [restarigi la komputilon](49-security.md).

### Senĉeestaj instaloj

La ISO ankaŭ povas instali tute memstare, sen klavaro kaj sen asistanto, kiam ĝi ricevas sian agordon sur dua disko. Tiel oni traktas Omarchy kiel bazan bildon por VM-oj kaj flotaj maŝinoj. Vidu [senĉeestajn instalojn](06-unattended-installs.md).

### Ĉifrado

Ne ekzistas elekteblo instali sen ĉifrado. Ĝi estas la sekura, respondeca elekto por ĉiu komputilo, kiu povus perdiĝi aŭ esti ŝtelita. Vi ne volas, ke iu kun aliro al via aparataro povu atingi viajn datumojn!

Por maŝino, kiu devas starti sen iu ajn ĉeestanta por tajpi la diskpasvorton, kiel fora maŝino aŭ unu transdonita al agento, ŝaltu [Senpasvortan ensaluton](49-security.md#passwordless-login) anstataŭe.

### Lingvo

Omarchy parolas 51 lingvojn, la saman aron kiel omarchy.org plus Esperanto, kaj la angla estas la defaŭlto. Por ŝanĝi, malfermu la Omarchy-menuon kaj iru al _Agordo > Regiono > Lingvo_, aŭ rulu `omarchy language <code>` en terminalo (`omarchy language list` montras la kodojn). La menuo, labortablo kaj la propraj sciigoj de Omarchy ŝanĝas lingvon tuj, kaj ĉiu aplikaĵo, kiun vi malfermas poste, sekvas ankaŭ. Aplikaĵoj, kiuj jam estis malfermitaj, ŝanĝiĝas kiam vi rekomencas ilin.

![La Omarchy-menuo ŝaltanta inter la angla, kataluna, greka, pola kaj sinhala](images/language-menu.webp)

Por konservi la lingvon sed skribi datojn, horojn, nombrojn, monon, unuojn kaj papergrandecojn kiel faras alia regiono (ekzemple la angla kun eŭropaj datoj kaj 24-hora horloĝo), elektu regionon sub _Agordo > Regiono > Formatoj_, kie ĉiu elekto montras ekzemplon, aŭ rulu `omarchy region formats <code>` (`omarchy region formats list` montras la kodojn). _Same kiel lingvo_ revenas al la propraj formatoj de la lingvo. Kiel lingvoŝanĝo, ĝi atingas la aplikaĵojn, kiujn vi malfermas poste.

Omarchy ekzistas en du eldonoj. La ĉina eldono havas la ĉinajn spegulojn de Omarchy (la servilojn, de kie ĝisdatigoj elŝutiĝas), kaj aplikaĵojn, kiuj funkcias en kontinenta Ĉinio anstataŭ blokitaj, kun siaj klavkombinoj. La tutmonda eldono estas ĉio alia. La instalilo elektas la ĉinan eldonon laŭ horzono de kontinenta Ĉinio.

Por ŝalti, elektu _Ĉinio_ aŭ _Tutmonda_ sub _Agordo > Regiono > Eldono_, aŭ rulu `omarchy region set cn` aŭ `omarchy region set global`. Ĝi tuj aldonas la aplikaĵojn kaj klavkombinojn de la eldono kaj ĝisdatigas la sistemon el ĝiaj speguloj; programistaj iloj kiel npm, pip kaj Go sekvas post via sekva rekomenco.

### Helpo se vi blokiĝis

Se vi blokiĝis, vi kutime povas trovi iun preta helpi en la kanalo _#omarchy-help_ en [la komunuma Discord](https://omarchy.org/discord).
