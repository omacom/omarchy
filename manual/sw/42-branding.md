# Nembo

Kiokoa-skrini na skrini ya About zote huonyesha nembo ya Omarchy, iliyochorwa kwa herufi za maandishi. Unaweza kuibadilisha na nembo ya kampuni yako, sanaa yako mwenyewe, au maneno machache. Zote mbili hubadilishwa chini ya _Muonekano > Nembo_ katika menyu ya Omarchy (`Super + Space`).

### Kiokoa-skrini

Badilisha nembo ya kiokoa-skrini chini ya _Muonekano > Nembo > Kiokoa-skrini_. Ni nembo ya ASCII, hivyo unaweza kuhariri maandishi moja kwa moja, lakini unaweza pia kuipa picha ya png au svg, na Omarchy huibadilisha kuwa ASCII. Inaonekana kali sana.

![Kiokoa-skrini kikihuisha nembo ya Omarchy kwa herufi za maandishi](images/branding-screensaver.webp)

Kuna vipengee vitatu katika menyu hiyo:

- **Hariri Maandishi** hufungua `~/.config/omarchy/branding/screensaver.txt` katika kihariri chako. Andika au bandika chochote unachotaka: sanaa ya ASCII, jina lako, neno la matusi. Hifadhi na uondoke, na kiokoa-skrini huwaka mara moja ili uweze kukiona.
- **Weka Kutoka kwenye Picha** hufungua kichagua faili kwa ajili ya png au svg, huibadilisha kuwa ASCII, na kukuonyesha matokeo. Nembo zenye umbo lililo wazi hufanya kazi vizuri zaidi kuliko picha za kawaida.
- **Rejesha Chaguo-msingi** huirudisha nembo ya Omarchy.

### Skrini ya About

Chaguo hizo hizo tatu ziko chini ya _Muonekano > Nembo > About_ kwa ajili ya skrini ya _About_ unayoipata kutoka kwenye menyu ya Omarchy, na hufanya kazi kwa njia ile ile kabisa. Faili ni `~/.config/omarchy/branding/about.txt`, na dirisha la About hujitokeza baada ya kila mabadiliko. Sanaa ya About hubadilishwa kuwa saizi ndogo zaidi kuliko ya kiokoa-skrini, kwa kuwa inapaswa kutoshea kwenye dirisha badala ya kuijaza skrini yako yote.

Dirisha likiwa wazi, mkanda wa mwanga mweupe mkali hupita kwenye sanaa kila baada ya sekunde chache. Sanaa yako mwenyewe pia huupata, mradi kila herufi iliyomo ina upana wa safu moja, ambavyo chochote kinachotengenezwa na _Weka Kutoka kwenye Picha_ huwa hivyo. Sanaa iliyotengenezwa kwa emoji au herufi zenye upana maradufu hubaki tuli, na skrini pia hubaki hivyo ukiwa na usanidi wako mwenyewe wa fastfetch. Hiyo ni kwa makusudi, si hitilafu.

![Skrini ya About ikiwa na nembo ya Omarchy kando ya maelezo ya vifaa na programu](images/branding-about.webp)

### Kubadilisha picha mwenyewe

Chaguo zote mbili za _Weka Kutoka kwenye Picha_ zinaita tu `omarchy transcode ascii`, ambayo unaweza kuiendesha moja kwa moja ukitaka udhibiti wa ubadilishaji:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Inachukua `--width` na `--height` kwa safu na mistari ya terminal, `--mode` ya ama `braille` (chaguo-msingi, na yenye undani zaidi) au `block`, asilimia ya `--threshold` kwa ajili ya kuamua ni pikseli zipi huhesabiwa kama sehemu ya nembo, na `--invert` kwa wakati nembo yako ni nyepesi kwenye mandharinyuma meusi. Ubadilishaji ukitoka kama donge, threshold kwa kawaida ndicho kigezo cha kurekebisha.

### Maneno badala ya nembo

`omarchy ascii` huchora maandishi kwa Delta Corps Priest 1, fonti ya FIGlet ambayo neno-nembo la Omarchy lenyewe limechorwa kwayo, hivyo kiokoa-skrini kinaweza kusema kitu badala ya kuonyesha picha:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Inachukua maandishi kama hoja, au huyasoma kutoka kwenye pipe isipopewa yoyote. Fonti ina herufi na nafasi pekee, hakuna tarakimu wala alama za uakifishaji, hivyo chochote kingine huachwa nje, na amri hukueleza ni herufi zipi ilizoziacha.
