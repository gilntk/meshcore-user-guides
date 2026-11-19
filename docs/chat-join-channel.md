---
id: chat-join-channel
type: task
description: >-
  A channel is a place where people exchange messages and hold a
  conversation. It's where most of the activity on the mesh happens.
  Depending on the time of day, a channel might be empty, or dozens of
  people might be taking part in a conversation. Join a channel to read what
  people near you are saying and to take part.
---

# Join a channel

The MeshCore app has three kinds of channels. They all work the same way, like
a group chat in any messaging app. They differ in how you join them and in
who can read them.

- **The Public channel** — The default MeshCore channel, and the catch-all
  for general chat. Whoever's on your local mesh uses it to talk about
  anything. It's usually on your Channels screen already after the
  companion setup. If it doesn't appear, you can always add it from the
  **Add Channel** screen.
- **Hashtag channels** — Channels whose names start with a hashtag, such as
  `#test`. Anyone can join one by entering its name. Most are about one
  topic or one place. See [Find hashtag channels](#find-hashtag-channels).
- **Private channels** — Channels that only the people who have the channel's
  secret key can read. Someone creates the channel and shares the key with
  the people they invite. See [Create and share a private
  channel](chat-create-private-channel.md).

## Procedure {#join-hashtag-channel}

The following steps join a hashtag channel, since that's the kind you'll
join most often.

::: prereq
- You've completed the [companion setup](get-started-companion-setup.md).
:::

:::: steps

1. Tap the header's row menu (⋮) on the Channels screen, and choose
   **Add Channel**.

::: pair
1. Tap **Join a Hashtag Channel**.

![](/media/get-started/test-add-channel.png){#fig:join-add-channel alt="The Add Channel screen. A note at the top explains that channels are secured with a secret key. Below it are Create a Private Channel, Join a Private Channel, Join the Public Channel, Join a Hashtag Channel, and Scan QR Code."}
:::

::: pair
1. Enter the channel's name in **Channel Name**, and tap **Join Channel**.

![](/media/get-started/test-join-hashtag.png){#fig:join-hashtag alt="The Create Channel screen, titled Join a Hashtag Channel. The Channel Name field shows #test above a Join Channel button, and a note says hashtag channels are public."}
:::

::: pair
1. Tap **Continue to Channel** on the **Share Channel** screen.

![](/media/get-started/test-share-channel.png){#fig:join-share-channel alt="The Share Channel screen for #test, with a QR code, the channel's secret key, and a Continue to Channel button. A green message along the bottom says Success, Channel has been added."}
:::

::::

::: result
The channel's [conversation screen](learn-the-ui.md#conversation-screen)
opens, and the channel appears on your [Channels
screen](learn-the-ui.md#channels-screen).
:::

To post in the channel, see [Send a channel message](chat-channel-message.md).

## Find hashtag channels {#find-hashtag-channels}

Two hashtag channels are used by convention on most meshes:

- **#test** — For test messages, so they stay out of the Public channel.
- **#ping** — For checking how your messages travel. People, and sometimes
  bots, reply with the path your message took.

Most other hashtag channels are local. Their names are usually a town, a
region, a group, or a topic. To find the ones near you:

- Check your local mesh group's website or Discord.
- Ask on the Public channel.
- Watch for channel names in messages. A hashtag channel's name in a message
  shows as a link, and tapping the link joins the channel.

Hashtag channel names can use only the letters a–z, the digits 0–9, and
hyphens. Anyone who enters the same name joins the same channel. If you join
a name that nobody else uses yet, you've started a new channel.

## Leave a channel {#leave-channel}

To leave a channel, tap the channel's row menu (⋮) on the Channels screen,
and choose **Remove Channel**. Your companion can hold only a limited number of
channels, so leaving ones you no longer read makes room for new ones.

<!-- VERIFY: the channel limit. -->
