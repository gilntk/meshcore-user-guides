---
id: manage-contacts
type: concept
description: >-
  The Contacts screen lists every node your radio knows about. That includes
  other people's radios, repeaters, room servers, and sensors.
---

# Manage contacts

The [Contacts screen](learn-the-ui.md#contacts-screen) shows all your
contacts. There are 4 types of contacts, and the icon at the left of each row
shows which type it is.

[]{#contact-types}

| Icon | Type | Description |
|----|--------|----------------------------|
| ![](/media/manage-contacts/contact-icon-companion.png){alt="Companion icon, a green circle with the letter A" width=28px} | Companion | Another person's radio, like yours. Its icon is a colored circle with the first letter of its name. Tap one to send that person a direct message. |
| ![](/media/manage-contacts/contact-icon-repeater.png){alt="Repeater icon, a radio tower in a gray circle" width=28px} | Repeater | A fixed radio that relays messages to extend the mesh. You don't chat with a repeater. |
| ![](/media/manage-contacts/contact-icon-room-server.png){alt="Room server icon, a group of people in a gray circle" width=28px} | Room server | A radio that hosts a chat room. A room server keeps the room's messages, so you can catch up when you log in. |
| ![](/media/manage-contacts/contact-icon-sensor.png){alt="Sensor icon, a computer chip in a gray circle" width=28px} | Sensor | A radio that reports readings such as temperature or battery voltage. |

## Parts of a contact row {#contact-row-parts}

Each row on the Contacts screen shows one contact.

![](/media/manage-contacts/contact-row-annotated.png){#fig:contact-row-parts width=60% alt="A close-up of one row on the Contacts screen, with 6 parts outlined and numbered. 1 is the group icon on the left. 2 is the name, Riverside Club Chat Room, on two lines. 3 is a signal icon and the time 9:11AM under it. 4 is the word Flood after the time. 5 is the shortened public key on the last line, 3a91f0c2...7be4d105. 6 is the row menu at the right end of the row."}

| # | Part | Definition |
|----|------------|------------------------|
| 1 | Type icon | The contact's type, as in the table above. |
| 2 | Name | The name the node's owner gave it. A long name wraps to a second line. |
| 3 | Last heard | When your radio last heard the contact's advert. For earlier days, it shows the date and time, such as **26/Dec 4:50PM**. |
| 4 | Route | How your radio sends messages to the contact. **Flood** means your radio doesn't know a path yet, so messages spread across the whole mesh. **Direct** means your radio reaches the contact without going through a repeater. When your radio knows a longer path, this shows how many hops it takes instead, such as **3 hops**. |
| 5 | Public key | A shortened form of the key that identifies the node. Two contacts can have the same name, but never the same key. |
| 6 | Row menu | Opens the quick actions menu for the contact. |

Unread messages from a contact show as a red number to the left of the row
menu (⋮).

## How contacts get added {#contacts-added}

When your radio hears a node's advert, the app adds that node to your
Contacts screen. This is the auto-add behavior, and it's enabled by default.
Leave it enabled as you're getting started. Later on you can customize this
behavior on the **Contact Settings** screen.

You can also choose which nodes become contacts and add nodes yourself from
**Discover Contacts** in the header's row menu (⋮).
