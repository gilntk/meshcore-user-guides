---
id: chat-direct-message
type: task
description: >-
  A direct message is intended for transmission, one way, between two
  companions. Other radios can pick it up on the air, but it's encrypted, so
  only you and the person you're messaging can read it. The MeshCore app
  keeps both sides of the conversation under the recipient's name on the
  Contacts screen.
---

# Send a direct message

Sending a direct message takes more setup than a channel message, because
your radio and your friend's each need the other's contact details first. See
[Direct messages prerequisite](#direct-message-prereq).

## Procedure {#send-direct-message}

The following steps send a direct message to someone who's already in your
contacts.

::: prereq
- You know the name of the person you want to message, for example from a
  message they sent in a channel.
:::

:::: steps

1. On the Contacts screen, find the person you want to message. If they
   aren't in your list, you can't send them a direct message yet. See [Add
   someone as a contact](#add-contact).

1. If you haven't recently, send a flood advert, so the other person's
   radio can add you: tap the advert icon in the header, and choose
   **Advert Flood Routed**.

1. Tap the person's name to open the [conversation
   screen](learn-the-ui.md#conversation-screen).

1. In the composer at the bottom, enter your message, and tap **Send**
   (paper airplane).

<!-- VERIFY: the advert icon's menu label (Advert Flood Routed) and the
delivered indicator on a direct message (check mark). -->

::::

::: result
Your message appears in the conversation screen. The MeshCore app expects a
delivery receipt from the target companion radio, and tries to send the
message a few times until it receives that receipt. Under each message you
send, the app shows whether it was delivered or failed to deliver.
:::

## Direct messages prerequisite {#direct-message-prereq}

Direct messages are encrypted so only the recipient can read them. That's
why both radios need each other's contact details. Your radio needs theirs to
send the message, and their radio needs yours to read it. If either one is
missing, the message doesn't appear in the app.

This is where direct messages get complicated:

- **You must each be in the other's contacts.** This is a hard requirement.
  Until you are, direct messages between you won't work.
- Seeing someone's message in a public channel isn't enough to send them a
  direct message.
- Your radio adds someone when it hears their advert, as long as it's set to
  add contacts automatically. Their radio adds you the same way, from your
  advert.
- You can't tell whether your advert reached them, or whether their radio
  adds contacts automatically. If your message doesn't get through, you may
  not be in their contacts yet. Send another flood advert and try again, or
  ask them to add you.

## Add someone as a contact {#add-contact}

You don't have to wait for adverts to cross the mesh. You can also add
someone yourself:

- **By QR code** — One of you opens **My Contact Code** from the header's
  row menu (⋮). The other opens **Add Contact ▸ Scan QR Code** from the same
  menu and points the camera at the code. If someone sends you a screenshot
  of their code, tap the photo icon on the scan screen to choose it from
  your photo library.
- **From a contact link** — The other person copies their contact details
  as a link and sends it to you some other way, such as by text or email.
  Copy the link to your clipboard, then open **Add Contact** from the
  header's row menu (⋮) and choose the option to import from the clipboard.

Each of you still has to add the other.

<!-- VERIFY: the exact label of the Add Contact option that imports a
contact link from the clipboard. -->
