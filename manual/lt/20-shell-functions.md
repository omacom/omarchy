# Apvalkalo funkcijos

Omarchy pateikiama su apvalkalo funkcijų rinkiniu, skirtu supaprastinti įprastas užduotis ir paslėpti sudėtingus parametrų iškvietimus.

## Glaudinimas

- `compress [file/dir]`: Sukuria tar.gz archyvą iš failo / katalogo.
- `decompress [file.tar.gz]`: Išskleidžia tar.gz failą.

## Diskai

- `iso2sd [image.iso]`: Sukuria paleidžiamąjį diską SD kortelėje naudodama nurodytą iso failą ir interaktyviai pasirinkdama diską.
- `format-drive [device] [name]`: Suformatuoja visą diską su viena exFAT pertvara (kuri veikia ir Windows, ir macOS). Paleiskite be argumentų, kad pamatytumėte galimus diskus. Būkite atsargūs!

## Kūrimo išdėstymai

Akimirksniu sukuriami kelių skydelių kūrimo išdėstymai, skirti tmux:

- `tdl [ai]`: Sukurkite Tmux Dev Layout su savo redaktoriumi, AI agentu ir terminalu. Naudokite agentų slapyvardžius, pavyzdžiui, `tdl c`, skirtą opencode, arba `tdl cx`, skirtą Claude Code, arba perduokite antrą agentą, kad paleistumėte abu, pavyzdžiui, `tdl c cx`. Nustatykite terminalo redaktorių, tokį kaip Neovim, skiltyje _Setup > Defaults > Editor_, kad jis būtų kairiajame skydelyje; Plain atsidaro atskirame lange.
- `tds`: Sukurkite Tmux Dev Square su Neovim, skirtumų stebėjimu (per `hunk diff --watch`), terminalu ir opencode. Pirmiausia įdiekite Hunk iš _Install > CLI_ ir OpenCode iš _Install > AI > CLI_.
- `tdlm [ai]`: Sukuria `tdl` langą kiekvienam pakatalogiui dabartiniame kataloge.
- `tsl [count] [command]`: Sukuria skydelių spiečių, išdėstytą tinkleliu, visuose vykdoma ta pati komanda (puikiai tinka AI agentams).

Tie patys išdėstymai prieinami Herdr kaip `hdl`, `hds`, `hdlm` ir `hsl`.

## Git worktree

- `ga [branch]`: Sukuria naują worktree ir šaką šalia dabartinės saugyklos ir pereina į ją.
- `gd`: Pašalina dabartinį worktree ir jo šaką (pirmiausia paprašo patvirtinimo).

## Rsync stebėtojai

- `rsw [source] [destination]`: Paleidžia foninį stebėtoją, kuris sinchronizuoja šaltinį į paskirties vietą naudodamas rsync, kai kas nors pasikeičia. Paskirties vieta gali būti nuotolinis kompiuteris, pavyzdžiui, `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Išvardija visus aktyvius stebėtojus.
- `dsw`: Sustabdo visus aktyvius stebėtojus.

## SSH prievadų persiuntimas

Idealiai tinka žiniatinklio kūrimui su localhost saugaus konteksto teisėmis nuotoliniame kompiuteryje.

- `fip`: Persiunčia vieną ar kelis prievadus iš nuotolinio kompiuterio į localhost per SSH.
- `dip`: Atjungia vieną ar kelis persiųstus prievadus.
- `lip`: Išvardija visus aktyvius SSH prievadų persiuntimus.

Tarkime, paleidžiate kūrimo serverį prievade `3000` kompiuteryje, pasiekiamame kaip `nyc-dev`, tada galite paleisti `fip nyc-dev 3000`, kad persiųstumėte tą prievadą, todėl `localhost:3000` iš tikrųjų pasiekia `nyc-dev:3000`, bet nereikia SSL sertifikatų, kad būtų sukurtas saugus kontekstas, reikalingas, pavyzdžiui, web sockets testavimui ar panašiai.

## Pakartotinis SSH prisijungimas

Pats `ssh` yra apgaubtas funkcija, kuri sutvarko terminalą, jei ryšys nutrūksta, kol nuotolinis tmux, Herdr arba redaktorius jį yra perėmęs, ir tada automatiškai prisijungia iš naujo, kai interaktyvi sesija nutrūksta (Ctrl-C sustabdo pakartotinių bandymų ciklą).
