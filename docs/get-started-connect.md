---
id: get-started-connect
type: task
description: >-
  Now that your radio has the companion firmware, you connect the MeshCore
  app to it. The usual way is from your phone over Bluetooth, and pairing
  works much like it does for other Bluetooth devices.
---

# Connect to your radio

The app can also connect to a radio over USB or Wi-Fi. Those connections
aren't covered here.

The first time you open the app, it asks for two permissions. It needs
permission to find Bluetooth devices, so allow that one. Permission to send
notifications is up to you. Without it, you don't get alerts for new
messages, and you can turn it on later in your phone's settings.

::: prereq
- Your radio has the MeshCore companion firmware for Bluetooth, and it's
  turned on.
- The MeshCore app is installed on your phone.
:::

::: note
If you paired this radio with your phone before you flashed it, forget the
radio in your phone's Bluetooth settings first. Flashing clears the radio's
side of the old pairing, and the phone's leftover pairing can stop the new
one from working.
:::

:::: steps

1. Open the app. If it asks for permission to send notifications, choose
   either option. When it asks for permission to find Bluetooth devices,
   allow it.

::: pair
1. The app shows **Not Connected**. In the header, tap the connect
   button.

![](/media/get-started/connect-not-connected.png){#fig:connect-not-connected alt="The Chats screen with no radio connected. The header says Disconnected and has a Connect button, and the screen says Not Connected and asks you to connect a MeshCore device."}
:::

::: pair
1. On the **Connect via BLE** screen, tap your radio. Its name starts with
   MeshCore and is followed by an ID. The ID changes each time the radio is
   reset, so it may not match a name you saw before.

![](/media/get-started/connect-ble-list.png){#fig:connect-ble-list alt="The Connect via BLE screen. A note gives the default PIN for radios without a screen, and one radio is listed with Tap to connect."}
:::

::: pair
1. When your phone shows a Bluetooth pairing request, enter the PIN and tap
   **Pair**. Radios without a screen use the PIN 123456. Some radios with a
   screen show their PIN on it while they aren't connected. The Heltec V3
   does this, for example. An error about a timeout may appear under the
   request. Enter the PIN anyway.

![](/media/get-started/connect-pairing-timeout.png){#fig:connect-pairing-timeout alt="The phone's Bluetooth pairing request asking for the code shown on the radio, over the app, with a timeout error message below it."}
:::

::: pair
1. Wait for the app to finish connecting and open its setup.

![](/media/get-started/connect-stuck-connecting.png){#fig:connect-stuck-connecting alt="The Chats screen with the header showing Connecting and the message No Chats. The Chats tab is highlighted in the tab bar."}
:::

<!-- VERIFY: the name of the connect button in the header, and how to
disconnect while the app shows Connecting. -->

::::

::: note
If the header keeps showing **Connecting** and the **Device Setup**
screen doesn't open, disconnect, and then connect to the radio again.
:::

::: result
The app opens its setup for a new radio, which starts with **Welcome to
MeshCore**. Continue with [Complete the companion
setup](get-started-companion-setup.md).
:::
