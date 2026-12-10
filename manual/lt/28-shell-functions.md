# Apvalkalo funkcijos

Omarchy pateikiama su apvalkalo funkcijų rinkiniu: trumpomis komandomis, kurias įvedate terminale ir kurios supaprastina įprastas užduotis bei apgaubia sudėtingus parametrų iškvietimus.

## Suspaudimas

- `compress [file/dir]`: Sukurti tar.gz archyvą iš failo / katalogo.
- `decompress [file.tar.gz]`: Išskleisti tar.gz failą.

## Diskai

- `iso2sd [image.iso]`: Sukurti paleidžiamąją laikmeną SD kortelėje naudojant nurodytą iso failą ir interaktyviai pasirenkant diską.
- `format-drive [device] [name]`: Suformatuoti visą diską į vieną exFAT skaidinį (kuris veikia ir Windows, ir macOS). Paleiskite be argumentų, kad pamatytumėte galimus diskus. Atsargiai!

## Kūrimo išdėstymai

Akimirksniu sukuriami kelių polangių kūrimo išdėstymai Tmux. Žiūrėkite [Tmux išdėstymo funkcijos](25-terminal.md#tmux-layout-functions), kaip atrodo kiekvienas iš jų.

- `tdl [ai]`: Sukurti Tmux Dev Layout su jūsų redaktoriumi, AI agentu ir terminalu. Naudokite agentų slapyvardžius, pavyzdžiui, `tdl c` opencode arba `tdl cx` Claude Code, arba perduokite antrą agentą, kad paleistumėte abu, pavyzdžiui, `tdl c cx`. Nustatykite terminalo redaktorių, pavyzdžiui, Neovim, skiltyje _Setup > Defaults > Editor_, kad jis būtų kairiajame polangyje; Plain atsidaro atskirame lange.
- `tds`: Sukurti Tmux Dev Square su Neovim, skirtumų stebėjimu (per `hunk diff --watch`), terminalu ir opencode. Pirmiausia įdiekite Hunk iš _Install > CLI_ ir OpenCode iš _Install > AI > CLI_.
- `tdlm [ai]`: Sukurti `tdl` langą kiekvienam pakatalogiui dabartiniame kataloge.
- `tsl [count] [command]`: Sukurti spiečių polangių, išdėstytų tinkleliu, kuriuose visuose vykdoma ta pati komanda (puikiai tinka AI agentams).

Tie patys išdėstymai galimi ir [Herdr](29-tuis.md#herdr) kaip `hdl`, `hds`, `hdlm` ir `hsl`.

## Git „worktree“

„Worktree“ yra antra to paties repozitorijos kopija atskirame kataloge, todėl galite vienu metu dirbti su dviem šakomis.

- `ga [branch]`: Sukurti naują „worktree“ ir šaką šalia dabartinės repozitorijos ir į ją pereiti.
- `gd`: Pašalinti dabartinį „worktree“ ir jo šaką (pirmiausia paprašo patvirtinimo).

## Rsync stebėtojai

- `rsw [source] [destination]`: Paleisti foninį stebėtoją, kuris naudodamas rsync sinchronizuoja šaltinį į paskirties vietą, kai tik kas nors pasikeičia. Paskirties vieta gali būti nuotolinis kompiuteris, pavyzdžiui, `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Išvardyti visus aktyvius stebėtojus.
- `dsw`: Sustabdyti visus aktyvius stebėtojus.

## SSH prievadų peradresavimas

Idealiai tinka žiniatinklio kūrimui su localhost saugaus konteksto privilegijomis nuotoliniame kompiuteryje.

- `fip`: Peradresuoti vieną ar daugiau prievadų iš nuotolinio kompiuterio į localhost per SSH.
- `dip`: Atjungti vieną ar daugiau peradresuotų prievadų.
- `lip`: Išvardyti visus aktyvius SSH prievadų peradresavimus.

Tarkime, paleidžiate kūrimo serverį prievadu `3000` kompiuteryje, pasiekiamame kaip `nyc-dev`, tada galite paleisti `fip nyc-dev 3000`, kad peradresuotumėte tą prievadą, todėl `localhost:3000` iš tikrųjų pasiekia `nyc-dev:3000`, bet nereikia SSL sertifikatų saugiam kontekstui, reikalingam, pavyzdžiui, „web socket“ ar panašiems dalykams testuoti, sukurti.

## SSH pakartotinis prisijungimas

Pats `ssh` yra apgaubtas funkcija, kuri sutvarko terminalą, jei ryšys nutrūksta, kai jį yra užvaldęs nuotolinis Tmux, Herdr ar redaktorius, ir tada automatiškai prisijungia iš naujo, kai interaktyvi sesija nutrūksta (`Ctrl + C` sustabdo pakartotinių bandymų ciklą).
