# Windows VM

Kai yra Windows programa, be kurios tiesiog negalite apsieiti, pavyzdžiui, Microsoft Office, galite paleisti Windows 11 virtualioje mašinoje (VM) tiesiog savo Omarchy darbalaukyje. Ji skirta įprastoms programoms: nėra GPU perdavimo, todėl ji netinka žaidimams ar vaizdo įrašų redagavimui. Ji prieinama tik x86_64 kompiuteriuose.

## Diegimas

Prieš pradėdami patikrinkite du dalykus:

- **Virtualizacija.** Jūsų kompiuteriui reikia KVM – į Linux įdiegtos virtualizacijos, kurią palaiko dauguma kompiuterių. Kartais ji išjungta BIOS, ir diegimo programa praneš, jei taip yra.
- **Vieta diske.** Jums reikia tiek, kiek skiriate Windows, ir dar apie 10GB pačiam atvaizdui.

Tada:

1. Omarchy meniu (`Super + Space`) pasirinkite _Diegti > Windows_.
2. Nurodykite, kiek RAM, kiek CPU branduolių ir kiek vietos diske skirti (64GB ar daugiau yra protinga apatinė riba).
3. Pasirinkite Windows naudotojo vardą ir slaptažodį. Palikite juos tuščius ir gausite `docker` / `admin`.
4. Palaukite, kol baigsis atsisiuntimas. 10-15 minučių yra normalu, o eigą galite stebėti naršyklėje adresu `http://127.0.0.1:8006`. Prieš atidarydama konsolę naršyklė paprašys to paties naudotojo vardo ir slaptažodžio.

![Windows darbalaukis su atidaryta Outlook, veikiantis lange Omarchy sistemoje](images/windows-vm.webp)

## Naudojimas

Kai ji bus įdiegta, Omarchy meniu (`Super + Space`) paleiskite _Windows_. Tai paleidžia VM, jei ji dar neveikia, ir prijungia jus prie jos visame ekrane per RDP – pačios Windows nuotolinio darbalaukio protokolą. Šaltam paleidimui skirkite 15-30 sekundžių.

Seansas perduoda garsą, jūsų mikrofoną ir bendrą iškarpinę, todėl teksto kopijavimas tarp Linux ir Windows tiesiog veikia. Skiriamoji geba prisitaiko prie jūsų lango, o Omarchy perduoda jūsų ekrano mastelį, todėl HiDPI ekrane vaizdas nėra neryški bala.

Kai uždarote langą, VM automatiškai išsijungia. Jei verčiau norite palikti ją veikiančią, tarkime, joje kažkas dirba, paleiskite ją komanda `omarchy windows vm launch --keep-alive`.

Likę valdikliai yra toje pačioje komandoje:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Failų bendrinimas

Katalogas `~/Windows` jūsų namų kataloge automatiškai bendrinamas su VM. Dėkite ten failus, jei norite, kad jie būtų pasiekiami Windows. Pačios VM virtualusis diskas yra `~/.windows`.

Windows negali pasiekti nieko kito jūsų failų sistemoje, todėl esate saugūs nuo bet ko bjauraus Windows pusėje. Niekas jūsų tinkle taip pat negali pasiekti Windows: jos prievadai atsako tik localhost, o žiniatinklio konsolė 8006 prievade prašo Windows naudotojo vardo ir slaptažodžio, todėl kita vietinė paskyra negali valdyti VM.

Abu aplankai gali būti simbolinės nuorodos į jums priklausančius katalogus, o tai patogu, kai norite virtualųjį diską laikyti didesniame diske. Diegimo programa matuoja laisvą vietą failų sistemoje, kurioje iš tikrųjų yra `~/.windows`. Laikykite juos kaip atskirus katalogus ir nedėkite vieno į kitą: šalinant ištuštinamas disko katalogas ir paliekamas bendrinamas, o Omarchy atsisako ką nors šalinti, jei negali jų atskirti.

## Licencijavimas

Įdiegta versija yra Windows 11 Pro, neaktyvuota. Norėdami naudoti ribojamas funkcijas, jums reikės savo licencijos rakto.

Jei šis kompiuteris buvo pristatytas su Windows, OEM raktas vis dar yra programinėje aparatinėje įrangoje net ir įdiegus Omarchy. Atsispausdinkite jį komanda `omarchy windows key`. Tas raktas susietas su šiuo kompiuteriu. Jis aktyvuos Windows, iš naujo įdiegtą šioje aparatinėje įrangoje, bet paprastai neaktyvuos VM.

## Keitimas arba šalinimas

Norėdami vėliau pakeisti išteklių paskirstymą, terminale paleiskite `omarchy windows vm install` – ji perrašo VM konfigūraciją pagal jūsų atsakymus.

VM Docker Compose failas yra `/var/lib/omarchy/windows/docker-compose.yml` ir priklauso root, todėl procesas, veikiantis jūsų vardu, negali jo perrašyti. Jei reikia jį redaguoti ranka (pavyzdžiui, prijungti USB įrenginį), redaguokite jį su `sudo` ir visas parinktis žiūrėkite [Dockur Windows projekte](https://github.com/dockur/windows).

Norėdami atsikratyti visko, Omarchy meniu naudokite _Šalinti > Windows_. Tai ištrina VM diską `~/.windows` ir viską, kas įdiegta Windows viduje, todėl pirmiausia nukopijuokite iš VM viską, ko jums reikia. Jūsų bendrinamas `~/Windows` aplankas paliekamas ramybėje.
