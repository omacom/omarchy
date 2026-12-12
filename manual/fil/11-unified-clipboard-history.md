# Clipboard

Binibigyan ka ng Omarchy ng iisang set ng mga clipboard hotkey na gumagana (halos) kahit saan, kasama na ang terminal, pati na rin ng kasaysayan ng clipboard na nag-iimbak ng parehong text at mga larawan.

| Hotkey | Gamit |
| ------- | ----------- |
| `Super + A` | Piliin lahat |
| `Super + C` | Kopyahin |
| `Super + X` | Gupitin |
| `Super + V` | I-paste |
| `Super + Ctrl + V` | Kasaysayan ng clipboard |

Karaniwan sa Linux, kailangan mo ng `Ctrl + Shift + C/V` para mag-copy'n'paste sa terminal at `Ctrl + C/V` para gawin ito kahit saan pa. Mahirap iyong masanay para sa sinumang hindi ipinanganak at lumaki sa Linux! Ganoon din ang paglipat mula Super papuntang Ctrl, kung galing ka sa Mac. Tinutugunan ng pinag-isang mga hotkey ang dalawang problemang iyon.

Gamitin ang `Super + A`, pagkatapos ay `Super + C` para kopyahin ang lahat sa isang naka-focus na text field o iba pang app na sumusuporta sa `Ctrl + A`. Sa isang terminal, inililipat ng `Ctrl + A` sa simula ng command line sa halip na piliin ang text nito.

_Tandaan na karamihan sa [mga coding agent](32-ai.md) ay gagamit ng `Ctrl + V` para sa pag-paste ng mga larawan, pero `Super + V` para sa pag-paste ng text._

### Kasaysayan ng clipboard

Binubuksan ng `Super + Ctrl + V` ang kasaysayan ng clipboard, na ibinibigay ng Omarchy shell at gumagana para sa parehong text at mga larawan.

| Key | Gamit |
| --- | --- |
| `Return` | I-paste ang entry nang diretso sa app na ginagamit mo |
| `Shift + Return` | Kopyahin lang ito sa clipboard |
| `Alt + Return` | Buksan ito |
| `Delete` | Alisin ito sa kasaysayan |
| `Shift + Delete` | Burahin ang buong kasaysayan |

![Ang kasaysayan ng clipboard na naglilista ng mga kamakailang kinopya kasama ang preview ng napili](images/clipboard-history.webp)

Maaari mo ring hanapin ang kasaysayan sa pamamagitan lang ng pagsisimulang mag-type:

![Ang kasaysayan ng clipboard na napaliit sa iisang entry sa pamamagitan ng pag-type ng "reminder"](images/clipboard-history-search.webp)
