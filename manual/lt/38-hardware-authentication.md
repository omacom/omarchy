# Aparatinės įrangos autentifikavimas

Jums nereikia kiekvieną kartą įvesti slaptažodžio. Omarchy gali jus autentifikuoti naudodama jūsų nešiojamojo kompiuterio piršto atspaudų jutiklį arba FIDO2 saugos raktą. Abu nustatomi iš Omarchy meniu (`Super + Space`).

| | Piršto atspaudas | FIDO2 raktas |
| --- | --- | --- |
| Atrakinimas iš užrakinimo ekrano | Taip | Ne |
| `sudo` terminale | Taip | Taip |
| Sistemos autorizavimo užklausos | Taip | Taip |

### Autentifikavimas piršto atspaudu

Omarchy meniu paleiskite _Nustatymas > Sauga > Piršto atspaudas_. Atsidarys viso ekrano piršto atspaudo vaizdas, kuris užsipildys jums liečiant jutiklį. Fone Omarchy įdiegia piršto atspaudų paketą, surenka jūsų atspaudą ir jį patvirtina.

Nuo tada piršto atspaudu galėsite atrakinti kompiuterį iš užrakinimo ekrano (kurį galite įjungti paspaudę `Super + Ctrl + L`), įjungti sudo režimą ir autorizuoti sistemos užklausas.

Keli dalykai, kuriuos verta žinoti:

- Kai užrakinimo ekranas išjungia ekraną, jutiklis ilsisi, kad taupytų energiją, todėl prieš jį liesdami pažadinkite ekraną bet kuriuo klavišu arba jutikliniu kilimėliu.
- Kai jūsų nešiojamojo kompiuterio dangtis uždarytas, piršto atspaudo užklausa automatiškai praleidžiama, todėl iškart pereinate prie slaptažodžio užklausos, užuot laukę jutiklio, kurio negalite pasiekti.
- Jei jums tenka dirbti su išorine klaviatūra, kurioje nėra jutiklio, paspauskite `Ctrl + C`, kai `sudo` paprašys jūsų piršto atspaudo.

Autentifikavimą piršto atspaudu pašalinkite naudodami _Šalinimas > Sauga > Piršto atspaudas_.

### Autentifikavimas naudojant FIDO2

Jei naudojate FIDO2 įrenginį, nustatykite jį naudodami _Nustatymas > Sauga > Saugos raktas_. Jis veikia su `sudo` ir sistemos autorizavimo užklausomis, bet ne su kompiuterio atrakinimu.

Pašalinkite jį naudodami _Šalinimas > Sauga > Saugos raktas_.
