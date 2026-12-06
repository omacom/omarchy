# Aparatinės įrangos tapatumo patvirtinimas

Neturite kaskart vesti slaptažodžio. Omarchy gali patvirtinti jūsų tapatybę naudodama jūsų nešiojamojo kompiuterio piršto antspaudo jutiklį arba FIDO2 saugos raktą. Abu nustatomi Omarchy meniu (`Super + Space`).

| | Piršto antspaudas | FIDO2 raktas |
| --- | --- | --- |
| Atrakinimas iš užrakinimo ekrano | Taip | Ne |
| `sudo` terminale | Taip | Taip |
| Sistemos autorizavimo užklausos | Taip | Taip |

### Piršto antspaudo tapatumo patvirtinimas

Omarchy meniu paleiskite _Setup > Security > Fingerprint_. Atsidarys viso ekrano piršto antspaudas, kuris užsipildys jums liečiant jutiklį. Fone Omarchy įdiegs piršto antspaudų paketą, nuskaitys jūsų antspaudą ir jį patikrins.

Nuo tada piršto antspaudu galėsite atrakinti kompiuterį iš užrakinimo ekrano (kurį galite įjungti paspaudę `Super + Ctrl + L`), įjungti sudo režimą ir patvirtinti sistemos užklausas.

Keletas dalykų, kuriuos verta žinoti:

- Kai užrakinimo ekranas išjungs ekraną, jutiklis ims ilsėtis, kad taupytų energiją, todėl prieš liesdami jį pažadinkite ekraną bet kuriuo klavišu arba jutikliniu kilimėliu.
- Kai nešiojamojo kompiuterio dangtis uždarytas, piršto antspaudo užklausa automatiškai praleidžiama, todėl iškart pereisite prie slaptažodžio užklausos, užuot laukę jutiklio, kurio negalite pasiekti.
- Jei tenka dirbti su išorine klaviatūra, kurioje jutiklio nėra, paspauskite `Ctrl + C`, kai `sudo` paprašys jūsų piršto antspaudo.

Pašalinkite piršto antspaudo tapatumo patvirtinimą pasirinkę _Remove > Security > Fingerprint_.

### FIDO2 tapatumo patvirtinimas

Jei naudojate FIDO2 įrenginį, nustatykite jį pasirinkę _Setup > Security > Fido2_. Jis veikia su `sudo` ir sistemos autorizavimo užklausomis, bet ne su kompiuterio atrakinimu.

Pašalinkite jį pasirinkę _Remove > Security > Fido2_.
