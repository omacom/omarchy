# Υποστηριζόμενο υλικό και εικονικές μηχανές

Σε PC με επεξεργαστή Intel ή AMD, εγκαθιστάτε το Omarchy με το x86 ISO, όπως περιγράφεται στο [Εγκατάσταση του Omarchy](02-getting-started.md). Αυτό το κεφάλαιο καλύπτει όλα τα υπόλοιπα: τις μηχανές ARM και τα Mac που υποστηρίζει το Omarchy, και πώς να το δοκιμάσετε σε εικονική μηχανή.

## Υποστηριζόμενες μηχανές

| Μηχανή | Πώς γίνεται η εγκατάσταση | Σημειώσεις |
| --- | --- | --- |
| Mac με Apple Silicon (M1, M2, M3 και το MacBook Neo) | Από το macOS, δίπλα στο macOS | Δείτε το [Omarchy για Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac με Intel | x86 ISO | Αντικαθιστά το macOS. Δείτε το [Mac με Intel](05-mac-support.md#intel-macs) |
| Φορητοί υπολογιστές NVIDIA RTX Spark | ARM ISO | Δείτε [παρακάτω](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Δείτε [παρακάτω](#nvidia-dgx-spark) |
| Φορητοί υπολογιστές Snapdragon | Snapdragon ISO | Δείτε [παρακάτω](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth και οθόνες έως 1440p |

### Φορητοί υπολογιστές NVIDIA RTX Spark

Τα ASUS ProArt P14 και Dell XPS 16 Creator Edition υποστηρίζονται πλήρως. Εγκαταστήστε με το ARM ISO, όπως στο [Εγκατάσταση του Omarchy](02-getting-started.md). Εργαζόμαστε για να πιστοποιήσουμε σύντομα και τις μηχανές RTX Spark των MSI, Lenovo και HP.

Ενημερώστε πρώτα το firmware του φορητού υπολογιστή: με firmware προ-κυκλοφορίας, η NVIDIA GPU δεν μπορεί να ξεκινήσει και η επιφάνεια εργασίας σχεδιάζεται από τον επεξεργαστή.

### NVIDIA DGX Spark

Το DGX Spark εκτελεί την πλήρη επιφάνεια εργασίας Omarchy, οπότε μπορεί να είναι ο καθημερινός σας υπολογιστής καθώς και ένα μηχάνημα για [τοπικά μοντέλα](32-ai.md#local-models). Εγκαταστήστε με το ARM ISO. Η αναστολή και η αδρανοποίηση είναι απενεργοποιημένες σε αυτή τη μηχανή, δείτε το [ενέργεια, αναστολή και αδρανοποίηση](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Φορητοί υπολογιστές Snapdragon

Εγκαταστήστε με το Snapdragon ISO. Το Omarchy εγκαθιστά το firmware ήχου, μπαταρίας και γραφικών για το μοντέλο σας, οπότε λειτουργεί ακόμη και σε μηχανή που δεν είχε ποτέ Windows.

Οι κορυφαίες επιλογές είναι τα **ASUS Zenbook A14** και **Zenbook A16**, και το **Lenovo Yoga Slim 7x**. Όλα τα επαληθευμένα μοντέλα:

| Γενιά | Μοντέλα |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) και Zenbook A16; HP OmniBook Ultra 14 και OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) και IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" και 15") και Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 και S 16, και ProArt PZ13; Dell XPS 13 9345 (συμπεριλαμβανομένου του Googlebook) και Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 και OmniBook 3 (14-hz0 και 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x και IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" και 15"), Surface Pro 11 και Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" και 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Δείτε το [Are We ARM Yet?](https://arewearmyet.com/) για περισσότερα.

### Raspberry Pi 4

Το Raspberry Pi 4 Model B εκτελεί το Omarchy από το ARM ISO, με Bluetooth και οθόνες έως 1440p.

## Εικονικές μηχανές

Μια εικονική μηχανή (VM) σάς επιτρέπει να δοκιμάσετε το Omarchy μέσα στο λειτουργικό σύστημα που ήδη εκτελείτε, χωρίς να εγκαταστήσετε τίποτα στον δίσκο σας.

| Πού | Πώς |
| --- | --- |
| Mac με Apple Silicon | Το [Try Omarchy](https://github.com/omacom/try-omarchy) εκτελεί το Omarchy σε εικονική μηχανή σε οποιοδήποτε Mac με Apple Silicon με macOS 15 ή νεότερο, χωρίς να χρειάζεται να διαμερίσετε τίποτα ή να εγκαταστήσετε κάτι δίπλα στο macOS |
| VirtualBox | [Μπορείτε να εκτελέσετε το Omarchy και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/176), αλλά η απόδοση πιθανότατα δεν θα είναι σπουδαία |
| VMware Workstation σε Windows 11 | [Το Omarchy έχει εγκατασταθεί και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/572) |

Είστε ήδη στο Omarchy; Το Omamox εκτελεί περισσότερες μηχανές Omarchy μέσα σε αυτό, κάτι που είναι χρήσιμο για να δοκιμάσετε κάτι ή για να δώσετε σε έναν agent έναν δικό του υπολογιστή. Εγκαταστήστε το με `omarchy pkg add omamox`, στη συνέχεια εκτελέστε `omarchy vm open`.

Μπορείτε επίσης να δοκιμάσετε το Omarchy σε πραγματικό PC χωρίς να το εγκαταστήσετε: πατήστε `Space` στην οθόνη καλωσορίσματος του προγράμματος εγκατάστασης, όπως περιγράφεται στο [Εγκατάσταση του Omarchy](02-getting-started.md).

## Κάτι άλλο!

Αν προσπαθείτε να εκτελέσετε το Omarchy σε μια διαμόρφωση που δεν καλύπτεται εδώ, συμμετάσχετε στο κανάλι #omarchy-on-other στο [Discord της κοινότητας](https://discord.gg/tXFUdasqhY).
