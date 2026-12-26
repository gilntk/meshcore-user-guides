---
id: chat-channel-message-parts
type: concept
description: >-
  As you read channel messages, you'll notice additional surrounding
  information. Individual channel messages are annotated with information
  about the message itself, separate from the content. To get more details
  about a single message, touch and hold its text bubble, and the app shows
  more details and actions.
---

# Parts of a channel message

## Messages in a conversation {#conversation}

Messages from other people appear on the left, and your own messages appear
on the right.

![](/media/chat-with-users/channel-message-parts-annotated.png){#fig:message-parts-conversation width=60% alt="A close-up of the #test conversation with three numbered callouts. 1 points to your sent message, Hello world, on the right, with Heard 1 Repeat under it. 2 points to a message from Alice on the left: her name and the text Test in a gray bubble, with a green circle holding the letter A beside it. 3 points to the line under Alice's message: 11:55AM, 8 Hops, and 3-byte."}

| # | Part | Definition |
|----|------------|------------------------|
| 1 | Sent message | Your message, on the right. The status line under it shows how many times your companion heard the message repeated by in-range repeaters. Hearing repeats is generally a sign that you have local mesh coverage. |
| 2 | Received message | A message from someone else, on the left. The sender's name and the message text are in the bubble, with a colored initial beside it. Web addresses and hashtag channel names show as links. Tap a web address to open it in your browser, or a channel name to join that channel. |
| 3 | Message details | Details like when your companion received the message and how many hops it took to reach you. Each hop is a repeater that passed the message on from the sender to you. The last item, such as **3-byte**, is the path hash size of the sender's companion. It's an advanced setting, and you can ignore it here. |

<!-- VERIFY: whether hops show only when Show Message Hops in Channel is
enabled in Settings. -->

## Message actions {#message-actions}

Touch and hold a message to open the actions overlay. The overlay shows the
message, the details, and a list of actions. Scroll down to see all of the
actions.

![](/media/chat-with-users/channel-message-actions.png){#fig:message-actions width=60% alt="The Message Actions overlay for a message from Alice that says Happy Friday mesh! Under it are Sent 9:04AM, Received 9:04AM, Path Hash Size 2-byte, SNR 11.75 dB, and Hops 31, then the Copy Text, Reply, and View Message Paths actions."}

The details tell you when and how the message reached you:

| Detail | What it means |
|------------------------|--------------------------------------------------------|
| Sent | When the sender's companion sent the message. |
| Received | When your companion received the message. |
| Path hash size | The path hash size the sender's companion uses: 1, 2, or 3 bytes. |
| SNR | Signal-to-noise ratio, in decibels (dB). It shows how clearly your companion heard the message on its last hop to you. Higher is better. |
| Hops | How many times repeaters passed the message on before it reached you. |

Your own messages don't show these details.

The following table shows the quick actions available to you:

| Action | What it does |
|------------------------|--------------------------------------------------------|
| **Reply** | Starts a reply. The composer fills in with @ and the sender's name, and you add your message after it. (Not available on your own messages.) |
| **Copy Text** | Copies the message text, so you can paste it somewhere else. |
| **View Message Paths** | Lists each path the message took to reach your companion. Paths are covered in the MeshCore Advanced Topics Guide. (Not available on your own messages.) |
| **Heard Repeats** | Lists the repeaters your companion heard pass your message on. (Your own messages only.) |
| **Block Sender** | Stops showing messages from this sender. (Not available on your own messages.) |
| **Delete** | Deletes your copy of this message from the conversation, after you tap **Confirm**. Other people still have their copies. |

<!-- VERIFY: what Block Sender does and how to undo it. Whether SNR is from
the first copy of the message your companion heard. -->
