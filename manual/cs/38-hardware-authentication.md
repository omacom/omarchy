# Hardwarové ověřování

Heslo nemusíte zadávat pokaždé. Omarchy vás může ověřit pomocí snímače otisků prstů ve vašem notebooku nebo bezpečnostního klíče FIDO2. Obojí nastavíte z nabídky Omarchy (`Super + Space`).

| | Otisk prstu | Klíč FIDO2 |
| --- | --- | --- |
| Odemknutí ze zamykací obrazovky | Ano | Ne |
| `sudo` v terminálu | Ano | Ano |
| Systémové výzvy k autorizaci | Ano | Ano |

### Ověřování otiskem prstu

V nabídce Omarchy spusťte _Nastavení > Zabezpečení > Otisk prstu_. Otevře se otisk prstu přes celou obrazovku, který se postupně vyplňuje, jak přikládáte prst na snímač. Na pozadí Omarchy nainstaluje balíček pro otisky prstů, zaznamená váš otisk a ověří ho.

Od té chvíle můžete otisk prstu používat k odemknutí ze zamykací obrazovky (kterou vyvoláte pomocí `Super + Ctrl + L`), k přechodu do režimu sudo a k autorizaci systémových výzev.

Několik věcí, které je dobré vědět:

- Jakmile zamykací obrazovka vypne displej, snímač se kvůli úspoře energie uspí, takže obrazovku před přiložením prstu probuďte libovolnou klávesou nebo touchpadem.
- Když je víko notebooku zavřené, výzva k otisku prstu se automaticky přeskočí, takže přejdete rovnou k výzvě k zadání hesla, místo abyste čekali na snímač, na který nedosáhnete.
- Pokud jinak potřebujete pracovat na externí klávesnici, která snímač nemá, stiskněte `Ctrl + C`, když vás `sudo` vyzve k otisku prstu.

Ověřování otiskem prstu odstraníte pomocí _Odstranit > Zabezpečení > Otisk prstu_.

### Ověřování klíčem FIDO2

Pokud používáte zařízení FIDO2, nastavte ho pomocí _Nastavení > Zabezpečení > Bezpečnostní klíč_. Pokrývá `sudo` a systémové výzvy k autorizaci, ale neodemyká počítač.

Odstraníte ho pomocí _Odstranit > Zabezpečení > Bezpečnostní klíč_.
