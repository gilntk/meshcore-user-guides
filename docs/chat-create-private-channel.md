---
id: chat-create-private-channel
type: task
description: >-
  A private channel is a group conversation that only the invitees can read.
  Create one for your family, your club, or a group of friends, and share its
  secret key with them.
---

# Create and share a private channel

Anyone with a private channel's secret key can read and send messages in it.
Share the key only with people you want in the channel.

## Procedure {#create-private-channel}

The following steps create a private channel and share its secret key with
the people you're inviting.

::: prereq
- You've completed the [companion setup](get-started-companion-setup.md).
:::

:::: steps

1. Tap the header's row menu (⋮) on the Channels screen, and choose
   **Add Channel**.

::: pair
1. Tap **Create a Private Channel**.

![](/media/get-started/test-add-channel.png){#fig:private-add-channel alt="The Add Channel screen. A note at the top explains that channels are secured with a secret key. Below it are Create a Private Channel, Join a Private Channel, Join the Public Channel, Join a Hashtag Channel, and Scan QR Code."}
:::

::: pair
1. Enter a name for the channel in **Channel Name**, and tap **Create
   Channel**.

![](/media/chat-with-users/private-create.png){#fig:private-create alt="The Create Channel screen, titled Create a Private Channel. The Channel Name field shows PrivateChannel above a Create Channel button. A note says you can share the channel after you create it."}
:::

::: pair
1. Share the channel with the people you're inviting:

   - **If they're with you** — They tap **Scan QR Code** on their own
     **Add Channel** screen and scan the QR code on your screen.
   - **If they're somewhere else** — Tap Copy (the copy icon) next to
     **Secret Key**, and send the key to them through an app you trust, such
     as a private messaging app.

![](/media/chat-with-users/private-share.png){#fig:private-share alt="The Share Channel screen for PrivateChannel. A QR code fills the top half. Below it are instructions for scanning the code, the Secret Key field with a copy icon on its right, and a Continue to Channel button."}
:::

1. Tap **Continue to Channel**.

::::

::: result
The private channel's [conversation
screen](learn-the-ui.md#conversation-screen) opens, and the channel appears
on your [Channels screen](learn-the-ui.md#channels-screen). The lock icon next
to the channel's name shows that it's private. When the people you invited
join and post, their messages show up there.
:::

## Join an existing private channel {#join-private}

Someone inviting you to a private channel will either send you its secret key
(a long string of hex characters) or show you a QR code to scan. When you have
either one, tap the header's row menu (⋮) on the Channels screen, choose **Add
Channel**, and then choose the corresponding option:

- **Scan QR Code** — Scan the QR code on the other person's **Share
  Channel** screen, and the channel is added with its original name. Use it
  when you're together.
- **Join a Private Channel** — Enter the key you received, and give the
  channel your own name. The name is only your label, so it doesn't have to
  match anyone else's.

<!-- VERIFY: the fields and button on the Join a Private Channel screen, and
whether Scan QR Code leads to the Share Channel screen. -->

## Share the channel again {#share-again}

::: pair
To invite someone to this channel later, tap the channel's row menu (⋮) on
the Channels screen, and choose **Share**. The **Share Channel** screen opens
with the QR code and secret key.

You can also open the channel and choose **Share** from the row menu (⋮) at
the top of the conversation to open the same **Share Channel** screen.

![](/media/chat-with-users/channel-row-menu.png){#fig:private-row-menu alt="The Channels screen listing Public, #test, and PrivateChannel. PrivateChannel's row menu is open, showing Share, Notifications, Remove Channel, and Channel Settings."}
:::

::: warning
To rejoin a private channel after you leave it, you need its secret key
again.
:::
