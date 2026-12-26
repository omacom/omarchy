# Windows VM

Kai yra Windows programa, kurios jums būtinai reikia, pavyzdžiui, Microsoft Office, galite paleisti Windows 11 virtualioje mašinoje (VM) tiesiai savo Omarchy darbalaukyje. Ji skirta įprastoms programoms: GPU perdavimo nėra, todėl ji netinka žaidimams ar vaizdo įrašų redagavimui. Ji prieinama x86_64 ir aarch64 kompiuteriuose (įdiegiant Windows 11 on Arm aarch64 kompiuteriuose, įskaitant Apple Silicon Mac kompiuterius su Omarchy).

## Diegimas

Prieš pradėdami patikrinkite du dalykus:

- **Virtualizacija.** Jūsų kompiuteriui reikia KVM, į Linux integruotos virtualizacijos, kurią palaiko dauguma kompiuterių. x86_64 kompiuteriuose ji kartais būna išjungta BIOS; aarch64 kompiuteriuose Linux turi būti paleista su prieiga prie hypervisor režimo (EL2). Diegimo programa praneš, jei KVM neprieinama.
- **Vieta diske.** Jums reikia tiek vietos, kiek skiriate Windows, ir dar apie 10GB pačiam atvaizdui.

Tada:

1. Omarchy meniu (`Super + Space`) pasirinkite _Install > Windows_.
2. Nurodykite, kiek RAM, kiek CPU branduolių ir kiek vietos diske skirti (64GB ar daugiau yra protinga apatinė riba).
3. Pasirinkite Windows naudotojo vardą ir slaptažodį. Palikite juos tuščius ir gausite `docker` / `admin`.
4. Palaukite, kol bus atsisiųsta. 10-15 minučių yra normalu, o eigą galite stebėti naršyklėje adresu `http://127.0.0.1:8006`. Prieš atidarydama konsolę naršyklė paprašys to paties naudotojo vardo ir slaptažodžio.

![Windows darbalaukis su atidaryta Outlook, veikiantis lange Omarchy aplinkoje](images/windows-vm.webp)

## Naudojimas

Kai ji įdiegta, paleiskite _Windows_ iš Omarchy meniu (`Super + Space`). Tai paleidžia VM, jei ji dar neveikia, ir prijungia jus prie jos per visą ekraną naudojant RDP, pačios Windows nuotolinio darbalaukio protokolą. Šaltam paleidimui skirkite 15-30 sekundžių.

Seansas perduoda garsą, jūsų mikrofoną ir bendrą iškarpinę, todėl tekstą tarp Linux ir Windows kopijuoti tiesiog veikia. Raiška prisitaiko prie jūsų lango, o Omarchy perduoda jūsų ekrano mastelį, todėl HiDPI ekrane vaizdas nėra išsiliejusi betvarkė.

Kai uždarote langą, VM automatiškai išsijungia. Jei verčiau paliktumėte ją veikti, tarkime, joje kažkas dirba, vietoj to paleiskite ją su `omarchy windows vm launch --keep-alive`.

Likę valdikliai yra toje pačioje komandoje:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Failų bendrinimas

Katalogas `~/Windows` jūsų namų kataloge automatiškai bendrinamas su VM. Dėkite ten failus, jei norite, kad juos pasiektų Windows. Pačios VM virtualusis diskas yra `~/.windows`.

Windows negali pasiekti nieko kito jūsų failų sistemoje, todėl esate saugūs nuo bet ko bjauraus Windows pusėje. Nieko jūsų tinkle taip pat negali pasiekti Windows: jos prievadai atsako tik localhost, o žiniatinklio konsolė 8006 prievade prašo Windows naudotojo vardo ir slaptažodžio, todėl kita vietinė paskyra negali valdyti VM.

Abu aplankai gali būti simbolinės nuorodos į jums priklausančius katalogus, o tai patogu, kai virtualųjį diską norite laikyti didesniame diske. Diegimo programa matuoja laisvą vietą failų sistemoje, kurioje iš tikrųjų yra `~/.windows`. Laikykite juos kaip atskirus katalogus ir nedėkite vieno į kitą: pašalinant ištuštinamas disko katalogas ir paliekamas bendrinamas, o Omarchy atsisako ką nors pašalinti, jei negali jų atskirti.

## Licencijavimas

Įdiegta versija yra Windows 11 Pro, neaktyvuota. Norėdami naudoti ribojamas funkcijas, turėsite turėti savo licencijos raktą.

Jei šis kompiuteris buvo parduotas su Windows, OEM raktas vis dar yra programinėje aparatinėje įrangoje net įdiegus Omarchy. Išspausdinkite jį su `omarchy windows key`. Tas raktas susietas su šiuo kompiuteriu. Jis aktyvuos Windows, iš naujo įdiegtą šioje aparatinėje įrangoje, bet paprastai neaktyvuos VM.

## Keitimas arba pašalinimas

Norėdami vėliau pakeisti išteklių paskirstymą, terminale paleiskite `omarchy windows vm install` – tai perrašys VM konfigūraciją pagal jūsų atsakymus.

VM Docker Compose failas yra `/var/lib/omarchy/windows/docker-compose.yml` ir priklauso root, todėl jūsų vardu veikiantis procesas negali jo perrašyti. Jei reikia jį redaguoti ranka (pavyzdžiui, prijungti USB įrenginį), redaguokite jį su `sudo` ir visas parinktis žiūrėkite [Dockur Windows projekte](https://github.com/dockur/windows).

Norėdami atsikratyti visko, Omarchy meniu naudokite _Remove > Windows_. Tai ištrina VM diską `~/.windows` ir viską, kas įdiegta Windows viduje, todėl prieš tai iškopijuokite iš VM viską, ko jums reikia. Jūsų bendrinamas `~/Windows` aplankas paliekamas ramybėje.
