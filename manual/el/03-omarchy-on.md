# Υποστηριζόμενο υλικό και εικονικές μηχανές

Σε ένα PC με επεξεργαστή Intel ή AMD, εγκαθιστάτε το Omarchy με το x86 ISO, όπως περιγράφεται στο [Εγκατάσταση του Omarchy](02-getting-started.md). Αυτό το κεφάλαιο καλύπτει όλα τα υπόλοιπα: τα μηχανήματα ARM και τα Mac που υποστηρίζει το Omarchy, πώς να το δοκιμάσετε σε εικονική μηχανή και τα έργα της κοινότητας που το πηγαίνουν παραπέρα.

## Υποστηριζόμενα μηχανήματα

| Μηχάνημα | Πώς να το εγκαταστήσετε | Σημειώσεις |
| --- | --- | --- |
| Mac με Apple Silicon (M1, M2, M3 και το MacBook Neo) | Από το macOS, δίπλα στο macOS | Δείτε το [Omarchy για Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac με Intel | x86 ISO | Αντικαθιστά το macOS. Δείτε το [Mac με Intel](05-mac-support.md#intel-macs) |
| Φορητοί υπολογιστές NVIDIA RTX Spark | ARM ISO | Δείτε [παρακάτω](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Δείτε [παρακάτω](#nvidia-dgx-spark) |
| Φορητοί υπολογιστές Snapdragon | Snapdragon ISO | Δείτε [παρακάτω](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth και οθόνες έως 1440p |

### Φορητοί υπολογιστές NVIDIA RTX Spark

Τα ASUS ProArt P14 και Dell XPS 16 Creator Edition υποστηρίζονται πλήρως. Εγκαταστήστε με το ARM ISO, όπως στο [Εγκατάσταση του Omarchy](02-getting-started.md).

Ενημερώστε πρώτα το υλικολογισμικό του φορητού υπολογιστή: με υλικολογισμικό προ-κυκλοφορίας η NVIDIA GPU δεν μπορεί να ξεκινήσει και η επιφάνεια εργασίας σχεδιάζεται αντ' αυτού από τον επεξεργαστή.

### NVIDIA DGX Spark

Το DGX Spark εκτελεί την πλήρη επιφάνεια εργασίας του Omarchy, οπότε μπορεί να είναι ο καθημερινός σας υπολογιστής καθώς και ένα κουτί για [τοπικά μοντέλα](32-ai.md#local-models). Εγκαταστήστε με το ARM ISO. Η αναστολή λειτουργίας και η αδρανοποίηση είναι απενεργοποιημένες σε αυτό το μηχάνημα, δείτε το [ενέργεια, αναστολή λειτουργίας και αδρανοποίηση](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Φορητοί υπολογιστές Snapdragon

Εγκαταστήστε με το Snapdragon ISO. Το Omarchy εγκαθιστά το υλικολογισμικό ήχου, μπαταρίας και γραφικών για το μοντέλο σας, οπότε λειτουργεί ακόμη και σε μηχάνημα που δεν είχε ποτέ Windows.

Οι κορυφαίες επιλογές είναι τα **ASUS Zenbook A14** και **Zenbook A16**, με το **Lenovo Yoga Slim 7x** αμέσως μετά. Όλα τα επαληθευμένα μοντέλα:

| Γενιά | Μοντέλα |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) και Zenbook A16; HP OmniBook Ultra 14 και OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) και IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" και 15") και Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 και S 16, και ProArt PZ13; Dell XPS 13 9345 (συμπεριλαμβανομένου του Googlebook) και Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 και OmniBook 3 (14-hz0 και 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x και IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" και 15"), Surface Pro 11 και Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" και 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Για περισσότερα, δείτε το [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Το Raspberry Pi 4 Model B εκτελεί το Omarchy από το ARM ISO, με Bluetooth και οθόνες έως 1440p.

## Εικονικές μηχανές

Μια εικονική μηχανή (VM) σάς επιτρέπει να δοκιμάσετε το Omarchy μέσα στο λειτουργικό σύστημα που ήδη χρησιμοποιείτε, χωρίς να εγκαταστήσετε τίποτα στον δίσκο σας.

| Πού | Πώς |
| --- | --- |
| Mac με Apple Silicon | Το [Try Omarchy](https://github.com/omacom/try-omarchy) εκτελεί το Omarchy σε εικονική μηχανή σε οποιοδήποτε Mac με Apple Silicon με macOS 15 ή νεότερο, χωρίς να χρειάζεται να δημιουργήσετε διαμέρισμα ή να εγκαταστήσετε κάτι δίπλα στο macOS |
| VirtualBox | [Μπορείτε να εκτελέσετε το Omarchy και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/176), αλλά η απόδοση πιθανότατα δεν θα είναι σπουδαία |
| VMware Workstation σε Windows 11 | [Το Omarchy έχει επίσης εγκατασταθεί μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/572) |

Μπορείτε επίσης να δοκιμάσετε το Omarchy σε πραγματικό PC χωρίς να το εγκαταστήσετε: πατήστε `Space` στην οθόνη υποδοχής του προγράμματος εγκατάστασης, όπως περιγράφεται στο [Εγκατάσταση του Omarchy](02-getting-started.md).

## Έργα της κοινότητας

Αυτά έχουν δημιουργηθεί από μέλη της κοινότητας, όχι από το ίδιο το Omarchy.

### Steam Deck

Το Steam Deck τρέχει σε Arch, πράγμα που σημαίνει ότι μπορείτε να εκτελέσετε το Omarchy στο Steam Deck σας. Ο Altynbek Orumbayev έχει [ένα πλήρες σενάριο εγκατάστασης και εξήγηση για το πώς να το κάνετε](https://github.com/aorumbayev/deckarchy). Πόσο ωραίο είναι αυτό!

### NixOS

Το Omarchy είναι στην πραγματικότητα Arch + Hyprland, αλλά ο Henry Sipp έχει [μεταφέρει την ουσία της εγκατάστασης στο NixOS](https://github.com/henrysipp/omarchy-nix). Οπότε αν έχετε πάρει το χάπι του nix, αυτό είναι ένα καλό σημείο εκκίνησης. Μπορεί να παραμένει ενημερωμένο με τις τελευταίες αλλαγές του Omarchy, μπορεί και όχι, αλλά είναι παρόλα αυτά πολύ ωραίο!

## Κάτι άλλο!

Αν προσπαθείτε να βάλετε το Omarchy να τρέξει σε μια διαμόρφωση που δεν καλύπτεται εδώ, μπείτε στο κανάλι #omarchy-on-other στο [Discord της κοινότητας](https://discord.gg/tXFUdasqhY).
