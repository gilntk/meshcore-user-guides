---
id: chat-channel-message
type: task
description: >-
  A channel message goes to everyone in the channel. Send one to join a
  conversation, answer a question, or say hello to the people on your mesh.
  Each message can be up to 139 characters long, but you can send another
  message if you run out of space.
---

# Send a channel message

You'll likely see a line under your message that says **Heard 1 Repeat**,
and the number might be higher than 1. This tells you that a repeater has
received your message and passed it on to the mesh. While it shows that your
message is on its way to other people, there's no way to tell who received
it.

As long as your companion is powered on and able to receive mesh traffic, any
channel messages it receives are stored on the radio. They're transferred to
the app the next time the two connect. If you leave your companion and the app
connected, you might come back to the app and find hundreds of new messages
waiting since you last used it.

## Channel etiquette {#etiquette}

When you're new to a mesh, read the Public channel for a while before you
post. You'll get a feel for how your local community chats, and then you can
join in.

Send test messages to #test, not to the Public channel. Everyone on the mesh
reads the Public channel, and test messages sent there crowd out the
conversation.

## Procedure {#send-channel-message}

The following steps send a message to #test, the channel for test messages.

::: prereq
- You've joined the channel. See [Join a channel](chat-join-channel.md).
:::

:::: steps

::: pair
1. Tap the channel on the Channels screen.

![](/media/chat-with-users/channels-with-test.png){#fig:channel-message-list alt="The Channels screen listing Public and #test, each with a row menu on the right. The Channels tab is highlighted in the tab bar."}
:::

::: pair
1. Enter your message in the composer at the bottom, such as "Hello world,"
   and tap **Send** (paper airplane).

   Below your message, the **New Messages** divider marks messages you
   haven't read yet. Here, it's a message from Alice. Messages from other
   people show the sender's name above the text.

![](/media/chat-with-users/channel-new-message.png){#fig:channel-message-sent alt="The #test conversation. On the right is a sent message, Hello world, with Heard 1 Repeat and a check mark under it. Below a New Messages divider is a message from Alice that says Test, with the time, 8 Hops, and 3-byte under it. The composer along the bottom says Send a message, with a counter reading 0/139 under it."}
:::

::::

::: result
Your message appears in the conversation. When **Heard 1 Repeat** (or a
higher number) appears under it, a repeater has passed it on to the mesh.
:::
