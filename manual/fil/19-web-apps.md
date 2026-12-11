# Mga Web App

Ang web app ay isang website sa sarili nitong window na walang frame, na may sarili nitong entry sa menu ng Omarchy at sa grid ng mga app at, kung gusto mo, sarili nitong hotkey. Parang app ang pakiramdam, pero browser mo iyon sa ilalim. May kasamang isang set nito ang Omarchy, at puwede kang magdagdag ng anumang site.

## Pagdaragdag ng sarili mo

Magdagdag ng web app gamit ang _Install > Web App_ sa menu ng Omarchy (`Super + Space`). Hihingin nito ang pangalan ng app, ang URL ng app, at ang URL ng icon, kung hindi nito makuha ang icon mula sa mismong site. Makakakuha ka ng magagandang PNG icon para sa maraming sikat na web app sa [Dashboard Icons](https://dashboardicons.com).

Mapupuntahan mo na ito pagkatapos sa pamamagitan ng menu ng Omarchy (`Super + Space`). Para bigyan ito ng hotkey, o baguhin ang isa sa mga dati nang nariyan, pumunta sa _Setup > Keyboard > Keybindings_.

Kung gusto mong mag-alis ng web app, pumunta lang sa _Remove > Web App_ sa menu ng Omarchy.

Dalawang bagay na dapat malaman:

- Pinakamainam na mag-log in sa lahat ng account mo gamit ang regular na browser bago gamitin ang mga web app. Hindi gumagana nang maayos ang window na walang frame kasama ang 1Password, kaya mas madali kung naka-log in ka na.
- Kapag nasa web app ka, puwede mong kopyahin ang kasalukuyang URL sa clipboard gamit ang `Alt + Shift + L`.

## Ang mga web app na kasama nang naka-install

| Web app | Hotkey | Ano ito |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para sa bagong email) | Isang serbisyo ng email na mahusay na alternatibo para sa mga taong pagod na sa Gmail, Outlook, o Apple Mail. Gawa ito ng [37signals](https://37signals.com/), kung saan nagsimula ang Omarchy |
| HEY Calendar | `Super + Shift + C` | Ang kalendaryong kasama ng HEY |
| [Basecamp](https://basecamp.com/) | Menu ng Omarchy | Isang serbisyo ng project management na tumutulong sa maliliit na team na gumalaw nang mas mabilis, na nasa iisang lugar ang lahat sa halip na pinaghalu-halong Trello, Slack, Asana, Notion, o kung anuman. Gawa rin ng 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Ang pinakasikat na AI chat bot sa mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chat bot ng xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Isa sa pinakasikat na serbisyo ng pagmemensahe sa mundo. Bumubukas ito kasama ang WhatsApp Slim extension ng Omarchy, na ginagawa itong sumunod sa tema mo at tinutupi ang listahan ng mga chat kapag makitid ang window |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu ng Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para sa bagong post) | Dito unang pumuputok ang balita |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Ang pinakasikat na platform ng video sa mundo |
| [Netflix](https://www.netflix.com/) | Menu ng Omarchy | Kasama sa mga bagong install |
| [Zoom](https://zoom.us/) | Menu ng Omarchy | Ang pinakasikat na sistema ng video chat na ginagamit sa US. Binalot ng Omarchy ang web client ng Zoom, at direktang bumubukas dito ang mga link ng Zoom meeting. Maaaring magsagawa ng 40 minutong meeting nang walang bayad na account |
| [Discord](https://discord.com/) | Menu ng Omarchy | Kung saan tumatambay ang karamihan sa mga komunidad ng gaming at open source, kabilang ang [sariling komunidad ng Omarchy](https://discord.gg/tXFUdasqhY) |

Web app din ang [Spotify](22-commercial-apps-services.md#spotify), sa `Super + Shift + M`. Pinapalitan sa China edition ang mga serbisyong hindi gumagana sa mainland China ng mga lokal; tingnan ang [paglulunsad ng mga app](10-hotkeys.md#launching-apps).

## Mga Microsoft app

Piliin ang _Install > Service > Microsoft_ para idagdag ang Outlook, Word, Excel, PowerPoint, Teams, at OneDrive bilang mga web app. May sarili nitong launcher ang bawat app at direktang bumubukas, gamit ang mga komersyal na URL ng Microsoft 365 at ang umiiral mong profile ng browser. Bumubukas ang mga ito sa parehong mga window na walang frame gaya ng iba pang web app ng Omarchy; hindi nila ini-install ang hiwalay na Teams for Linux client.

Alisin ang bundle gamit ang _Remove > Services > Microsoft_, o alisin ang indibidwal na mga app gamit ang _Remove > Web App_. Puwede mo ring i-install lang ang mga app na gusto mo sa pamamagitan ng _Install > Web App_.

### Iba pang Microsoft cloud at mga profile sa trabaho

Para sa cloud ng pamahalaan o sovereign cloud, i-edit ang URL sa linyang `Exec=` sa kaugnay na launcher sa ilalim ng `~/.local/share/applications/`, gaya ng `Microsoft Teams.desktop`, gamit ang URL na ibinigay ng organisasyon mo. Isulat ang anumang literal na `%` sa linyang iyon bilang `%%`. Magkakabisa ang mga pagbabago sa susunod na paglulunsad. Kapag pinatakbo mo ulit ang installer ng bundle, papalitan nito ang mga launcher nito ng mga default na URL.

Para panatilihing hiwalay ang mga pag-sign in sa trabaho, magdagdag ng direktoryo ng data ng browser sa linyang `Exec=` ng bawat launcher:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Palitan ang halimbawang direktoryo ng absolute path na gusto mo at gamitin ang parehong path para sa lahat ng anim na launcher para magbahagi ng mga pag-sign in sa trabaho ang mga ito. Ginagamit ng mga web app ang napiling sinusuportahang browser ng Omarchy, at bumabalik sa Chrome, pagkatapos ay sa Chromium, kapag hindi sinusuportahan ang default na browser.
