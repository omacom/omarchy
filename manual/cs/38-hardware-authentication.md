# Hardwarové ověřování

Nemusíte pokaždé zadávat heslo. Omarchy vás může ověřit pomocí snímače otisků prstů ve vašem laptopu nebo bezpečnostního klíče FIDO2. Obojí nastavíte z nabídky Omarchy (`Super + Space`).

| | Otisk prstu | Klíč FIDO2 |
| --- | --- | --- |
| Odemknutí ze zamykací obrazovky | Ano | Ne |
| `sudo` v terminálu | Ano | Ano |
| Systémové výzvy k autorizaci | Ano | Ano |

### Ověřování otiskem prstu

Spusťte _Nastavení > Zabezpečení > Otisk prstu_ v nabídce Omarchy. Otevře se otisk prstu přes celou obrazovku, který se vyplňuje, jak přikládáte prst na snímač. Na pozadí Omarchy nainstaluje balíček pro otisky prstů, zaznamená váš otisk a ověří ho.

Od té chvíle můžete otisk prstu používat k odemknutí ze zamykací obrazovky (kterou vyvoláte pomocí `Super + Ctrl + L`), k přechodu do režimu sudo a k autorizaci systémových výzev.

Pár věcí, které byste měli vědět:

- Jakmile zamykací obrazovka vypne displej, snímač se uspí kvůli úspoře energie, takže obrazovku před dotykem snímače probuďte libovolnou klávesou nebo touchpadem.
- Když je víko laptopu zavřené, výzva k otisku prstu se automaticky přeskočí, takže přejdete rovnou k výzvě k zadání hesla, místo abyste čekali na snímač, na který nemůžete dosáhnout.
- Pokud jinak potřebujete pracovat na externí klávesnici, která snímač nemá, stiskněte `Ctrl + C`, když vás `sudo` vyzve k otisku prstu.

Ověřování otiskem prstu odstraníte pomocí _Odstranit > Zabezpečení > Otisk prstu_.

### Ověřování pomocí FIDO2

Pokud používáte zařízení FIDO2, nastavte ho pomocí _Nastavení > Zabezpečení > Fido2_. Pokrývá `sudo` a systémové výzvy k autorizaci, ale ne odemykání počítače.

Odstraníte ho pomocí _Odstranit > Zabezpečení > Fido2_.
