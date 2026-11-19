---
id: chat-channel-message-parts
type: concept
description: >-
  A channel message carries more than its text. Around each message, the app
  shows who sent it, when, and how it got to you. Touch and hold a message,
  and you get more details and a set of actions.
---

# Parts of a channel message

## Messages in a conversation {#conversation}

::: pair
Messages from other people appear on the left, and your own messages appear
on the right.

![](/media/chat-with-users/channel-new-message.png){#fig:message-parts-conversation alt="The #test conversation. On the right is a sent message, Hello world, with Heard 1 Repeat and a check mark under it. Below a New Messages divider is a message from John that says Test, with the time, 8 Hops, and 3-byte under it. The composer along the bottom says Send a message, with a counter reading 0/139 under it."}
:::

| Part | Where it is and what it means |
|---|---|
| Sender | Above the message, with a colored initial to its left. It's the name the sender gave their companion. |
| Message | In the bubble. Web addresses and hashtag channel names show as links. Tap a web address to open it in your browser, or a channel name to join that channel. |
| Time | Under the message, on the left. It's when your companion received the message. |
| Hops | Under the message, after the time, such as **8 Hops**. It's how many times repeaters passed the message on before it reached you. |
| Path hash size | Under the message, at the end, such as **3-byte**. It's the path hash size the sender's companion uses: 1, 2, or 3 bytes. You chose your own in the [companion setup](get-started-companion-setup.md). |
| Heard repeats | Under your own messages, such as **Heard 1 Repeat**. It's how many times your companion heard a repeater pass your message on. It doesn't tell you who received the message. |
| New Messages | A red line across the conversation. Messages below it arrived since you last opened the channel. |
| Character counter | Under the composer, such as **0/139**. It shows how many characters you've entered, out of the 139 a channel message can hold. |

<!-- VERIFY: whether hops show only when Show Message Hops in Channel is
enabled in Settings. -->

On the Channels screen, a number on a channel's row shows how many messages
you haven't read there. The Channels tab in the tab bar shows the total for
all your channels.

## Message actions {#message-actions}

Touch and hold a message to open the message actions overlay from the bottom
of the screen. The overlay shows the message, the details below, and a list
of actions. Scroll down to see all of the actions.

| Detail | What it means |
|---|---|
| Sent | When the sender's companion sent the message. |
| Received | When your companion received the message. |
| Path hash size | The path hash size the sender's companion uses: 1, 2, or 3 bytes. |
| SNR | Signal-to-noise ratio, in decibels (dB). It shows how clearly your companion heard the message. Higher is better. |
| Hops | How many times repeaters passed the message on before it reached you. |

| Action | What it does |
|---|---|
| **Reply** | Starts a reply. The composer fills in with @ and the sender's name, and you add your message after it. |
| **Copy Text** | Copies the message text, so you can paste it somewhere else. |
| **View Message Paths** | Lists each path the message took to reach your companion. Paths are covered in the MeshCore Advanced Topics Guide. |
| **Block Sender** | Stops showing messages from this sender. |
| **Delete** | Deletes the message from your companion. Other people still have their copies. |

<!-- VERIFY: the exact labels and order of the details and actions, what
Block Sender does and how to undo it, and whether your own messages show the
same actions. Add a screenshot of the message actions overlay. -->
