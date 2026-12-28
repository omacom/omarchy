# Υποστηριζόμενο υλικό και εικονικές μηχανές

Σε έναν υπολογιστή με επεξεργαστή Intel ή AMD, εγκαθιστάς το Omarchy με το x86 ISO όπως περιγράφεται στο [Εγκατάσταση του Omarchy](02-getting-started.md). Αυτό το κεφάλαιο καλύπτει όλα τα υπόλοιπα: τις μηχανές ARM και Mac που υποστηρίζει το Omarchy, πώς να το δοκιμάσεις σε μια εικονική μηχανή, και τα projects της κοινότητας που το πάνε ακόμα παραπέρα.

## Υποστηριζόμενες μηχανές

| Μηχάνημα | Πώς γίνεται η εγκατάσταση | Σημειώσεις |
| --- | --- | --- |
| Mac με Apple Silicon (M1, M2, M3, και το MacBook Neo) | Από το macOS, δίπλα στο macOS | Δες [Το Omarchy για Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac με Intel | x86 ISO | Αντικαθιστά το macOS. Δες [Mac με Intel](05-mac-support.md#intel-macs) |
| Φορητοί υπολογιστές NVIDIA RTX Spark | ARM ISO | Δες [παρακάτω](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Δες [παρακάτω](#nvidia-dgx-spark) |
| Φορητοί υπολογιστές Snapdragon | Snapdragon ISO | Δες [παρακάτω](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth και οθόνες έως 1440p |

### Φορητοί υπολογιστές NVIDIA RTX Spark

Το ASUS ProArt P14 και το Dell XPS 16 Creator Edition υποστηρίζονται πλήρως. Κάνε εγκατάσταση με το ARM ISO, όπως στο [Εγκατάσταση του Omarchy](02-getting-started.md).

Ενημέρωσε πρώτα το firmware του φορητού υπολογιστή: με firmware πριν από την επίσημη κυκλοφορία η NVIDIA GPU δεν μπορεί να ξεκινήσει, και η επιφάνεια εργασίας σχεδιάζεται από τον επεξεργαστή αντί γι' αυτήν.

### NVIDIA DGX Spark

Το DGX Spark τρέχει την πλήρη επιφάνεια εργασίας Omarchy, οπότε μπορεί να είναι ο καθημερινός σου υπολογιστής καθώς και ένα μηχάνημα για [τοπικά μοντέλα](32-ai.md#local-models). Κάνε εγκατάσταση με το ARM ISO. Η αναστολή λειτουργίας και η αδρανοποίηση είναι απενεργοποιημένες σε αυτό το μηχάνημα, δες [ενέργεια, αναστολή και αδρανοποίηση](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Φορητοί υπολογιστές Snapdragon

Κάνε εγκατάσταση με το Snapdragon ISO. Το Omarchy εγκαθιστά το firmware ήχου, μπαταρίας και γραφικών για το μοντέλο σου, οπότε δουλεύει ακόμα και σε ένα μηχάνημα που δεν είχε ποτέ Windows.

| Πόσο καλά | Μοντέλα |
| --- | --- |
| Καλύτερη υποστήριξη | ASUS Zenbook A14 και Zenbook A16 |
| Αμέσως μετά | Lenovo Yoga Slim 7x |
| Δουλεύουν επίσης | ASUS Zenbook 14, Vivobook S 15 και S 16, και ProArt PZ13; Lenovo IdeaPad Slim 5x και IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, και Surface Pro 11; HP OmniBook X 14 και OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Δες [Are We ARM Yet?](https://arewearmyet.com/) για περισσότερα.

### Raspberry Pi 4

Το Raspberry Pi 4 Model B τρέχει το Omarchy από το ARM ISO, με Bluetooth και οθόνες έως 1440p.

## Εικονικές μηχανές

Μια εικονική μηχανή (VM) σου επιτρέπει να δοκιμάσεις το Omarchy μέσα στο λειτουργικό σύστημα που ήδη τρέχεις, χωρίς να εγκαταστήσεις τίποτα στον δίσκο σου.

| Πού | Πώς |
| --- | --- |
| Mac με Apple Silicon | Το [Try Omarchy](https://github.com/omacom/try-omarchy) τρέχει το Omarchy σε μια εικονική μηχανή σε οποιοδήποτε Mac με Apple Silicon με macOS 15 ή νεότερο, χωρίς να χρειάζεται να κάνεις κατάτμηση ή να εγκαταστήσεις κάτι δίπλα στο macOS |
| VirtualBox | [Μπορείς να τρέξεις το Omarchy και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/176), αλλά η απόδοση μάλλον δεν θα είναι σπουδαία |
| VMware Workstation σε Windows 11 | [Το Omarchy έχει στηθεί και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/572) |

Μπορείς επίσης να δοκιμάσεις το Omarchy σε έναν πραγματικό υπολογιστή χωρίς να το εγκαταστήσεις: πάτα `Space` στην οθόνη καλωσορίσματος του προγράμματος εγκατάστασης, όπως περιγράφεται στο [Εγκατάσταση του Omarchy](02-getting-started.md).

## Projects της κοινότητας

Αυτά είναι φτιαγμένα από μέλη της κοινότητας, όχι από το ίδιο το Omarchy.

### Steam Deck

Το Steam Deck τρέχει Arch, που σημαίνει ότι μπορείς να τρέξεις το Omarchy στο Steam Deck σου. Ο Altynbek Orumbayev έχει [ένα πλήρες script εγκατάστασης και μια εξήγηση για το πώς να το κάνεις](https://github.com/aorumbayev/deckarchy). Πόσο ωραίο είναι αυτό!

### NixOS

Το Omarchy είναι στην πραγματικότητα Arch + Hyprland, αλλά ο Henry Sipp έχει [μεταφέρει την ουσία του setup στο NixOS](https://github.com/henrysipp/omarchy-nix). Οπότε αν έχεις κολλήσει με το Nix, να ένα καλό σημείο εκκίνησης. Μπορεί να μένει ή να μη μένει ενημερωμένο με τις τελευταίες αλλαγές του Omarchy, αλλά είναι αρκετά ωραίο παρ' όλα αυτά!

## Κάτι άλλο!

Αν προσπαθείς να βάλεις το Omarchy να τρέξει σε μια διαμόρφωση που δεν καλύπτεται εδώ, μπες στο κανάλι #omarchy-on-other στο [Discord της κοινότητας](https://discord.gg/tXFUdasqhY).
