# Zīmols

Gan ekrānsaudzētājs, gan ekrāns Par rāda Omarchy logotipu, kas uzzīmēts ar teksta rakstzīmēm. To vari aizstāt ar sava uzņēmuma logotipu, savu mākslas darbu vai dažiem vārdiem. Abus var mainīt Omarchy izvēlnes sadaļā _Izskats > Zīmols_ (`Super + Space`).

### Ekrānsaudzētājs

Ekrānsaudzētāja logotipu maina sadaļā _Izskats > Zīmols > Ekrānsaudzētājs_. Tas ir ASCII logotips, tāpēc tekstu vari rediģēt tieši, bet vari tam iedot arī png vai svg attēlu, un Omarchy to pārveidos par ASCII. Izskatās diezgan forši.

![Ekrānsaudzētājs, kas animē Omarchy logotipu ar teksta rakstzīmēm](images/branding-screensaver.webp)

Tajā izvēlnē ir trīs ieraksti:

- **Rediģēt tekstu** atver `~/.config/omarchy/branding/screensaver.txt` tavā redaktorā. Raksti vai ielīmē, ko vien vēlies: ASCII mākslu, savu vārdu, rupju vārdu. Saglabā un aizver, un ekrānsaudzētājs tūlīt ieslēgsies, lai vari to apskatīt.
- **Iestatīt no attēla** atver failu izvēlni png vai svg failam, pārveido to par ASCII un parāda rezultātu. Logotipi ar skaidru siluetu der daudz labāk nekā fotogrāfijas.
- **Atjaunot noklusējumu** atgriež Omarchy logotipu.

### Ekrāns Par

Tās pašas trīs iespējas sadaļā _Izskats > Zīmols > Par_ ir paredzētas ekrānam _Par_, ko atver no Omarchy izvēlnes, un tās darbojas identiski. Fails ir `~/.config/omarchy/branding/about.txt`, un logs Par pēc katrām izmaiņām uzlec. Māksla ekrānam Par tiek pārveidota mazākā izmērā nekā ekrānsaudzētājam, jo tai jāietilpst logā, nevis jāaizpilda viss displejs.

Kamēr logs ir atvērts, ik pēc dažām sekundēm pāri mākslai pārslīd spilgti baltas gaismas josla. Arī tava paša māksla to iegūst, ja vien katra rakstzīme tajā ir vienas kolonnas platumā, kāda ir visa _Iestatīt no attēla_ radītā māksla. No emoji vai divu kolonnu platām rakstzīmēm veidota māksla paliek nekustīga, tāpat arī ekrāns, ja saglabā savu fastfetch konfigurāciju. Tā ir iecerēts, nevis kļūda.

![Ekrāns Par ar Omarchy logotipu blakus aparatūras un programmatūras informācijai](images/branding-about.webp)

### Attēlu konvertēšana pašrocīgi

Abas iespējas _Iestatīt no attēla_ vienkārši izsauc `omarchy transcode ascii`, ko vari palaist arī tieši, ja vēlies kontrolēt konvertēšanu:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Tas pieņem `--width` un `--height` termināļa kolonnās un rindās, `--mode` ar vērtību `braille` (noklusējums, un daudz smalkāks) vai `block`, `--threshold` procentos, kas nosaka, kuri pikseļi tiek uzskatīti par logotipa daļu, un `--invert`, ja tavs logotips ir gaišs uz tumša fona. Ja konvertēšana iznāk kā viens pleķis, parasti jāpagriež tieši slieksnis.

### Vārdi logotipa vietā

`omarchy ascii` zīmē tekstu ar Delta Corps Priest 1 — FIGlet fontu, ar kuru uzzīmēts arī pats Omarchy vārdiskais logotips —, tāpēc ekrānsaudzētājs var kaut ko pateikt, nevis rādīt attēlu:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Tas pieņem tekstu kā argumentus vai nolasa to no konveijera, ja argumentu nav. Fontā ir tikai burti un atstarpes, bez cipariem vai pieturzīmēm, tāpēc viss pārējais tiek izlaists, un komanda tev pasaka, kuras rakstzīmes tā izmeta.
