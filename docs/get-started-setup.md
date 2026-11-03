---
id: get-started-setup
type: concept
description: Getting on the mesh takes six steps, from getting a radio to joining your first channels. Each step builds on the one before it.
---

# Set up your companion

By the end of these steps, your companion is on the air, people can see your name, and you can read and send messages in the Public channel and #test.

## The six steps

1. **Get the hardware.** A LoRa radio that supports MeshCore, and an antenna.
2. **Flash your radio.** Load companion firmware onto the radio from a computer.
3. **Install the app.** Install the MeshCore app on the phone or computer you'll use for messaging.
4. **Connect to your radio.** Connect the app to your companion by Bluetooth, Wi-Fi, or USB.
5. **Configure your radio and identity.** Choose the region preset for your area, and set the name other people see. The app may walk you through this.
6. **Set up initial channels.** Check that the Public channel is in your list, and join #test.

## How the steps fit together

Each step sets up something the next one relies on:

- **The firmware decides the radio's role.** The same radio can be a companion or a repeater, depending on the firmware you load. For these steps, you load companion firmware.
- **The app is how you use the radio.** The companion handles the radio, and the app is where you read and write messages. After you connect them, you do the rest of the setup in the app.
- **The region preset decides who you can hear.** Radios on different presets can't hear each other. Your companion needs the same preset as the repeaters near you.
- **Your name and key identify you.** Your companion has a public key that other companions use to recognize you, and a name that people see. You send an advert to announce both to the mesh.
- **Channels are where messages appear.** Once you're on a channel, messages from other people show up as your companion hears them.

## Example: say hello on #test

After setup, you can send a first message. Open the Channels screen, tap **#test**, type `Hello world`, and send it. Your message appears in the conversation, and the app shows which repeaters relayed it.

::: note
No one may reply, especially on a quiet mesh. If the app shows that repeaters relayed your message, your companion is on the air.
:::
