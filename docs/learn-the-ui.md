---
id: learn-the-ui
type: concept
description: >-
  Once your radio is set up, the MeshCore app opens to its main screen. This
  chapter is a quick tour of what you see there and what each part is for.
  The rest of this guide uses the names introduced here.
---

# App screens and controls

## The main screen {#main-screen}

The tab bar at the bottom switches between 4 screens: Chats, Contacts,
Channels, and Map. All 4 have the same layout: a header, a search bar, a
content area, and the tab bar. The example here shows the Chats screen.

::: pair
### Header {#header}

The row across the top (1) shows your radio's name and battery level, and holds
controls that act on your radio and the app as a whole. It doesn't appear on
a contact's details screen or when you open a channel.

### Search bar {#search-bar}

The search bar (2) finds what you're looking for in the current screen's
content area.

### Content area {#content-area}

The middle of the screen (3) shows the items and information for the tab
you've chosen. The Chats screen also has a row of filter buttons at the top
of this area.

### Tab bar {#tab-bar}

The tab bar (4) highlights the screen you're on. The number on the Chats tab
shows how many chats have unread messages.

![](/media/learn-the-ui/main-screen-annotated.png){#fig:main-screen alt="A phone screenshot of the MeshCore app's main screen, held upright and showing the Chats screen, with 4 regions outlined and numbered down the left side. 1 is the header, a dark bar across the top showing MeshCore, the battery level, and the radio name, with 3 icons at the right. 2 is the search bar just below it, which reads Search 6 Chats. 3 is the content area, which fills the middle of the screen. It has a row of filter buttons at the top, a list of 6 chats, and a round new chat button at the lower right. 4 is the tab bar along the bottom, with Chats, Contacts, Channels, and Map tabs. The Chats tab is highlighted and has a red 4 on it."}
:::

## Screen examples {#screen-examples}

<!-- The images in this section have no captions, because each H3 heading
already names the screen and works as its caption. -->

### Chats screen {#chats-screen}

::: pair
The Chats screen brings your channels, direct messages, and chat rooms
together in a single list. A chat appears here when it contains at least 1
message, and the most recently updated chats are at the top.

The filters below the search bar narrow the list to a kind of chat, such as
chats with unread messages.

Each row is a chat:

- The icon on the left shows the type of chat.
- The number on the right shows how many unread messages the chat contains.
- Tap anywhere on the row to open the chat.

To message someone who isn't listed, tap the new chat button (a bubble with a
plus sign) at the lower right. To learn more about this screen, see [All
chats at a glance](chat-all-chats.md).

![](/media/chat-with-users/chats-screen.png){#fig:chats-screen-example alt="A phone screenshot of the Chats screen. Below the header, the search bar reads Search 4 Chats, with a row of filters under it. The list shows #test with a red 9, Public with a red 7, a contact named Alice with a star on her icon, and PrivateChannel. Each row shows the latest message and when it arrived. A round new chat button is at the lower right. In the tab bar at the bottom, the Chats tab is highlighted and has a red 2 on it, followed by the Contacts, Channels, and Map tabs."}
:::

### Contacts screen {#contacts-screen}

::: pair
The Contacts screen lists your contacts. That includes contacts added
automatically when your radio hears their advert, as well as the ones you've
added yourself.

The filter button (a funnel) at the right end of the search bar narrows the
list, with options that apply to contacts.

Each row is one contact:

- The icon on the left shows the contact's type.
- Tap anywhere on the row to open the contact's details screen.
- Tap the row menu (⋮) at the right end of the row to open a quick actions
  menu for that contact.

![](/media/learn-the-ui/contacts-screen.png){#fig:contacts-screen alt="A phone screenshot of the Contacts screen. Below the header and a search bar reading Search 249 Contacts, a list of repeaters fills the screen. Each row has a tower icon on the left, then the repeater's name, when it was last heard, and a shortened public key, with a three-dot menu on the right. In the tab bar at the bottom, the Contacts tab is highlighted."}
:::

### Channels screen {#channels-screen}

::: pair
The Channels screen lists the channels you've added.

The filter button in the search bar works the same way as on the Contacts
screen, with options that apply to channels.

Each row is one channel:

- The icon on the left shows the channel's type.
- Tap anywhere on the row to open the channel.
- Tap the row menu (⋮) at the right end of the row to open a quick actions
  menu for that channel.

![](/media/learn-the-ui/channels-screen.png){#fig:channels-screen alt="A phone screenshot of the Channels screen. Below the header and a search bar reading Search 2 Channels, two channels are listed at the top: Public, with a signal icon, and #test, with a hashtag icon. Each row shows the time of the latest message and has a three-dot menu on the right. The rest of the screen is empty. In the tab bar at the bottom, the Channels tab is highlighted."}
:::

### Conversation screen {#conversation-screen}

::: pair
When you open a channel, its conversation fills the screen. Messages work the
way they do in other messaging apps:

- Messages from other people appear on the left, with the sender's name and a
  round icon showing their initial.
- Your own messages appear on the right, in blue.
- The composer at the bottom is where you enter a message and tap **Send**
  (paper airplane).
- The add button (⊕) at the left end of the composer lets you share things
  such as your contact info or your current position.
- To address someone, start your message with @ and their name, a common
  convention in chat apps.

![](/media/chat-with-users/channel-new-message.png){#fig:conversation-screen alt="The #test conversation. A sent message, Hello world, is on the right in blue, with Heard 1 Repeat under it. A message from Alice that says Test is on the left, next to a round green icon with the letter A. The composer runs along the bottom."}
:::

### Map screen {#map-screen}

::: pair
The Map screen shows where your contacts are. A contact appears on the map
only if a location has been set for it. Contacts without one are still on
the Contacts screen; they just aren't placed on the map.

The map works like other phone maps: drag to move around, and pinch to zoom
in and out.

When you zoom out far enough that contacts would overlap, the map groups
them into **clusters**. A cluster is a circle with a number showing how many
contacts it holds. Tap a cluster to zoom in on it. As you zoom in, clusters
split into smaller clusters and then into individual contacts, each shown
with its type icon, such as a tower for a repeater.

On this screen the search bar has no filter button and only searches
contact names. The filter is one of the map controls, the round buttons
along the right edge:

- **My location** (crosshair): move the map to your current location.
- **Filter** (funnel): choose which contacts appear on the map.
- **Layers** (stacked squares): choose the base map.
- **Refresh** (circular arrow): zoom out to show every contact that has a
  location.

![](/media/view-the-map/map-screen-clusters.png){#fig:map-screen alt="A phone screenshot of the Map screen. Below the header and a search bar reading Search 293 Nodes, a map of New England, New York, and southern Quebec fills the screen. Numbered circles group nearby nodes, and a single repeater icon has a blurred label. 4 round buttons run down the right edge, just above the tab bar, where the Map tab is highlighted."}
:::

## Interact with the MeshCore app {#interact}

The MeshCore app works like most phone apps, with the standard iOS and
Android gestures. This guide uses these terms for them:

| Gesture | Meaning |
|---|---|
| tap | Touch an item briefly. |
| touch and hold | Touch an item and keep your finger still until a menu or selection appears. |
| swipe | Slide your finger across the screen. |
| drag | Touch the screen and move your finger without lifting it, for example to move around a map. |
| pinch | Touch the screen with two fingers and move them together to zoom out, or apart to zoom in. |

Touching and holding an item often shows extra options. Tap a text field,
such as the search bar, to bring up your phone's keyboard.
